/*
 * Apex.exe 身法代码还原（C 伪代码，可直接编译阅读）
 * 来源：decrypted_payload.exe (RC4 key "123123", Apex.exe overlay @0x12401d len 0x59d200)
 * 对应函数：0x14003cc60..0x14003ec63（每帧回调，由 0x1400536f0 注册）
 *
 * 说明：
 *  - 所有 write32/write_f32/mem_write32 均为对游戏进程 r5apex.exe 的远程写入
 *  - km_move/km_click/km_key 为 KMBox 硬件键鼠（0x1400183f0 / 0x140018260 / 0x140017e90）
 *  - key_down 读取按键位图 0x14284b2b0（每帧从 base+0x1777fb0 读回 0x28 字节）
 *  - 全局变量地址与配置键映射见 config_and_offsets.txt
 */

#include <stdint.h>
#include <stdbool.h>

/* ---------- 运行环境桩 ---------- */
extern void  write32(uint64_t remote, int32_t v);        /* VMMDLL_Scatter_PrepareWrite 0x14011e680 */
extern void  write_f32(uint64_t remote, float v);        /* 同上, 4 字节 float */
extern void  mem_write32(uint64_t remote, int32_t v);    /* VMMDLL_MemWrite 0x14005ab80 */
extern bool  key_down(int vk);                           /* 0x14003bf40 */
extern void  km_move(int dx, int dy);                    /* 0x1400183f0 */
extern void  km_click(void);                             /* 0x140018260 */
extern void  km_key(int vk);                             /* 0x140017e90 */
extern void  sleep_ms(int ms);                           /* std::this_thread::sleep_for */

/* ---------- 配置（解析器 0x140023500..0x140024600 写入） ---------- */
extern bool  cfg_isSG;            /* 0x142822ab2 */
extern bool  cfg_isTS;            /* 0x142822ab3 */
extern bool  cfg_isRJ;            /* 0x142822ab4 */
extern int   cfg_jump_button;     /* 0x142822ab8  default 0 */
extern bool  cfg_isMtj;           /* 0x142822b10 */
extern int   cfg_mtj_button;      /* 0x142822b14  default 111 */
extern int   cfg_mtj_down;        /* 0x142822b18  default 2000 */
extern int   cfg_mtj_up;          /* 0x142822b1c  default 1800 */

extern bool  cfg_gouzhua;         /* 0x142822ba0 */
extern bool  cfg_autoHuanJia;     /* 0x142822b8a */
extern int   cfg_HuanJia_button;  /* 0x142822b9c  default 111 */
extern int   cfg_HuanJia_X;       /* 0x142822b8c  default 595 */
extern int   cfg_HuanJia_Y;       /* 0x142822b90  default 240 */
extern int   cfg_HuanJia_interval;/* 0x142822b94  default 80 */
extern bool  cfg_auto_Esc;        /* 0x142822b98 */
extern bool  cfg_auto_reload;     /* 0x142822ab1 */
extern bool  cfg_aim_km;          /* 0x1428228d8 */
extern bool  cfg_aim_mem;         /* 0x1428228d9 */
extern bool  cfg_newAim;          /* 0x142822b21 */

/* ---------- 每帧读入的本地缓存（0x140591dxx / 0x140591exx） ---------- */
static uint64_t base;             /* 0x140591e08 */
static uint64_t P;                /* 0x142822460 玩家对象指针 */

static float    t;                /* 0x140591dc8  P+0x2088 */
static float    t0;               /* 0x140591e1c  P+0x2af0 */
static float    v;                /* 0x140591dc4  P+0x2aec */
static int32_t  state1;           /* 0x140591de4  P+0xc8 */
static int32_t  state1_prev;      /* 0x140591dec */
static int32_t  state_2f48;       /* 0x140591e00  P+0x2f48 */
static int32_t  state_2cd0;       /* 0x140591e28  P+0x2cd0 */
static int32_t  state_2c88;       /* 0x140591e30  P+0x2c88 */
static int32_t  state_1580;       /* 0x142822884  第二对象+0x1580 */

static uint8_t  flag_dd4;         /* 0x140591dd4  base+0x73f2cf8 */
static uint8_t  flag_dd5;         /* 0x140591dd5  base+0x73f2b48 */
static uint8_t  flag_dd0;         /* 0x140591dd0  base+0x73f2b38 */
static uint8_t  flag_dd3;         /* 0x140591dd3  base+0x73f2b60 */
static uint8_t  flag_e05;         /* 0x140591e05  base+0x73f2b70 */
static int32_t  slot_e50;         /* 0x140591e50  base+0x73f2b50 */
static int32_t  slot_e20;         /* 0x140591e20  base+0x73f2b40 */
static int32_t  slot_e54;         /* 0x140591e54  base+0x73f2b68 */
static int32_t  slot_e18;         /* 0x140591e18  base+0x73f2b78 */
static uint8_t  flag_e07;         /* 0x140591e07  base+0x73f2df8 */
static uint8_t  flag_e06;         /* 0x140591e06  base+0x73f2c38 */
static uint8_t  flag_dd6;         /* 0x140591dd6  base+0x73f2c68 */
static uint8_t  flag_dd1;         /* 0x140591dd1  base+0x73f2d78 */
static uint8_t  flag_dd1_prev;    /* 0x140591e04 */
static int32_t  state_d00;        /* 0x140591e14  base+0x73f2d00 */
static int32_t  rel_state;        /* 0x140591e2c  base+0x73f2c70 */

static int32_t  toggle;           /* 0x140591e10  TS 交替值 */
static float    mtj_timer;        /* 0x140591e4c  Mtj 计时器 */
static float    dcc;              /* 0x140591dcc  SG 内部计时器 */
static float    ts_hj;            /* 0x140591df8  autoHuanJia 时间戳 */
static float    unused_de8;       /* 0x140591de8  只读不写, 恒 0 */

/* ---------- 每帧主逻辑（身法部分） ---------- */
void movement_tick(void)
{
    if (base == 0) return;
    /* ... 此处省略 Scatter 读批 1/2/3 的细节，见 movement_disasm.asm 0x14003cd50..0x14003da1e ... */
    if (state_d00 == 0 && state1 == 0) { /* 占位: 实际为本地实体指针判空 */ }

    /* ===== 5.1 gouzhua 钩爪 (0x14003da50) ===== */
    if (cfg_gouzhua) {
        if (unused_de8 == 0.0f && state_2cd0 == 0x101 && state_2c88 == 1) {
            mem_write32(base + 0x73f2d00, 5);
            sleep_ms(1);
            mem_write32(base + 0x73f2d00, 6);
        }
    }

    /* ===== 5.2 autoHuanJia 自动换甲 (0x14003dadc) ===== */
    {
        if (flag_dd1_prev == 0 && flag_dd1 != 0) ts_hj = t;
        else ts_hj = ts_hj; /* 保持上一帧 */

        if (cfg_autoHuanJia && ts_hj != 0.0f && (t - ts_hj) < 0.02f &&
            key_down(cfg_HuanJia_button)) {
            km_move(-cfg_HuanJia_X, +cfg_HuanJia_Y);  sleep_ms(10);
            km_click();                               sleep_ms(10);
            km_move(0, -cfg_HuanJia_interval);        sleep_ms(50);
            km_click();                               sleep_ms(10);
            km_move(0, -cfg_HuanJia_interval);        sleep_ms(50);
            km_click();                               sleep_ms(10);
            km_move(0, -(int)(cfg_HuanJia_interval * 0.8)); sleep_ms(50);
            km_click();
            if (cfg_auto_Esc) { sleep_ms(10); km_key(0x29); }
            ts_hj = 0.0f;
        }
        flag_dd1_prev = flag_dd1;                     /* 0x14003dd39 */
    }

    /* ===== 5.3 auto_reload 自动换弹 (0x14003dd46) ===== */
    if (cfg_auto_reload) {
        if (state_1580 == 1) {
            if (rel_state == 4) {
                rel_state = 5;
                write32(base + 0x73f2c20, 4);
                write32(base + 0x73f2c70, 5);
            }
        } else {
            if (rel_state == 5 && flag_dd6 == 0) {
                rel_state = 4;
                write32(base + 0x73f2c70, 4);
            }
        }
    }

    /* ===== 5.4 isSG SuperGlide (0x14003de25) ===== */
    if (cfg_isSG) {
        if (flag_dd4 != 0) {
            if (v > 0.5f && (t - t0) < 1.0f) {
                rel_state = 5;
                if (v < 0.85f && dcc == 0.0f && (t - t0) < 0.4f) {
                    rel_state = 4;
                    write32(base + 0x73f2d00, 4);
                }
                if (v > 0.88f && v < 0.95f && dcc == 0.0f && (t - t0) < 0.7f) {
                    rel_state = 5;
                    write32(base + 0x73f2d00, 5);
                    dcc = t;
                }
            }
        }
        if ((t - dcc) > 0.004f && dcc != 0.0f) {
            rel_state = 5;
            write32(base + 0x73f2e00, 5);
            dcc = 0.0f;
        }
        if ((t - t0) > 0.7f && (t - t0) < 1.0f) {
            rel_state = 4;
            write32(base + 0x73f2d00, 4);
            if (flag_e07 == 0) write32(base + 0x73f2e00, 4);
            dcc = 0.0f;
        }
    }

    /* ===== 5.5 isMtj MantleJump (0x14003e095) ===== */
    if (cfg_isMtj) {
        if (mtj_timer == 0.0f) {
            if (key_down(cfg_mtj_button) &&
                v < 1.0f && v > 0.3f && (t - t0) < 1.0f) {
                write32(base + 0x73f2b50, 1);
                mtj_timer = t;
            }
        }
        if (mtj_timer != 0.0f) {
            double dt = (double)(t - mtj_timer);

            if (dt > 0.15 && dt < 0.16) {
                write32(base + 0x73f2b50, 0);
                write32(base + 0x73f2b78, 1);
            }
            if (dt > 0.25 && dt < 0.26) {
                if (cfg_aim_km || cfg_newAim) {
                    km_move(0, +cfg_mtj_down);
                } else if (cfg_aim_mem) {
                    write_f32(P + 0x2520, 89.0f);
                }
                write32(base + 0x73f2b78, 0);
                write32(base + 0x73f2d80, 5);
            }
            if (dt > 0.27 && dt < 0.28) write32(base + 0x73f2d00, 5);
            if (dt > 0.28 && dt < 0.29) write32(base + 0x73f2d00, 4);
            if (dt > 0.29 && dt < 0.30) write32(base + 0x73f2d00, 5);
            if (dt > 0.30 && dt < 0.31) write32(base + 0x73f2d00, 4);
            if (dt > 0.31 && dt < 0.32) write32(base + 0x73f2d00, 5);
            if (dt > 0.32 && dt < 0.33) write32(base + 0x73f2d00, 4);

            if (dt > 0.33) {
                if (flag_dd5) write32(base + 0x73f2b50, 5);
                write32(base + 0x73f2d80, 4);
                if (cfg_aim_km || cfg_newAim) {
                    km_move(0, -cfg_mtj_up);
                } else if (cfg_aim_mem) {
                    write_f32(P + 0x2520, 0.0f);
                }
                mtj_timer = 0.0f;
            }
        }
    }

    /* ===== 5.6 isTS TapStrafe (0x14003e711) ===== */
    if (cfg_isTS && mtj_timer == 0.0f) {
        if ((state1 & 1) == 0 && flag_dd4 != 0 && state_2f48 != 0x101) {
            /* 偶数分支：交替写四个激活的输入槽 */
            if (flag_dd5) write32(base + 0x73f2b50, toggle);
            if (flag_dd0) write32(base + 0x73f2b40, toggle);
            if (flag_dd3) write32(base + 0x73f2b68, toggle);
            if (flag_e05) write32(base + 0x73f2b78, toggle);
            toggle = (toggle == 1) ? 0 : 1;
        } else if ((state1 & 1) || state_2f48 == 0x101 || flag_dd4 != 0) {
            /* PRESS_BRANCH: 仅当远程槽为 0 写 1，再仅当远程槽为 1 写 0 */
            toggle = 1;
            if (flag_dd5 && slot_e50 == 0) write32(base + 0x73f2b50, 1);
            if (flag_dd0 && slot_e20 == 0) write32(base + 0x73f2b40, 1);
            if (flag_dd3 && slot_e54 == 0) write32(base + 0x73f2b68, 1);
            if (flag_e05 && slot_e18 == 0) write32(base + 0x73f2b78, 1);
            toggle = 0;
            if (!flag_dd5 && slot_e50 == 1) write32(base + 0x73f2b50, 0);
            if (!flag_dd0 && slot_e20 == 1) write32(base + 0x73f2b40, 0);
            if (!flag_dd3 && slot_e54 == 1) write32(base + 0x73f2b68, 0);
            if (!flag_e05 && slot_e18 == 1) write32(base + 0x73f2b78, 0);
        }
    }

    /* ===== 5.7 isRJ (0x14003eaaa) ===== */
    if (cfg_isRJ && flag_dd4 != 0) {
        if (flag_e07 || flag_e06) {
            if ((state1 & 1) && !(state1_prev & 1)) {
                write32(base + 0x73f2d00, 5);
                goto rj_done;
            }
            if (!(state1 & 1) && state_d00 == 5) {
                write32(base + 0x73f2d00, 4);
            }
        }
    }
rj_done:

    /* ===== 5.8 jump_button (0x14003eb9d) ===== */
    if (key_down(cfg_jump_button) && (state1 & 1) && !(state1_prev & 1)) {
        write32(base + 0x73f2d00, 5);
    } else if (key_down(cfg_jump_button) && !(state1 & 1) && state_d00 == 5) {
        write32(base + 0x73f2d00, 4);
    }

    /* ===== 5.9 状态收尾 (0x14003ec63) ===== */
    state1_prev = state1;
    /* 之后 0x14003ec6f 起为 player_glow / 自瞄 / ESP 等其它功能段，非身法 */
}
