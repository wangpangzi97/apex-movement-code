
; ======================================================================
;  身法总函数 0x14003cc60 (每帧回调, 由 0x1400536f0 注册)
;  区域: prologue + 常量寄存器加载 (xmm8=0, xmm9=5.0, xmm11=0.5, xmm15=1.0, xmm12=10, xmm10=40, xmm13=5, xmm14=75)
; ======================================================================

   14003cc60:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
   14003cc65:	48 89 74 24 10       	mov    QWORD PTR [rsp+0x10],rsi
   14003cc6a:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
   14003cc6f:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003cc74:	41 55                	push   r13
   14003cc76:	41 56                	push   r14
   14003cc78:	41 57                	push   r15
   14003cc7a:	b8 30 47 01 00       	mov    eax,0x14730
   14003cc7f:	e8 ec 22 13 00       	call   0x14016ef70
   14003cc84:	48 2b e0             	sub    rsp,rax
   14003cc87:	0f 29 b4 24 20 47 01 	movaps XMMWORD PTR [rsp+0x14720],xmm6
   14003cc8e:	00 
   14003cc8f:	0f 29 bc 24 10 47 01 	movaps XMMWORD PTR [rsp+0x14710],xmm7
   14003cc96:	00 
   14003cc97:	44 0f 29 84 24 00 47 	movaps XMMWORD PTR [rsp+0x14700],xmm8
   14003cc9e:	01 00 
   14003cca0:	44 0f 29 8c 24 f0 46 	movaps XMMWORD PTR [rsp+0x146f0],xmm9
   14003cca7:	01 00 
   14003cca9:	44 0f 29 94 24 e0 46 	movaps XMMWORD PTR [rsp+0x146e0],xmm10
   14003ccb0:	01 00 
   14003ccb2:	44 0f 29 9c 24 d0 46 	movaps XMMWORD PTR [rsp+0x146d0],xmm11
   14003ccb9:	01 00 
   14003ccbb:	44 0f 29 a4 24 c0 46 	movaps XMMWORD PTR [rsp+0x146c0],xmm12
   14003ccc2:	01 00 
   14003ccc4:	44 0f 29 ac 24 b0 46 	movaps XMMWORD PTR [rsp+0x146b0],xmm13
   14003cccb:	01 00 
   14003cccd:	44 0f 29 b4 24 a0 46 	movaps XMMWORD PTR [rsp+0x146a0],xmm14
   14003ccd4:	01 00 
   14003ccd6:	44 0f 29 bc 24 90 46 	movaps XMMWORD PTR [rsp+0x14690],xmm15
   14003ccdd:	01 00 
   14003ccdf:	48 8b 05 da f3 54 00 	mov    rax,QWORD PTR [rip+0x54f3da]        # 0x14058c0c0
   14003cce6:	48 33 c4             	xor    rax,rsp
   14003cce9:	48 89 84 24 80 46 01 	mov    QWORD PTR [rsp+0x14680],rax
   14003ccf0:	00 
   14003ccf1:	f3 44 0f 10 35 e2 56 	movss  xmm14,DWORD PTR [rip+0x5356e2]        # 0x1405723dc
   14003ccf8:	53 00 
   14003ccfa:	f3 44 0f 10 15 8d 56 	movss  xmm10,DWORD PTR [rip+0x53568d]        # 0x140572390
   14003cd01:	53 00 
   14003cd03:	f3 44 0f 10 25 08 56 	movss  xmm12,DWORD PTR [rip+0x535608]        # 0x140572314
   14003cd0a:	53 00 
   14003cd0c:	f3 44 0f 10 2d bb 55 	movss  xmm13,DWORD PTR [rip+0x5355bb]        # 0x1405722d0
   14003cd13:	53 00 
   14003cd15:	f3 44 0f 10 3d 2a 54 	movss  xmm15,DWORD PTR [rip+0x53542a]        # 0x140572148
   14003cd1c:	53 00 
   14003cd1e:	f3 44 0f 10 1d c9 53 	movss  xmm11,DWORD PTR [rip+0x5353c9]        # 0x1405720f0
   14003cd25:	53 00 
   14003cd27:	45 0f 57 c0          	xorps  xmm8,xmm8
   14003cd2b:	f2 44 0f 10 0d 44 55 	movsd  xmm9,QWORD PTR [rip+0x535544]        # 0x140572278
   14003cd32:	53 00 
   14003cd34:	41 bc 01 00 00 00    	mov    r12d,0x1
   14003cd3a:	4c 8d 2d 1f 5f 7e 02 	lea    r13,[rip+0x27e5f1f]        # 0x142822c60
   14003cd41:	4c 8d 35 c8 59 55 00 	lea    r14,[rip+0x5559c8]        # 0x140592710
   14003cd48:	4c 8d 3d 01 30 6a 02 	lea    r15,[rip+0x26a3001]        # 0x1426dfd50
   14003cd4f:	90                   	nop

; --- 每帧入口: base=[0x140591e08] 为空则退出; Scatter 读批 1 (角色块/玩家指针/本地实体/第二对象) ---

   14003cd50:	48 83 3d b0 50 55 00 	cmp    QWORD PTR [rip+0x5550b0],0x0        # 0x140591e08
   14003cd57:	00 
   14003cd58:	0f 84 20 a8 00 00    	je     0x14004757e
   14003cd5e:	48 8d 8c 24 60 46 01 	lea    rcx,[rsp+0x14660]
   14003cd65:	00 
   14003cd66:	e8 45 87 fd ff       	call   0x1400154b0
   14003cd6b:	48 8d 8c 24 00 04 00 	lea    rcx,[rsp+0x400]
   14003cd72:	00 
   14003cd73:	e8 38 87 fd ff       	call   0x1400154b0
   14003cd78:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   14003cd7b:	48 89 0d 2e 54 7e 02 	mov    QWORD PTR [rip+0x27e542e],rcx        # 0x1428221b0
   14003cd82:	4c 8d 05 a7 54 7e 02 	lea    r8,[rip+0x27e54a7]        # 0x142822230
   14003cd89:	48 8d 15 20 54 7e 02 	lea    rdx,[rip+0x27e5420]        # 0x1428221b0
   14003cd90:	48 8d 8c 24 08 04 00 	lea    rcx,[rsp+0x408]
   14003cd97:	00 
   14003cd98:	e8 33 dc 01 00       	call   0x14005a9d0
   14003cd9d:	48 8b d0             	mov    rdx,rax
   14003cda0:	48 8d 8c 24 28 45 01 	lea    rcx,[rsp+0x14528]
   14003cda7:	00 
   14003cda8:	e8 e3 87 fd ff       	call   0x140015590
   14003cdad:	4c 8d 05 a4 54 7e 02 	lea    r8,[rip+0x27e54a4]        # 0x142822258
   14003cdb4:	48 8d 15 f5 53 7e 02 	lea    rdx,[rip+0x27e53f5]        # 0x1428221b0
   14003cdbb:	48 8d 8c 24 10 04 00 	lea    rcx,[rsp+0x410]
   14003cdc2:	00 
   14003cdc3:	e8 08 dc 01 00       	call   0x14005a9d0
   14003cdc8:	48 8b d0             	mov    rdx,rax
   14003cdcb:	48 8d 8c 24 58 46 01 	lea    rcx,[rsp+0x14658]
   14003cdd2:	00 
   14003cdd3:	e8 b8 87 fd ff       	call   0x140015590
   14003cdd8:	48 c7 84 24 10 46 01 	mov    QWORD PTR [rsp+0x14610],0x0
   14003cddf:	00 00 00 00 00 
   14003cde4:	48 8b 35 1d 50 55 00 	mov    rsi,QWORD PTR [rip+0x55501d]        # 0x140591e08
   14003cdeb:	48 81 c6 f8 45 dd 01 	add    rsi,0x1dd45f8
   14003cdf2:	48 89 74 24 68       	mov    QWORD PTR [rsp+0x68],rsi
   14003cdf7:	48 8d 0d 62 e9 80 02 	lea    rcx,[rip+0x280e962]        # 0x14284b760
   14003cdfe:	e8 dd 17 0e 00       	call   0x14011e5e0
   14003ce03:	48 8b d8             	mov    rbx,rax
   14003ce06:	4c 8b 05 fb 4f 55 00 	mov    r8,QWORD PTR [rip+0x554ffb]        # 0x140591e08
   14003ce0d:	49 81 c0 f0 94 6f 01 	add    r8,0x16f94f0
   14003ce14:	48 c7 44 24 20 40 00 	mov    QWORD PTR [rsp+0x20],0x40
   14003ce1b:	00 00 
   14003ce1d:	4c 8d 0d cc f4 54 00 	lea    r9,[rip+0x54f4cc]        # 0x14058c2f0
   14003ce24:	48 8b d0             	mov    rdx,rax
   14003ce27:	48 8d 0d 32 e9 80 02 	lea    rcx,[rip+0x280e932]        # 0x14284b760
   14003ce2e:	e8 fd 17 0e 00       	call   0x14011e630
   14003ce33:	4c 8b 05 ce 4f 55 00 	mov    r8,QWORD PTR [rip+0x554fce]        # 0x140591e08
   14003ce3a:	49 81 c0 f8 30 18 02 	add    r8,0x21830f8
   14003ce41:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003ce48:	00 00 
   14003ce4a:	4c 8d 0d 0f 56 7e 02 	lea    r9,[rip+0x27e560f]        # 0x142822460
   14003ce51:	48 8b d3             	mov    rdx,rbx
   14003ce54:	48 8d 0d 05 e9 80 02 	lea    rcx,[rip+0x280e905]        # 0x14284b760
   14003ce5b:	e8 d0 17 0e 00       	call   0x14011e630
   14003ce60:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003ce67:	00 00 
   14003ce69:	4c 8d 8c 24 10 46 01 	lea    r9,[rsp+0x14610]
   14003ce70:	00 
   14003ce71:	4c 8b c6             	mov    r8,rsi
   14003ce74:	48 8b d3             	mov    rdx,rbx
   14003ce77:	48 8d 0d e2 e8 80 02 	lea    rcx,[rip+0x280e8e2]        # 0x14284b760
   14003ce7e:	e8 ad 17 0e 00       	call   0x14011e630
   14003ce83:	4c 8b 05 7e 4f 55 00 	mov    r8,QWORD PTR [rip+0x554f7e]        # 0x140591e08
   14003ce8a:	49 81 c0 d0 47 b2 0b 	add    r8,0xbb247d0
   14003ce91:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003ce98:	00 00 
   14003ce9a:	4c 8d 0d 4f 4f 55 00 	lea    r9,[rip+0x554f4f]        # 0x140591df0
   14003cea1:	48 8b d3             	mov    rdx,rbx
   14003cea4:	48 8d 0d b5 e8 80 02 	lea    rcx,[rip+0x280e8b5]        # 0x14284b760
   14003ceab:	e8 80 17 0e 00       	call   0x14011e630

; --- Scatter_ExecuteRead + CloseHandle; 重绑进程检查 (0x140591dd7) ---

   14003ceb0:	45 33 c0             	xor    r8d,r8d
   14003ceb3:	48 8b d3             	mov    rdx,rbx
   14003ceb6:	48 8d 0d a3 e8 80 02 	lea    rcx,[rip+0x280e8a3]        # 0x14284b760
   14003cebd:	e8 fe 17 0e 00       	call   0x14011e6c0
   14003cec2:	48 8b d3             	mov    rdx,rbx
   14003cec5:	48 8d 0d 94 e8 80 02 	lea    rcx,[rip+0x280e894]        # 0x14284b760
   14003cecc:	e8 4f 17 0e 00       	call   0x14011e620
   14003ced1:	48 8d 0d f8 f3 54 00 	lea    rcx,[rip+0x54f3f8]        # 0x14058c2d0
   14003ced8:	e8 a3 8a fd ff       	call   0x140015980
   14003cedd:	80 3d f3 4e 55 00 00 	cmp    BYTE PTR [rip+0x554ef3],0x0        # 0x140591dd7
   14003cee4:	0f 84 ef 00 00 00    	je     0x14003cfd9
   14003ceea:	33 d2                	xor    edx,edx
   14003ceec:	48 8d 0d 6d e8 80 02 	lea    rcx,[rip+0x280e86d]        # 0x14284b760
   14003cef3:	e8 f8 a6 00 00       	call   0x1400475f0
   14003cef8:	48 8d 84 24 38 05 00 	lea    rax,[rsp+0x538]
   14003ceff:	00 
   14003cf00:	48 89 84 24 18 45 01 	mov    QWORD PTR [rsp+0x14518],rax
   14003cf07:	00 
   14003cf08:	48 8d 15 d1 c1 14 00 	lea    rdx,[rip+0x14c1d1]        # 0x1401890e0
   14003cf0f:	48 8d 8c 24 38 05 00 	lea    rcx,[rsp+0x538]
   14003cf16:	00 
   14003cf17:	e8 24 89 fd ff       	call   0x140015840
   14003cf1c:	45 33 c9             	xor    r9d,r9d
   14003cf1f:	41 b0 01             	mov    r8b,0x1
   14003cf22:	48 8b d0             	mov    rdx,rax
   14003cf25:	48 8d 0d 34 e8 80 02 	lea    rcx,[rip+0x280e834]        # 0x14284b760
   14003cf2c:	e8 4f 03 0e 00       	call   0x14011d280
   14003cf31:	48 8d 84 24 18 05 00 	lea    rax,[rsp+0x518]
   14003cf38:	00 
   14003cf39:	48 89 84 24 18 45 01 	mov    QWORD PTR [rsp+0x14518],rax
   14003cf40:	00 
   14003cf41:	48 8d 15 98 c1 14 00 	lea    rdx,[rip+0x14c198]        # 0x1401890e0
   14003cf48:	48 8d 8c 24 18 05 00 	lea    rcx,[rsp+0x518]
   14003cf4f:	00 
   14003cf50:	e8 eb 88 fd ff       	call   0x140015840
   14003cf55:	48 8b d0             	mov    rdx,rax
   14003cf58:	48 8d 0d 01 e8 80 02 	lea    rcx,[rip+0x280e801]        # 0x14284b760
   14003cf5f:	e8 6c 0d 0e 00       	call   0x14011dcd0
   14003cf64:	48 89 05 9d 4e 55 00 	mov    QWORD PTR [rip+0x554e9d],rax        # 0x140591e08
   14003cf6b:	c6 05 65 4e 55 00 00 	mov    BYTE PTR [rip+0x554e65],0x0        # 0x140591dd7
   14003cf72:	eb 6c                	jmp    0x14003cfe0
   14003cf74:	4c 8d 35 95 57 55 00 	lea    r14,[rip+0x555795]        # 0x140592710
   14003cf7b:	4c 8d 2d de 5c 7e 02 	lea    r13,[rip+0x27e5cde]        # 0x142822c60
   14003cf82:	4c 8d 3d c7 2d 6a 02 	lea    r15,[rip+0x26a2dc7]        # 0x1426dfd50
   14003cf89:	41 bc 01 00 00 00    	mov    r12d,0x1
   14003cf8f:	f2 44 0f 10 0d e0 52 	movsd  xmm9,QWORD PTR [rip+0x5352e0]        # 0x140572278
   14003cf96:	53 00 
   14003cf98:	45 0f 57 c0          	xorps  xmm8,xmm8
   14003cf9c:	f3 44 0f 10 1d 4b 51 	movss  xmm11,DWORD PTR [rip+0x53514b]        # 0x1405720f0
   14003cfa3:	53 00 
   14003cfa5:	f3 44 0f 10 3d 9a 51 	movss  xmm15,DWORD PTR [rip+0x53519a]        # 0x140572148
   14003cfac:	53 00 
   14003cfae:	f3 44 0f 10 2d 19 53 	movss  xmm13,DWORD PTR [rip+0x535319]        # 0x1405722d0
   14003cfb5:	53 00 
   14003cfb7:	f3 44 0f 10 25 54 53 	movss  xmm12,DWORD PTR [rip+0x535354]        # 0x140572314
   14003cfbe:	53 00 
   14003cfc0:	f3 44 0f 10 15 c7 53 	movss  xmm10,DWORD PTR [rip+0x5353c7]        # 0x140572390
   14003cfc7:	53 00 
   14003cfc9:	f3 44 0f 10 35 0a 54 	movss  xmm14,DWORD PTR [rip+0x53540a]        # 0x1405723dc
   14003cfd0:	53 00 
   14003cfd2:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   14003cfd7:	eb 07                	jmp    0x14003cfe0
   14003cfd9:	c6 05 f7 4d 55 00 00 	mov    BYTE PTR [rip+0x554df7],0x0        # 0x140591dd7
   14003cfe0:	c7 05 c2 f1 54 00 00 	mov    DWORD PTR [rip+0x54f1c2],0x4479c000        # 0x14058c1ac
   14003cfe7:	c0 79 44 
   14003cfea:	48 83 bc 24 10 46 01 	cmp    QWORD PTR [rsp+0x14610],0x0
   14003cff1:	00 00 
   14003cff3:	0f 84 7b a5 00 00    	je     0x140047574
   14003cff9:	48 83 3d 5f 54 7e 02 	cmp    QWORD PTR [rip+0x27e545f],0x0        # 0x142822460
   14003d000:	00 
   14003d001:	0f 84 6d a5 00 00    	je     0x140047574

; --- Scatter 读批 2: 玩家对象字段(P+0x328..0xe8)、状态标志(0x140591dd4 等)、按键位图 0x14284b2b0 ---

   14003d007:	48 c7 84 24 78 45 01 	mov    QWORD PTR [rsp+0x14578],0x0
   14003d00e:	00 00 00 00 00 
   14003d013:	48 8d 0d 46 e7 80 02 	lea    rcx,[rip+0x280e746]        # 0x14284b760
   14003d01a:	e8 c1 15 0e 00       	call   0x14011e5e0
   14003d01f:	48 8b d8             	mov    rbx,rax
   14003d022:	0f b6 0d 07 f3 54 00 	movzx  ecx,BYTE PTR [rip+0x54f307]        # 0x14058c330
   14003d029:	84 c9                	test   cl,cl
   14003d02b:	0f 84 4f 01 00 00    	je     0x14003d180
   14003d031:	0f b6 05 f9 f2 54 00 	movzx  eax,BYTE PTR [rip+0x54f2f9]        # 0x14058c331
   14003d038:	84 c0                	test   al,al
   14003d03a:	74 7a                	je     0x14003d0b6
   14003d03c:	48 8d 8c 24 28 45 01 	lea    rcx,[rsp+0x14528]
   14003d043:	00 
   14003d044:	e8 67 85 fd ff       	call   0x1400155b0
   14003d049:	66 41 0f 2f c1       	comisd xmm0,xmm9
   14003d04e:	72 58                	jb     0x14003d0a8
   14003d050:	33 d2                	xor    edx,edx
   14003d052:	33 c9                	xor    ecx,ecx
   14003d054:	33 ff                	xor    edi,edi
   14003d056:	33 c0                	xor    eax,eax
   14003d058:	3d 98 3a 00 00       	cmp    eax,0x3a98
   14003d05d:	7d 49                	jge    0x14003d0a8
   14003d05f:	48 63 c1             	movsxd rax,ecx
   14003d062:	48 69 c8 18 09 00 00 	imul   rcx,rax,0x918
   14003d069:	41 89 94 0e b4 07 00 	mov    DWORD PTR [r14+rcx*1+0x7b4],edx
   14003d070:	00 
   14003d071:	4c 8d 0d d0 5a 55 00 	lea    r9,[rip+0x555ad0]        # 0x140592b48
   14003d078:	4c 03 c9             	add    r9,rcx
   14003d07b:	4c 63 c2             	movsxd r8,edx
   14003d07e:	49 c1 e0 05          	shl    r8,0x5
   14003d082:	4c 03 c6             	add    r8,rsi
   14003d085:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003d08c:	00 00 
   14003d08e:	48 8b d3             	mov    rdx,rbx
   14003d091:	48 8d 0d c8 e6 80 02 	lea    rcx,[rip+0x280e6c8]        # 0x14284b760
   14003d098:	e8 93 15 0e 00       	call   0x14011e630
   14003d09d:	8d 57 01             	lea    edx,[rdi+0x1]
   14003d0a0:	8b ca                	mov    ecx,edx
   14003d0a2:	8b fa                	mov    edi,edx
   14003d0a4:	8b c2                	mov    eax,edx
   14003d0a6:	eb b0                	jmp    0x14003d058
   14003d0a8:	0f b6 05 82 f2 54 00 	movzx  eax,BYTE PTR [rip+0x54f282]        # 0x14058c331
   14003d0af:	0f b6 0d 7a f2 54 00 	movzx  ecx,BYTE PTR [rip+0x54f27a]        # 0x14058c330
   14003d0b6:	84 c9                	test   cl,cl
   14003d0b8:	0f 84 c2 00 00 00    	je     0x14003d180
   14003d0be:	84 c0                	test   al,al
   14003d0c0:	0f 85 ba 00 00 00    	jne    0x14003d180
   14003d0c6:	48 8d 8c 24 28 45 01 	lea    rcx,[rsp+0x14528]
   14003d0cd:	00 
   14003d0ce:	e8 dd 84 fd ff       	call   0x1400155b0
   14003d0d3:	66 41 0f 2f c1       	comisd xmm0,xmm9
   14003d0d8:	0f 82 a2 00 00 00    	jb     0x14003d180
   14003d0de:	33 d2                	xor    edx,edx
   14003d0e0:	33 c9                	xor    ecx,ecx
   14003d0e2:	33 ff                	xor    edi,edi
   14003d0e4:	33 c0                	xor    eax,eax
   14003d0e6:	83 f8 46             	cmp    eax,0x46
   14003d0e9:	7d 49                	jge    0x14003d134
   14003d0eb:	48 63 c1             	movsxd rax,ecx
   14003d0ee:	48 69 c8 18 09 00 00 	imul   rcx,rax,0x918
   14003d0f5:	42 89 94 29 b4 07 00 	mov    DWORD PTR [rcx+r13*1+0x7b4],edx
   14003d0fc:	00 
   14003d0fd:	4c 8d 0d 94 5f 7e 02 	lea    r9,[rip+0x27e5f94]        # 0x142823098
   14003d104:	4c 03 c9             	add    r9,rcx
   14003d107:	4c 63 c2             	movsxd r8,edx
   14003d10a:	49 c1 e0 05          	shl    r8,0x5
   14003d10e:	4c 03 c6             	add    r8,rsi
   14003d111:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003d118:	00 00 
   14003d11a:	48 8b d3             	mov    rdx,rbx
   14003d11d:	48 8d 0d 3c e6 80 02 	lea    rcx,[rip+0x280e63c]        # 0x14284b760
   14003d124:	e8 07 15 0e 00       	call   0x14011e630
   14003d129:	8d 57 01             	lea    edx,[rdi+0x1]
   14003d12c:	8b ca                	mov    ecx,edx
   14003d12e:	8b fa                	mov    edi,edx
   14003d130:	8b c2                	mov    eax,edx
   14003d132:	eb b2                	jmp    0x14003d0e6
   14003d134:	80 3d 59 58 7e 02 00 	cmp    BYTE PTR [rip+0x27e5859],0x0        # 0x142822994
   14003d13b:	74 43                	je     0x14003d180
   14003d13d:	b9 46 00 00 00       	mov    ecx,0x46
   14003d142:	8b c1                	mov    eax,ecx
   14003d144:	8b f9                	mov    edi,ecx
   14003d146:	8b d1                	mov    edx,ecx
   14003d148:	3d 98 3a 00 00       	cmp    eax,0x3a98
   14003d14d:	7d 31                	jge    0x14003d180
   14003d14f:	48 63 c1             	movsxd rax,ecx
   14003d152:	4c 6b c8 58          	imul   r9,rax,0x58
   14003d156:	4d 03 cf             	add    r9,r15
   14003d159:	4c 63 c1             	movsxd r8,ecx
   14003d15c:	49 c1 e0 05          	shl    r8,0x5
   14003d160:	4c 03 c6             	add    r8,rsi
   14003d163:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003d16a:	00 00 
   14003d16c:	48 8b d3             	mov    rdx,rbx
   14003d16f:	48 8d 0d ea e5 80 02 	lea    rcx,[rip+0x280e5ea]        # 0x14284b760
   14003d176:	e8 b5 14 0e 00       	call   0x14011e630
   14003d17b:	8d 4f 01             	lea    ecx,[rdi+0x1]
   14003d17e:	eb c2                	jmp    0x14003d142
   14003d180:	48 8d 8c 24 28 45 01 	lea    rcx,[rsp+0x14528]
   14003d187:	00 
   14003d188:	e8 23 84 fd ff       	call   0x1400155b0
   14003d18d:	66 41 0f 2f c1       	comisd xmm0,xmm9
   14003d192:	72 2d                	jb     0x14003d1c1
   14003d194:	4c 8b 05 6d 4c 55 00 	mov    r8,QWORD PTR [rip+0x554c6d]        # 0x140591e08
   14003d19b:	49 81 c0 78 19 3f 07 	add    r8,0x73f1978
   14003d1a2:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003d1a9:	00 00 
   14003d1ab:	4c 8d 0d 8e 4c 55 00 	lea    r9,[rip+0x554c8e]        # 0x140591e40
   14003d1b2:	48 8b d3             	mov    rdx,rbx
   14003d1b5:	48 8d 0d a4 e5 80 02 	lea    rcx,[rip+0x280e5a4]        # 0x14284b760
   14003d1bc:	e8 6f 14 0e 00       	call   0x14011e630
   14003d1c1:	4c 8b 05 40 4c 55 00 	mov    r8,QWORD PTR [rip+0x554c40]        # 0x140591e08
   14003d1c8:	49 81 c0 b0 7f 77 01 	add    r8,0x1777fb0
   14003d1cf:	48 c7 44 24 20 28 00 	mov    QWORD PTR [rsp+0x20],0x28
   14003d1d6:	00 00 
   14003d1d8:	4c 8d 0d d1 e0 80 02 	lea    r9,[rip+0x280e0d1]        # 0x14284b2b0
   14003d1df:	48 8b d3             	mov    rdx,rbx
   14003d1e2:	48 8d 0d 77 e5 80 02 	lea    rcx,[rip+0x280e577]        # 0x14284b760
   14003d1e9:	e8 42 14 0e 00       	call   0x14011e630
   14003d1ee:	4c 8b 05 6b 52 7e 02 	mov    r8,QWORD PTR [rip+0x27e526b]        # 0x142822460
   14003d1f5:	49 81 c0 28 03 00 00 	add    r8,0x328
   14003d1fc:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d203:	00 00 
   14003d205:	4c 8d 0d f4 55 7e 02 	lea    r9,[rip+0x27e55f4]        # 0x142822800
   14003d20c:	48 8b d3             	mov    rdx,rbx
   14003d20f:	48 8d 0d 4a e5 80 02 	lea    rcx,[rip+0x280e54a]        # 0x14284b760
   14003d216:	e8 15 14 0e 00       	call   0x14011e630
   14003d21b:	4c 8b 05 3e 52 7e 02 	mov    r8,QWORD PTR [rip+0x27e523e]        # 0x142822460
   14003d222:	49 81 c0 48 25 00 00 	add    r8,0x2548
   14003d229:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003d230:	00 00 
   14003d232:	4c 8d 0d 2f 52 7e 02 	lea    r9,[rip+0x27e522f]        # 0x142822468
   14003d239:	48 8b d3             	mov    rdx,rbx
   14003d23c:	48 8d 0d 1d e5 80 02 	lea    rcx,[rip+0x280e51d]        # 0x14284b760
   14003d243:	e8 e8 13 0e 00       	call   0x14011e630
   14003d248:	4c 8b 05 b9 4b 55 00 	mov    r8,QWORD PTR [rip+0x554bb9]        # 0x140591e08
   14003d24f:	49 81 c0 18 2c 3f 07 	add    r8,0x73f2c18
   14003d256:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d25b:	4c 8d 0d 56 55 7e 02 	lea    r9,[rip+0x27e5556]        # 0x1428227b8
   14003d262:	48 8b d3             	mov    rdx,rbx
   14003d265:	48 8d 0d f4 e4 80 02 	lea    rcx,[rip+0x280e4f4]        # 0x14284b760
   14003d26c:	e8 bf 13 0e 00       	call   0x14011e630
   14003d271:	80 3d 43 55 7e 02 00 	cmp    BYTE PTR [rip+0x27e5543],0x0        # 0x1428227bb
   14003d278:	75 5a                	jne    0x14003d2d4
   14003d27a:	4c 8b 05 df 51 7e 02 	mov    r8,QWORD PTR [rip+0x27e51df]        # 0x142822460
   14003d281:	49 81 c0 d0 1e 00 00 	add    r8,0x1ed0
   14003d288:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d28f:	00 00 
   14003d291:	4c 8d 0d 88 55 7e 02 	lea    r9,[rip+0x27e5588]        # 0x142822820
   14003d298:	48 8b d3             	mov    rdx,rbx
   14003d29b:	48 8d 0d be e4 80 02 	lea    rcx,[rip+0x280e4be]        # 0x14284b760
   14003d2a2:	e8 89 13 0e 00       	call   0x14011e630
   14003d2a7:	4c 8b 05 b2 51 7e 02 	mov    r8,QWORD PTR [rip+0x27e51b2]        # 0x142822460
   14003d2ae:	49 81 c0 7c 01 00 00 	add    r8,0x17c
   14003d2b5:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d2bc:	00 00 
   14003d2be:	4c 8d 0d 83 55 7e 02 	lea    r9,[rip+0x27e5583]        # 0x142822848
   14003d2c5:	48 8b d3             	mov    rdx,rbx
   14003d2c8:	48 8d 0d 91 e4 80 02 	lea    rcx,[rip+0x280e491]        # 0x14284b760
   14003d2cf:	e8 5c 13 0e 00       	call   0x14011e630
   14003d2d4:	4c 8b 05 85 51 7e 02 	mov    r8,QWORD PTR [rip+0x27e5185]        # 0x142822460
   14003d2db:	49 81 c0 44 19 00 00 	add    r8,0x1944
   14003d2e2:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d2e9:	00 00 
   14003d2eb:	4c 8d 0d ca 54 7e 02 	lea    r9,[rip+0x27e54ca]        # 0x1428227bc
   14003d2f2:	48 8b d3             	mov    rdx,rbx
   14003d2f5:	48 8d 0d 64 e4 80 02 	lea    rcx,[rip+0x280e464]        # 0x14284b760
   14003d2fc:	e8 2f 13 0e 00       	call   0x14011e630
   14003d301:	4c 8b 05 58 51 7e 02 	mov    r8,QWORD PTR [rip+0x27e5158]        # 0x142822460
   14003d308:	49 81 c0 80 06 00 00 	add    r8,0x680
   14003d30f:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d314:	4c 8d 0d a0 54 7e 02 	lea    r9,[rip+0x27e54a0]        # 0x1428227bb
   14003d31b:	48 8b d3             	mov    rdx,rbx
   14003d31e:	48 8d 0d 3b e4 80 02 	lea    rcx,[rip+0x280e43b]        # 0x14284b760
   14003d325:	e8 06 13 0e 00       	call   0x14011e630
   14003d32a:	4c 8b 05 2f 51 7e 02 	mov    r8,QWORD PTR [rip+0x27e512f]        # 0x142822460
   14003d331:	49 81 c0 e0 26 00 00 	add    r8,0x26e0
   14003d338:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d33d:	4c 8d 0d 75 54 7e 02 	lea    r9,[rip+0x27e5475]        # 0x1428227b9
   14003d344:	48 8b d3             	mov    rdx,rbx
   14003d347:	48 8d 0d 12 e4 80 02 	lea    rcx,[rip+0x280e412]        # 0x14284b760
   14003d34e:	e8 dd 12 0e 00       	call   0x14011e630
   14003d353:	4c 8b 05 06 51 7e 02 	mov    r8,QWORD PTR [rip+0x27e5106]        # 0x142822460
   14003d35a:	49 81 c0 24 25 00 00 	add    r8,0x2524
   14003d361:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d368:	00 00 
   14003d36a:	4c 8d 0d d3 54 7e 02 	lea    r9,[rip+0x27e54d3]        # 0x142822844
   14003d371:	48 8b d3             	mov    rdx,rbx
   14003d374:	48 8d 0d e5 e3 80 02 	lea    rcx,[rip+0x280e3e5]        # 0x14284b760
   14003d37b:	e8 b0 12 0e 00       	call   0x14011e630
   14003d380:	4c 8b 05 d9 50 7e 02 	mov    r8,QWORD PTR [rip+0x27e50d9]        # 0x142822460
   14003d387:	49 81 c0 20 19 00 00 	add    r8,0x1920
   14003d38e:	48 c7 44 24 20 08 00 	mov    QWORD PTR [rsp+0x20],0x8
   14003d395:	00 00 
   14003d397:	4c 8d 8c 24 78 45 01 	lea    r9,[rsp+0x14578]
   14003d39e:	00 
   14003d39f:	48 8b d3             	mov    rdx,rbx
   14003d3a2:	48 8d 0d b7 e3 80 02 	lea    rcx,[rip+0x280e3b7]        # 0x14284b760
   14003d3a9:	e8 82 12 0e 00       	call   0x14011e630
   14003d3ae:	4c 8b 05 ab 50 7e 02 	mov    r8,QWORD PTR [rip+0x27e50ab]        # 0x142822460
   14003d3b5:	49 81 c0 e8 00 00 00 	add    r8,0xe8
   14003d3bc:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d3c3:	00 00 
   14003d3c5:	4c 8d 0d 88 54 7e 02 	lea    r9,[rip+0x27e5488]        # 0x142822854
   14003d3cc:	48 8b d3             	mov    rdx,rbx
   14003d3cf:	48 8d 0d 8a e3 80 02 	lea    rcx,[rip+0x280e38a]        # 0x14284b760
   14003d3d6:	e8 55 12 0e 00       	call   0x14011e630

; --- [auto_reload 读取] 若 0x142822ab1(auto_reload)!=0: 读 base+0x73f2c70 -> 0x140591e2c, base+0x73f2c68 -> 0x140591dd6 ---

   14003d3db:	80 3d cf 56 7e 02 00 	cmp    BYTE PTR [rip+0x27e56cf],0x0        # 0x142822ab1
   14003d3e2:	74 56                	je     0x14003d43a
   14003d3e4:	4c 8b 05 1d 4a 55 00 	mov    r8,QWORD PTR [rip+0x554a1d]        # 0x140591e08
   14003d3eb:	49 81 c0 70 2c 3f 07 	add    r8,0x73f2c70
   14003d3f2:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d3f9:	00 00 
   14003d3fb:	4c 8d 0d 2a 4a 55 00 	lea    r9,[rip+0x554a2a]        # 0x140591e2c
   14003d402:	48 8b d3             	mov    rdx,rbx
   14003d405:	48 8d 0d 54 e3 80 02 	lea    rcx,[rip+0x280e354]        # 0x14284b760
   14003d40c:	e8 1f 12 0e 00       	call   0x14011e630
   14003d411:	4c 8b 05 f0 49 55 00 	mov    r8,QWORD PTR [rip+0x5549f0]        # 0x140591e08
   14003d418:	49 81 c0 68 2c 3f 07 	add    r8,0x73f2c68
   14003d41f:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d424:	4c 8d 0d ab 49 55 00 	lea    r9,[rip+0x5549ab]        # 0x140591dd6
   14003d42b:	48 8b d3             	mov    rdx,rbx
   14003d42e:	48 8d 0d 2b e3 80 02 	lea    rcx,[rip+0x280e32b]        # 0x14284b760
   14003d435:	e8 f6 11 0e 00       	call   0x14011e630

; --- Scatter 读批 3: P+0x2088(time)->0x140591dc8, P+0x2af0->0x140591e1c, P+0x2aec->0x140591dc4, base+0x73f2cf8->0x140591dd4, base+0x73f2d00->0x140591e14, P+0xc8(state1)->0x140591de4, 输入槽标志/值 ---

   14003d43a:	4c 8b 05 1f 50 7e 02 	mov    r8,QWORD PTR [rip+0x27e501f]        # 0x142822460
   14003d441:	49 81 c0 88 20 00 00 	add    r8,0x2088
   14003d448:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d44f:	00 00 
   14003d451:	4c 8d 0d 70 49 55 00 	lea    r9,[rip+0x554970]        # 0x140591dc8
   14003d458:	48 8b d3             	mov    rdx,rbx
   14003d45b:	48 8d 0d fe e2 80 02 	lea    rcx,[rip+0x280e2fe]        # 0x14284b760
   14003d462:	e8 c9 11 0e 00       	call   0x14011e630
   14003d467:	4c 8b 05 f2 4f 7e 02 	mov    r8,QWORD PTR [rip+0x27e4ff2]        # 0x142822460
   14003d46e:	49 81 c0 f0 2a 00 00 	add    r8,0x2af0
   14003d475:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d47c:	00 00 
   14003d47e:	4c 8d 0d 97 49 55 00 	lea    r9,[rip+0x554997]        # 0x140591e1c
   14003d485:	48 8b d3             	mov    rdx,rbx
   14003d488:	48 8d 0d d1 e2 80 02 	lea    rcx,[rip+0x280e2d1]        # 0x14284b760
   14003d48f:	e8 9c 11 0e 00       	call   0x14011e630
   14003d494:	4c 8b 05 c5 4f 7e 02 	mov    r8,QWORD PTR [rip+0x27e4fc5]        # 0x142822460
   14003d49b:	49 81 c0 ec 2a 00 00 	add    r8,0x2aec
   14003d4a2:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d4a9:	00 00 
   14003d4ab:	4c 8d 0d 12 49 55 00 	lea    r9,[rip+0x554912]        # 0x140591dc4
   14003d4b2:	48 8b d3             	mov    rdx,rbx
   14003d4b5:	48 8d 0d a4 e2 80 02 	lea    rcx,[rip+0x280e2a4]        # 0x14284b760
   14003d4bc:	e8 6f 11 0e 00       	call   0x14011e630
   14003d4c1:	4c 8b 05 40 49 55 00 	mov    r8,QWORD PTR [rip+0x554940]        # 0x140591e08
   14003d4c8:	49 81 c0 f8 2c 3f 07 	add    r8,0x73f2cf8
   14003d4cf:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d4d4:	4c 8d 0d f9 48 55 00 	lea    r9,[rip+0x5548f9]        # 0x140591dd4
   14003d4db:	48 8b d3             	mov    rdx,rbx
   14003d4de:	48 8d 0d 7b e2 80 02 	lea    rcx,[rip+0x280e27b]        # 0x14284b760
   14003d4e5:	e8 46 11 0e 00       	call   0x14011e630
   14003d4ea:	4c 8b 05 17 49 55 00 	mov    r8,QWORD PTR [rip+0x554917]        # 0x140591e08
   14003d4f1:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003d4f8:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d4ff:	00 00 
   14003d501:	4c 8d 0d 0c 49 55 00 	lea    r9,[rip+0x55490c]        # 0x140591e14
   14003d508:	48 8b d3             	mov    rdx,rbx
   14003d50b:	48 8d 0d 4e e2 80 02 	lea    rcx,[rip+0x280e24e]        # 0x14284b760
   14003d512:	e8 19 11 0e 00       	call   0x14011e630
   14003d517:	4c 8b 05 42 4f 7e 02 	mov    r8,QWORD PTR [rip+0x27e4f42]        # 0x142822460
   14003d51e:	49 81 c0 c8 00 00 00 	add    r8,0xc8
   14003d525:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d52c:	00 00 
   14003d52e:	4c 8d 0d af 48 55 00 	lea    r9,[rip+0x5548af]        # 0x140591de4
   14003d535:	48 8b d3             	mov    rdx,rbx
   14003d538:	48 8d 0d 21 e2 80 02 	lea    rcx,[rip+0x280e221]        # 0x14284b760
   14003d53f:	e8 ec 10 0e 00       	call   0x14011e630
   14003d544:	4c 8b 05 bd 48 55 00 	mov    r8,QWORD PTR [rip+0x5548bd]        # 0x140591e08
   14003d54b:	49 81 c0 48 2b 3f 07 	add    r8,0x73f2b48
   14003d552:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d557:	4c 8d 0d 77 48 55 00 	lea    r9,[rip+0x554877]        # 0x140591dd5
   14003d55e:	48 8b d3             	mov    rdx,rbx
   14003d561:	48 8d 0d f8 e1 80 02 	lea    rcx,[rip+0x280e1f8]        # 0x14284b760
   14003d568:	e8 c3 10 0e 00       	call   0x14011e630
   14003d56d:	4c 8b 05 94 48 55 00 	mov    r8,QWORD PTR [rip+0x554894]        # 0x140591e08
   14003d574:	49 81 c0 38 2b 3f 07 	add    r8,0x73f2b38
   14003d57b:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d580:	4c 8d 0d 49 48 55 00 	lea    r9,[rip+0x554849]        # 0x140591dd0
   14003d587:	48 8b d3             	mov    rdx,rbx
   14003d58a:	48 8d 0d cf e1 80 02 	lea    rcx,[rip+0x280e1cf]        # 0x14284b760
   14003d591:	e8 9a 10 0e 00       	call   0x14011e630
   14003d596:	4c 8b 05 6b 48 55 00 	mov    r8,QWORD PTR [rip+0x55486b]        # 0x140591e08
   14003d59d:	49 81 c0 60 2b 3f 07 	add    r8,0x73f2b60
   14003d5a4:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d5a9:	4c 8d 0d 23 48 55 00 	lea    r9,[rip+0x554823]        # 0x140591dd3
   14003d5b0:	48 8b d3             	mov    rdx,rbx
   14003d5b3:	48 8d 0d a6 e1 80 02 	lea    rcx,[rip+0x280e1a6]        # 0x14284b760
   14003d5ba:	e8 71 10 0e 00       	call   0x14011e630
   14003d5bf:	4c 8b 05 42 48 55 00 	mov    r8,QWORD PTR [rip+0x554842]        # 0x140591e08
   14003d5c6:	49 81 c0 70 2b 3f 07 	add    r8,0x73f2b70
   14003d5cd:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d5d2:	4c 8d 0d 2c 48 55 00 	lea    r9,[rip+0x55482c]        # 0x140591e05
   14003d5d9:	48 8b d3             	mov    rdx,rbx
   14003d5dc:	48 8d 0d 7d e1 80 02 	lea    rcx,[rip+0x280e17d]        # 0x14284b760
   14003d5e3:	e8 48 10 0e 00       	call   0x14011e630
   14003d5e8:	4c 8b 05 19 48 55 00 	mov    r8,QWORD PTR [rip+0x554819]        # 0x140591e08
   14003d5ef:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003d5f6:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d5fd:	00 00 
   14003d5ff:	4c 8d 0d 4a 48 55 00 	lea    r9,[rip+0x55484a]        # 0x140591e50
   14003d606:	48 8b d3             	mov    rdx,rbx
   14003d609:	48 8d 0d 50 e1 80 02 	lea    rcx,[rip+0x280e150]        # 0x14284b760
   14003d610:	e8 1b 10 0e 00       	call   0x14011e630
   14003d615:	4c 8b 05 ec 47 55 00 	mov    r8,QWORD PTR [rip+0x5547ec]        # 0x140591e08
   14003d61c:	49 81 c0 40 2b 3f 07 	add    r8,0x73f2b40
   14003d623:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d62a:	00 00 
   14003d62c:	4c 8d 0d ed 47 55 00 	lea    r9,[rip+0x5547ed]        # 0x140591e20
   14003d633:	48 8b d3             	mov    rdx,rbx
   14003d636:	48 8d 0d 23 e1 80 02 	lea    rcx,[rip+0x280e123]        # 0x14284b760
   14003d63d:	e8 ee 0f 0e 00       	call   0x14011e630
   14003d642:	4c 8b 05 bf 47 55 00 	mov    r8,QWORD PTR [rip+0x5547bf]        # 0x140591e08
   14003d649:	49 81 c0 68 2b 3f 07 	add    r8,0x73f2b68
   14003d650:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d657:	00 00 
   14003d659:	4c 8d 0d f4 47 55 00 	lea    r9,[rip+0x5547f4]        # 0x140591e54
   14003d660:	48 8b d3             	mov    rdx,rbx
   14003d663:	48 8d 0d f6 e0 80 02 	lea    rcx,[rip+0x280e0f6]        # 0x14284b760
   14003d66a:	e8 c1 0f 0e 00       	call   0x14011e630
   14003d66f:	4c 8b 05 92 47 55 00 	mov    r8,QWORD PTR [rip+0x554792]        # 0x140591e08
   14003d676:	49 81 c0 78 2b 3f 07 	add    r8,0x73f2b78
   14003d67d:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d684:	00 00 
   14003d686:	4c 8d 0d 8b 47 55 00 	lea    r9,[rip+0x55478b]        # 0x140591e18
   14003d68d:	48 8b d3             	mov    rdx,rbx
   14003d690:	48 8d 0d c9 e0 80 02 	lea    rcx,[rip+0x280e0c9]        # 0x14284b760
   14003d697:	e8 94 0f 0e 00       	call   0x14011e630
   14003d69c:	4c 8b 05 65 47 55 00 	mov    r8,QWORD PTR [rip+0x554765]        # 0x140591e08
   14003d6a3:	49 81 c0 f8 2d 3f 07 	add    r8,0x73f2df8
   14003d6aa:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d6af:	4c 8d 0d 51 47 55 00 	lea    r9,[rip+0x554751]        # 0x140591e07
   14003d6b6:	48 8b d3             	mov    rdx,rbx
   14003d6b9:	48 8d 0d a0 e0 80 02 	lea    rcx,[rip+0x280e0a0]        # 0x14284b760
   14003d6c0:	e8 6b 0f 0e 00       	call   0x14011e630
   14003d6c5:	4c 8b 05 3c 47 55 00 	mov    r8,QWORD PTR [rip+0x55473c]        # 0x140591e08
   14003d6cc:	49 81 c0 38 2c 3f 07 	add    r8,0x73f2c38
   14003d6d3:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d6d8:	4c 8d 0d 27 47 55 00 	lea    r9,[rip+0x554727]        # 0x140591e06
   14003d6df:	48 8b d3             	mov    rdx,rbx
   14003d6e2:	48 8d 0d 77 e0 80 02 	lea    rcx,[rip+0x280e077]        # 0x14284b760
   14003d6e9:	e8 42 0f 0e 00       	call   0x14011e630
   14003d6ee:	4c 8b 05 6b 4d 7e 02 	mov    r8,QWORD PTR [rip+0x27e4d6b]        # 0x142822460
   14003d6f5:	49 81 c0 48 2f 00 00 	add    r8,0x2f48
   14003d6fc:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d703:	00 00 
   14003d705:	4c 8d 0d f4 46 55 00 	lea    r9,[rip+0x5546f4]        # 0x140591e00
   14003d70c:	48 8b d3             	mov    rdx,rbx
   14003d70f:	48 8d 0d 4a e0 80 02 	lea    rcx,[rip+0x280e04a]        # 0x14284b760
   14003d716:	e8 15 0f 0e 00       	call   0x14011e630
   14003d71b:	4c 8b 05 e6 46 55 00 	mov    r8,QWORD PTR [rip+0x5546e6]        # 0x140591e08
   14003d722:	49 81 c0 78 2d 3f 07 	add    r8,0x73f2d78
   14003d729:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   14003d72e:	4c 8d 0d 9c 46 55 00 	lea    r9,[rip+0x55469c]        # 0x140591dd1
   14003d735:	48 8b d3             	mov    rdx,rbx
   14003d738:	48 8d 0d 21 e0 80 02 	lea    rcx,[rip+0x280e021]        # 0x14284b760
   14003d73f:	e8 ec 0e 0e 00       	call   0x14011e630
   14003d744:	4c 8b 05 15 4d 7e 02 	mov    r8,QWORD PTR [rip+0x27e4d15]        # 0x142822460
   14003d74b:	49 81 c0 d0 2c 00 00 	add    r8,0x2cd0
   14003d752:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d759:	00 00 
   14003d75b:	4c 8d 0d c6 46 55 00 	lea    r9,[rip+0x5546c6]        # 0x140591e28
   14003d762:	48 8b d3             	mov    rdx,rbx
   14003d765:	48 8d 0d f4 df 80 02 	lea    rcx,[rip+0x280dff4]        # 0x14284b760
   14003d76c:	e8 bf 0e 0e 00       	call   0x14011e630
   14003d771:	4c 8b 05 e8 4c 7e 02 	mov    r8,QWORD PTR [rip+0x27e4ce8]        # 0x142822460
   14003d778:	49 81 c0 88 2c 00 00 	add    r8,0x2c88
   14003d77f:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d786:	00 00 
   14003d788:	4c 8d 0d a1 46 55 00 	lea    r9,[rip+0x5546a1]        # 0x140591e30
   14003d78f:	48 8b d3             	mov    rdx,rbx
   14003d792:	48 8d 0d c7 df 80 02 	lea    rcx,[rip+0x280dfc7]        # 0x14284b760
   14003d799:	e8 92 0e 0e 00       	call   0x14011e630

; --- 若 0x142822988(player_glow)!=0 或 0x142822989!=0: 读第二对象 0x140591df0+0x34..+0xd0 ---

   14003d79e:	80 3d e3 51 7e 02 00 	cmp    BYTE PTR [rip+0x27e51e3],0x0        # 0x142822988
   14003d7a5:	75 0d                	jne    0x14003d7b4
   14003d7a7:	80 3d db 51 7e 02 00 	cmp    BYTE PTR [rip+0x27e51db],0x0        # 0x142822989
   14003d7ae:	0f 84 6a 02 00 00    	je     0x14003da1e
   14003d7b4:	4c 8b 05 35 46 55 00 	mov    r8,QWORD PTR [rip+0x554635]        # 0x140591df0
   14003d7bb:	49 83 c0 34          	add    r8,0x34
   14003d7bf:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d7c6:	00 00 
   14003d7c8:	4c 8d 0d 95 eb 54 00 	lea    r9,[rip+0x54eb95]        # 0x14058c364
   14003d7cf:	48 8b d3             	mov    rdx,rbx
   14003d7d2:	48 8d 0d 87 df 80 02 	lea    rcx,[rip+0x280df87]        # 0x14284b760
   14003d7d9:	e8 52 0e 0e 00       	call   0x14011e630
   14003d7de:	4c 8b 05 0b 46 55 00 	mov    r8,QWORD PTR [rip+0x55460b]        # 0x140591df0
   14003d7e5:	49 83 c0 38          	add    r8,0x38
   14003d7e9:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d7f0:	00 00 
   14003d7f2:	4c 8d 0d 5f ea 54 00 	lea    r9,[rip+0x54ea5f]        # 0x14058c258
   14003d7f9:	48 8b d3             	mov    rdx,rbx
   14003d7fc:	48 8d 0d 5d df 80 02 	lea    rcx,[rip+0x280df5d]        # 0x14284b760
   14003d803:	e8 28 0e 0e 00       	call   0x14011e630
   14003d808:	4c 8b 05 e1 45 55 00 	mov    r8,QWORD PTR [rip+0x5545e1]        # 0x140591df0
   14003d80f:	49 83 c0 68          	add    r8,0x68
   14003d813:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d81a:	00 00 
   14003d81c:	4c 8d 0d 99 ea 54 00 	lea    r9,[rip+0x54ea99]        # 0x14058c2bc
   14003d823:	48 8b d3             	mov    rdx,rbx
   14003d826:	48 8d 0d 33 df 80 02 	lea    rcx,[rip+0x280df33]        # 0x14284b760
   14003d82d:	e8 fe 0d 0e 00       	call   0x14011e630
   14003d832:	4c 8b 05 b7 45 55 00 	mov    r8,QWORD PTR [rip+0x5545b7]        # 0x140591df0
   14003d839:	49 83 c0 6c          	add    r8,0x6c
   14003d83d:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d844:	00 00 
   14003d846:	4c 8d 0d 33 e9 54 00 	lea    r9,[rip+0x54e933]        # 0x14058c180
   14003d84d:	48 8b d3             	mov    rdx,rbx
   14003d850:	48 8d 0d 09 df 80 02 	lea    rcx,[rip+0x280df09]        # 0x14284b760
   14003d857:	e8 d4 0d 0e 00       	call   0x14011e630
   14003d85c:	4c 8b 05 8d 45 55 00 	mov    r8,QWORD PTR [rip+0x55458d]        # 0x140591df0
   14003d863:	49 81 c0 9c 00 00 00 	add    r8,0x9c
   14003d86a:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d871:	00 00 
   14003d873:	4c 8d 0d e6 ea 54 00 	lea    r9,[rip+0x54eae6]        # 0x14058c360
   14003d87a:	48 8b d3             	mov    rdx,rbx
   14003d87d:	48 8d 0d dc de 80 02 	lea    rcx,[rip+0x280dedc]        # 0x14284b760
   14003d884:	e8 a7 0d 0e 00       	call   0x14011e630
   14003d889:	4c 8b 05 60 45 55 00 	mov    r8,QWORD PTR [rip+0x554560]        # 0x140591df0
   14003d890:	49 81 c0 a0 00 00 00 	add    r8,0xa0
   14003d897:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d89e:	00 00 
   14003d8a0:	4c 8d 0d a9 e8 54 00 	lea    r9,[rip+0x54e8a9]        # 0x14058c150
   14003d8a7:	48 8b d3             	mov    rdx,rbx
   14003d8aa:	48 8d 0d af de 80 02 	lea    rcx,[rip+0x280deaf]        # 0x14284b760
   14003d8b1:	e8 7a 0d 0e 00       	call   0x14011e630
   14003d8b6:	4c 8b 05 33 45 55 00 	mov    r8,QWORD PTR [rip+0x554533]        # 0x140591df0
   14003d8bd:	49 81 c0 d0 00 00 00 	add    r8,0xd0
   14003d8c4:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d8cb:	00 00 
   14003d8cd:	4c 8d 0d 9c ea 54 00 	lea    r9,[rip+0x54ea9c]        # 0x14058c370
   14003d8d4:	48 8b d3             	mov    rdx,rbx
   14003d8d7:	48 8d 0d 82 de 80 02 	lea    rcx,[rip+0x280de82]        # 0x14284b760
   14003d8de:	e8 4d 0d 0e 00       	call   0x14011e630
   14003d8e3:	4c 8b 05 06 45 55 00 	mov    r8,QWORD PTR [rip+0x554506]        # 0x140591df0
   14003d8ea:	49 81 c0 d4 00 00 00 	add    r8,0xd4
   14003d8f1:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d8f8:	00 00 
   14003d8fa:	4c 8d 0d 77 e9 54 00 	lea    r9,[rip+0x54e977]        # 0x14058c278
   14003d901:	48 8b d3             	mov    rdx,rbx
   14003d904:	48 8d 0d 55 de 80 02 	lea    rcx,[rip+0x280de55]        # 0x14284b760
   14003d90b:	e8 20 0d 0e 00       	call   0x14011e630
   14003d910:	4c 8b 05 d9 44 55 00 	mov    r8,QWORD PTR [rip+0x5544d9]        # 0x140591df0
   14003d917:	49 81 c0 04 01 00 00 	add    r8,0x104
   14003d91e:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d925:	00 00 
   14003d927:	4c 8d 0d 2a ea 54 00 	lea    r9,[rip+0x54ea2a]        # 0x14058c358
   14003d92e:	48 8b d3             	mov    rdx,rbx
   14003d931:	48 8d 0d 28 de 80 02 	lea    rcx,[rip+0x280de28]        # 0x14284b760
   14003d938:	e8 f3 0c 0e 00       	call   0x14011e630
   14003d93d:	4c 8b 05 ac 44 55 00 	mov    r8,QWORD PTR [rip+0x5544ac]        # 0x140591df0
   14003d944:	49 81 c0 08 01 00 00 	add    r8,0x108
   14003d94b:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d952:	00 00 
   14003d954:	4c 8d 0d a5 e8 54 00 	lea    r9,[rip+0x54e8a5]        # 0x14058c200
   14003d95b:	48 8b d3             	mov    rdx,rbx
   14003d95e:	48 8d 0d fb dd 80 02 	lea    rcx,[rip+0x280ddfb]        # 0x14284b760
   14003d965:	e8 c6 0c 0e 00       	call   0x14011e630
   14003d96a:	4c 8b 05 7f 44 55 00 	mov    r8,QWORD PTR [rip+0x55447f]        # 0x140591df0
   14003d971:	49 81 c0 38 01 00 00 	add    r8,0x138
   14003d978:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d97f:	00 00 
   14003d981:	4c 8d 0d 30 e9 54 00 	lea    r9,[rip+0x54e930]        # 0x14058c2b8
   14003d988:	48 8b d3             	mov    rdx,rbx
   14003d98b:	48 8d 0d ce dd 80 02 	lea    rcx,[rip+0x280ddce]        # 0x14284b760
   14003d992:	e8 99 0c 0e 00       	call   0x14011e630
   14003d997:	4c 8b 05 52 44 55 00 	mov    r8,QWORD PTR [rip+0x554452]        # 0x140591df0
   14003d99e:	49 81 c0 3c 01 00 00 	add    r8,0x13c
   14003d9a5:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003d9ac:	00 00 
   14003d9ae:	4c 8d 0d 93 e8 54 00 	lea    r9,[rip+0x54e893]        # 0x14058c248
   14003d9b5:	48 8b d3             	mov    rdx,rbx
   14003d9b8:	48 8d 0d a1 dd 80 02 	lea    rcx,[rip+0x280dda1]        # 0x14284b760
   14003d9bf:	e8 6c 0c 0e 00       	call   0x14011e630
   14003d9c4:	4c 8b 05 25 44 55 00 	mov    r8,QWORD PTR [rip+0x554425]        # 0x140591df0
   14003d9cb:	49 81 c0 6c 01 00 00 	add    r8,0x16c
   14003d9d2:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003d9d9:	00 00 
   14003d9db:	4c 8d 0d 6e e9 54 00 	lea    r9,[rip+0x54e96e]        # 0x14058c350
   14003d9e2:	48 8b d3             	mov    rdx,rbx
   14003d9e5:	48 8d 0d 74 dd 80 02 	lea    rcx,[rip+0x280dd74]        # 0x14284b760
   14003d9ec:	e8 3f 0c 0e 00       	call   0x14011e630
   14003d9f1:	4c 8b 05 f8 43 55 00 	mov    r8,QWORD PTR [rip+0x5543f8]        # 0x140591df0
   14003d9f8:	49 81 c0 70 01 00 00 	add    r8,0x170
   14003d9ff:	48 c7 44 24 20 0c 00 	mov    QWORD PTR [rsp+0x20],0xc
   14003da06:	00 00 
   14003da08:	4c 8d 0d 79 e8 54 00 	lea    r9,[rip+0x54e879]        # 0x14058c288
   14003da0f:	48 8b d3             	mov    rdx,rbx
   14003da12:	48 8d 0d 47 dd 80 02 	lea    rcx,[rip+0x280dd47]        # 0x14284b760
   14003da19:	e8 12 0c 0e 00       	call   0x14011e630

; --- Scatter_ExecuteRead + CloseHandle; 取新 scatter handle (rdi) ---

   14003da1e:	45 33 c0             	xor    r8d,r8d
   14003da21:	48 8b d3             	mov    rdx,rbx
   14003da24:	48 8d 0d 35 dd 80 02 	lea    rcx,[rip+0x280dd35]        # 0x14284b760
   14003da2b:	e8 90 0c 0e 00       	call   0x14011e6c0
   14003da30:	48 8b d3             	mov    rdx,rbx
   14003da33:	48 8d 0d 26 dd 80 02 	lea    rcx,[rip+0x280dd26]        # 0x14284b760
   14003da3a:	e8 e1 0b 0e 00       	call   0x14011e620
   14003da3f:	48 8d 0d 1a dd 80 02 	lea    rcx,[rip+0x280dd1a]        # 0x14284b760
   14003da46:	e8 95 0b 0e 00       	call   0x14011e5e0
   14003da4b:	48 8b f8             	mov    rdi,rax
   14003da4e:	33 db                	xor    ebx,ebx

; === [gouzhua 钩爪] 0x142822ba0: 若 P+0x2cd0==0x101 && P+0x2c88==1 -> MemWrite +0x73f2d00=5, sleep 1ms, =6 ===

   14003da50:	38 1d 4a 51 7e 02    	cmp    BYTE PTR [rip+0x27e514a],bl        # 0x142822ba0
   14003da56:	0f 84 80 00 00 00    	je     0x14003dadc
   14003da5c:	f3 0f 10 05 84 43 55 	movss  xmm0,DWORD PTR [rip+0x554384]        # 0x140591de8
   14003da63:	00 
   14003da64:	41 0f 2e c0          	ucomiss xmm0,xmm8
   14003da68:	7a 72                	jp     0x14003dadc
   14003da6a:	75 70                	jne    0x14003dadc
   14003da6c:	81 3d b2 43 55 00 01 	cmp    DWORD PTR [rip+0x5543b2],0x101        # 0x140591e28
   14003da73:	01 00 00 
   14003da76:	75 64                	jne    0x14003dadc
   14003da78:	83 3d b1 43 55 00 01 	cmp    DWORD PTR [rip+0x5543b1],0x1        # 0x140591e30
   14003da7f:	75 5b                	jne    0x14003dadc
   14003da81:	48 8b 15 80 43 55 00 	mov    rdx,QWORD PTR [rip+0x554380]        # 0x140591e08
   14003da88:	48 81 c2 00 2d 3f 07 	add    rdx,0x73f2d00
   14003da8f:	44 8d 43 05          	lea    r8d,[rbx+0x5]
   14003da93:	48 8d 0d c6 dc 80 02 	lea    rcx,[rip+0x280dcc6]        # 0x14284b760
   14003da9a:	e8 e1 d0 01 00       	call   0x14005ab80
   14003da9f:	44 89 64 24 70       	mov    DWORD PTR [rsp+0x70],r12d
   14003daa4:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   14003daa9:	48 8d 8c 24 18 04 00 	lea    rcx,[rsp+0x418]
   14003dab0:	00 
   14003dab1:	e8 2a cf 01 00       	call   0x14005a9e0
   14003dab6:	48 8b c8             	mov    rcx,rax
   14003dab9:	e8 32 cf 01 00       	call   0x14005a9f0
   14003dabe:	48 8b 15 43 43 55 00 	mov    rdx,QWORD PTR [rip+0x554343]        # 0x140591e08
   14003dac5:	48 81 c2 00 2d 3f 07 	add    rdx,0x73f2d00
   14003dacc:	44 8d 43 06          	lea    r8d,[rbx+0x6]
   14003dad0:	48 8d 0d 89 dc 80 02 	lea    rcx,[rip+0x280dc89]        # 0x14284b760
   14003dad7:	e8 a4 d0 01 00       	call   0x14005ab80

; === [autoHuanJia 自动换甲] 0x142822b8a: 标志 0x140591dd1 上升沿 0.02s 内按 HuanJia_button(0x142822b9c) -> km.move/click 序列, 可选 ESC(0x29) ===

   14003dadc:	38 1d ef 42 55 00    	cmp    BYTE PTR [rip+0x5542ef],bl        # 0x140591dd1
   14003dae2:	75 1a                	jne    0x14003dafe
   14003dae4:	38 1d 1a 43 55 00    	cmp    BYTE PTR [rip+0x55431a],bl        # 0x140591e04
   14003daea:	74 12                	je     0x14003dafe
   14003daec:	f3 0f 10 0d d4 42 55 	movss  xmm1,DWORD PTR [rip+0x5542d4]        # 0x140591dc8
   14003daf3:	00 
   14003daf4:	f3 0f 11 0d fc 42 55 	movss  DWORD PTR [rip+0x5542fc],xmm1        # 0x140591df8
   14003dafb:	00 
   14003dafc:	eb 08                	jmp    0x14003db06
   14003dafe:	f3 0f 10 0d f2 42 55 	movss  xmm1,DWORD PTR [rip+0x5542f2]        # 0x140591df8
   14003db05:	00 
   14003db06:	38 1d 7e 50 7e 02    	cmp    BYTE PTR [rip+0x27e507e],bl        # 0x142822b8a
   14003db0c:	0f 84 27 02 00 00    	je     0x14003dd39
   14003db12:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003db16:	7a 06                	jp     0x14003db1e
   14003db18:	0f 84 1b 02 00 00    	je     0x14003dd39
   14003db1e:	f3 0f 10 05 a2 42 55 	movss  xmm0,DWORD PTR [rip+0x5542a2]        # 0x140591dc8
   14003db25:	00 
   14003db26:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003db2a:	0f 5a c8             	cvtps2pd xmm1,xmm0
   14003db2d:	f2 0f 10 05 33 46 53 	movsd  xmm0,QWORD PTR [rip+0x534633]        # 0x140572168
   14003db34:	00 
   14003db35:	66 0f 2f c1          	comisd xmm0,xmm1
   14003db39:	0f 86 fa 01 00 00    	jbe    0x14003dd39
   14003db3f:	8b 0d 57 50 7e 02    	mov    ecx,DWORD PTR [rip+0x27e5057]        # 0x142822b9c
   14003db45:	e8 f6 e3 ff ff       	call   0x14003bf40
   14003db4a:	84 c0                	test   al,al
   14003db4c:	0f 84 e7 01 00 00    	je     0x14003dd39
   14003db52:	8b 15 34 50 7e 02    	mov    edx,DWORD PTR [rip+0x27e5034]        # 0x142822b8c
   14003db58:	f7 da                	neg    edx
   14003db5a:	44 8b 05 2f 50 7e 02 	mov    r8d,DWORD PTR [rip+0x27e502f]        # 0x142822b90
   14003db61:	48 8d 0d f8 46 7e 02 	lea    rcx,[rip+0x27e46f8]        # 0x142822260
   14003db68:	e8 83 a8 fd ff       	call   0x1400183f0
   14003db6d:	c7 44 24 74 0a 00 00 	mov    DWORD PTR [rsp+0x74],0xa
   14003db74:	00 
   14003db75:	48 8d 54 24 74       	lea    rdx,[rsp+0x74]
   14003db7a:	48 8d 8c 24 20 04 00 	lea    rcx,[rsp+0x420]
   14003db81:	00 
   14003db82:	e8 59 ce 01 00       	call   0x14005a9e0
   14003db87:	48 8b c8             	mov    rcx,rax
   14003db8a:	e8 61 ce 01 00       	call   0x14005a9f0
   14003db8f:	48 8d 0d ca 46 7e 02 	lea    rcx,[rip+0x27e46ca]        # 0x142822260
   14003db96:	e8 c5 a6 fd ff       	call   0x140018260
   14003db9b:	c7 44 24 78 0a 00 00 	mov    DWORD PTR [rsp+0x78],0xa
   14003dba2:	00 
   14003dba3:	48 8d 54 24 78       	lea    rdx,[rsp+0x78]
   14003dba8:	48 8d 8c 24 28 04 00 	lea    rcx,[rsp+0x428]
   14003dbaf:	00 
   14003dbb0:	e8 2b ce 01 00       	call   0x14005a9e0
   14003dbb5:	48 8b c8             	mov    rcx,rax
   14003dbb8:	e8 33 ce 01 00       	call   0x14005a9f0
   14003dbbd:	44 8b 05 d0 4f 7e 02 	mov    r8d,DWORD PTR [rip+0x27e4fd0]        # 0x142822b94
   14003dbc4:	41 f7 d8             	neg    r8d
   14003dbc7:	33 d2                	xor    edx,edx
   14003dbc9:	48 8d 0d 90 46 7e 02 	lea    rcx,[rip+0x27e4690]        # 0x142822260
   14003dbd0:	e8 1b a8 fd ff       	call   0x1400183f0
   14003dbd5:	c7 44 24 7c 32 00 00 	mov    DWORD PTR [rsp+0x7c],0x32
   14003dbdc:	00 
   14003dbdd:	48 8d 54 24 7c       	lea    rdx,[rsp+0x7c]
   14003dbe2:	48 8d 8c 24 30 04 00 	lea    rcx,[rsp+0x430]
   14003dbe9:	00 
   14003dbea:	e8 f1 cd 01 00       	call   0x14005a9e0
   14003dbef:	48 8b c8             	mov    rcx,rax
   14003dbf2:	e8 f9 cd 01 00       	call   0x14005a9f0
   14003dbf7:	48 8d 0d 62 46 7e 02 	lea    rcx,[rip+0x27e4662]        # 0x142822260
   14003dbfe:	e8 5d a6 fd ff       	call   0x140018260
   14003dc03:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xa
   14003dc0a:	0a 00 00 00 
   14003dc0e:	48 8d 94 24 80 00 00 	lea    rdx,[rsp+0x80]
   14003dc15:	00 
   14003dc16:	48 8d 8c 24 38 04 00 	lea    rcx,[rsp+0x438]
   14003dc1d:	00 
   14003dc1e:	e8 bd cd 01 00       	call   0x14005a9e0
   14003dc23:	48 8b c8             	mov    rcx,rax
   14003dc26:	e8 c5 cd 01 00       	call   0x14005a9f0
   14003dc2b:	44 8b 05 62 4f 7e 02 	mov    r8d,DWORD PTR [rip+0x27e4f62]        # 0x142822b94
   14003dc32:	41 f7 d8             	neg    r8d
   14003dc35:	33 d2                	xor    edx,edx
   14003dc37:	48 8d 0d 22 46 7e 02 	lea    rcx,[rip+0x27e4622]        # 0x142822260
   14003dc3e:	e8 ad a7 fd ff       	call   0x1400183f0
   14003dc43:	c7 84 24 84 00 00 00 	mov    DWORD PTR [rsp+0x84],0x32
   14003dc4a:	32 00 00 00 
   14003dc4e:	48 8d 94 24 84 00 00 	lea    rdx,[rsp+0x84]
   14003dc55:	00 
   14003dc56:	48 8d 8c 24 40 04 00 	lea    rcx,[rsp+0x440]
   14003dc5d:	00 
   14003dc5e:	e8 7d cd 01 00       	call   0x14005a9e0
   14003dc63:	48 8b c8             	mov    rcx,rax
   14003dc66:	e8 85 cd 01 00       	call   0x14005a9f0
   14003dc6b:	48 8d 0d ee 45 7e 02 	lea    rcx,[rip+0x27e45ee]        # 0x142822260
   14003dc72:	e8 e9 a5 fd ff       	call   0x140018260
   14003dc77:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0xa
   14003dc7e:	0a 00 00 00 
   14003dc82:	48 8d 94 24 88 00 00 	lea    rdx,[rsp+0x88]
   14003dc89:	00 
   14003dc8a:	48 8d 8c 24 48 04 00 	lea    rcx,[rsp+0x448]
   14003dc91:	00 
   14003dc92:	e8 49 cd 01 00       	call   0x14005a9e0
   14003dc97:	48 8b c8             	mov    rcx,rax
   14003dc9a:	e8 51 cd 01 00       	call   0x14005a9f0
   14003dc9f:	8b 05 ef 4e 7e 02    	mov    eax,DWORD PTR [rip+0x27e4eef]        # 0x142822b94
   14003dca5:	f7 d8                	neg    eax
   14003dca7:	66 0f 6e c0          	movd   xmm0,eax
   14003dcab:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
   14003dcaf:	f2 0f 59 05 69 45 53 	mulsd  xmm0,QWORD PTR [rip+0x534569]        # 0x140572220
   14003dcb6:	00 
   14003dcb7:	f2 44 0f 2c c0       	cvttsd2si r8d,xmm0
   14003dcbc:	33 d2                	xor    edx,edx
   14003dcbe:	48 8d 0d 9b 45 7e 02 	lea    rcx,[rip+0x27e459b]        # 0x142822260
   14003dcc5:	e8 26 a7 fd ff       	call   0x1400183f0
   14003dcca:	c7 44 24 5c 32 00 00 	mov    DWORD PTR [rsp+0x5c],0x32
   14003dcd1:	00 
   14003dcd2:	48 8d 54 24 5c       	lea    rdx,[rsp+0x5c]
   14003dcd7:	48 8d 8c 24 50 04 00 	lea    rcx,[rsp+0x450]
   14003dcde:	00 
   14003dcdf:	e8 fc cc 01 00       	call   0x14005a9e0
   14003dce4:	48 8b c8             	mov    rcx,rax
   14003dce7:	e8 04 cd 01 00       	call   0x14005a9f0
   14003dcec:	48 8d 0d 6d 45 7e 02 	lea    rcx,[rip+0x27e456d]        # 0x142822260
   14003dcf3:	e8 68 a5 fd ff       	call   0x140018260
   14003dcf8:	38 1d 9a 4e 7e 02    	cmp    BYTE PTR [rip+0x27e4e9a],bl        # 0x142822b98
   14003dcfe:	74 33                	je     0x14003dd33
   14003dd00:	c7 44 24 60 0a 00 00 	mov    DWORD PTR [rsp+0x60],0xa
   14003dd07:	00 
   14003dd08:	48 8d 54 24 60       	lea    rdx,[rsp+0x60]
   14003dd0d:	48 8d 8c 24 f8 03 00 	lea    rcx,[rsp+0x3f8]
   14003dd14:	00 
   14003dd15:	e8 c6 cc 01 00       	call   0x14005a9e0
   14003dd1a:	48 8b c8             	mov    rcx,rax
   14003dd1d:	e8 ce cc 01 00       	call   0x14005a9f0
   14003dd22:	ba 29 00 00 00       	mov    edx,0x29
   14003dd27:	48 8d 0d 32 45 7e 02 	lea    rcx,[rip+0x27e4532]        # 0x142822260
   14003dd2e:	e8 5d a1 fd ff       	call   0x140017e90
   14003dd33:	89 1d bf 40 55 00    	mov    DWORD PTR [rip+0x5540bf],ebx        # 0x140591df8
   14003dd39:	0f b6 05 91 40 55 00 	movzx  eax,BYTE PTR [rip+0x554091]        # 0x140591dd1
   14003dd40:	88 05 be 40 55 00    	mov    BYTE PTR [rip+0x5540be],al        # 0x140591e04

; === [auto_reload 自动换弹] 0x142822ab1: 若状态[0x142822884]==1 且 rel_state==4 -> rel_state=5, 写 +0x73f2c20=4,+0x73f2c70=5; 否则 rel_state==5&&!dd6 -> rel_state=4, 写 +0x73f2c70=4 ===

   14003dd46:	38 1d 65 4d 7e 02    	cmp    BYTE PTR [rip+0x27e4d65],bl        # 0x142822ab1
   14003dd4c:	0f 84 d3 00 00 00    	je     0x14003de25
   14003dd52:	83 3d 2b 4b 7e 02 01 	cmp    DWORD PTR [rip+0x27e4b2b],0x1        # 0x142822884
   14003dd59:	75 7f                	jne    0x14003ddda
   14003dd5b:	83 3d ca 40 55 00 04 	cmp    DWORD PTR [rip+0x5540ca],0x4        # 0x140591e2c
   14003dd62:	0f 85 bd 00 00 00    	jne    0x14003de25
   14003dd68:	c7 05 ba 40 55 00 05 	mov    DWORD PTR [rip+0x5540ba],0x5        # 0x140591e2c
   14003dd6f:	00 00 00 
   14003dd72:	c7 84 24 dc 45 01 00 	mov    DWORD PTR [rsp+0x145dc],0x4
   14003dd79:	04 00 00 00 
   14003dd7d:	4c 8b 05 84 40 55 00 	mov    r8,QWORD PTR [rip+0x554084]        # 0x140591e08
   14003dd84:	49 81 c0 20 2c 3f 07 	add    r8,0x73f2c20
   14003dd8b:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003dd92:	00 00 
   14003dd94:	4c 8d 8c 24 dc 45 01 	lea    r9,[rsp+0x145dc]
   14003dd9b:	00 
   14003dd9c:	48 8b d7             	mov    rdx,rdi
   14003dd9f:	48 8d 0d ba d9 80 02 	lea    rcx,[rip+0x280d9ba]        # 0x14284b760
   14003dda6:	e8 d5 08 0e 00       	call   0x14011e680
   14003ddab:	4c 8b 05 56 40 55 00 	mov    r8,QWORD PTR [rip+0x554056]        # 0x140591e08
   14003ddb2:	49 81 c0 70 2c 3f 07 	add    r8,0x73f2c70
   14003ddb9:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003ddc0:	00 00 
   14003ddc2:	4c 8d 0d 63 40 55 00 	lea    r9,[rip+0x554063]        # 0x140591e2c
   14003ddc9:	48 8b d7             	mov    rdx,rdi
   14003ddcc:	48 8d 0d 8d d9 80 02 	lea    rcx,[rip+0x280d98d]        # 0x14284b760
   14003ddd3:	e8 a8 08 0e 00       	call   0x14011e680
   14003ddd8:	eb 48                	jmp    0x14003de22
   14003ddda:	83 3d 4b 40 55 00 05 	cmp    DWORD PTR [rip+0x55404b],0x5        # 0x140591e2c
   14003dde1:	75 42                	jne    0x14003de25
   14003dde3:	38 1d ed 3f 55 00    	cmp    BYTE PTR [rip+0x553fed],bl        # 0x140591dd6
   14003dde9:	75 3a                	jne    0x14003de25
   14003ddeb:	c7 05 37 40 55 00 04 	mov    DWORD PTR [rip+0x554037],0x4        # 0x140591e2c
   14003ddf2:	00 00 00 
   14003ddf5:	4c 8b 05 0c 40 55 00 	mov    r8,QWORD PTR [rip+0x55400c]        # 0x140591e08
   14003ddfc:	49 81 c0 70 2c 3f 07 	add    r8,0x73f2c70
   14003de03:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003de0a:	00 00 
   14003de0c:	4c 8d 0d 19 40 55 00 	lea    r9,[rip+0x554019]        # 0x140591e2c
   14003de13:	48 8b d7             	mov    rdx,rdi
   14003de16:	48 8d 0d 43 d9 80 02 	lea    rcx,[rip+0x280d943]        # 0x14284b760
   14003de1d:	e8 5e 08 0e 00       	call   0x14011e680
   14003de22:	41 8b dc             	mov    ebx,r12d

; === [isSG SuperGlide] 0x142822ab2: v=0x140591dc4, t=0x140591dc8, t0=0x140591e1c; 写 +0x73f2d00 / +0x73f2e00 (4/5), 计时器 dcc=0x140591dcc ===

   14003de25:	80 3d 86 4c 7e 02 00 	cmp    BYTE PTR [rip+0x27e4c86],0x0        # 0x142822ab2
   14003de2c:	0f 84 5b 02 00 00    	je     0x14003e08d
   14003de32:	80 3d 9b 3f 55 00 00 	cmp    BYTE PTR [rip+0x553f9b],0x0        # 0x140591dd4
   14003de39:	0f 84 b2 01 00 00    	je     0x14003dff1
   14003de3f:	f3 0f 10 1d 7d 3f 55 	movss  xmm3,DWORD PTR [rip+0x553f7d]        # 0x140591dc4
   14003de46:	00 
   14003de47:	41 0f 2f db          	comiss xmm3,xmm11
   14003de4b:	0f 86 a0 01 00 00    	jbe    0x14003dff1
   14003de51:	f3 0f 10 0d 6f 3f 55 	movss  xmm1,DWORD PTR [rip+0x553f6f]        # 0x140591dc8
   14003de58:	00 
   14003de59:	f3 0f 5c 0d bb 3f 55 	subss  xmm1,DWORD PTR [rip+0x553fbb]        # 0x140591e1c
   14003de60:	00 
   14003de61:	44 0f 2f f9          	comiss xmm15,xmm1
   14003de65:	0f 86 86 01 00 00    	jbe    0x14003dff1
   14003de6b:	c7 05 b7 3f 55 00 05 	mov    DWORD PTR [rip+0x553fb7],0x5        # 0x140591e2c
   14003de72:	00 00 00 
   14003de75:	0f 5a c3             	cvtps2pd xmm0,xmm3
   14003de78:	f2 0f 10 15 a8 43 53 	movsd  xmm2,QWORD PTR [rip+0x5343a8]        # 0x140572228
   14003de7f:	00 
   14003de80:	66 0f 2f d0          	comisd xmm2,xmm0
   14003de84:	f3 0f 10 15 40 3f 55 	movss  xmm2,DWORD PTR [rip+0x553f40]        # 0x140591dcc
   14003de8b:	00 
   14003de8c:	76 62                	jbe    0x14003def0
   14003de8e:	41 0f 2e d0          	ucomiss xmm2,xmm8
   14003de92:	7a 5c                	jp     0x14003def0
   14003de94:	75 5a                	jne    0x14003def0
   14003de96:	0f 5a c1             	cvtps2pd xmm0,xmm1
   14003de99:	f2 0f 10 0d 5f 43 53 	movsd  xmm1,QWORD PTR [rip+0x53435f]        # 0x140572200
   14003dea0:	00 
   14003dea1:	66 0f 2f c8          	comisd xmm1,xmm0
   14003dea5:	76 49                	jbe    0x14003def0
   14003dea7:	c7 05 7b 3f 55 00 04 	mov    DWORD PTR [rip+0x553f7b],0x4        # 0x140591e2c
   14003deae:	00 00 00 
   14003deb1:	4c 8b 05 50 3f 55 00 	mov    r8,QWORD PTR [rip+0x553f50]        # 0x140591e08
   14003deb8:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003debf:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003dec6:	00 00 
   14003dec8:	4c 8d 0d 5d 3f 55 00 	lea    r9,[rip+0x553f5d]        # 0x140591e2c
   14003decf:	48 8b d7             	mov    rdx,rdi
   14003ded2:	48 8d 0d 87 d8 80 02 	lea    rcx,[rip+0x280d887]        # 0x14284b760
   14003ded9:	e8 a2 07 0e 00       	call   0x14011e680
   14003dede:	ff c3                	inc    ebx
   14003dee0:	f3 0f 10 1d dc 3e 55 	movss  xmm3,DWORD PTR [rip+0x553edc]        # 0x140591dc4
   14003dee7:	00 
   14003dee8:	f3 0f 10 15 dc 3e 55 	movss  xmm2,DWORD PTR [rip+0x553edc]        # 0x140591dcc
   14003deef:	00 
   14003def0:	0f 5a c3             	cvtps2pd xmm0,xmm3
   14003def3:	66 0f 2f 05 35 43 53 	comisd xmm0,QWORD PTR [rip+0x534335]        # 0x140572230
   14003defa:	00 
   14003defb:	0f 86 80 00 00 00    	jbe    0x14003df81
   14003df01:	f2 0f 10 0d 2f 43 53 	movsd  xmm1,QWORD PTR [rip+0x53432f]        # 0x140572238
   14003df08:	00 
   14003df09:	66 0f 2f c8          	comisd xmm1,xmm0
   14003df0d:	76 72                	jbe    0x14003df81
   14003df0f:	41 0f 2e d0          	ucomiss xmm2,xmm8
   14003df13:	7a 6c                	jp     0x14003df81
   14003df15:	75 6a                	jne    0x14003df81
   14003df17:	f3 0f 10 05 a9 3e 55 	movss  xmm0,DWORD PTR [rip+0x553ea9]        # 0x140591dc8
   14003df1e:	00 
   14003df1f:	f3 0f 5c 05 f5 3e 55 	subss  xmm0,DWORD PTR [rip+0x553ef5]        # 0x140591e1c
   14003df26:	00 
   14003df27:	0f 5a c8             	cvtps2pd xmm1,xmm0
   14003df2a:	f2 0f 10 05 e6 42 53 	movsd  xmm0,QWORD PTR [rip+0x5342e6]        # 0x140572218
   14003df31:	00 
   14003df32:	66 0f 2f c1          	comisd xmm0,xmm1
   14003df36:	76 49                	jbe    0x14003df81
   14003df38:	c7 05 ea 3e 55 00 05 	mov    DWORD PTR [rip+0x553eea],0x5        # 0x140591e2c
   14003df3f:	00 00 00 
   14003df42:	4c 8b 05 bf 3e 55 00 	mov    r8,QWORD PTR [rip+0x553ebf]        # 0x140591e08
   14003df49:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003df50:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003df57:	00 00 
   14003df59:	4c 8d 0d cc 3e 55 00 	lea    r9,[rip+0x553ecc]        # 0x140591e2c
   14003df60:	48 8b d7             	mov    rdx,rdi
   14003df63:	48 8d 0d f6 d7 80 02 	lea    rcx,[rip+0x280d7f6]        # 0x14284b760
   14003df6a:	e8 11 07 0e 00       	call   0x14011e680
   14003df6f:	ff c3                	inc    ebx
   14003df71:	f3 0f 10 15 4f 3e 55 	movss  xmm2,DWORD PTR [rip+0x553e4f]        # 0x140591dc8
   14003df78:	00 
   14003df79:	f3 0f 11 15 4b 3e 55 	movss  DWORD PTR [rip+0x553e4b],xmm2        # 0x140591dcc
   14003df80:	00 
   14003df81:	f3 0f 10 05 3f 3e 55 	movss  xmm0,DWORD PTR [rip+0x553e3f]        # 0x140591dc8
   14003df88:	00 
   14003df89:	f3 0f 5c c2          	subss  xmm0,xmm2
   14003df8d:	0f 5a c0             	cvtps2pd xmm0,xmm0
   14003df90:	66 0f 2f 05 98 41 53 	comisd xmm0,QWORD PTR [rip+0x534198]        # 0x140572130
   14003df97:	00 
   14003df98:	76 57                	jbe    0x14003dff1
   14003df9a:	41 0f 2e d0          	ucomiss xmm2,xmm8
   14003df9e:	7a 02                	jp     0x14003dfa2
   14003dfa0:	74 4f                	je     0x14003dff1
   14003dfa2:	c7 05 80 3e 55 00 05 	mov    DWORD PTR [rip+0x553e80],0x5        # 0x140591e2c
   14003dfa9:	00 00 00 
   14003dfac:	c7 84 24 d8 45 01 00 	mov    DWORD PTR [rsp+0x145d8],0x5
   14003dfb3:	05 00 00 00 
   14003dfb7:	4c 8b 05 4a 3e 55 00 	mov    r8,QWORD PTR [rip+0x553e4a]        # 0x140591e08
   14003dfbe:	49 81 c0 00 2e 3f 07 	add    r8,0x73f2e00
   14003dfc5:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003dfcc:	00 00 
   14003dfce:	4c 8d 8c 24 d8 45 01 	lea    r9,[rsp+0x145d8]
   14003dfd5:	00 
   14003dfd6:	48 8b d7             	mov    rdx,rdi
   14003dfd9:	48 8d 0d 80 d7 80 02 	lea    rcx,[rip+0x280d780]        # 0x14284b760
   14003dfe0:	e8 9b 06 0e 00       	call   0x14011e680
   14003dfe5:	ff c3                	inc    ebx
   14003dfe7:	c7 05 db 3d 55 00 00 	mov    DWORD PTR [rip+0x553ddb],0x0        # 0x140591dcc
   14003dfee:	00 00 00 
   14003dff1:	f3 0f 10 0d cf 3d 55 	movss  xmm1,DWORD PTR [rip+0x553dcf]        # 0x140591dc8
   14003dff8:	00 
   14003dff9:	f3 0f 5c 0d 1b 3e 55 	subss  xmm1,DWORD PTR [rip+0x553e1b]        # 0x140591e1c
   14003e000:	00 
   14003e001:	0f 5a c1             	cvtps2pd xmm0,xmm1
   14003e004:	66 0f 2f 05 0c 42 53 	comisd xmm0,QWORD PTR [rip+0x53420c]        # 0x140572218
   14003e00b:	00 
   14003e00c:	76 7f                	jbe    0x14003e08d
   14003e00e:	44 0f 2f f9          	comiss xmm15,xmm1
   14003e012:	76 79                	jbe    0x14003e08d
   14003e014:	c7 05 0e 3e 55 00 04 	mov    DWORD PTR [rip+0x553e0e],0x4        # 0x140591e2c
   14003e01b:	00 00 00 
   14003e01e:	4c 8b 05 e3 3d 55 00 	mov    r8,QWORD PTR [rip+0x553de3]        # 0x140591e08
   14003e025:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e02c:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e033:	00 00 
   14003e035:	4c 8d 0d f0 3d 55 00 	lea    r9,[rip+0x553df0]        # 0x140591e2c
   14003e03c:	48 8b d7             	mov    rdx,rdi
   14003e03f:	48 8d 0d 1a d7 80 02 	lea    rcx,[rip+0x280d71a]        # 0x14284b760
   14003e046:	e8 35 06 0e 00       	call   0x14011e680
   14003e04b:	80 3d b5 3d 55 00 00 	cmp    BYTE PTR [rip+0x553db5],0x0        # 0x140591e07
   14003e052:	75 2d                	jne    0x14003e081
   14003e054:	4c 8b 05 ad 3d 55 00 	mov    r8,QWORD PTR [rip+0x553dad]        # 0x140591e08
   14003e05b:	49 81 c0 00 2e 3f 07 	add    r8,0x73f2e00
   14003e062:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e069:	00 00 
   14003e06b:	4c 8d 0d ba 3d 55 00 	lea    r9,[rip+0x553dba]        # 0x140591e2c
   14003e072:	48 8b d7             	mov    rdx,rdi
   14003e075:	48 8d 0d e4 d6 80 02 	lea    rcx,[rip+0x280d6e4]        # 0x14284b760
   14003e07c:	e8 ff 05 0e 00       	call   0x14011e680
   14003e081:	ff c3                	inc    ebx
   14003e083:	c7 05 3f 3d 55 00 00 	mov    DWORD PTR [rip+0x553d3f],0x0        # 0x140591dcc
   14003e08a:	00 00 00 
   14003e08d:	f3 0f 10 0d b7 3d 55 	movss  xmm1,DWORD PTR [rip+0x553db7]        # 0x140591e4c
   14003e094:	00 

; === [isMtj MantleJump] 0x142822b10: mtj_button=0x142822b14, mtj_down=0x142822b18, mtj_up=0x142822b1c; 计时器 0x140591e4c; 0.27-0.33s 交替写 +0x73f2d00 5/4; 0.25s km.move(0,+down), >0.33s km.move(0,-up) 或写 P+0x2520 俯仰 89/0 ===

   14003e095:	80 3d 74 4a 7e 02 00 	cmp    BYTE PTR [rip+0x27e4a74],0x0        # 0x142822b10
   14003e09c:	0f 84 6f 06 00 00    	je     0x14003e711
   14003e0a2:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e0a6:	0f 8a a4 00 00 00    	jp     0x14003e150
   14003e0ac:	0f 85 9e 00 00 00    	jne    0x14003e150
   14003e0b2:	8b 0d 5c 4a 7e 02    	mov    ecx,DWORD PTR [rip+0x27e4a5c]        # 0x142822b14
   14003e0b8:	e8 83 de ff ff       	call   0x14003bf40
   14003e0bd:	84 c0                	test   al,al
   14003e0bf:	74 7b                	je     0x14003e13c
   14003e0c1:	f3 0f 10 05 fb 3c 55 	movss  xmm0,DWORD PTR [rip+0x553cfb]        # 0x140591dc4
   14003e0c8:	00 
   14003e0c9:	44 0f 2f f8          	comiss xmm15,xmm0
   14003e0cd:	76 6d                	jbe    0x14003e13c
   14003e0cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
   14003e0d2:	66 0f 2f 05 06 41 53 	comisd xmm0,QWORD PTR [rip+0x534106]        # 0x1405721e0
   14003e0d9:	00 
   14003e0da:	76 60                	jbe    0x14003e13c
   14003e0dc:	f3 0f 10 05 e4 3c 55 	movss  xmm0,DWORD PTR [rip+0x553ce4]        # 0x140591dc8
   14003e0e3:	00 
   14003e0e4:	f3 0f 5c 05 30 3d 55 	subss  xmm0,DWORD PTR [rip+0x553d30]        # 0x140591e1c
   14003e0eb:	00 
   14003e0ec:	44 0f 2f f8          	comiss xmm15,xmm0
   14003e0f0:	76 4a                	jbe    0x14003e13c
   14003e0f2:	44 89 a4 24 d4 45 01 	mov    DWORD PTR [rsp+0x145d4],r12d
   14003e0f9:	00 
   14003e0fa:	4c 8b 05 07 3d 55 00 	mov    r8,QWORD PTR [rip+0x553d07]        # 0x140591e08
   14003e101:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003e108:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e10f:	00 00 
   14003e111:	4c 8d 8c 24 d4 45 01 	lea    r9,[rsp+0x145d4]
   14003e118:	00 
   14003e119:	48 8b d7             	mov    rdx,rdi
   14003e11c:	48 8d 0d 3d d6 80 02 	lea    rcx,[rip+0x280d63d]        # 0x14284b760
   14003e123:	e8 58 05 0e 00       	call   0x14011e680
   14003e128:	f3 0f 10 0d 98 3c 55 	movss  xmm1,DWORD PTR [rip+0x553c98]        # 0x140591dc8
   14003e12f:	00 
   14003e130:	f3 0f 11 0d 14 3d 55 	movss  DWORD PTR [rip+0x553d14],xmm1        # 0x140591e4c
   14003e137:	00 
   14003e138:	ff c3                	inc    ebx
   14003e13a:	eb 08                	jmp    0x14003e144
   14003e13c:	f3 0f 10 0d 08 3d 55 	movss  xmm1,DWORD PTR [rip+0x553d08]        # 0x140591e4c
   14003e143:	00 
   14003e144:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e148:	7a 06                	jp     0x14003e150
   14003e14a:	0f 84 c1 05 00 00    	je     0x14003e711
   14003e150:	f3 0f 10 05 70 3c 55 	movss  xmm0,DWORD PTR [rip+0x553c70]        # 0x140591dc8
   14003e157:	00 
   14003e158:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e15c:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e15f:	66 0f 2f 15 39 40 53 	comisd xmm2,QWORD PTR [rip+0x534039]        # 0x1405721a0
   14003e166:	00 
   14003e167:	0f 86 87 00 00 00    	jbe    0x14003e1f4
   14003e16d:	f2 0f 10 05 33 40 53 	movsd  xmm0,QWORD PTR [rip+0x534033]        # 0x1405721a8
   14003e174:	00 
   14003e175:	66 0f 2f c2          	comisd xmm0,xmm2
   14003e179:	76 79                	jbe    0x14003e1f4
   14003e17b:	44 89 a4 24 cc 45 01 	mov    DWORD PTR [rsp+0x145cc],r12d
   14003e182:	00 
   14003e183:	c7 84 24 d0 45 01 00 	mov    DWORD PTR [rsp+0x145d0],0x0
   14003e18a:	00 00 00 00 
   14003e18e:	4c 8b 05 73 3c 55 00 	mov    r8,QWORD PTR [rip+0x553c73]        # 0x140591e08
   14003e195:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003e19c:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e1a3:	00 00 
   14003e1a5:	4c 8d 8c 24 d0 45 01 	lea    r9,[rsp+0x145d0]
   14003e1ac:	00 
   14003e1ad:	48 8b d7             	mov    rdx,rdi
   14003e1b0:	48 8d 0d a9 d5 80 02 	lea    rcx,[rip+0x280d5a9]        # 0x14284b760
   14003e1b7:	e8 c4 04 0e 00       	call   0x14011e680
   14003e1bc:	4c 8b 05 45 3c 55 00 	mov    r8,QWORD PTR [rip+0x553c45]        # 0x140591e08
   14003e1c3:	49 81 c0 78 2b 3f 07 	add    r8,0x73f2b78
   14003e1ca:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e1d1:	00 00 
   14003e1d3:	4c 8d 8c 24 cc 45 01 	lea    r9,[rsp+0x145cc]
   14003e1da:	00 
   14003e1db:	48 8b d7             	mov    rdx,rdi
   14003e1de:	48 8d 0d 7b d5 80 02 	lea    rcx,[rip+0x280d57b]        # 0x14284b760
   14003e1e5:	e8 96 04 0e 00       	call   0x14011e680
   14003e1ea:	ff c3                	inc    ebx
   14003e1ec:	f3 0f 10 0d 58 3c 55 	movss  xmm1,DWORD PTR [rip+0x553c58]        # 0x140591e4c
   14003e1f3:	00 
   14003e1f4:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e1f8:	7a 06                	jp     0x14003e200
   14003e1fa:	0f 84 11 05 00 00    	je     0x14003e711
   14003e200:	f3 0f 10 05 c0 3b 55 	movss  xmm0,DWORD PTR [rip+0x553bc0]        # 0x140591dc8
   14003e207:	00 
   14003e208:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e20c:	0f 2f 05 bd 3e 53 00 	comiss xmm0,DWORD PTR [rip+0x533ebd]        # 0x1405720d0
   14003e213:	0f 86 fc 00 00 00    	jbe    0x14003e315
   14003e219:	0f 5a c0             	cvtps2pd xmm0,xmm0
   14003e21c:	f2 0f 10 15 9c 3f 53 	movsd  xmm2,QWORD PTR [rip+0x533f9c]        # 0x1405721c0
   14003e223:	00 
   14003e224:	66 0f 2f d0          	comisd xmm2,xmm0
   14003e228:	0f 86 e7 00 00 00    	jbe    0x14003e315
   14003e22e:	80 3d a3 46 7e 02 00 	cmp    BYTE PTR [rip+0x27e46a3],0x0        # 0x1428228d8
   14003e235:	75 4d                	jne    0x14003e284
   14003e237:	80 3d e3 48 7e 02 00 	cmp    BYTE PTR [rip+0x27e48e3],0x0        # 0x142822b21
   14003e23e:	75 44                	jne    0x14003e284
   14003e240:	80 3d 92 46 7e 02 00 	cmp    BYTE PTR [rip+0x27e4692],0x0        # 0x1428228d9
   14003e247:	74 50                	je     0x14003e299
   14003e249:	c7 84 24 c8 45 01 00 	mov    DWORD PTR [rsp+0x145c8],0x42b20000
   14003e250:	00 00 b2 42 
   14003e254:	4c 8b 05 05 42 7e 02 	mov    r8,QWORD PTR [rip+0x27e4205]        # 0x142822460
   14003e25b:	49 81 c0 20 25 00 00 	add    r8,0x2520
   14003e262:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e269:	00 00 
   14003e26b:	4c 8d 8c 24 c8 45 01 	lea    r9,[rsp+0x145c8]
   14003e272:	00 
   14003e273:	48 8b d7             	mov    rdx,rdi
   14003e276:	48 8d 0d e3 d4 80 02 	lea    rcx,[rip+0x280d4e3]        # 0x14284b760
   14003e27d:	e8 fe 03 0e 00       	call   0x14011e680
   14003e282:	eb 15                	jmp    0x14003e299
   14003e284:	44 8b 05 8d 48 7e 02 	mov    r8d,DWORD PTR [rip+0x27e488d]        # 0x142822b18
   14003e28b:	33 d2                	xor    edx,edx
   14003e28d:	48 8d 0d cc 3f 7e 02 	lea    rcx,[rip+0x27e3fcc]        # 0x142822260
   14003e294:	e8 57 a1 fd ff       	call   0x1400183f0
   14003e299:	c7 84 24 b4 45 01 00 	mov    DWORD PTR [rsp+0x145b4],0x5
   14003e2a0:	05 00 00 00 
   14003e2a4:	c7 84 24 b8 45 01 00 	mov    DWORD PTR [rsp+0x145b8],0x0
   14003e2ab:	00 00 00 00 
   14003e2af:	4c 8b 05 52 3b 55 00 	mov    r8,QWORD PTR [rip+0x553b52]        # 0x140591e08
   14003e2b6:	49 81 c0 78 2b 3f 07 	add    r8,0x73f2b78
   14003e2bd:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e2c4:	00 00 
   14003e2c6:	4c 8d 8c 24 b8 45 01 	lea    r9,[rsp+0x145b8]
   14003e2cd:	00 
   14003e2ce:	48 8b d7             	mov    rdx,rdi
   14003e2d1:	48 8d 0d 88 d4 80 02 	lea    rcx,[rip+0x280d488]        # 0x14284b760
   14003e2d8:	e8 a3 03 0e 00       	call   0x14011e680
   14003e2dd:	4c 8b 05 24 3b 55 00 	mov    r8,QWORD PTR [rip+0x553b24]        # 0x140591e08
   14003e2e4:	49 81 c0 80 2d 3f 07 	add    r8,0x73f2d80
   14003e2eb:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e2f2:	00 00 
   14003e2f4:	4c 8d 8c 24 b4 45 01 	lea    r9,[rsp+0x145b4]
   14003e2fb:	00 
   14003e2fc:	48 8b d7             	mov    rdx,rdi
   14003e2ff:	48 8d 0d 5a d4 80 02 	lea    rcx,[rip+0x280d45a]        # 0x14284b760
   14003e306:	e8 75 03 0e 00       	call   0x14011e680
   14003e30b:	ff c3                	inc    ebx
   14003e30d:	f3 0f 10 0d 37 3b 55 	movss  xmm1,DWORD PTR [rip+0x553b37]        # 0x140591e4c
   14003e314:	00 
   14003e315:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e319:	7a 06                	jp     0x14003e321
   14003e31b:	0f 84 f0 03 00 00    	je     0x14003e711
   14003e321:	f3 0f 10 05 9f 3a 55 	movss  xmm0,DWORD PTR [rip+0x553a9f]        # 0x140591dc8
   14003e328:	00 
   14003e329:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e32d:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e330:	f2 0f 10 1d 98 3e 53 	movsd  xmm3,QWORD PTR [rip+0x533e98]        # 0x1405721d0
   14003e337:	00 
   14003e338:	66 0f 2f 15 88 3e 53 	comisd xmm2,QWORD PTR [rip+0x533e88]        # 0x1405721c8
   14003e33f:	00 
   14003e340:	76 51                	jbe    0x14003e393
   14003e342:	66 0f 2f da          	comisd xmm3,xmm2
   14003e346:	76 4b                	jbe    0x14003e393
   14003e348:	c7 84 24 b0 45 01 00 	mov    DWORD PTR [rsp+0x145b0],0x5
   14003e34f:	05 00 00 00 
   14003e353:	4c 8b 05 ae 3a 55 00 	mov    r8,QWORD PTR [rip+0x553aae]        # 0x140591e08
   14003e35a:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e361:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e368:	00 00 
   14003e36a:	4c 8d 8c 24 b0 45 01 	lea    r9,[rsp+0x145b0]
   14003e371:	00 
   14003e372:	48 8b d7             	mov    rdx,rdi
   14003e375:	48 8d 0d e4 d3 80 02 	lea    rcx,[rip+0x280d3e4]        # 0x14284b760
   14003e37c:	e8 ff 02 0e 00       	call   0x14011e680
   14003e381:	ff c3                	inc    ebx
   14003e383:	f3 0f 10 0d c1 3a 55 	movss  xmm1,DWORD PTR [rip+0x553ac1]        # 0x140591e4c
   14003e38a:	00 
   14003e38b:	f2 0f 10 1d 3d 3e 53 	movsd  xmm3,QWORD PTR [rip+0x533e3d]        # 0x1405721d0
   14003e392:	00 
   14003e393:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e397:	7a 06                	jp     0x14003e39f
   14003e399:	0f 84 72 03 00 00    	je     0x14003e711
   14003e39f:	f3 0f 10 05 21 3a 55 	movss  xmm0,DWORD PTR [rip+0x553a21]        # 0x140591dc8
   14003e3a6:	00 
   14003e3a7:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e3ab:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e3ae:	66 0f 2f d3          	comisd xmm2,xmm3
   14003e3b2:	f2 0f 10 1d 1e 3e 53 	movsd  xmm3,QWORD PTR [rip+0x533e1e]        # 0x1405721d8
   14003e3b9:	00 
   14003e3ba:	76 51                	jbe    0x14003e40d
   14003e3bc:	66 0f 2f da          	comisd xmm3,xmm2
   14003e3c0:	76 4b                	jbe    0x14003e40d
   14003e3c2:	c7 84 24 ac 45 01 00 	mov    DWORD PTR [rsp+0x145ac],0x4
   14003e3c9:	04 00 00 00 
   14003e3cd:	4c 8b 05 34 3a 55 00 	mov    r8,QWORD PTR [rip+0x553a34]        # 0x140591e08
   14003e3d4:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e3db:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e3e2:	00 00 
   14003e3e4:	4c 8d 8c 24 ac 45 01 	lea    r9,[rsp+0x145ac]
   14003e3eb:	00 
   14003e3ec:	48 8b d7             	mov    rdx,rdi
   14003e3ef:	48 8d 0d 6a d3 80 02 	lea    rcx,[rip+0x280d36a]        # 0x14284b760
   14003e3f6:	e8 85 02 0e 00       	call   0x14011e680
   14003e3fb:	ff c3                	inc    ebx
   14003e3fd:	f3 0f 10 0d 47 3a 55 	movss  xmm1,DWORD PTR [rip+0x553a47]        # 0x140591e4c
   14003e404:	00 
   14003e405:	f2 0f 10 1d cb 3d 53 	movsd  xmm3,QWORD PTR [rip+0x533dcb]        # 0x1405721d8
   14003e40c:	00 
   14003e40d:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e411:	7a 06                	jp     0x14003e419
   14003e413:	0f 84 f8 02 00 00    	je     0x14003e711
   14003e419:	f3 0f 10 05 a7 39 55 	movss  xmm0,DWORD PTR [rip+0x5539a7]        # 0x140591dc8
   14003e420:	00 
   14003e421:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e425:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e428:	66 0f 2f d3          	comisd xmm2,xmm3
   14003e42c:	f2 0f 10 1d ac 3d 53 	movsd  xmm3,QWORD PTR [rip+0x533dac]        # 0x1405721e0
   14003e433:	00 
   14003e434:	76 51                	jbe    0x14003e487
   14003e436:	66 0f 2f da          	comisd xmm3,xmm2
   14003e43a:	76 4b                	jbe    0x14003e487
   14003e43c:	c7 84 24 74 45 01 00 	mov    DWORD PTR [rsp+0x14574],0x5
   14003e443:	05 00 00 00 
   14003e447:	4c 8b 05 ba 39 55 00 	mov    r8,QWORD PTR [rip+0x5539ba]        # 0x140591e08
   14003e44e:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e455:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e45c:	00 00 
   14003e45e:	4c 8d 8c 24 74 45 01 	lea    r9,[rsp+0x14574]
   14003e465:	00 
   14003e466:	48 8b d7             	mov    rdx,rdi
   14003e469:	48 8d 0d f0 d2 80 02 	lea    rcx,[rip+0x280d2f0]        # 0x14284b760
   14003e470:	e8 0b 02 0e 00       	call   0x14011e680
   14003e475:	ff c3                	inc    ebx
   14003e477:	f3 0f 10 0d cd 39 55 	movss  xmm1,DWORD PTR [rip+0x5539cd]        # 0x140591e4c
   14003e47e:	00 
   14003e47f:	f2 0f 10 1d 59 3d 53 	movsd  xmm3,QWORD PTR [rip+0x533d59]        # 0x1405721e0
   14003e486:	00 
   14003e487:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e48b:	7a 06                	jp     0x14003e493
   14003e48d:	0f 84 7e 02 00 00    	je     0x14003e711
   14003e493:	f3 0f 10 05 2d 39 55 	movss  xmm0,DWORD PTR [rip+0x55392d]        # 0x140591dc8
   14003e49a:	00 
   14003e49b:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e49f:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e4a2:	66 0f 2f d3          	comisd xmm2,xmm3
   14003e4a6:	f2 0f 10 1d 3a 3d 53 	movsd  xmm3,QWORD PTR [rip+0x533d3a]        # 0x1405721e8
   14003e4ad:	00 
   14003e4ae:	76 51                	jbe    0x14003e501
   14003e4b0:	66 0f 2f da          	comisd xmm3,xmm2
   14003e4b4:	76 4b                	jbe    0x14003e501
   14003e4b6:	c7 84 24 70 45 01 00 	mov    DWORD PTR [rsp+0x14570],0x4
   14003e4bd:	04 00 00 00 
   14003e4c1:	4c 8b 05 40 39 55 00 	mov    r8,QWORD PTR [rip+0x553940]        # 0x140591e08
   14003e4c8:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e4cf:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e4d6:	00 00 
   14003e4d8:	4c 8d 8c 24 70 45 01 	lea    r9,[rsp+0x14570]
   14003e4df:	00 
   14003e4e0:	48 8b d7             	mov    rdx,rdi
   14003e4e3:	48 8d 0d 76 d2 80 02 	lea    rcx,[rip+0x280d276]        # 0x14284b760
   14003e4ea:	e8 91 01 0e 00       	call   0x14011e680
   14003e4ef:	ff c3                	inc    ebx
   14003e4f1:	f3 0f 10 0d 53 39 55 	movss  xmm1,DWORD PTR [rip+0x553953]        # 0x140591e4c
   14003e4f8:	00 
   14003e4f9:	f2 0f 10 1d e7 3c 53 	movsd  xmm3,QWORD PTR [rip+0x533ce7]        # 0x1405721e8
   14003e500:	00 
   14003e501:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e505:	7a 06                	jp     0x14003e50d
   14003e507:	0f 84 04 02 00 00    	je     0x14003e711
   14003e50d:	f3 0f 10 05 b3 38 55 	movss  xmm0,DWORD PTR [rip+0x5538b3]        # 0x140591dc8
   14003e514:	00 
   14003e515:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e519:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e51c:	66 0f 2f d3          	comisd xmm2,xmm3
   14003e520:	f2 0f 10 1d c8 3c 53 	movsd  xmm3,QWORD PTR [rip+0x533cc8]        # 0x1405721f0
   14003e527:	00 
   14003e528:	76 51                	jbe    0x14003e57b
   14003e52a:	66 0f 2f da          	comisd xmm3,xmm2
   14003e52e:	76 4b                	jbe    0x14003e57b
   14003e530:	c7 84 24 a8 45 01 00 	mov    DWORD PTR [rsp+0x145a8],0x5
   14003e537:	05 00 00 00 
   14003e53b:	4c 8b 05 c6 38 55 00 	mov    r8,QWORD PTR [rip+0x5538c6]        # 0x140591e08
   14003e542:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e549:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e550:	00 00 
   14003e552:	4c 8d 8c 24 a8 45 01 	lea    r9,[rsp+0x145a8]
   14003e559:	00 
   14003e55a:	48 8b d7             	mov    rdx,rdi
   14003e55d:	48 8d 0d fc d1 80 02 	lea    rcx,[rip+0x280d1fc]        # 0x14284b760
   14003e564:	e8 17 01 0e 00       	call   0x14011e680
   14003e569:	ff c3                	inc    ebx
   14003e56b:	f3 0f 10 0d d9 38 55 	movss  xmm1,DWORD PTR [rip+0x5538d9]        # 0x140591e4c
   14003e572:	00 
   14003e573:	f2 0f 10 1d 75 3c 53 	movsd  xmm3,QWORD PTR [rip+0x533c75]        # 0x1405721f0
   14003e57a:	00 
   14003e57b:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e57f:	7a 06                	jp     0x14003e587
   14003e581:	0f 84 8a 01 00 00    	je     0x14003e711
   14003e587:	f3 0f 10 05 39 38 55 	movss  xmm0,DWORD PTR [rip+0x553839]        # 0x140591dc8
   14003e58e:	00 
   14003e58f:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e593:	0f 5a d0             	cvtps2pd xmm2,xmm0
   14003e596:	66 0f 2f d3          	comisd xmm2,xmm3
   14003e59a:	f2 0f 10 1d 56 3c 53 	movsd  xmm3,QWORD PTR [rip+0x533c56]        # 0x1405721f8
   14003e5a1:	00 
   14003e5a2:	76 51                	jbe    0x14003e5f5
   14003e5a4:	66 0f 2f da          	comisd xmm3,xmm2
   14003e5a8:	76 4b                	jbe    0x14003e5f5
   14003e5aa:	c7 84 24 a4 45 01 00 	mov    DWORD PTR [rsp+0x145a4],0x4
   14003e5b1:	04 00 00 00 
   14003e5b5:	4c 8b 05 4c 38 55 00 	mov    r8,QWORD PTR [rip+0x55384c]        # 0x140591e08
   14003e5bc:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003e5c3:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e5ca:	00 00 
   14003e5cc:	4c 8d 8c 24 a4 45 01 	lea    r9,[rsp+0x145a4]
   14003e5d3:	00 
   14003e5d4:	48 8b d7             	mov    rdx,rdi
   14003e5d7:	48 8d 0d 82 d1 80 02 	lea    rcx,[rip+0x280d182]        # 0x14284b760
   14003e5de:	e8 9d 00 0e 00       	call   0x14011e680
   14003e5e3:	ff c3                	inc    ebx
   14003e5e5:	f3 0f 10 0d 5f 38 55 	movss  xmm1,DWORD PTR [rip+0x55385f]        # 0x140591e4c
   14003e5ec:	00 
   14003e5ed:	f2 0f 10 1d 03 3c 53 	movsd  xmm3,QWORD PTR [rip+0x533c03]        # 0x1405721f8
   14003e5f4:	00 
   14003e5f5:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e5f9:	7a 06                	jp     0x14003e601
   14003e5fb:	0f 84 10 01 00 00    	je     0x14003e711
   14003e601:	f3 0f 10 05 bf 37 55 	movss  xmm0,DWORD PTR [rip+0x5537bf]        # 0x140591dc8
   14003e608:	00 
   14003e609:	f3 0f 5c c1          	subss  xmm0,xmm1
   14003e60d:	0f 5a c0             	cvtps2pd xmm0,xmm0
   14003e610:	66 0f 2f c3          	comisd xmm0,xmm3
   14003e614:	0f 86 f7 00 00 00    	jbe    0x14003e711
   14003e61a:	c7 84 24 a0 45 01 00 	mov    DWORD PTR [rsp+0x145a0],0x5
   14003e621:	05 00 00 00 
   14003e625:	c7 84 24 9c 45 01 00 	mov    DWORD PTR [rsp+0x1459c],0x4
   14003e62c:	04 00 00 00 
   14003e630:	80 3d 9e 37 55 00 00 	cmp    BYTE PTR [rip+0x55379e],0x0        # 0x140591dd5
   14003e637:	74 2e                	je     0x14003e667
   14003e639:	4c 8b 05 c8 37 55 00 	mov    r8,QWORD PTR [rip+0x5537c8]        # 0x140591e08
   14003e640:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003e647:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e64e:	00 00 
   14003e650:	4c 8d 8c 24 a0 45 01 	lea    r9,[rsp+0x145a0]
   14003e657:	00 
   14003e658:	48 8b d7             	mov    rdx,rdi
   14003e65b:	48 8d 0d fe d0 80 02 	lea    rcx,[rip+0x280d0fe]        # 0x14284b760
   14003e662:	e8 19 00 0e 00       	call   0x14011e680
   14003e667:	4c 8b 05 9a 37 55 00 	mov    r8,QWORD PTR [rip+0x55379a]        # 0x140591e08
   14003e66e:	49 81 c0 80 2d 3f 07 	add    r8,0x73f2d80
   14003e675:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e67c:	00 00 
   14003e67e:	4c 8d 8c 24 9c 45 01 	lea    r9,[rsp+0x1459c]
   14003e685:	00 
   14003e686:	48 8b d7             	mov    rdx,rdi
   14003e689:	48 8d 0d d0 d0 80 02 	lea    rcx,[rip+0x280d0d0]        # 0x14284b760
   14003e690:	e8 eb ff 0d 00       	call   0x14011e680
   14003e695:	ff c3                	inc    ebx
   14003e697:	80 3d 3a 42 7e 02 00 	cmp    BYTE PTR [rip+0x27e423a],0x0        # 0x1428228d8
   14003e69e:	75 4d                	jne    0x14003e6ed
   14003e6a0:	80 3d 7a 44 7e 02 00 	cmp    BYTE PTR [rip+0x27e447a],0x0        # 0x142822b21
   14003e6a7:	75 44                	jne    0x14003e6ed
   14003e6a9:	80 3d 29 42 7e 02 00 	cmp    BYTE PTR [rip+0x27e4229],0x0        # 0x1428228d9
   14003e6b0:	74 53                	je     0x14003e705
   14003e6b2:	c7 84 24 98 45 01 00 	mov    DWORD PTR [rsp+0x14598],0x0
   14003e6b9:	00 00 00 00 
   14003e6bd:	4c 8b 05 9c 3d 7e 02 	mov    r8,QWORD PTR [rip+0x27e3d9c]        # 0x142822460
   14003e6c4:	49 81 c0 20 25 00 00 	add    r8,0x2520
   14003e6cb:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e6d2:	00 00 
   14003e6d4:	4c 8d 8c 24 98 45 01 	lea    r9,[rsp+0x14598]
   14003e6db:	00 
   14003e6dc:	48 8b d7             	mov    rdx,rdi
   14003e6df:	48 8d 0d 7a d0 80 02 	lea    rcx,[rip+0x280d07a]        # 0x14284b760
   14003e6e6:	e8 95 ff 0d 00       	call   0x14011e680
   14003e6eb:	eb 18                	jmp    0x14003e705
   14003e6ed:	44 8b 05 28 44 7e 02 	mov    r8d,DWORD PTR [rip+0x27e4428]        # 0x142822b1c
   14003e6f4:	41 f7 d8             	neg    r8d
   14003e6f7:	33 d2                	xor    edx,edx
   14003e6f9:	48 8d 0d 60 3b 7e 02 	lea    rcx,[rip+0x27e3b60]        # 0x142822260
   14003e700:	e8 eb 9c fd ff       	call   0x1400183f0
   14003e705:	41 0f 28 c8          	movaps xmm1,xmm8
   14003e709:	f3 0f 11 0d 3b 37 55 	movss  DWORD PTR [rip+0x55373b],xmm1        # 0x140591e4c
   14003e710:	00 

; === [isTS TapStrafe] 0x142822ab3: 按 state1(P+0xc8) 奇偶与 P+0x2f48!=0x101, 在 +0x73f2b50/b40/b68/b78 四个输入槽交替写 0/1 (toggle=0x140591e10) ===

   14003e711:	80 3d 9b 43 7e 02 00 	cmp    BYTE PTR [rip+0x27e439b],0x0        # 0x142822ab3
   14003e718:	0f 84 8c 03 00 00    	je     0x14003eaaa
   14003e71e:	41 0f 2e c8          	ucomiss xmm1,xmm8
   14003e722:	0f 8a 82 03 00 00    	jp     0x14003eaaa
   14003e728:	0f 85 7c 03 00 00    	jne    0x14003eaaa
   14003e72e:	8b 0d b0 36 55 00    	mov    ecx,DWORD PTR [rip+0x5536b0]        # 0x140591de4
   14003e734:	e8 17 e5 ff ff       	call   0x14003cc50
   14003e739:	84 c0                	test   al,al
   14003e73b:	0f 85 29 01 00 00    	jne    0x14003e86a
   14003e741:	38 05 8d 36 55 00    	cmp    BYTE PTR [rip+0x55368d],al        # 0x140591dd4
   14003e747:	0f 84 1d 01 00 00    	je     0x14003e86a
   14003e74d:	81 3d a9 36 55 00 01 	cmp    DWORD PTR [rip+0x5536a9],0x101        # 0x140591e00
   14003e754:	01 00 00 
   14003e757:	0f 84 0d 01 00 00    	je     0x14003e86a
   14003e75d:	38 05 72 36 55 00    	cmp    BYTE PTR [rip+0x553672],al        # 0x140591dd5
   14003e763:	74 2f                	je     0x14003e794
   14003e765:	4c 8b 05 9c 36 55 00 	mov    r8,QWORD PTR [rip+0x55369c]        # 0x140591e08
   14003e76c:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003e773:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e77a:	00 00 
   14003e77c:	4c 8d 0d 8d 36 55 00 	lea    r9,[rip+0x55368d]        # 0x140591e10
   14003e783:	48 8b d7             	mov    rdx,rdi
   14003e786:	48 8d 0d d3 cf 80 02 	lea    rcx,[rip+0x280cfd3]        # 0x14284b760
   14003e78d:	e8 ee fe 0d 00       	call   0x14011e680
   14003e792:	ff c3                	inc    ebx
   14003e794:	80 3d 35 36 55 00 00 	cmp    BYTE PTR [rip+0x553635],0x0        # 0x140591dd0
   14003e79b:	74 2f                	je     0x14003e7cc
   14003e79d:	4c 8b 05 64 36 55 00 	mov    r8,QWORD PTR [rip+0x553664]        # 0x140591e08
   14003e7a4:	49 81 c0 40 2b 3f 07 	add    r8,0x73f2b40
   14003e7ab:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e7b2:	00 00 
   14003e7b4:	4c 8d 0d 55 36 55 00 	lea    r9,[rip+0x553655]        # 0x140591e10
   14003e7bb:	48 8b d7             	mov    rdx,rdi
   14003e7be:	48 8d 0d 9b cf 80 02 	lea    rcx,[rip+0x280cf9b]        # 0x14284b760
   14003e7c5:	e8 b6 fe 0d 00       	call   0x14011e680
   14003e7ca:	ff c3                	inc    ebx
   14003e7cc:	80 3d 00 36 55 00 00 	cmp    BYTE PTR [rip+0x553600],0x0        # 0x140591dd3
   14003e7d3:	74 2f                	je     0x14003e804
   14003e7d5:	4c 8b 05 2c 36 55 00 	mov    r8,QWORD PTR [rip+0x55362c]        # 0x140591e08
   14003e7dc:	49 81 c0 68 2b 3f 07 	add    r8,0x73f2b68
   14003e7e3:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e7ea:	00 00 
   14003e7ec:	4c 8d 0d 1d 36 55 00 	lea    r9,[rip+0x55361d]        # 0x140591e10
   14003e7f3:	48 8b d7             	mov    rdx,rdi
   14003e7f6:	48 8d 0d 63 cf 80 02 	lea    rcx,[rip+0x280cf63]        # 0x14284b760
   14003e7fd:	e8 7e fe 0d 00       	call   0x14011e680
   14003e802:	ff c3                	inc    ebx
   14003e804:	80 3d fa 35 55 00 00 	cmp    BYTE PTR [rip+0x5535fa],0x0        # 0x140591e05
   14003e80b:	74 2f                	je     0x14003e83c
   14003e80d:	4c 8b 05 f4 35 55 00 	mov    r8,QWORD PTR [rip+0x5535f4]        # 0x140591e08
   14003e814:	49 81 c0 78 2b 3f 07 	add    r8,0x73f2b78
   14003e81b:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e822:	00 00 
   14003e824:	4c 8d 0d e5 35 55 00 	lea    r9,[rip+0x5535e5]        # 0x140591e10
   14003e82b:	48 8b d7             	mov    rdx,rdi
   14003e82e:	48 8d 0d 2b cf 80 02 	lea    rcx,[rip+0x280cf2b]        # 0x14284b760
   14003e835:	e8 46 fe 0d 00       	call   0x14011e680
   14003e83a:	ff c3                	inc    ebx
   14003e83c:	8b 05 ce 35 55 00    	mov    eax,DWORD PTR [rip+0x5535ce]        # 0x140591e10
   14003e842:	83 f8 01             	cmp    eax,0x1
   14003e845:	75 0f                	jne    0x14003e856
   14003e847:	c7 05 bf 35 55 00 00 	mov    DWORD PTR [rip+0x5535bf],0x0        # 0x140591e10
   14003e84e:	00 00 00 
   14003e851:	e9 54 02 00 00       	jmp    0x14003eaaa
   14003e856:	85 c0                	test   eax,eax
   14003e858:	0f 85 4c 02 00 00    	jne    0x14003eaaa
   14003e85e:	44 89 25 ab 35 55 00 	mov    DWORD PTR [rip+0x5535ab],r12d        # 0x140591e10
   14003e865:	e9 40 02 00 00       	jmp    0x14003eaaa
   14003e86a:	8b 0d 74 35 55 00    	mov    ecx,DWORD PTR [rip+0x553574]        # 0x140591de4
   14003e870:	e8 db e3 ff ff       	call   0x14003cc50
   14003e875:	84 c0                	test   al,al
   14003e877:	75 18                	jne    0x14003e891
   14003e879:	81 3d 7d 35 55 00 01 	cmp    DWORD PTR [rip+0x55357d],0x101        # 0x140591e00
   14003e880:	01 00 00 
   14003e883:	74 0c                	je     0x14003e891
   14003e885:	38 05 49 35 55 00    	cmp    BYTE PTR [rip+0x553549],al        # 0x140591dd4
   14003e88b:	0f 85 19 02 00 00    	jne    0x14003eaaa
   14003e891:	44 89 25 78 35 55 00 	mov    DWORD PTR [rip+0x553578],r12d        # 0x140591e10
   14003e898:	80 3d 36 35 55 00 00 	cmp    BYTE PTR [rip+0x553536],0x0        # 0x140591dd5
   14003e89f:	74 38                	je     0x14003e8d9
   14003e8a1:	83 3d a8 35 55 00 00 	cmp    DWORD PTR [rip+0x5535a8],0x0        # 0x140591e50
   14003e8a8:	75 2f                	jne    0x14003e8d9
   14003e8aa:	4c 8b 05 57 35 55 00 	mov    r8,QWORD PTR [rip+0x553557]        # 0x140591e08
   14003e8b1:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003e8b8:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e8bf:	00 00 
   14003e8c1:	4c 8d 0d 48 35 55 00 	lea    r9,[rip+0x553548]        # 0x140591e10
   14003e8c8:	48 8b d7             	mov    rdx,rdi
   14003e8cb:	48 8d 0d 8e ce 80 02 	lea    rcx,[rip+0x280ce8e]        # 0x14284b760
   14003e8d2:	e8 a9 fd 0d 00       	call   0x14011e680
   14003e8d7:	ff c3                	inc    ebx
   14003e8d9:	80 3d f0 34 55 00 00 	cmp    BYTE PTR [rip+0x5534f0],0x0        # 0x140591dd0
   14003e8e0:	74 38                	je     0x14003e91a
   14003e8e2:	83 3d 37 35 55 00 00 	cmp    DWORD PTR [rip+0x553537],0x0        # 0x140591e20
   14003e8e9:	75 2f                	jne    0x14003e91a
   14003e8eb:	4c 8b 05 16 35 55 00 	mov    r8,QWORD PTR [rip+0x553516]        # 0x140591e08
   14003e8f2:	49 81 c0 40 2b 3f 07 	add    r8,0x73f2b40
   14003e8f9:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e900:	00 00 
   14003e902:	4c 8d 0d 07 35 55 00 	lea    r9,[rip+0x553507]        # 0x140591e10
   14003e909:	48 8b d7             	mov    rdx,rdi
   14003e90c:	48 8d 0d 4d ce 80 02 	lea    rcx,[rip+0x280ce4d]        # 0x14284b760
   14003e913:	e8 68 fd 0d 00       	call   0x14011e680
   14003e918:	ff c3                	inc    ebx
   14003e91a:	80 3d b2 34 55 00 00 	cmp    BYTE PTR [rip+0x5534b2],0x0        # 0x140591dd3
   14003e921:	74 38                	je     0x14003e95b
   14003e923:	83 3d 2a 35 55 00 00 	cmp    DWORD PTR [rip+0x55352a],0x0        # 0x140591e54
   14003e92a:	75 2f                	jne    0x14003e95b
   14003e92c:	4c 8b 05 d5 34 55 00 	mov    r8,QWORD PTR [rip+0x5534d5]        # 0x140591e08
   14003e933:	49 81 c0 68 2b 3f 07 	add    r8,0x73f2b68
   14003e93a:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e941:	00 00 
   14003e943:	4c 8d 0d c6 34 55 00 	lea    r9,[rip+0x5534c6]        # 0x140591e10
   14003e94a:	48 8b d7             	mov    rdx,rdi
   14003e94d:	48 8d 0d 0c ce 80 02 	lea    rcx,[rip+0x280ce0c]        # 0x14284b760
   14003e954:	e8 27 fd 0d 00       	call   0x14011e680
   14003e959:	ff c3                	inc    ebx
   14003e95b:	80 3d a3 34 55 00 00 	cmp    BYTE PTR [rip+0x5534a3],0x0        # 0x140591e05
   14003e962:	74 38                	je     0x14003e99c
   14003e964:	83 3d e9 34 55 00 00 	cmp    DWORD PTR [rip+0x5534e9],0x0        # 0x140591e54
   14003e96b:	75 2f                	jne    0x14003e99c
   14003e96d:	4c 8b 05 94 34 55 00 	mov    r8,QWORD PTR [rip+0x553494]        # 0x140591e08
   14003e974:	49 81 c0 78 2b 3f 07 	add    r8,0x73f2b78
   14003e97b:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e982:	00 00 
   14003e984:	4c 8d 0d 85 34 55 00 	lea    r9,[rip+0x553485]        # 0x140591e10
   14003e98b:	48 8b d7             	mov    rdx,rdi
   14003e98e:	48 8d 0d cb cd 80 02 	lea    rcx,[rip+0x280cdcb]        # 0x14284b760
   14003e995:	e8 e6 fc 0d 00       	call   0x14011e680
   14003e99a:	ff c3                	inc    ebx
   14003e99c:	c7 05 6a 34 55 00 00 	mov    DWORD PTR [rip+0x55346a],0x0        # 0x140591e10
   14003e9a3:	00 00 00 
   14003e9a6:	80 3d 28 34 55 00 00 	cmp    BYTE PTR [rip+0x553428],0x0        # 0x140591dd5
   14003e9ad:	75 38                	jne    0x14003e9e7
   14003e9af:	83 3d 9a 34 55 00 01 	cmp    DWORD PTR [rip+0x55349a],0x1        # 0x140591e50
   14003e9b6:	75 2f                	jne    0x14003e9e7
   14003e9b8:	4c 8b 05 49 34 55 00 	mov    r8,QWORD PTR [rip+0x553449]        # 0x140591e08
   14003e9bf:	49 81 c0 50 2b 3f 07 	add    r8,0x73f2b50
   14003e9c6:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003e9cd:	00 00 
   14003e9cf:	4c 8d 0d 3a 34 55 00 	lea    r9,[rip+0x55343a]        # 0x140591e10
   14003e9d6:	48 8b d7             	mov    rdx,rdi
   14003e9d9:	48 8d 0d 80 cd 80 02 	lea    rcx,[rip+0x280cd80]        # 0x14284b760
   14003e9e0:	e8 9b fc 0d 00       	call   0x14011e680
   14003e9e5:	ff c3                	inc    ebx
   14003e9e7:	80 3d e2 33 55 00 00 	cmp    BYTE PTR [rip+0x5533e2],0x0        # 0x140591dd0
   14003e9ee:	75 38                	jne    0x14003ea28
   14003e9f0:	83 3d 29 34 55 00 01 	cmp    DWORD PTR [rip+0x553429],0x1        # 0x140591e20
   14003e9f7:	75 2f                	jne    0x14003ea28
   14003e9f9:	4c 8b 05 08 34 55 00 	mov    r8,QWORD PTR [rip+0x553408]        # 0x140591e08
   14003ea00:	49 81 c0 40 2b 3f 07 	add    r8,0x73f2b40
   14003ea07:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003ea0e:	00 00 
   14003ea10:	4c 8d 0d f9 33 55 00 	lea    r9,[rip+0x5533f9]        # 0x140591e10
   14003ea17:	48 8b d7             	mov    rdx,rdi
   14003ea1a:	48 8d 0d 3f cd 80 02 	lea    rcx,[rip+0x280cd3f]        # 0x14284b760
   14003ea21:	e8 5a fc 0d 00       	call   0x14011e680
   14003ea26:	ff c3                	inc    ebx
   14003ea28:	80 3d a4 33 55 00 00 	cmp    BYTE PTR [rip+0x5533a4],0x0        # 0x140591dd3
   14003ea2f:	75 38                	jne    0x14003ea69
   14003ea31:	83 3d 1c 34 55 00 01 	cmp    DWORD PTR [rip+0x55341c],0x1        # 0x140591e54
   14003ea38:	75 2f                	jne    0x14003ea69
   14003ea3a:	4c 8b 05 c7 33 55 00 	mov    r8,QWORD PTR [rip+0x5533c7]        # 0x140591e08
   14003ea41:	49 81 c0 68 2b 3f 07 	add    r8,0x73f2b68
   14003ea48:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003ea4f:	00 00 
   14003ea51:	4c 8d 0d b8 33 55 00 	lea    r9,[rip+0x5533b8]        # 0x140591e10
   14003ea58:	48 8b d7             	mov    rdx,rdi
   14003ea5b:	48 8d 0d fe cc 80 02 	lea    rcx,[rip+0x280ccfe]        # 0x14284b760
   14003ea62:	e8 19 fc 0d 00       	call   0x14011e680
   14003ea67:	ff c3                	inc    ebx
   14003ea69:	80 3d 95 33 55 00 00 	cmp    BYTE PTR [rip+0x553395],0x0        # 0x140591e05
   14003ea70:	75 38                	jne    0x14003eaaa
   14003ea72:	83 3d 9f 33 55 00 01 	cmp    DWORD PTR [rip+0x55339f],0x1        # 0x140591e18
   14003ea79:	75 2f                	jne    0x14003eaaa
   14003ea7b:	4c 8b 05 86 33 55 00 	mov    r8,QWORD PTR [rip+0x553386]        # 0x140591e08
   14003ea82:	49 81 c0 78 2b 3f 07 	add    r8,0x73f2b78
   14003ea89:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003ea90:	00 00 
   14003ea92:	4c 8d 0d 77 33 55 00 	lea    r9,[rip+0x553377]        # 0x140591e10
   14003ea99:	48 8b d7             	mov    rdx,rdi
   14003ea9c:	48 8d 0d bd cc 80 02 	lea    rcx,[rip+0x280ccbd]        # 0x14284b760
   14003eaa3:	e8 d8 fb 0d 00       	call   0x14011e680
   14003eaa8:	ff c3                	inc    ebx

; === [isRJ] 0x142822ab4: flag_dd4 且 (e07||e06) 时按 state1 边沿写 +0x73f2d00 5/4 ===

   14003eaaa:	80 3d 03 40 7e 02 00 	cmp    BYTE PTR [rip+0x27e4003],0x0        # 0x142822ab4
   14003eab1:	0f 84 e6 00 00 00    	je     0x14003eb9d
   14003eab7:	80 3d 16 33 55 00 00 	cmp    BYTE PTR [rip+0x553316],0x0        # 0x140591dd4
   14003eabe:	0f 84 d9 00 00 00    	je     0x14003eb9d
   14003eac4:	80 3d 3c 33 55 00 00 	cmp    BYTE PTR [rip+0x55333c],0x0        # 0x140591e07
   14003eacb:	75 0b                	jne    0x14003ead8
   14003eacd:	0f b6 05 32 33 55 00 	movzx  eax,BYTE PTR [rip+0x553332]        # 0x140591e06
   14003ead4:	84 c0                	test   al,al
   14003ead6:	74 5e                	je     0x14003eb36
   14003ead8:	8b 0d 06 33 55 00    	mov    ecx,DWORD PTR [rip+0x553306]        # 0x140591de4
   14003eade:	e8 6d e1 ff ff       	call   0x14003cc50
   14003eae3:	84 c0                	test   al,al
   14003eae5:	74 48                	je     0x14003eb2f
   14003eae7:	8b 0d ff 32 55 00    	mov    ecx,DWORD PTR [rip+0x5532ff]        # 0x140591dec
   14003eaed:	e8 5e e1 ff ff       	call   0x14003cc50
   14003eaf2:	84 c0                	test   al,al
   14003eaf4:	75 39                	jne    0x14003eb2f
   14003eaf6:	c7 05 7c d6 54 00 05 	mov    DWORD PTR [rip+0x54d67c],0x5        # 0x14058c17c
   14003eafd:	00 00 00 
   14003eb00:	4c 8b 05 01 33 55 00 	mov    r8,QWORD PTR [rip+0x553301]        # 0x140591e08
   14003eb07:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003eb0e:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003eb15:	00 00 
   14003eb17:	4c 8d 0d 5e d6 54 00 	lea    r9,[rip+0x54d65e]        # 0x14058c17c
   14003eb1e:	48 8b d7             	mov    rdx,rdi
   14003eb21:	48 8d 0d 38 cc 80 02 	lea    rcx,[rip+0x280cc38]        # 0x14284b760
   14003eb28:	e8 53 fb 0d 00       	call   0x14011e680
   14003eb2d:	eb 6c                	jmp    0x14003eb9b
   14003eb2f:	0f b6 05 d0 32 55 00 	movzx  eax,BYTE PTR [rip+0x5532d0]        # 0x140591e06
   14003eb36:	80 3d 97 32 55 00 00 	cmp    BYTE PTR [rip+0x553297],0x0        # 0x140591dd4
   14003eb3d:	74 5e                	je     0x14003eb9d
   14003eb3f:	80 3d c1 32 55 00 00 	cmp    BYTE PTR [rip+0x5532c1],0x0        # 0x140591e07
   14003eb46:	75 04                	jne    0x14003eb4c
   14003eb48:	84 c0                	test   al,al
   14003eb4a:	74 51                	je     0x14003eb9d
   14003eb4c:	8b 0d 92 32 55 00    	mov    ecx,DWORD PTR [rip+0x553292]        # 0x140591de4
   14003eb52:	e8 f9 e0 ff ff       	call   0x14003cc50
   14003eb57:	84 c0                	test   al,al
   14003eb59:	75 42                	jne    0x14003eb9d
   14003eb5b:	83 3d b2 32 55 00 05 	cmp    DWORD PTR [rip+0x5532b2],0x5        # 0x140591e14
   14003eb62:	75 39                	jne    0x14003eb9d
   14003eb64:	c7 05 0e d6 54 00 04 	mov    DWORD PTR [rip+0x54d60e],0x4        # 0x14058c17c
   14003eb6b:	00 00 00 
   14003eb6e:	4c 8b 05 93 32 55 00 	mov    r8,QWORD PTR [rip+0x553293]        # 0x140591e08
   14003eb75:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003eb7c:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003eb83:	00 00 
   14003eb85:	4c 8d 0d f0 d5 54 00 	lea    r9,[rip+0x54d5f0]        # 0x14058c17c
   14003eb8c:	48 8b d7             	mov    rdx,rdi
   14003eb8f:	48 8d 0d ca cb 80 02 	lea    rcx,[rip+0x280cbca]        # 0x14284b760
   14003eb96:	e8 e5 fa 0d 00       	call   0x14011e680
   14003eb9b:	ff c3                	inc    ebx

; === [jump_button] 0x142822ab8: 按键按下且 state1 边沿 -> 写 +0x73f2d00 5/4 ===

   14003eb9d:	8b 0d 15 3f 7e 02    	mov    ecx,DWORD PTR [rip+0x27e3f15]        # 0x142822ab8
   14003eba3:	e8 98 d3 ff ff       	call   0x14003bf40
   14003eba8:	84 c0                	test   al,al
   14003ebaa:	74 57                	je     0x14003ec03
   14003ebac:	8b 0d 32 32 55 00    	mov    ecx,DWORD PTR [rip+0x553232]        # 0x140591de4
   14003ebb2:	e8 99 e0 ff ff       	call   0x14003cc50
   14003ebb7:	84 c0                	test   al,al
   14003ebb9:	74 48                	je     0x14003ec03
   14003ebbb:	8b 0d 2b 32 55 00    	mov    ecx,DWORD PTR [rip+0x55322b]        # 0x140591dec
   14003ebc1:	e8 8a e0 ff ff       	call   0x14003cc50
   14003ebc6:	84 c0                	test   al,al
   14003ebc8:	75 39                	jne    0x14003ec03
   14003ebca:	c7 05 a8 d5 54 00 05 	mov    DWORD PTR [rip+0x54d5a8],0x5        # 0x14058c17c
   14003ebd1:	00 00 00 
   14003ebd4:	4c 8b 05 2d 32 55 00 	mov    r8,QWORD PTR [rip+0x55322d]        # 0x140591e08
   14003ebdb:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003ebe2:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003ebe9:	00 00 
   14003ebeb:	4c 8d 0d 8a d5 54 00 	lea    r9,[rip+0x54d58a]        # 0x14058c17c
   14003ebf2:	48 8b d7             	mov    rdx,rdi
   14003ebf5:	48 8d 0d 64 cb 80 02 	lea    rcx,[rip+0x280cb64]        # 0x14284b760
   14003ebfc:	e8 7f fa 0d 00       	call   0x14011e680
   14003ec01:	eb 5e                	jmp    0x14003ec61
   14003ec03:	8b 0d af 3e 7e 02    	mov    ecx,DWORD PTR [rip+0x27e3eaf]        # 0x142822ab8
   14003ec09:	e8 32 d3 ff ff       	call   0x14003bf40
   14003ec0e:	84 c0                	test   al,al
   14003ec10:	74 51                	je     0x14003ec63
   14003ec12:	8b 0d cc 31 55 00    	mov    ecx,DWORD PTR [rip+0x5531cc]        # 0x140591de4
   14003ec18:	e8 33 e0 ff ff       	call   0x14003cc50
   14003ec1d:	84 c0                	test   al,al
   14003ec1f:	75 42                	jne    0x14003ec63
   14003ec21:	83 3d ec 31 55 00 05 	cmp    DWORD PTR [rip+0x5531ec],0x5        # 0x140591e14
   14003ec28:	75 39                	jne    0x14003ec63
   14003ec2a:	c7 05 48 d5 54 00 04 	mov    DWORD PTR [rip+0x54d548],0x4        # 0x14058c17c
   14003ec31:	00 00 00 
   14003ec34:	4c 8b 05 cd 31 55 00 	mov    r8,QWORD PTR [rip+0x5531cd]        # 0x140591e08
   14003ec3b:	49 81 c0 00 2d 3f 07 	add    r8,0x73f2d00
   14003ec42:	48 c7 44 24 20 04 00 	mov    QWORD PTR [rsp+0x20],0x4
   14003ec49:	00 00 
   14003ec4b:	4c 8d 0d 2a d5 54 00 	lea    r9,[rip+0x54d52a]        # 0x14058c17c
   14003ec52:	48 8b d7             	mov    rdx,rdi
   14003ec55:	48 8d 0d 04 cb 80 02 	lea    rcx,[rip+0x280cb04]        # 0x14284b760
   14003ec5c:	e8 1f fa 0d 00       	call   0x14011e680
   14003ec61:	ff c3                	inc    ebx

; === [身法段结束] prev_state1(0x140591dec)=state1(0x140591de4); 之后为 player_glow/自瞄/ESP 等其它功能段 ===

   14003ec63:	8b 05 7b 31 55 00    	mov    eax,DWORD PTR [rip+0x55317b]        # 0x140591de4
   14003ec69:	89 05 7d 31 55 00    	mov    DWORD PTR [rip+0x55317d],eax        # 0x140591dec
