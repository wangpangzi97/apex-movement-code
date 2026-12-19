
; ============================================================
; 按键位图测试: bool key_down(int vk) — bt dword[0x14284b2b0+(vk>>5)*4], vk&31
; ============================================================
   14003bf40:	8b c1                	mov    eax,ecx
   14003bf42:	8b d1                	mov    edx,ecx
   14003bf44:	48 c1 e8 05          	shr    rax,0x5
   14003bf48:	48 8d 0d 61 f3 80 02 	lea    rcx,[rip+0x280f361]        # 0x14284b2b0
   14003bf4f:	83 e2 1f             	and    edx,0x1f
   14003bf52:	8b 04 81             	mov    eax,DWORD PTR [rcx+rax*4]
   14003bf55:	0f a3 d0             	bt     eax,edx
   14003bf58:	0f 92 c0             	setb   al
   14003bf5b:	c3                   	ret

; ============================================================
; 按键分档映射: 0x14003bf60 (c8/af/96/64 -> 2..6)
; ============================================================
   14003bf60:	81 f9 c8 00 00 00    	cmp    ecx,0xc8
   14003bf66:	7e 06                	jle    0x14003bf6e
   14003bf68:	b8 02 00 00 00       	mov    eax,0x2
   14003bf6d:	c3                   	ret
   14003bf6e:	81 f9 af 00 00 00    	cmp    ecx,0xaf
   14003bf74:	7e 06                	jle    0x14003bf7c
   14003bf76:	b8 03 00 00 00       	mov    eax,0x3
   14003bf7b:	c3                   	ret
   14003bf7c:	81 f9 96 00 00 00    	cmp    ecx,0x96
   14003bf82:	7e 06                	jle    0x14003bf8a
   14003bf84:	b8 04 00 00 00       	mov    eax,0x4
   14003bf89:	c3                   	ret
   14003bf8a:	33 c0                	xor    eax,eax
   14003bf8c:	83 f9 64             	cmp    ecx,0x64
   14003bf8f:	0f 9e c0             	setle  al
   14003bf92:	83 c0 05             	add    eax,0x5
   14003bf95:	c3                   	ret

; ============================================================
; 奇偶测试: int parity(int x){return x&1;} (0x14003cc50)
; ============================================================
   14003cc50:	80 e1 01             	and    cl,0x1
   14003cc53:	0f b6 c1             	movzx  eax,cl
   14003cc56:	c3                   	ret

; ============================================================
; 立即写 32 位远程内存: mem_write32(ctx, remote, value) -> VMMDLL_MemWrite (0x14005ab80)
; ============================================================
   14005ab80:	40 53                	rex push rbx
   14005ab82:	48 83 ec 40          	sub    rsp,0x40
   14005ab86:	48 8b 05 33 15 53 00 	mov    rax,QWORD PTR [rip+0x531533]        # 0x14058c0c0
   14005ab8d:	48 33 c4             	xor    rax,rsp
   14005ab90:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
   14005ab95:	48 8b 49 18          	mov    rcx,QWORD PTR [rcx+0x18]
   14005ab99:	4c 8d 4c 24 30       	lea    r9,[rsp+0x30]
   14005ab9e:	44 89 44 24 30       	mov    DWORD PTR [rsp+0x30],r8d
   14005aba3:	48 8b da             	mov    rbx,rdx
   14005aba6:	4c 8b c2             	mov    r8,rdx
   14005aba9:	c7 44 24 20 04 00 00 	mov    DWORD PTR [rsp+0x20],0x4
   14005abb0:	00 
   14005abb1:	8b 15 c1 5e 53 00    	mov    edx,DWORD PTR [rip+0x535ec1]        # 0x140590a78
   14005abb7:	ff 15 a3 9d 11 00    	call   QWORD PTR [rip+0x119da3]        # 0x140174960
   14005abbd:	85 c0                	test   eax,eax
   14005abbf:	75 0f                	jne    0x14005abd0
   14005abc1:	48 8b d3             	mov    rdx,rbx
   14005abc4:	48 8d 0d 45 72 51 00 	lea    rcx,[rip+0x517245]        # 0x140571e10
   14005abcb:	e8 d0 e7 00 00       	call   0x1400693a0
   14005abd0:	48 8b 4c 24 38       	mov    rcx,QWORD PTR [rsp+0x38]
   14005abd5:	48 33 cc             	xor    rcx,rsp
   14005abd8:	e8 b3 38 11 00       	call   0x14016e490
   14005abdd:	48 83 c4 40          	add    rsp,0x40
   14005abe1:	5b                   	pop    rbx
   14005abe2:	c3                   	ret

; ============================================================
; Scatter 封装: 0x14011e5e0..0x14011e777 (PrepareEx/PrepareWrite/ExecuteRead/Execute/CloseHandle)
; ============================================================
   14011e5e0:	40 53                	rex push rbx
   14011e5e2:	48 83 ec 20          	sub    rsp,0x20
   14011e5e6:	8b 15 8c 24 47 00    	mov    edx,DWORD PTR [rip+0x47248c]        # 0x140590a78
   14011e5ec:	41 b8 01 00 00 00    	mov    r8d,0x1
   14011e5f2:	48 8b 49 18          	mov    rcx,QWORD PTR [rcx+0x18]
   14011e5f6:	ff 15 a4 63 05 00    	call   QWORD PTR [rip+0x563a4]        # 0x1401749a0
   14011e5fc:	48 8b d8             	mov    rbx,rax
   14011e5ff:	48 85 c0             	test   rax,rax
   14011e602:	75 0f                	jne    0x14011e613
   14011e604:	48 8d 0d 2d 38 45 00 	lea    rcx,[rip+0x45382d]        # 0x140571e38
   14011e60b:	e8 90 ad f4 ff       	call   0x1400693a0
   14011e610:	48 8b c3             	mov    rax,rbx
   14011e613:	48 83 c4 20          	add    rsp,0x20
   14011e617:	5b                   	pop    rbx
   14011e618:	c3                   	ret
   14011e619:	cc                   	int3
   14011e61a:	cc                   	int3
   14011e61b:	cc                   	int3
   14011e61c:	cc                   	int3
   14011e61d:	cc                   	int3
   14011e61e:	cc                   	int3
   14011e61f:	cc                   	int3
   14011e620:	48 8b ca             	mov    rcx,rdx
   14011e623:	48 ff 25 7e 63 05 00 	rex.W jmp QWORD PTR [rip+0x5637e]        # 0x1401749a8
   14011e62a:	cc                   	int3
   14011e62b:	cc                   	int3
   14011e62c:	cc                   	int3
   14011e62d:	cc                   	int3
   14011e62e:	cc                   	int3
   14011e62f:	cc                   	int3
   14011e630:	40 53                	rex push rbx
   14011e632:	48 83 ec 30          	sub    rsp,0x30
   14011e636:	49 8b d8             	mov    rbx,r8
   14011e639:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   14011e640:	00 00 
   14011e642:	44 8b 44 24 60       	mov    r8d,DWORD PTR [rsp+0x60]
   14011e647:	48 8b ca             	mov    rcx,rdx
   14011e64a:	48 8b d3             	mov    rdx,rbx
   14011e64d:	ff 15 bd 62 05 00    	call   QWORD PTR [rip+0x562bd]        # 0x140174910
   14011e653:	85 c0                	test   eax,eax
   14011e655:	75 14                	jne    0x14011e66b
   14011e657:	48 8b d3             	mov    rdx,rbx
   14011e65a:	48 8d 0d ff 37 45 00 	lea    rcx,[rip+0x4537ff]        # 0x140571e60
   14011e661:	48 83 c4 30          	add    rsp,0x30
   14011e665:	5b                   	pop    rbx
   14011e666:	e9 35 ad f4 ff       	jmp    0x1400693a0
   14011e66b:	48 83 c4 30          	add    rsp,0x30
   14011e66f:	5b                   	pop    rbx
   14011e670:	c3                   	ret
   14011e671:	cc                   	int3
   14011e672:	cc                   	int3
   14011e673:	cc                   	int3
   14011e674:	cc                   	int3
   14011e675:	cc                   	int3
   14011e676:	cc                   	int3
   14011e677:	cc                   	int3
   14011e678:	cc                   	int3
   14011e679:	cc                   	int3
   14011e67a:	cc                   	int3
   14011e67b:	cc                   	int3
   14011e67c:	cc                   	int3
   14011e67d:	cc                   	int3
   14011e67e:	cc                   	int3
   14011e67f:	cc                   	int3
   14011e680:	40 53                	rex push rbx
   14011e682:	48 83 ec 20          	sub    rsp,0x20
   14011e686:	49 8b c1             	mov    rax,r9
   14011e689:	49 8b d8             	mov    rbx,r8
   14011e68c:	44 8b 4c 24 50       	mov    r9d,DWORD PTR [rsp+0x50]
   14011e691:	48 8b ca             	mov    rcx,rdx
   14011e694:	4c 8b c0             	mov    r8,rax
   14011e697:	48 8b d3             	mov    rdx,rbx
   14011e69a:	ff 15 78 62 05 00    	call   QWORD PTR [rip+0x56278]        # 0x140174918
   14011e6a0:	85 c0                	test   eax,eax
   14011e6a2:	75 14                	jne    0x14011e6b8
   14011e6a4:	48 8b d3             	mov    rdx,rbx
   14011e6a7:	48 8d 0d e2 37 45 00 	lea    rcx,[rip+0x4537e2]        # 0x140571e90
   14011e6ae:	48 83 c4 20          	add    rsp,0x20
   14011e6b2:	5b                   	pop    rbx
   14011e6b3:	e9 e8 ac f4 ff       	jmp    0x1400693a0
   14011e6b8:	48 83 c4 20          	add    rsp,0x20
   14011e6bc:	5b                   	pop    rbx
   14011e6bd:	c3                   	ret
   14011e6be:	cc                   	int3
   14011e6bf:	cc                   	int3
   14011e6c0:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
   14011e6c5:	57                   	push   rdi
   14011e6c6:	48 83 ec 20          	sub    rsp,0x20
   14011e6ca:	8b 3d a8 23 47 00    	mov    edi,DWORD PTR [rip+0x4723a8]        # 0x140590a78
   14011e6d0:	48 8b ca             	mov    rcx,rdx
   14011e6d3:	48 8b da             	mov    rbx,rdx
   14011e6d6:	ff 15 5c 62 05 00    	call   QWORD PTR [rip+0x5625c]        # 0x140174938
   14011e6dc:	85 c0                	test   eax,eax
   14011e6de:	75 0c                	jne    0x14011e6ec
   14011e6e0:	48 8d 0d d9 37 45 00 	lea    rcx,[rip+0x4537d9]        # 0x140571ec0
   14011e6e7:	e8 b4 ac f4 ff       	call   0x1400693a0
   14011e6ec:	41 b8 01 00 00 00    	mov    r8d,0x1
   14011e6f2:	8b d7                	mov    edx,edi
   14011e6f4:	48 8b cb             	mov    rcx,rbx
   14011e6f7:	ff 15 23 62 05 00    	call   QWORD PTR [rip+0x56223]        # 0x140174920
   14011e6fd:	85 c0                	test   eax,eax
   14011e6ff:	75 0c                	jne    0x14011e70d
   14011e701:	48 8d 0d e0 37 45 00 	lea    rcx,[rip+0x4537e0]        # 0x140571ee8
   14011e708:	e8 93 ac f4 ff       	call   0x1400693a0
   14011e70d:	48 8b 5c 24 30       	mov    rbx,QWORD PTR [rsp+0x30]
   14011e712:	48 83 c4 20          	add    rsp,0x20
   14011e716:	5f                   	pop    rdi
   14011e717:	c3                   	ret
   14011e718:	cc                   	int3
   14011e719:	cc                   	int3
   14011e71a:	cc                   	int3
   14011e71b:	cc                   	int3
   14011e71c:	cc                   	int3
   14011e71d:	cc                   	int3
   14011e71e:	cc                   	int3
   14011e71f:	cc                   	int3
   14011e720:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
   14011e725:	57                   	push   rdi
   14011e726:	48 83 ec 20          	sub    rsp,0x20
   14011e72a:	8b 3d 48 23 47 00    	mov    edi,DWORD PTR [rip+0x472348]        # 0x140590a78
   14011e730:	48 8b ca             	mov    rcx,rdx
   14011e733:	48 8b da             	mov    rbx,rdx
   14011e736:	ff 15 1c 62 05 00    	call   QWORD PTR [rip+0x5621c]        # 0x140174958
   14011e73c:	85 c0                	test   eax,eax
   14011e73e:	75 0c                	jne    0x14011e74c
   14011e740:	48 8d 0d 79 37 45 00 	lea    rcx,[rip+0x453779]        # 0x140571ec0
   14011e747:	e8 54 ac f4 ff       	call   0x1400693a0
   14011e74c:	41 b8 01 00 00 00    	mov    r8d,0x1
   14011e752:	8b d7                	mov    edx,edi
   14011e754:	48 8b cb             	mov    rcx,rbx
   14011e757:	ff 15 c3 61 05 00    	call   QWORD PTR [rip+0x561c3]        # 0x140174920
   14011e75d:	85 c0                	test   eax,eax
   14011e75f:	75 0c                	jne    0x14011e76d
   14011e761:	48 8d 0d 80 37 45 00 	lea    rcx,[rip+0x453780]        # 0x140571ee8
   14011e768:	e8 33 ac f4 ff       	call   0x1400693a0
   14011e76d:	48 8b 5c 24 30       	mov    rbx,QWORD PTR [rsp+0x30]
   14011e772:	48 83 c4 20          	add    rsp,0x20
   14011e776:	5f                   	pop    rdi
   14011e777:	c3                   	ret

; ============================================================
; KMBox 鼠标移动: km_move(dx,dy) (0x1400183f0 片段, 内含 km.move(%d, %d, 10))
; ============================================================
   1400183f0:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
   1400183f5:	57                   	push   rdi
   1400183f6:	41 56                	push   r14
   1400183f8:	41 57                	push   r15
   1400183fa:	48 81 ec 60 04 00 00 	sub    rsp,0x460
   140018401:	48 8b 05 b8 3c 57 00 	mov    rax,QWORD PTR [rip+0x573cb8]        # 0x14058c0c0
   140018408:	48 33 c4             	xor    rax,rsp
   14001840b:	48 89 84 24 50 04 00 	mov    QWORD PTR [rsp+0x450],rax
   140018412:	00 
   140018413:	48 83 3d dd 9e 80 02 	cmp    QWORD PTR [rip+0x2809edd],0xf        # 0x1428222f8
   14001841a:	0f 
   14001841b:	48 8d 3d be 9e 80 02 	lea    rdi,[rip+0x2809ebe]        # 0x1428222e0
   140018422:	48 8b 1d c7 9e 80 02 	mov    rbx,QWORD PTR [rip+0x2809ec7]        # 0x1428222f0
   140018429:	48 8b cf             	mov    rcx,rdi
   14001842c:	48 0f 47 0d ac 9e 80 	cmova  rcx,QWORD PTR [rip+0x2809eac]        # 0x1428222e0
   140018433:	02 
   140018434:	45 8b f8             	mov    r15d,r8d
   140018437:	44 8b f2             	mov    r14d,edx
   14001843a:	48 83 fb 03          	cmp    rbx,0x3
   14001843e:	0f 85 05 01 00 00    	jne    0x140018549
   140018444:	4c 8b c3             	mov    r8,rbx
   140018447:	48 8d 15 3e df 16 00 	lea    rdx,[rip+0x16df3e]        # 0x14018638c
   14001844e:	e8 33 71 15 00       	call   0x14016f586
   140018453:	85 c0                	test   eax,eax
   140018455:	0f 85 ee 00 00 00    	jne    0x140018549
   14001845b:	48 83 3d 9d a2 57 00 	cmp    QWORD PTR [rip+0x57a29d],0x0        # 0x140592700
   140018462:	00 
   140018463:	0f 86 c7 01 00 00    	jbe    0x140018630
   140018469:	ff 05 49 9a 57 00    	inc    DWORD PTR [rip+0x579a49]        # 0x140591eb8
   14001846f:	c7 05 43 9a 57 00 45 	mov    DWORD PTR [rip+0x579a43],0xaede7345        # 0x140591ebc
   140018476:	73 de ae 
   140018479:	ff 15 d1 ca 15 00    	call   QWORD PTR [rip+0x15cad1]        # 0x140174f50
   14001847f:	0f 10 0d 02 9a 57 00 	movups xmm1,XMMWORD PTR [rip+0x579a02]        # 0x140591e88
   140018486:	48 8b 0d 73 a2 57 00 	mov    rcx,QWORD PTR [rip+0x57a273]        # 0x140592700
   14001848d:	44 8d 43 45          	lea    r8d,[rbx+0x45]
   140018491:	89 05 1d 9a 57 00    	mov    DWORD PTR [rip+0x579a1d],eax        # 0x140591eb4
   140018497:	48 8d 15 12 9a 57 00 	lea    rdx,[rip+0x579a12]        # 0x140591eb0
   14001849e:	41 0f bf c6          	movsx  eax,r14w

; ============================================================
; KMBox 点击: km_click() (0x140018260 片段, 内含 km.click(0))
; ============================================================
   140018260:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
   140018265:	57                   	push   rdi
   140018266:	48 81 ec 50 04 00 00 	sub    rsp,0x450
   14001826d:	48 8b 05 4c 3e 57 00 	mov    rax,QWORD PTR [rip+0x573e4c]        # 0x14058c0c0
   140018274:	48 33 c4             	xor    rax,rsp
   140018277:	48 89 84 24 40 04 00 	mov    QWORD PTR [rsp+0x440],rax
   14001827e:	00 
   14001827f:	48 83 3d 71 a0 80 02 	cmp    QWORD PTR [rip+0x280a071],0xf        # 0x1428222f8
   140018286:	0f 
   140018287:	48 8d 3d 52 a0 80 02 	lea    rdi,[rip+0x280a052]        # 0x1428222e0
   14001828e:	48 8b 1d 5b a0 80 02 	mov    rbx,QWORD PTR [rip+0x280a05b]        # 0x1428222f0
   140018295:	48 8b cf             	mov    rcx,rdi
   140018298:	48 0f 47 0d 40 a0 80 	cmova  rcx,QWORD PTR [rip+0x280a040]        # 0x1428222e0
   14001829f:	02 
   1400182a0:	48 83 fb 03          	cmp    rbx,0x3
   1400182a4:	75 3a                	jne    0x1400182e0
   1400182a6:	4c 8b c3             	mov    r8,rbx
   1400182a9:	48 8d 15 dc e0 16 00 	lea    rdx,[rip+0x16e0dc]        # 0x14018638c
   1400182b0:	e8 d1 72 15 00       	call   0x14016f586
   1400182b5:	85 c0                	test   eax,eax
   1400182b7:	75 27                	jne    0x1400182e0
   1400182b9:	8d 4b fe             	lea    ecx,[rbx-0x2]
   1400182bc:	e8 5f 46 10 00       	call   0x14011c920
   1400182c1:	48 8d 4c 24 38       	lea    rcx,[rsp+0x38]
   1400182c6:	48 c7 44 24 38 01 00 	mov    QWORD PTR [rsp+0x38],0x1
   1400182cd:	00 00 
   1400182cf:	e8 1c 27 04 00       	call   0x14005a9f0
   1400182d4:	33 c9                	xor    ecx,ecx
   1400182d6:	e8 45 46 10 00       	call   0x14011c920
   1400182db:	e9 e3 00 00 00       	jmp    0x1400183c3
   1400182e0:	48 83 3d 10 a0 80 02 	cmp    QWORD PTR [rip+0x280a010],0xf        # 0x1428222f8
   1400182e7:	0f 
   1400182e8:	48 0f 47 3d f0 9f 80 	cmova  rdi,QWORD PTR [rip+0x2809ff0]        # 0x1428222e0
   1400182ef:	02 
   1400182f0:	48 83 fb 04          	cmp    rbx,0x4
   1400182f4:	0f 85 c9 00 00 00    	jne    0x1400183c3
   1400182fa:	4c 8b c3             	mov    r8,rbx
   1400182fd:	48 8d 15 f0 e0 16 00 	lea    rdx,[rip+0x16e0f0]        # 0x1401863f4
   140018304:	48 8b cf             	mov    rcx,rdi
   140018307:	e8 7a 72 15 00       	call   0x14016f586
   14001830c:	85 c0                	test   eax,eax
   14001830e:	0f 85 af 00 00 00    	jne    0x1400183c3
   140018314:	33 d2                	xor    edx,edx
   140018316:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   14001831b:	41 b8 00 04 00 00    	mov    r8d,0x400
   140018321:	e8 4e 72 15 00       	call   0x14016f574
   140018326:	48 8d 15 53 e1 16 00 	lea    rdx,[rip+0x16e153]        # 0x140186480
   14001832d:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   140018332:	e8 e9 27 04 00       	call   0x14005ab20
   140018337:	48 8d 44 24 40       	lea    rax,[rsp+0x40]
   14001833c:	48 c7 c3 ff ff ff ff 	mov    rbx,0xffffffffffffffff

; ============================================================
; KMBox 按键: km_key(vk) (0x140017e90 片段, 内含 km.down(%d))
; ============================================================
   140017e90:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
   140017e95:	48 89 74 24 10       	mov    QWORD PTR [rsp+0x10],rsi
   140017e9a:	57                   	push   rdi
   140017e9b:	48 81 ec 60 04 00 00 	sub    rsp,0x460
   140017ea2:	48 8b 05 17 42 57 00 	mov    rax,QWORD PTR [rip+0x574217]        # 0x14058c0c0
   140017ea9:	48 33 c4             	xor    rax,rsp
   140017eac:	48 89 84 24 50 04 00 	mov    QWORD PTR [rsp+0x450],rax
   140017eb3:	00 
   140017eb4:	48 8b 35 3d a4 80 02 	mov    rsi,QWORD PTR [rip+0x280a43d]        # 0x1428222f8
   140017ebb:	48 8d 3d 1e a4 80 02 	lea    rdi,[rip+0x280a41e]        # 0x1428222e0
   140017ec2:	48 8b 1d 27 a4 80 02 	mov    rbx,QWORD PTR [rip+0x280a427]        # 0x1428222f0
   140017ec9:	48 83 fe 0f          	cmp    rsi,0xf
   140017ecd:	48 8b cf             	mov    rcx,rdi
   140017ed0:	48 0f 47 0d 08 a4 80 	cmova  rcx,QWORD PTR [rip+0x280a408]        # 0x1428222e0
   140017ed7:	02 
   140017ed8:	48 83 fb 03          	cmp    rbx,0x3
   140017edc:	0f 85 86 02 00 00    	jne    0x140018168
   140017ee2:	4c 8b c3             	mov    r8,rbx
   140017ee5:	48 8d 15 a0 e4 16 00 	lea    rdx,[rip+0x16e4a0]        # 0x14018638c
   140017eec:	e8 95 76 15 00       	call   0x14016f586
   140017ef1:	85 c0                	test   eax,eax
   140017ef3:	0f 85 6f 02 00 00    	jne    0x140018168
   140017ef9:	33 ff                	xor    edi,edi
   140017efb:	48 8d 1d be a3 57 00 	lea    rbx,[rip+0x57a3be]        # 0x1405922c0
   140017f02:	8b c7                	mov    eax,edi
   140017f04:	80 7c 18 02 29       	cmp    BYTE PTR [rax+rbx*1+0x2],0x29
   140017f09:	74 56                	je     0x140017f61
   140017f0b:	48 ff c0             	inc    rax
   140017f0e:	48 83 f8 0a          	cmp    rax,0xa
   140017f12:	7c f0                	jl     0x140017f04
   140017f14:	8b cf                	mov    ecx,edi
   140017f16:	48 8b c7             	mov    rax,rdi
   140017f19:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140017f20:	40 38 7c 18 02       	cmp    BYTE PTR [rax+rbx*1+0x2],dil
   140017f25:	74 32                	je     0x140017f59
   140017f27:	ff c1                	inc    ecx
   140017f29:	48 ff c0             	inc    rax
   140017f2c:	48 83 f8 0a          	cmp    rax,0xa
   140017f30:	7c ee                	jl     0x140017f20
   140017f32:	0f b7 05 92 a3 57 00 	movzx  eax,WORD PTR [rip+0x57a392]        # 0x1405922cb
   140017f39:	f2 0f 10 05 82 a3 57 	movsd  xmm0,QWORD PTR [rip+0x57a382]        # 0x1405922c3
   140017f40:	00 
