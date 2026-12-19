# 文件内容说明

| 文件 | 内容 |
|---|---|
| `movement_disasm.asm` | 身法段完整反汇编（0x14003cc60–0x14003ec63，含分段注释） |
| `helpers_disasm.asm` | 身法调用的辅助函数反汇编（按键位图、parity、mem_write32、Scatter 封装、KMBox 鼠标/点击/按键） |
| `movement_pseudocode.c` | 身法逻辑 C 伪代码（gouzhua / autoHuanJia / auto_reload / isSG / isMtj / isTS / isRJ / jump_button） |
| `config_and_offsets.txt` | 配置键→全局变量→默认值、远程读写偏移表、常量表、分段地址表 |
| `身法还原报告.md` | 完整还原报告（解密方法、分段说明、遗漏复查、去更新补丁方案） |
