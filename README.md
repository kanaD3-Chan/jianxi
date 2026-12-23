# jianxi

Linux 学习练习：Shell 脚本、系统调用与 Boa 服务器配置笔记。

## 内容索引

| 路径 | 说明 |
| --- | --- |
| `bash.sh` | 文件类型判断、循环与函数练习 |
| `bb.sh` | 文件存在则查看内容，否则创建并写入 |
| `fina.sh` | 在 `$HOME/test` 下创建文件的交互练习 |
| `syscalling/` | `open` / `read` / `close` 系统调用示例，见 [syscalling/script.md](syscalling/script.md) |
| `boa/` | Boa 运行目录：`boa.conf`、`mime.types` 与网站根目录 `www/`（含 `index.html`） |
| `boa-0.94.13/` | 修改过的 Boa 0.94.13 源码：`src/compat.h` 修复 `TIMEZONE_OFFSET` 宏，`src/defines.h` 将 `SERVER_ROOT` 改为 `/home/sunsi/boa` |
| `boa-setup.md` | Boa 0.94.13 在 WSL 中的启动与排错笔记 |

## 运行 Shell 脚本

```bash
chmod +x bash.sh bb.sh fina.sh
./bb.sh
```
