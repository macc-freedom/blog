---
title: "国内云服务器中转抗限速方案（VLESS+WS+TLS）"
date: 2026-12-13T22:15:00+08:00
draft: false
tags: ["VLESS", "nginx", "中转", "抗限速"]
categories: ["家庭网络"]
summary: "家宽 TCP/UDP 常被限速时，用一台国内云服务器中转到国外节点：思路、nginx 配置、三个必须修正的坑，以及更干净的 stream 按 SNI 直通方案。暂存方案，未实际采用。"
cover:
  image: "images/posts/domestic-relay-anti-throttling/cover.svg"
  alt: "国内云服务器中转抗限速方案（VLESS+WS+TLS） 封面图"
  caption: "标题图"
---

> 状态：暂存方案，未实际采用。记录下来备查，启用前按文中的修正点走一遍。

## 背景

家用宽带的 TCP 和 UDP 经常被运营商干扰限速。思路是买一台国内云服务器 serverA（企业宽带，一般不被运营商干扰限速），在上面跑一个正常网站，本地客户端先连 serverA（国内流量），再由 serverA 中转到国外服务器 serverB。走 443 端口，混在网站流量里。

## 原方案：nginx 七层反代

在 serverA 的网站 nginx 上加一段配置：

```nginx
location /raypath {
    if ($http_upgrade != "websocket") {return 404;}
    proxy_pass https://serverB的IP;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection $connection_upgrade;
    proxy_set_header Host serverB;
    proxy_ssl_server_name on;
    proxy_ssl_name  serverB;
    proxy_connect_timeout 10s;
    proxy_send_timeout 5d;
    proxy_read_timeout 5d;
    proxy_buffering off;
    proxy_redirect off;
    access_log off;
}
```

本地 v2rayN 新建一个配置，与原配置相同，服务器从 serverB 改为 serverA。

## 评估：思路成立，但原配置照抄跑不起来

限速多半卡在国际出口，家宽到国内云是国内流量，A 到 B 再走云厂商的国际线路，确实能绕开家宽那段限速。但上面这段配置有三个必须修正的问题：

1. **`$connection_upgrade` 未定义**。nginx 没有这个内置变量，必须在 `http` 段先加一段 map，否则 `Connection` 头是空的，WebSocket 升不上去：

```nginx
map $http_upgrade $connection_upgrade {
    default upgrade;
    ''      close;
}
```

2. **serverB 必须另开 WS+TLS 入站**。如果 serverB 上只有 VLESS+Reality，接不上——Reality 不能被 nginx 七层反代，nginx 一终结 TLS，Reality 握手就破了。做法是在 B 上另开一个 VLESS+WS+TLS 入站，监听 8443 之类的端口，配一个指向 B 的域名的证书；A 上代理到 `https://B的IP:8443`，而不是 443。

3. **`/raypath` 太直白**。ray 就是 V2Ray 的缩写，换成普通路径，比如 `/api/v1/stream`。

另外 `proxy_ssl_name` 写 B 的域名是对的；`proxy_ssl_verify` 默认是 off，自签证书也能通，但 A 到 B 之间等于没验证，最好 B 用 Let's Encrypt 证书并把验证打开。

### 中转搭建步骤图

![国内云服务器中转抗限速方案（VLESS+WS+TLS） 中转搭建步骤图](/blog/images/posts/domestic-relay-anti-throttling/steps.svg)

## 更优方案：stream 按 SNI 直通

七层反代有个本质问题：nginx 在 A 上终结 TLS，VLESS 本身又不加密，A 就能看到全部流量的目标地址明文；而且双重 TLS 还多一层延迟。更干净的做法是 A 的 443 用 stream 模块按 SNI 分流，不终结代理那路的 TLS：

```nginx
stream {
    map $ssl_preread_server_name $backend {
        www.你的网站域名  127.0.0.1:8443;  # 本地 nginx 的网站
        vpn.你的域名      serverB的IP:443; # 直通 B，端到端 TLS 不动
    }
    server {
        listen 443;
        ssl_preread on;
        proxy_pass $backend;
    }
}
```

这样网站和代理共用一个 443，Reality 也能原样穿过去，A 只看得到 SNI 和目标 IP，看不到流量内容。

## 落地前要知道的坑

- **备案**：国内云（阿里云、腾讯云这些）上 443 跑网站要域名 + ICP 备案，没备案 443 会被封；如果只用 IP + 自签证书，就谈不上“正常网站”伪装了。
- **带宽**：国内云便宜套餐的国际出方向带宽通常很小，而且中转流量进出双向计费，看视频的话先确认套餐带宽和计费方式。
- **A 到 B 的目标 IP 对云厂商是可见的**，长期大流量连单一国外 IP 仍可能触发风控封号；“几乎无法发现”说过头了，只能说比直连难识别。
- **小说站 + 爬虫引流不建议**：爬虫流量特征很明显，掩盖不了 WS 长连接的流特征；10 万篇小说还涉及盗版内容和额外成本。网站有真实的少量正常流量就够了，关键是 SNI 和流量形态正常。

## 客户端改法

v2rayN 里地址改成 A 的域名，端口 443，TLS 开，SNI 填 A 的网站域名，传输选 ws、路径填改后的那个，其余 UUID 这些不变。

## 全流程总结

![国内云服务器中转抗限速方案（VLESS+WS+TLS） 全流程总结图](/blog/images/posts/domestic-relay-anti-throttling/summary.svg)
