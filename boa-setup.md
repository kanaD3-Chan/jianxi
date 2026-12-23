# Boa 0.94.13 启动笔记（2026-12-23）

## 目录与配置

- 程序：`/home/sunsi/boa/boa/boa`
- 配置：`/home/sunsi/boa/boa/boa.conf`
- 网站根目录：`/home/sunsi/boa/www`
- 日志：`/home/sunsi/boa/log/{error_log,access_log}`

`boa.conf` 关键项：

```
Port 80
User sunsi
Group sunsi
DocumentRoot /home/sunsi/boa/www
ErrorLog /home/sunsi/boa/log/error_log
AccessLog /home/sunsi/boa/log/access_log
```

## 踩过的坑

1. **80 端口被 nginx 占用**：`nginx.service` 开机自启，先停掉：
   ```bash
   sudo systemctl stop nginx
   ```

2. **以 root 运行报 `boa.c:226 - icky Linux kernel bug!: Success`**：
   Boa 0.94 的源码里有一段检查 `if (setuid(0) != -1) DIE("icky Linux kernel bug!")`，
   在 root 身份下会误判并退出。常见做法是注释源码重新编译；
   不想改源码/二进制的话，可以用能力位让普通用户绑定 80 端口：
   ```bash
   sudo setcap cap_net_bind_service=+ep /home/sunsi/boa/boa/boa
   ```
   同时把 `boa.conf` 的 `User/Group` 从 `0/0` 改成 `sunsi/sunsi`。

3. **`-c` 要指向放有 `boa.conf` 的目录**：
   ```bash
   cd /home/sunsi/boa/boa
   ./boa -c /home/sunsi/boa/boa
   ```

## 启动与验证

```bash
# 启动（Boa 自己会转入后台）
cd /home/sunsi/boa/boa && ./boa -c /home/sunsi/boa/boa

# 查看进程 / 端口
ps -eo pid,user,args | grep '[b]oa'
ss -ltnp | grep ':80 '

# 验证
curl -i http://127.0.0.1/
```

启动成功时 `error_log` 会出现：

```
boa: server version Boa/0.94.13
boa: starting server pid=..., port 80
```

## 备注

- 停掉 nginx 后它仍可能随 WSL 重启自启；若要长期用 Boa，可以
  `sudo systemctl disable nginx`，再给 Boa 配一个 systemd service。
- `ScriptAlias /cgi-bin/` 目前指向 `/home/sunsi/boa/boa/cgi-bin/`（不存在），
  实际 CGI 目录是 `/home/sunsi/boa/www/cgi-bin`，用到 CGI 时需改这一行。
