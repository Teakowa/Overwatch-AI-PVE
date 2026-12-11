# Self Checklist (Canonical)

### R-CHECK-MAIN-CONTRACT

1. 是否破坏顶层顺序、include 契约或关键分隔规则？

### R-CHECK-HERO-INIT-CHAIN

2. 英雄改动是否覆盖 dispatcher、reset 清理、英雄 init subroutine 接线、职责明确的模块命名与必要 changelog/HUD？

### R-CHECK-NO-WAITLESS-LOOP

3. 是否引入无等待循环或高频昂贵表达式？
   建议执行：`node tools/perf-loop-scan.mjs src`（日常）或 `node tools/perf-loop-scan.mjs --strict src`（收敛高风险）。

### R-CHECK-TEAM-BOUNDARY

4. 是否误改 Team 1（AI）与 Team 2（玩家）职责边界？

### R-CHECK-STARTUP-PEAK

5. 是否引入开局同 tick 峰值或高频条件直接读取频繁变化大数组？
