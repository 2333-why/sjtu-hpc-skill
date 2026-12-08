# 交大超算skill

让 Agent 通过 SSH 在已获授权的 Slurm 集群提交算例、跟踪作业并取回结果。首次使用时准备本机 SSH 别名、算例输入和运行脚本。密钥保留在本机。

将本仓库克隆到 Codex 的技能目录：

```sh
git clone https://github.com/2333-why/sjtu-hpc-skill.git ~/.codex/skills/slurm-job-submit
```

在新会话中可以这样请求：

> 使用 $slurm-job-submit，通过本机 SSH 别名 my-cluster 提交 ./case/ 中的批脚本，完成后取回 result.txt。

连接配置、输入校验和断线后的作业号核对见 [SKILL.md](SKILL.md)。
