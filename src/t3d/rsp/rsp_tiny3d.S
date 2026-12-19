## Auto-generated file, transpiled with RSPL
#define RSPQ_PROFILE_MANUAL_SLOT 1
#define VERT_BUFFER_COUNT 70
#define LIGHT_COUNT 8
#define RDPQ_TRIANGLE_CUSTOM_VTX 1
#define VTX_ATTR_XY 0x00
#define VTX_ATTR_Z 0x04
#define VTX_ATTR_CLIPFLAGS 0x06
#define VTX_ATTR_REJFLAGS 0x07
#define VTX_ATTR_RGBA 0x08
#define VTX_ATTR_ST 0x0C
#define VTX_ATTR_CLIPPOSi 0x10
#define VTX_ATTR_Wi 0x16
#define VTX_ATTR_CLIPPOSf 0x18
#define VTX_ATTR_Wf 0x1E
#define VTX_ATTR_INVWi 0x20
#define VTX_ATTR_INVWf 0x22
#define RDPQ_TRIANGLE_VTX1 a0
#define RDPQ_TRIANGLE_VTX2 a1
#define RDPQ_TRIANGLE_VTX3 a2
#define RDPQ_TRIANGLE_VTX1_DMEM 0,v1
#define RDPQ_TRIANGLE_VTX2_DMEM 4,v1
#define RDPQ_TRIANGLE_VTX3_DMEM 2,v1
#define TRI_SIZE 36
#define TRI_SIZE_2 72
#define TRI_SIZE_3 108 
#define RDP_CMD_MAX_SIZE 176
#define LIGHT_SIZE 16
#define MATRIX_SIZE 0x40
#define DRAW_TRIS 1
#define DP_STATUS_END_VALID 512
#define RDPQ_DYNAMIC_BUFFER_SIZE 65536
#include <rsp_queue.inc>
#include <rdpq_macros.h>
#include "./rspq_triangle_rspl.inc"

.set noreorder
.set noat
.set nomacro

#undef zero
#undef at
#undef v0
#undef v1
#undef a0
#undef a1
#undef a2
#undef a3
#undef t0
#undef t1
#undef t2
#undef t3
#undef t4
#undef t5
#undef t6
#undef t7
#undef s0
#undef s1
#undef s2
#undef s3
#undef s4
#undef s5
#undef s6
#undef s7
#undef t8
#undef t9
#undef k0
#undef k1
#undef gp
#undef sp
#undef fp
#undef ra
.equ hex.$zero, 0
.equ hex.$at, 1
.equ hex.$v0, 2
.equ hex.$v1, 3
.equ hex.$a0, 4
.equ hex.$a1, 5
.equ hex.$a2, 6
.equ hex.$a3, 7
.equ hex.$t0, 8
.equ hex.$t1, 9
.equ hex.$t2, 10
.equ hex.$t3, 11
.equ hex.$t4, 12
.equ hex.$t5, 13
.equ hex.$t6, 14
.equ hex.$t7, 15
.equ hex.$s0, 16
.equ hex.$s1, 17
.equ hex.$s2, 18
.equ hex.$s3, 19
.equ hex.$s4, 20
.equ hex.$s5, 21
.equ hex.$s6, 22
.equ hex.$s7, 23
.equ hex.$t8, 24
.equ hex.$t9, 25
.equ hex.$k0, 26
.equ hex.$k1, 27
.equ hex.$gp, 28
.equ hex.$sp, 29
.equ hex.$fp, 30
.equ hex.$ra, 31
#define vco 0
#define vcc 1
#define vce 2

.data
  RSPQ_BeginOverlayHeader
    RSPQ_DefineCommand T3DCmd_TriDraw, 8
    RSPQ_DefineCommand T3DCmd_SetScreenSize, 24
    RSPQ_DefineCommand T3DCmd_MatrixStack, 8
    RSPQ_DefineCommand T3DCmd_SetWord, 8
    RSPQ_DefineCommand T3DCmd_VertLoad, 12
    RSPQ_DefineCommand T3DCmd_LightSet, 16
    RSPQ_DefineCommand T3DCmd_RenderMode, 8
    RSPQ_DefineCommand T3DCmd_MatProjectionSet, 4
    RSPQ_DefineCommand T3DCmd_Patch, 12
    RSPQ_DefineCommand T3DCmd_SetFogState, 4
    RSPQ_DefineCommand T3DCmd_TriSync, 4
    RSPQ_DefineCommand T3DCmd_TriDraw_Strip, 8
    RSPQ_DefineCommand T3DCmd_TriDraw_Seq, 8
  RSPQ_EndOverlayHeader

  RSPQ_BeginSavedState
    STATE_MEM_START:
    .align 3
    MATRIX_PROJ: .ds.b 64
    .align 3
    MATRIX_MVP: .ds.b 64
    .align 3
    MATRIX_MV: .ds.b 64
    .align 3
    MATRIX_NORMAL: .ds.b 24
    .align 1
    VERT_CONSTS: .half -32768, -32768, 0, -32768, -32513, 32767, 0, 0
    .align 4
    NORMAL_MASK_SHIFT: .half 63488, 2016, 31, 0, 1, 32, 2048, 0
    .align 3
    CLIPPING_PLANES: .byte 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0, -1, 0, 1, 0, -1
    .align 3
    SCREEN_SCALE: .half 0, 0, 0, 0, 0, 0, 0, 0
    .align 1
    SCREEN_OFFSET: .half 0, 0, 16383, -32513
    .align 1
    RDPQ_TRI_BUFF_OFFSET: .half 0
    .align 1
    SCREEN_UVGEN_SCALE: .half 0
    .align 3
    NORM_SCALE_W: .half 65535, 65535, 65535, 0
    .align 1
    CLIP_RA: .half 0
    .align 1
    UV_GEN_PARAMS: .half 0, 0
    .align 1
    COLOR_EXPOSURE: .half 128
    .align 2
    SEGMENT_TABLE: .word 0, 0, 0, 0, 0, 0, 0, 0
    .align 2
    COLOR_AMBIENT: .word 4294967295, 4294967295
    .align 2
    #if RSPQ_PROFILE
    LIGHT_DIR_COLOR: .ds.b 32
    _RSPQ_OVL_PROFILESLOT: .long 0, 0
    #else
    LIGHT_DIR_COLOR: .ds.b 112
    #endif
    .align 2
    TRI_COMMAND: .word 0
    .align 2
    MATRIX_STACK_PTR: .word 0
    FACE_CULLING: .byte 0
    FOG_STORE_OFFSET: .byte 72
    ACTIVE_LIGHT_SIZE: .byte 0
    _UNUSED_: .byte 0
    .align 1
    VERTEX_FX_FUNC: .half 0
    .align 1
    CLIP_CODE_SIZE: .half 0
    .align 2
    CLIP_CODE_ADDR: .word 0
    .align 2
    CLIP_CODE_ORG_ADDR: .word 0
    .align 3
    VERT_BUFFER: .ds.b 2520
    STATE_MEM_END:
  RSPQ_EndSavedState

.bss
  TEMP_STATE_MEM_START:
    .align 4
    CLIP_BUFFER_TMP: .ds.b 252
    .align 4
    #if RSPQ_PROFILE
      CLIP_BUFFER_RESULT: .ds.b 236
    #else
      CLIP_BUFFER_RESULT: .ds.b 252
    #endif
  TEMP_STATE_MEM_END:

.text
OVERLAY_CODE_START:

.align 3
CLIPPING_CODE_TARGET:
  lw $s0, %lo(CLIP_CODE_ADDR + 0)
  lhu $t0, %lo(CLIP_CODE_SIZE + 0)
  addiu $t2, $zero, 12
  ori $ra, $zero, %lo(CLIPPING_CODE_TARGET)
  sb $t0, %lo(CLIP_CODE_ADDR)($zero)
  j DMAExec ## Args: $t0, $t1, $s0, $s4, $t2
  addiu $t0, $t0, -1
T3DCmd_VertLoad:
  ## hot-path cycles: 141
  srl $s6, $a1, 24                                   ## L:291  |      ^ | u32 segment = addrIn >> 24;
  srl $s4, $a2, 16                                   ## L:347  |      2 | u32<$s4> prt3d = addressInOut >> 16;
  or $t2, $zero, $zero                               ## L:354  |      3 | dma_in_async(prt3d, dmaAddrRDRAM, copySize);
  lw $s6, %lo(SEGMENT_TABLE)($s6)                    ## L:292  |      4 | segment = load(segment, SEGMENT_TABLE);
  andi $t0, $a0, 65535                               ## L:349  |      5 | u32<$t0> copySize = bufferSize & 0xFFFF;
  addu $s7, $s4, $t0                                 ## L:350  |      6 | u32 ptr3dEnd = prt3d + copySize;
  addiu $t0, $t0, -1                                 ## L:354  |      7 | dma_in_async(prt3d, dmaAddrRDRAM, copySize);
  jal DMAExec                                        ## L:354  |      8 | dma_in_async(prt3d, dmaAddrRDRAM, copySize); ## Args: $t0, $t1, $s0, $s4, $t2
  addu $s0, $a1, $s6                                 ## L:293  |      9 | addrOut = addrIn + segment;
  ori $s6, $zero, %lo(MATRIX_NORMAL)                 ## L:283  |     10 | u16 address = MATRIX_NORMAL;
  ldv $v19, 0, 8, $s6                                ## L:285  |     11 | mat1 = load(address, 0x08).xyzwxyzw;
  ldv $v19, 8, 8, $s6                                ## L:285  |     12 | mat1 = load(address, 0x08).xyzwxyzw;
  ldv $v18, 0, 16, $s6                               ## L:286  |     13 | mat2 = load(address, 0x10).xyzwxyzw;
  ldv $v20, 0, 0, $s6                                ## L:284  |     14 | mat0 = load(address, 0x00).xyzwxyzw;
  ldv $v20, 8, 0, $s6                                ## L:284  |     15 | mat0 = load(address, 0x00).xyzwxyzw;
  jal loadCurrentMVPMat                              ## L:361  |     16 | loadCurrentMVPMat(mat0, mat1, mat2, mat3); ## Args: $v27, $v25, $v23, $v21
  ldv $v18, 8, 16, $s6                               ## L:286  |     17 | mat2 = load(address, 0x10).xyzwxyzw;
  vsubc $v29, $v00, $v30.e7                          ## L:406  |     18 | VTEMP = VZERO - 1;
  ori $at, $zero, %lo(NORMAL_MASK_SHIFT)             ## L:363  |      ^ | vec16 normMask = load(NORMAL_MASK_SHIFT, 0x00).xyzwxyzw;
  ldv $v17, 8, 0, $at                                ## L:363  |     19 | vec16 normMask = load(NORMAL_MASK_SHIFT, 0x00).xyzwxyzw;
  ldv $v16, 0, 8, $at                                ## L:364  |     20 | vec16 normShift = load(NORMAL_MASK_SHIFT, 0x08).xyzwxyzw;
  lbu $k0, %lo(TRI_COMMAND + 0)                      ## L:403  |     21 | u8 isUnlit = load(TRI_COMMAND);
  ldv $v17, 0, 0, $at                                ## L:363  |     22 | vec16 normMask = load(NORMAL_MASK_SHIFT, 0x00).xyzwxyzw;
  ldv $v16, 8, 8, $at                                ## L:364  |     23 | vec16 normShift = load(NORMAL_MASK_SHIFT, 0x08).xyzwxyzw;
  ori $at, $zero, %lo(SCREEN_SCALE)                  ## L:367  |     24 | normMask.w = load(SCREEN_SCALE, 6).x;
  lbu $s2, %lo(ACTIVE_LIGHT_SIZE + 0)                ## L:385  |     25 | u8 ptrLightEnd = load(ACTIVE_LIGHT_SIZE);
  lsv $v17, 6, 6, $at                                ## L:367  |     26 | normMask.w = load(SCREEN_SCALE, 6).x;
  ori $t8, $zero, %lo(COLOR_AMBIENT)                 ## L:404  |     27 | u32 ptrAmbient = COLOR_AMBIENT;
  lsv $v17, 14, 6, $at                               ## L:368  |     28 | normMask.W = load(SCREEN_SCALE, 6).x;
  ori $at, $zero, %lo(VERT_CONSTS)                   ## L:371  |     29 | fogClampSlope.x = load(VERT_CONSTS, 0x08).x;
  andi $s6, $a2, 65535                               ## L:380  |     30 | u32 ptrBuffA = addressInOut & 0xFFFF;
  lsv $v15, 0, 8, $at                                ## L:371  |     31 | fogClampSlope.x = load(VERT_CONSTS, 0x08).x;
  ori $at, $zero, %lo(SCREEN_SCALE)                  ## L:372  |     32 | fogClampSlope.w = load(SCREEN_SCALE, 14).x;
  lsv $v15, 14, 14, $at                              ## L:373  |     33 | fogClampSlope.W = load(SCREEN_SCALE, 14).x;
  lsv $v15, 6, 14, $at                               ## L:372  |     34 | fogClampSlope.w = load(SCREEN_SCALE, 14).x;
  ori $at, $zero, %lo(SCREEN_OFFSET)                 ## L:377  |     35 | vec16<$v12> screenOffset = load(SCREEN_OFFSET).xyzwxyzw;
  ori $sp, $zero, %lo(SCREEN_SCALE)                  ## L:399  |     36 | u16 ptrScreenScale = SCREEN_SCALE;
  addiu $s5, $s6, 65500                              ## L:381  |     37 | u32 ptrBuffB = ptrBuffA - 36;
  sdv $v29, 0, 0, $s7                                ## L:407  |     38 | store(VTEMP.xyzw, ptr3dEnd, 0);
  ldv $v12, 8, 0, $at                                ## L:377  |     39 | vec16<$v12> screenOffset = load(SCREEN_OFFSET).xyzwxyzw;
  ldv $v12, 0, 0, $at                                ## L:377  |     40 | vec16<$v12> screenOffset = load(SCREEN_OFFSET).xyzwxyzw;
  ori $at, $zero, %lo(NORM_SCALE_W)                  ## L:378  |     41 | vec16<$v10> normScaleW = load(NORM_SCALE_W).xyzwxyzw;
  ldv $v10, 0, 0, $at                                ## L:378  |     42 | vec16<$v10> normScaleW = load(NORM_SCALE_W).xyzwxyzw;
  lbu $s1, %lo(FOG_STORE_OFFSET + 0)                 ## L:395  |     43 | u8 fogStoreOffset = load(FOG_STORE_OFFSET);
  addiu $s6, $s6, 65464                              ## L:396  |     44 | ptrBuffA -= 72;
  ldv $v10, 8, 0, $at                                ## L:378  |     45 | vec16<$v10> normScaleW = load(NORM_SCALE_W).xyzwxyzw;
  ori $at, $zero, %lo(UV_GEN_PARAMS)                 ## L:390  |     46 | uvGenArgs.XYZW = load(UV_GEN_PARAMS).xyzw;
  ldv $v09, 8, 0, $at                                ## L:390  |     47 | uvGenArgs.XYZW = load(UV_GEN_PARAMS).xyzw;
  ori $at, $zero, %lo(SCREEN_UVGEN_SCALE)            ## L:391  |     48 | uvGenArgs.W = load(SCREEN_UVGEN_SCALE).x;
  addiu $s2, $s2, %lo(LIGHT_DIR_COLOR)               ## L:386  |     49 | ptrLightEnd += LIGHT_DIR_COLOR;
  lsv $v09, 14, 0, $at                               ## L:391  |     50 | uvGenArgs.W = load(SCREEN_UVGEN_SCALE).x;
  ori $at, $zero, %lo(UV_GEN_PARAMS)                 ## L:392  |     51 | uvGenArgs.xy = load(UV_GEN_PARAMS).xy;
  llv $v09, 0, 0, $at                                ## L:392  |     52 | uvGenArgs.xy = load(UV_GEN_PARAMS).xy;
  beq $k0, $zero, LABEL_T3DCmd_VertLoad_0001         ## L:410  |     53 | if(isUnlit) {
  llv $v09, 4, 0, $at                                ## L:393  |     54 | uvGenArgs.zw = load(UV_GEN_PARAMS).xy;
  ori $s2, $zero, %lo(LIGHT_DIR_COLOR)               ## L:411  |     55 | ptrLightEnd = LIGHT_DIR_COLOR;
  or $t8, $zero, $s7                                 ## L:412  |     56 | ptrAmbient = ptr3dEnd;
  LABEL_T3DCmd_VertLoad_0001:
  jal DMAWaitIdle                                    ## L:423  |     57 | dma_await();
  lbu $s0, %lo(CLIP_CODE_ORG_ADDR + 0)               ## L:419  |     58 | u8<$s0> baseTileMask = load(CLIP_CODE_ORG_ADDR);
  lqv $v08, 0, 0, $s4                                ## L:426  |     59 | vec16<$v08> pos = load(prt3d, 0x00);
  vand $v07, $v17, $v08.h3                           ## L:428  |  ***63 | vec16<$v07> norm = normMask & pos.wwwwWWWW;
  j LOOP_START                                       ## L:435  |      ^ | goto LOOP_START;
  vmudn $v07, $v07, $v16.v                           ## L:429  | ****68 | norm *= normShift;
  LOOP_TRAIL:
  slv $v03, 0, 12, $s6                               ## L:439  |      1 | store(uv.xy, ptrBuffA, 0x0C);
  beq $s4, $s7, RSPQ_Loop                            ## L:441  |      2 | if(prt3d == ptr3dEnd)goto RSPQ_Loop;
  slv $v03, 4, 12, $s5                               ## L:440  |     *4 | store(uv.zw, ptrBuffB, 0x0C);
  LOOP_START:
  vmudn $v14, $v28, $v08.h0                          ## L:222  | ****************************************************************69 | out = mat0  * vec.xxxxXXXX;
  lhu $k1, %lo(VERTEX_FX_FUNC + 0)                   ## L:459  |      ^ | vertexFxFunc = load(VERTEX_FX_FUNC);
  vmadh $v13, $v27, $v08.h0                          ## L:222  |     70 | out = mat0  * vec.xxxxXXXX;
  vmadn $v14, $v26, $v08.h1                          ## L:223  |     71 | out = mat1 +* vec.yyyyYYYY;
  ori $s3, $zero, %lo(LIGHT_DIR_COLOR)               ## L:471  |      ^ | ptrLight = LIGHT_DIR_COLOR;
  vmadh $v13, $v25, $v08.h1                          ## L:223  |     72 | out = mat1 +* vec.yyyyYYYY;
  lpv $v02, 0, 8, $s3                                ## L:474  |      ^ | vec16<$v02> lightDirVec  = load_vec_s8(ptrLight, 8);
  vmadn $v14, $v24, $v08.h2                          ## L:224  |     73 | out = mat2 +* vec.zzzzZZZZ;
  lbu $a2, 19($s4)                                   ## L:452  |      ^ | baseTile = load(prt3d, 0x13);
  addiu $s5, $s5, 72                                 ## L:458  |     74 | ptrBuffB += 72;
  vmadh $v13, $v23, $v08.h2                          ## L:224  |      ^ | out = mat2 +* vec.zzzzZZZZ;
  vmadn $v14, $v22, $v30.e7                          ## L:225  |     75 | out = mat3 +* 1;
  addiu $s6, $s6, 72                                 ## L:457  |      ^ | ptrBuffA += 72;
  lbu $k0, 15($s3)                                   ## L:475  |     76 | u8 isPointLight = load(ptrLight, 15);
  vmadh $v13, $v21, $v30.e7                          ## L:225  |      ^ | out = mat3 +* 1;
  vmulf $v29, $v20, $v07.h0                          ## L:464  |     77 | VTEMP:sfract = matN0:sfract  * norm.xxxxXXXX;
  addu $fp, $s6, $s1                                 ## L:460  |      ^ | fogA = ptrBuffA + fogStoreOffset;
  luv $v11, 0, 0, $t8                                ## L:480  |     78 | lightColor = load_vec_u8(ptrAmbient, 0);
  vmacf $v29, $v19, $v07.h1                          ## L:465  |      ^ | VTEMP:sfract = matN1:sfract +* norm.yyyyYYYY;
  vmacf $v07, $v18, $v07.h2                          ## L:466  |     79 | norm         = matN2:sfract +* norm.zzzzZZZZ;
  or $t9, $zero, $zero                               ## L:455  |      ^ | u8<$t9> mvMatrixLoaded = 0;
  and $a2, $a2, $s0                                  ## L:453  |     80 | baseTile &= baseTileMask;
  vmudl $v06, $v14, $v10.v                           ## L:482  |      ^ | posClip = orgPosClip * normScaleW:ufract;
  vmadm $v05, $v13, $v10.v                           ## L:482  |     81 | posClip = orgPosClip * normScaleW:ufract;
  beq $s3, $s2, LABEL_T3DCmd_VertLoad_0003           ## L:484  |      ^ | if(ptrLight != ptrLightEnd)
  vmadn $v06, $v00, $v00                             ## L:482  |     82 | posClip = orgPosClip * normScaleW:ufract;
  LABEL_T3DCmd_VertLoad_0004:
  luv $v04, 0, 0, $s3                                ## L:489  |     83 | color = load_vec_u8(ptrLight);
  vmulf $v01, $v07, $v02.v                           ## L:488  |      ^ | vec16<$v01> lightDirScale = norm:sfract * lightDirVec:sfract;
  bne $k0, $zero, pointLight                         ## L:491  |     84 | if(isPointLight) {
  ori $ra, $zero, LABEL_T3DCmd_VertLoad_0006         ## L:965  |     85 | if(doMultiply) {
  LABEL_T3DCmd_VertLoad_0006:
  ori $ra, $zero, LABEL_T3DCmd_VertLoad_0007         ## L:966  |     96 | 
  vmudh $v29, $v11, $v30.e7                          ## L:500  |      ^ | VTEMP:sint = lightColor:sint * 1;
  vmacf $v29, $v04, $v01.h0                          ## L:501  |     97 | VTEMP = color:sfract +* lightDirScale:sfract.xxxxXXXX;
  addiu $s3, $s3, 16                                 ## L:505  |      ^ | ptrLight += 16;
  vmacf $v29, $v04, $v01.h1                          ## L:502  |     98 | VTEMP = color:sfract +* lightDirScale:sfract.yyyyYYYY;
  lbu $k0, 15($s3)                                   ## L:507  |      ^ | isPointLight =  load(ptrLight, 15);
  vmacf $v29, $v04, $v01.h2                          ## L:503  |     99 | VTEMP = color:sfract +* lightDirScale:sfract.zzzzZZZZ;
  beq $t9, $s3, loadCurrentMVPMat                    ## L:509  |      ^ | if(mvMatrixLoaded == ptrLight) { ## Args: $v27, $v25, $v23, $v21
  lpv $v02, 0, 8, $s3                                ## L:506  |   *101 | lightDirVec = load_vec_s8(ptrLight, 8);
  LABEL_T3DCmd_VertLoad_0007:
  bne $s3, $s2, LABEL_T3DCmd_VertLoad_0004           ## L:513  |    102 | lightColor = max(lightColor, VTEMP);
  vge $v11, $v11, $v29                               ## L:513  |   *104 | lightColor = max(lightColor, VTEMP);
  LABEL_T3DCmd_VertLoad_0003:
  vch $v29, $v13, $v13.h3                            ## L:524  |     94 | u32 rejCodes = clip(orgPosClip, orgPosClip.wwwwWWWW);
  sdv $v05, 0, 16, $s6                               ## L:553  |      ^ | store(posClip.xyzw, ptrBuffA, 0x10);
  luv $v04, 0, 16, $s4                               ## L:517  |     95 | color = load_vec_u8(prt3d, 0x10);
  vcl $v29, $v14, $v14.h3                            ## L:524  |      ^ | u32 rejCodes = clip(orgPosClip, orgPosClip.wwwwWWWW);
  cfc2 $t4, $vcc                                     ## L:524  |     96 | u32 rejCodes = clip(orgPosClip, orgPosClip.wwwwWWWW);
  vch $v29, $v05, $v13.h3                            ## L:525  |      ^ | u32 clipCodes = clip(posClip, orgPosClip.wwwwWWWW);
  ldv $v03, 0, 24, $s4                               ## L:590  |     97 | uv = load(prt3d, 0x18).xyzw;
  vrcph $v16.e3, $v05.e3                             ## L:558  |      ^ | invWRaw.w = invert_half(posClip).w;
  vcl $v29, $v06, $v14.h3                            ## L:525  |     98 | u32 clipCodes = clip(posClip, orgPosClip.wwwwWWWW);
  ldv $v13, 0, 0, $sp                                ## L:577  |      ^ | orgPosClip = load(ptrScreenScale).xyzwxyzw;
  vrcpl $v08.e3, $v06.e3                             ## L:558  |     99 | invWRaw.w = invert_half(posClip).w;
  srl $t5, $t4, 4                                    ## L:534  |      ^ | rejCodesB = rejCodes >> 4;
  andi $t6, $t4, 1803                                ## L:266  |    100 | res = clipCode & 0b0000'0111'0000'1011;
  vrcph $v16.e3, $v05.e7                             ## L:559  |      ^ | invWRaw.W = invert_half(posClip).W;
  vrcpl $v08.e7, $v06.e7                             ## L:559  |    101 | invWRaw.W = invert_half(posClip).W;
  cfc2 $t3, $vcc                                     ## L:525  |      ^ | u32 clipCodes = clip(posClip, orgPosClip.wwwwWWWW);
  ldv $v13, 8, 0, $sp                                ## L:577  |    102 | orgPosClip = load(ptrScreenScale).xyzwxyzw;
  vrcph $v16.e7, $v00.e7                             ## L:559  |      ^ | invWRaw.W = invert_half(posClip).W;
  vmudh $v29, $v12, $v30.e7                          ## L:541  |    103 | VTEMP:sint = screenOffset:sint * 1;
  ldv $v14, 8, 8, $sp                                ## L:577  |      ^ | orgPosClip = load(ptrScreenScale).xyzwxyzw;
  vmadn $v29, $v15, $v05.h2                          ## L:542  |    104 | VTEMP:sint = fogClampSlope:ufract +* posClip:sint.zzzzZZZZ;
  addiu $s4, $s4, 32                                 ## L:613  |      ^ | prt3d += 0x20;
  vmadh $v01, $v17, $v05.h2                          ## L:543  |    105 | vec16<$v01> fogV = normMask:sint +* posClip:sint.zzzzZZZZ;
  andi $k0, $t3, 771                                 ## L:256  |      ^ | res = clipCode & 0b0000'0011'0000'0011;
  srl $t2, $k0, 5                                    ## L:257  |    106 | u32 tmp = res >> 5;
  vmudl $v02, $v06, $v08.h3                          ## L:563  |      ^ | invW:sfract = posClip * invWRaw.wwwwWWWW;
  vmadm $v02, $v05, $v08.h3                          ## L:563  |    107 | invW:sfract = posClip * invWRaw.wwwwWWWW;
  andi $t5, $t5, 1803                                ## L:266  |      ^ | res = clipCode & 0b0000'0111'0000'1011;
  vmadn $v02, $v06, $v16.h3                          ## L:563  |    108 | invW:sfract = posClip * invWRaw.wwwwWWWW;
  or $k0, $k0, $t2                                   ## L:258  |      ^ | res |= tmp;
  srl $t7, $t3, 4                                    ## L:527  |    109 | clipCodeB = clipCodes >> 4;
  vlt $v01, $v01, $v15.e0                            ## L:544  |      ^ | fogV = min(fogV, fogClampSlope.xxxxxxxx);
  andi $t7, $t7, 771                                 ## L:256  |    110 | res = clipCode & 0b0000'0011'0000'0011;
  srl $t2, $t7, 5                                    ## L:257  |    111 | u32 tmp = res >> 5;
  TAG_LightMul: vmulf $v04, $v04, $v11.v                           ## L:549  |      ^ | color:sfract *= lightColor:ufract;
  vsubc $v29, $v10, $v02.h3                          ## L:567  |    112 | VTEMP = normScaleW:ufract - invW:ufract.wwwwWWWW;
  or $t7, $t7, $t2                                   ## L:258  |      ^ | res |= tmp;
  srl $t2, $t6, 4                                    ## L:267  |    113 | u32 tmp = res >> 4;
  vaddc $v02, $v08, $v08.v                           ## L:568  |      ^ | invW = invWRaw + invWRaw;
  sdv $v06, 8, 24, $s5                               ## L:554  |    114 | store(posClip.XYZW, ptrBuffB, 0x10);
  vadd $v11, $v16, $v16.v                            ## L:568  |      ^ | invW = invWRaw + invWRaw;
  nor $t6, $t6, $t2                                  ## L:268  |    115 | res = res ~| tmp;
  vmudm $v04, $v04, $v31.e6                          ## L:550  |      ^ | color >>= 7;
  srl $t2, $t5, 4                                    ## L:267  |    116 | u32 tmp = res >> 4;
  or $t7, $t7, $a2                                   ## L:532  |    117 | clipCodeB |= baseTile;
  vmudl $v02, $v02, $v29.h2                          ## L:569  |      ^ | invW *= VTEMP:ufract.zzzzZZZZ;
  vmadm $v11, $v11, $v29.h2                          ## L:569  |    118 | invW *= VTEMP:ufract.zzzzZZZZ;
  ldv $v14, 0, 8, $sp                                ## L:577  |      ^ | orgPosClip = load(ptrScreenScale).xyzwxyzw;
  sdv $v05, 8, 16, $s5                               ## L:554  |    119 | store(posClip.XYZW, ptrBuffB, 0x10);
  vmadn $v02, $v00, $v00                             ## L:569  |      ^ | invW *= VTEMP:ufract.zzzzZZZZ;
  nor $t5, $t5, $t2                                  ## L:268  |    120 | res = res ~| tmp;
  sb $t6, 7($s6)                                     ## L:601  |    121 | store(rejCodesA:u8, ptrBuffA, 0x07);
  ssv $v11, 6, 32, $s6                               ## L:571  |    122 | store(invW.w, ptrBuffA, 0x20);
  vmudh $v04, $v04, $v09.e6                          ## L:551  |      ^ | color:sint *= uvGenArgs:sint.Z;
  vmudl $v29, $v06, $v02.h3                          ## L:575  |    123 | invW = posClip * invW.wwwwWWWW;
  ssv $v02, 6, 34, $s6                               ## L:571  |      ^ | store(invW.w, ptrBuffA, 0x20);
  vmadm $v29, $v05, $v02.h3                          ## L:575  |    124 | invW = posClip * invW.wwwwWWWW;
  ssv $v02, 14, 34, $s5                              ## L:572  |      ^ | store(invW.W, ptrBuffB, 0x20);
  vmadn $v02, $v06, $v11.h3                          ## L:575  |    125 | invW = posClip * invW.wwwwWWWW;
  ssv $v11, 14, 32, $s5                              ## L:572  |      ^ | store(invW.W, ptrBuffB, 0x20);
  suv $v04, 4, 8, $s5                                ## L:584  |    126 | @Barrier("color-fog-b") store_vec_u8(color.X, ptrBuffB, 0x08); ## Barrier: 0x2
  vmadh $v11, $v05, $v11.h3                          ## L:575  |      ^ | invW = posClip * invW.wwwwWWWW;
  lqv $v08, 0, 0, $s4                                ## L:608  |    127 | pos = load(prt3d, 0x20);
  or $k0, $k0, $a2                                   ## L:531  |   *129 | clipCodeA |= baseTile;
  vmudl $v05, $v02, $v14.v                           ## L:578  |      ^ | posClip = invW * orgPosClip;
  vmadm $v05, $v11, $v14.v                           ## L:578  |    130 | posClip = invW * orgPosClip;
  sdv $v06, 0, 24, $s6                               ## L:553  |      ^ | store(posClip.xyzw, ptrBuffA, 0x10);
  sb $t5, 7($s5)                                     ## L:604  |    131 | store(rejCodesB:u8, ptrBuffB, 0x07);
  vmadn $v06, $v02, $v13.v                           ## L:578  |      ^ | posClip = invW * orgPosClip;
  suv $v04, 0, 8, $s6                                ## L:583  |    132 | @Barrier("color-fog-a") store_vec_u8(color.x, ptrBuffA, 0x08); ## Barrier: 0x1
  vmadh $v05, $v11, $v13.v                           ## L:578  |      ^ | posClip = invW * orgPosClip;
  sbv $v01, 15, 36, $fp                              ## L:587  |    133 | @Barrier("color-fog-b") store_byte_lo(fogV.W, fogA, 36); ## Barrier: 0x2
  vmadh $v05, $v12, $v30.e7                          ## L:579  |      ^ | posClip:sint = screenOffset:sint +* 1;
  sb $t7, 6($s5)                                     ## L:603  |    134 | store(clipCodeB:u8, ptrBuffB, 0x06);
  vor $v11, $v00, $v07                               ## L:609  |      ^ | vec16<$v11> oldNorm = norm;
  sbv $v01, 7, 0, $fp                                ## L:586  |    135 | @Barrier("color-fog-a") store_byte_lo(fogV.w, fogA); ## Barrier: 0x1
  vand $v07, $v17, $v08.h3                           ## L:610  |      ^ | norm = normMask & pos.wwwwWWWW;
  sb $k0, 6($s6)                                     ## L:600  |    136 | store(clipCodeA:u8, ptrBuffA, 0x06);
  slv $v05, 8, 0, $s5                                ## L:597  |    137 | store(posClip:sint.XY, ptrBuffB, 0x00);
  vaddc $v03, $v03, $v09.v                           ## L:606  |      ^ | uv += uvGenArgs;
  ssv $v05, 12, 4, $s5                               ## L:598  |    138 | store(posClip:sint.Z, ptrBuffB, 0x04);
  ssv $v05, 4, 4, $s6                                ## L:595  |    139 | store(posClip:sint.z, ptrBuffA, 0x04);
  vmudn $v07, $v07, $v16.v                           ## L:611  |      ^ | norm *= normShift;
  jal $k1                                            ## L:615  |    140 | vertexFxFunc();
  slv $v05, 0, 0, $s6                                ## L:594  |    141 | store(posClip:sint.xy, ptrBuffA, 0x00);
VertexFX_Spherical:
  ## hot-path cycles: 34
  vge $v05, $v05, $v00.e0                            ## L:644  |      ^ | posClipInt = posClipInt >= 0;
  vsubc $v04, $v05, $v12.v                           ## L:645  |   ***5 | uvOffsetFactor = posClipInt - screenOffset;
  vlt $v04, $v04, $v12                               ## L:646  |   ***9 | uvOffsetFactor = uvOffsetFactor < screenOffset;
  vmulf $v03, $v11, $v09.v                           ## L:647  |     10 | uv:sfract = normal * uvGenArgs;
  vmudn $v04, $v04, $v09.e7                          ## L:649  |   **13 | uvOffsetFactor *= uvGenArgs.W;
  vaddc $v03, $v03, $v09.e0                          ## L:653  |     14 | uv += uvGenArgs.x;
  vmulf $v04, $v04, $v11.h2                          ## L:650  |   **17 | uvOffsetFactor:sfract *= normal.zzzzZZZZ;
  vmulf $v04, $v04, $v09.e0                          ## L:651  |  ***21 | uvOffsetFactor:sfract *= uvGenArgs.x;
  vaddc $v03, $v03, $v04.v                           ## L:654  |  ***25 | uv += uvOffsetFactor;
  slv $v03, 0, 12, $s6                               ## L:656  |  ***29 | store(uv.xy, ptrBuffA, 0x0C);
  bne $s4, $s7, LOOP_START                           ## L:622  |     30 | if(prt3d == ptr3dEnd)goto RSPQ_Loop;
  slv $v03, 8, 12, $s5                               ## L:657  |     31 | store(uv.XY, ptrBuffB, 0x0C);
  j RSPQ_Loop                                        ## L:622  |     32 | if(prt3d == ptr3dEnd)goto RSPQ_Loop;
VertexFX_CelShadeColor:
  ## hot-path cycles: 11
  vge $v04, $v04, $v04.h1                            ## L:660  |      ^ | color = max(color, color.yyyyYYYY);
  vge $v04, $v04, $v04.h2                            ## L:661  |   ***5 | color = max(color, color.zzzzZZZZ);
  vmov $v03.e0, $v04.e0                              ## L:662  |   ***9 | uv.x = color.x;
  j LOOP_TRAIL                                       ## L:664  |      ^ | goto LOOP_TRAIL;
  vmov $v03.e2, $v04.e4                              ## L:663  |    *11 | uv.z = color.X;
VertexFX_CelShadeAlpha:
  ## hot-path cycles: 3
  vmov $v03.e0, $v04.e3                              ## L:673  |      ^ | uv.x = color.w;
  j LOOP_TRAIL                                       ## L:676  |      ^ | goto LOOP_TRAIL;
  vmov $v03.e2, $v04.e7                              ## L:674  |     *3 | uv.z = color.W;
VertexFX_Outline:
  ## hot-path cycles: 11
  vmulf $v29, $v11, $v09.v                           ## L:681  |      ^ | VTEMP = normal:sfract * uvGenArgs;
  vmadh $v05, $v05, $v30.e7                          ## L:682  |      2 | posClipInt:sint = posClipInt:sint +* 1;
  slv $v05, 0, 0, $s6                                ## L:687  |   ***6 | store(posClipInt.xy, ptrBuffA, 0x00);
  bne $s4, $s7, LOOP_START                           ## L:609  |      7 | if(prt3d == ptr3dEnd)goto RSPQ_Loop;
  slv $v05, 8, 0, $s5                                ## L:688  |      8 | store(posClipInt.XY, ptrBuffB, 0x00);
  j RSPQ_Loop                                        ## L:609  |      9 | if(prt3d == ptr3dEnd)goto RSPQ_Loop;
  nop                                                ## L:609  |    *11 | if(prt3d == ptr3dEnd)goto RSPQ_Loop;
pointLight:
  ## hot-path cycles: 89
  bne $t9, $zero, LABEL_pointLight_000A              ## L:719  |      ^ | if(!mvMatrixLoaded) {
  lhu $t7, 14($s3)                                   ## L:718  |      2 | lightSize:u16 = load(ptrLight, 14);
  ori $at, $zero, %lo(MATRIX_MV)                     ## L:273  |      3 | mat0 = load(MATRIX_MV, 0x00).xyzwxyzw;
  ldv $v27, 0, 0, $at                                ## L:273  |      4 | mat0 = load(MATRIX_MV, 0x00).xyzwxyzw;
  ldv $v27, 8, 0, $at                                ## L:273  |      5 | mat0 = load(MATRIX_MV, 0x00).xyzwxyzw;
  ldv $v28, 0, 8, $at                                ## L:273  |      6 | mat0 = load(MATRIX_MV, 0x00).xyzwxyzw;
  ldv $v28, 8, 8, $at                                ## L:273  |      7 | mat0 = load(MATRIX_MV, 0x00).xyzwxyzw;
  ldv $v25, 0, 16, $at                               ## L:274  |      8 | mat1 = load(MATRIX_MV, 0x10).xyzwxyzw;
  ldv $v25, 8, 16, $at                               ## L:274  |      9 | mat1 = load(MATRIX_MV, 0x10).xyzwxyzw;
  ldv $v26, 0, 24, $at                               ## L:274  |     10 | mat1 = load(MATRIX_MV, 0x10).xyzwxyzw;
  ldv $v26, 8, 24, $at                               ## L:274  |     11 | mat1 = load(MATRIX_MV, 0x10).xyzwxyzw;
  ldv $v23, 8, 32, $at                               ## L:275  |     12 | mat2 = load(MATRIX_MV, 0x20).xyzwxyzw;
  ldv $v24, 8, 40, $at                               ## L:275  |     13 | mat2 = load(MATRIX_MV, 0x20).xyzwxyzw;
  ldv $v21, 8, 48, $at                               ## L:276  |     14 | mat3 = load(MATRIX_MV, 0x30).xyzwxyzw;
  ldv $v22, 8, 56, $at                               ## L:276  |     15 | mat3 = load(MATRIX_MV, 0x30).xyzwxyzw;
  vmudn $v28, $v28, $v08.h0                          ## L:222  |      ^ | out = mat0  * vec.xxxxXXXX;
  ldv $v24, 0, 40, $at                               ## L:275  |     16 | mat2 = load(MATRIX_MV, 0x20).xyzwxyzw;
  vmadh $v27, $v27, $v08.h0                          ## L:222  |      ^ | out = mat0  * vec.xxxxXXXX;
  ldv $v23, 0, 32, $at                               ## L:275  |     17 | mat2 = load(MATRIX_MV, 0x20).xyzwxyzw;
  vmadn $v28, $v26, $v08.h1                          ## L:223  |      ^ | out = mat1 +* vec.yyyyYYYY;
  ldv $v22, 0, 56, $at                               ## L:276  |     18 | mat3 = load(MATRIX_MV, 0x30).xyzwxyzw;
  ldv $v21, 0, 48, $at                               ## L:276  |     19 | mat3 = load(MATRIX_MV, 0x30).xyzwxyzw;
  vmadh $v27, $v25, $v08.h1                          ## L:223  |      ^ | out = mat1 +* vec.yyyyYYYY;
  vmadn $v28, $v24, $v08.h2                          ## L:224  |     20 | out = mat2 +* vec.zzzzZZZZ;
  vmadh $v27, $v23, $v08.h2                          ## L:224  |     21 | out = mat2 +* vec.zzzzZZZZ;
  vmadn $v28, $v22, $v30.e7                          ## L:225  |     22 | out = mat3 +* 1;
  vmadh $v27, $v21, $v30.e7                          ## L:225  |     23 | out = mat3 +* 1;
  vmudl $v28, $v28, $v31.e3                          ## L:725  |   **26 | vertPos >>= 4;
  or $t9, $zero, $s2                                 ## L:726  |      ^ | mvMatrixLoaded = ptrLightEnd;
  vmadm $v27, $v27, $v31.e3                          ## L:725  |     27 | vertPos >>= 4;
  vmadn $v28, $v00, $v00                             ## L:725  |     28 | vertPos >>= 4;
  LABEL_pointLight_000A:
  ldv $v23, 0, 8, $s3                                ## L:733  |      ^ | ptPos:sint.xyzw = load(ptrLight, 8).xyzw;
  ldv $v23, 8, 8, $s3                                ## L:734  |     29 | ptPos:sint.XYZW = load(ptrLight, 8).xyzw;
  vmudm $v23, $v23, $v31.e5                          ## L:736  |  ***33 | ptPos = ptPos:sint >> 6;
  vmadn $v24, $v00, $v00                             ## L:736  |     34 | ptPos = ptPos:sint >> 6;
  vsubc $v24, $v24, $v28.v                           ## L:737  |  ***38 | ptPos = ptPos - vertPos;
  vsub $v23, $v23, $v27.v                            ## L:737  |     39 | ptPos = ptPos - vertPos;
  vmudl $v21, $v24, $v24.v                           ## L:740  |   **42 | lightVertDot = ptPos * ptPos;
  vmadm $v21, $v23, $v24.v                           ## L:740  |     43 | lightVertDot = ptPos * ptPos;
  vmadn $v22, $v24, $v23.v                           ## L:740  |     44 | lightVertDot = ptPos * ptPos;
  vmadh $v21, $v23, $v23.v                           ## L:740  |     45 | lightVertDot = ptPos * ptPos;
  vaddc $v26, $v22, $v22.h1                          ## L:741  |   **48 | mat1         = lightVertDot + lightVertDot.yyyyYYYY;
  andi $t7, $t7, 32767                               ## L:729  |      ^ | lightSize &= 0x7FFF;
  vadd $v25, $v21, $v21.h1                           ## L:741  |     49 | mat1         = lightVertDot + lightVertDot.yyyyYYYY;
  vaddc $v22, $v22, $v26.h2                          ## L:742  |   **52 | lightVertDot = lightVertDot + mat1.zzzzZZZZ;
  sll $t7, $t7, 16                                   ## L:730  |      ^ | lightSize <<= 16;
  vadd $v21, $v21, $v25.h2                           ## L:742  |     53 | lightVertDot = lightVertDot + mat1.zzzzZZZZ;
  mtc2 $t7, $v26.e3                                  ## L:744  |      ^ | mat1.w = lightSize;
  srl $at, $t7, 16                                   ## L:744  |     54 | mat1.w = lightSize;
  mtc2 $at, $v25.e3                                  ## L:744  |   **57 | mat1.w = lightSize;
  vrsqh $v21.e0, $v21.e0                             ## L:750  |      ^ | lightVertDot.x = invert_half_sqrt(lightVertDot).x;
  lbu $t7, 14($s3)                                   ## L:746  |     58 | lightSize:u8 = load(ptrLight, 14);
  vrsql $v22.e0, $v22.e0                             ## L:750  |      ^ | lightVertDot.x = invert_half_sqrt(lightVertDot).x;
  vrsqh $v21.e0, $v21.e4                             ## L:751  |   **61 | lightVertDot.X = invert_half_sqrt(lightVertDot).X;
  vrsql $v22.e4, $v22.e4                             ## L:751  |     62 | lightVertDot.X = invert_half_sqrt(lightVertDot).X;
  vrsqh $v21.e4, $v00.e0                             ## L:751  |     63 | lightVertDot.X = invert_half_sqrt(lightVertDot).X;
  vmudl $v01, $v22, $v26.e3                          ## L:752  |   **66 | lightRes = lightVertDot * mat1.w;
  sra $t7, $t7, 7                                    ## L:747  |      ^ | lightSize >>= 7;
  vmadm $v01, $v21, $v26.e3                          ## L:752  |     67 | lightRes = lightVertDot * mat1.w;
  vmadn $v01, $v22, $v25.e3                          ## L:752  |     68 | lightRes = lightVertDot * mat1.w;
  bne $t7, $zero, LABEL_pointLight_000B              ## L:754  |      ^ | if(!lightSize) {
  vmadh $v01, $v21, $v25.e3                          ## L:752  |     69 | lightRes = lightVertDot * mat1.w;
  vmudn $v22, $v22, $v31.e7                          ## L:757  |     70 | lightVertDot *= 256;
  vmadh $v21, $v21, $v31.e7                          ## L:757  |     71 | lightVertDot *= 256;
  vmulf $v01, $v01, $v01.v                           ## L:759  |    *73 | lightRes:sfract *= lightRes:sfract;
  vmudl $v08, $v24, $v22.h0                          ## L:761  |     74 | pos:sint = ptPos * lightVertDot.xxxxXXXX;
  vmadm $v08, $v23, $v22.h0                          ## L:761  |     75 | pos:sint = ptPos * lightVertDot.xxxxXXXX;
  vmadn $v08, $v24, $v21.h0                          ## L:761  |     76 | pos:sint = ptPos * lightVertDot.xxxxXXXX;
  vmadh $v08, $v23, $v21.h0                          ## L:761  |     77 | pos:sint = ptPos * lightVertDot.xxxxXXXX;
  vmulf $v08, $v08, $v01.h0                          ## L:762  |  ***81 | pos:sfract *= lightRes:sfract.xxxxXXXX;
  beq $zero, $zero, LABEL_pointLight_000C            ## L:765  |      ^ | lightRes = pos:sfract * norm:sfract;
  vmulf $v01, $v08, $v07.v                           ## L:765  | ****86 | lightRes = pos:sfract * norm:sfract;
  LABEL_pointLight_000B:
  vmulf $v01, $v01, $v01.v                           ## L:768  |      1 | lightRes:sfract *= lightRes:sfract;
  vmov $v01.e6, $v00.e0                              ## L:770  |      2 | lightRes.Y = 0; lightRes.Z = 0;
  vmov $v01.e2, $v00.e0                              ## L:769  |      3 | lightRes.y = 0; lightRes.z = 0;
  vmov $v01.e5, $v00.e0                              ## L:770  |      4 | lightRes.Y = 0; lightRes.Z = 0;
  vmov $v01.e1, $v00.e0                              ## L:769  |      5 | lightRes.y = 0; lightRes.z = 0;
  LABEL_pointLight_000C:
  jr $ra                                             ## L:771  | *********************************************************************************87 | }
loadCurrentMVPMat:
  ori $at, $zero, %lo(MATRIX_MVP)
  ldv $v28, 8, 8, $at
  ldv $v22, 8, 56, $at
  ldv $v28, 0, 8, $at
  ldv $v25, 8, 16, $at
  ldv $v22, 0, 56, $at
  ldv $v21, 0, 48, $at
  ldv $v23, 0, 32, $at
  ldv $v24, 8, 40, $at
  ldv $v23, 8, 32, $at
  ldv $v26, 8, 24, $at
  ldv $v27, 0, 0, $at
  ldv $v24, 0, 40, $at
  ldv $v27, 8, 0, $at
  ldv $v26, 0, 24, $at
  ldv $v25, 0, 16, $at
  jr $ra
  ldv $v21, 8, 48, $at
.align 3
T3DCmd_SetScreenSize:
  ## hot-path cycles: 14
  lw $t5, %lo(RSPQ_DMEM_BUFFER  -4)($gp)             
  lw $t4, %lo(RSPQ_DMEM_BUFFER  -8)($gp)             
  srl $s7, $a3, 16                                   ## L:792  |      3 | u32 zScaleInt = depthAndWScale >> 16;
  srl $s5, $a0, 8                                    ## L:802  |      4 | u16 uvgenScaleFactor = guardBandFactor >> 8;
  sh $s7, %lo(4 + SCREEN_SCALE)($zero)               ## L:793  |      5 | store(zScaleInt:u16, SCREEN_SCALE, 0x04);
  srl $s6, $t5, 16                                   ## L:797  |      6 | u32 zScaleFrac = depthScaleFrac >> 16;
  sw $a1, %lo(0 + SCREEN_OFFSET)($zero)              ## L:795  |      7 | store(screenOffsetXY, SCREEN_OFFSET, 0x00);
  sw $t4, %lo(8 + SCREEN_SCALE)($zero)               ## L:796  |      8 | store(screenScaleXYFrac, SCREEN_SCALE, 0x08);
  sh $s6, %lo(12 + SCREEN_SCALE)($zero)              ## L:798  |      9 | store(zScaleFrac:u16, SCREEN_SCALE, 0x0C);
  sh $a3, %lo(6 + NORM_SCALE_W)($zero)               ## L:800  |     10 | store(depthAndWScale:s16, NORM_SCALE_W, 6);
  sh $s5, %lo(SCREEN_UVGEN_SCALE)($zero)             ## L:803  |     11 | store(uvgenScaleFactor, SCREEN_UVGEN_SCALE);
  j RSPQ_Loop                                        ## L:804  |     12 | 
  sw $a2, %lo(0 + SCREEN_SCALE)($zero)               ## L:794  |    *14 | store(screenScaleXY, SCREEN_SCALE, 0x00);
T3DCmd_SetFogState:
  j RSPQ_Loop
  sb $a0, %lo(FOG_STORE_OFFSET)($zero)
T3DCmd_LightSet:
  beq $a2, $zero, LABEL_000A
  sw $a1, 0($a0)
  sw $a3, 12($a0)
  sw $a2, 8($a0)
  LABEL_000A:
  j RSPQ_Loop
  sw $a1, 4($a0)
T3DCmd_RenderMode:
  lbu $s7, %lo(RDPQ_OTHER_MODES + 0)
  sb $a0, %lo(FACE_CULLING)($zero)
  andi $s7, $s7, 56
  or $a1, $a1, $s7
  j RSPQ_Loop
  sw $a1, %lo(TRI_COMMAND)($zero)
mulMat4Mat4:
  ldv $v01, 0, 0, $s3
  ldv $v10, 0, 8, $s4
  ldv $v02, 0, 8, $s3
  ldv $v09, 0, 0, $s4
  ldv $v02, 8, 8, $s3
  ldv $v10, 8, 24, $s4
  ldv $v01, 8, 0, $s3
  ldv $v09, 8, 16, $s4
  ldv $v03, 0, 16, $s3
  ldv $v05, 0, 32, $s3
  vmudl $v29, $v02, $v10.h0
  ldv $v04, 0, 24, $s3
  ldv $v06, 0, 40, $s3
  ldv $v06, 8, 40, $s3
  ldv $v04, 8, 24, $s3
  vmadm $v29, $v01, $v10.h0
  ldv $v03, 8, 16, $s3
  vmadn $v14, $v02, $v09.h0
  ldv $v07, 0, 48, $s3
  ldv $v08, 0, 56, $s3
  vmadh $v13, $v01, $v09.h0
  vmadl $v29, $v04, $v10.h1
  ldv $v05, 8, 32, $s3
  vmadm $v29, $v03, $v10.h1
  ldv $v11, 0, 32, $s4
  ldv $v12, 0, 40, $s4
  vmadn $v14, $v04, $v09.h1
  vmadh $v13, $v03, $v09.h1
  ldv $v08, 8, 56, $s3
  vmadl $v29, $v06, $v10.h2
  ldv $v12, 8, 56, $s4
  ldv $v07, 8, 48, $s3
  vmadm $v29, $v05, $v10.h2
  vmadn $v14, $v06, $v09.h2
  ldv $v11, 8, 48, $s4
  vmadh $v13, $v05, $v09.h2
  vmadl $v29, $v08, $v10.h3
  vmadm $v29, $v07, $v10.h3
  vmadn $v10, $v08, $v09.h3
  vmadh $v09, $v07, $v09.h3
  vmudl $v29, $v02, $v12.h0
  vmadm $v29, $v01, $v12.h0
  vmadn $v14, $v02, $v11.h0
  vmadh $v13, $v01, $v11.h0
  vmadl $v29, $v04, $v12.h1
  vmadm $v29, $v03, $v12.h1
  sdv $v09, 0, 0, $s2
  vmadn $v14, $v04, $v11.h1
  vmadh $v13, $v03, $v11.h1
  vmadl $v29, $v06, $v12.h2
  sdv $v10, 8, 24, $s2
  sdv $v09, 8, 16, $s2
  vmadm $v29, $v05, $v12.h2
  vmadn $v14, $v06, $v11.h2
  vmadh $v13, $v05, $v11.h2
  vmadl $v29, $v08, $v12.h3
  vmadm $v29, $v07, $v12.h3
  vmadn $v12, $v08, $v11.h3
  vmadh $v11, $v07, $v11.h3
  sdv $v10, 0, 8, $s2
  sdv $v12, 0, 40, $s2
  sdv $v11, 0, 32, $s2
  sdv $v12, 8, 56, $s2
  jr $ra
  sdv $v11, 8, 48, $s2
normalizeMatrixVector:
  ldv $v02, 0, 8, $s4
  ldv $v01, 0, 0, $s4
  vmudl $v29, $v02, $v02.v
  vmadm $v29, $v01, $v02.v
  vmadn $v04, $v02, $v01.v
  addiu $s4, $s4, 16
  vmadh $v03, $v01, $v01.v
  vaddc $v06, $v04, $v04.h1
  vadd $v05, $v03, $v03.h1
  vaddc $v04, $v04, $v06.h2
  vadd $v03, $v03, $v05.h2
  vrsqh $v03.e3, $v03.e0
  vrsql $v04.e3, $v04.e0
  vrsqh $v03.e3, $v00.e0
  vmudl $v04, $v04, $v30.e0
  vmadm $v03, $v03, $v30.e0
  vmadn $v04, $v00, $v00
  vmudl $v29, $v02, $v04.h3
  vmadm $v29, $v01, $v04.h3
  vmadn $v02, $v02, $v03.h3
  vmadh $v01, $v01, $v03.h3
  vadd $v02, $v02, $v02.v
  sdv $v02, 0, 0, $t1
  jr $ra
  addiu $t1, $t1, 8
T3DCmd_MatrixStack:
  andi $s7, $a0, 1
  andi $s6, $a0, 2
  lh $a0, %lo(RSPQ_DMEM_BUFFER  -7)($gp)
  lw $s5, %lo(MATRIX_STACK_PTR + 0)
  addu $s5, $s5, $a0
  bne $s6, $zero, RSPQ_Loop
  sw $s5, %lo(MATRIX_STACK_PTR)($zero)
  srl $s3, $a1, 24
  lw $s3, %lo(SEGMENT_TABLE)($s3)
  addu $a1, $a1, $s3
  bgez $a0, LABEL_000C
  ori $s4, $zero, %lo(MATRIX_MV)
  or $a1, $zero, $s5
  LABEL_000C:
  lui $at, 0xFF
  ori $at, $at, 0xFFFF
  ori $t0, $zero, 63
  addiu $t2, $zero, 12
  jal DMAExec ## Args: $t0, $t1, $s0, $s4, $t2
  and $s0, $a1, $at
  beq $s7, $zero, LABEL_000D
  ori $t1, $zero, %lo(MATRIX_NORMAL)
  addiu $s0, $s5, 65472
  ori $t0, $zero, 63
  addiu $t2, $zero, 12
  jal DMAExec ## Args: $t0, $t1, $s0, $s4, $t2
  ori $s4, $zero, %lo(CLIP_BUFFER_RESULT)
  ori $s3, $zero, %lo(CLIP_BUFFER_RESULT)
  ori $s4, $zero, %lo(MATRIX_MV)
  jal mulMat4Mat4 ## Args: $s2, $s3, $s4
  ori $s2, $zero, %lo(MATRIX_MV)
  LABEL_000D:
  ori $t0, $zero, 63
  addiu $t2, $zero, -32756
  jal DMAExec ## Args: $t0, $t1, $s0, $s4, $t2
  or $s0, $zero, $s5
  jal normalizeMatrixVector ## Args: $s4, $t1
  ori $s2, $zero, %lo(MATRIX_MVP)
  jal normalizeMatrixVector ## Args: $s4, $t1
  ori $s3, $zero, %lo(MATRIX_PROJ)
  jal normalizeMatrixVector ## Args: $s4, $t1
  nop
  ori $ra, $zero, %lo(RSPQ_Loop)
  j mulMat4Mat4 ## Args: $s2, $s3, $s4
  ori $s4, $zero, %lo(MATRIX_MV)
T3DCmd_MatProjectionSet:
  addiu $t2, $zero, 12
  ori $t0, $zero, 63
  or $s0, $zero, $a0
  j DMAExec ## Args: $t0, $t1, $s0, $s4, $t2
  ori $s4, $zero, %lo(MATRIX_PROJ)
T3DCmd_SetWord:
  andi $s7, $a0, 32768
  bne $s7, $zero, RSPQ_Loop
  sh $a1, ($a0)
  j RSPQ_Loop
  sw $a1, ($a0)
  RDPQ_Triangle_Clip:
  sh $ra, %lo(CLIP_RA)
  jal RDPQ_Triangle_Send_End
  sh $s4, %lo(18 + RSPQ_SCRATCH_MEM)($zero)
  j CLIPPING_CODE_TARGET
  ori $s4, $zero, %lo(CLIPPING_CODE_TARGET)
T3DCmd_TriDraw_Strip:
  LABEL_T3DCmd_TriDraw_Strip_0014:
  mfc0 $ra, COP0_DMA_BUSY                            ## L:1047 |      1 | RA = get_dma_busy();
  andi $t0, $a1, 65535                               ## L:1048 |      2 | copySize = countDmem & 0xFFFF;
  sra $s4, $a1, 16                                   ## L:1049 |      3 | prtDmem = countDmem >> 16;
  bne $ra, $zero, LABEL_T3DCmd_TriDraw_Strip_0014    ## L:1050 |      4 | prtDmemEnd = prtDmem + copySize;
  addu $s2, $s4, $t0                                 ## L:1050 |     *6 | prtDmemEnd = prtDmem + copySize;
  LABEL_T3DCmd_TriDraw_Strip_0015:
  mtc0 $s4, COP0_DMA_SPADDR                          ## L:223  |      7 | @Barrier("DMA") set_dma_addr_rsp(addrDMEM); ## Barrier: 0x1
  mtc0 $a0, COP0_DMA_RAMADDR                         ## L:224  |      8 | @Barrier("DMA") set_dma_addr_rdram(addrRDRAM); ## Barrier: 0x1
  mtc0 $t0, COP0_DMA_READ                            ## L:225  |   **11 | @Barrier("DMA") set_dma_read(size); ## Barrier: 0x1
  T3DCmd_TriDraw_Strip_PostDMA:
  addiu $s2, $s2, 65533                              ## L:1065 |     12 | prtDmemEnd -= 3;
  addiu $s4, $s4, 65534                              ## L:1071 |     13 | prtDmem -= 2;
  LABEL_T3DCmd_TriDraw_Strip_0016:
  mfc0 $v1, COP0_DMA_BUSY                            ## L:1074 |     14 | vertAddr = get_dma_busy();
  bne $v1, $zero, LABEL_T3DCmd_TriDraw_Strip_0016    ## L:1074 |   **17 | vertAddr = get_dma_busy();
  nop                                                ## L:1074 |    *19 | vertAddr = get_dma_busy();
  STRIP_LOOP_NEW:
  lbu $v0, %lo(FACE_CULLING + 0)                     ## L:1078 |     20 | faceCull = load(FACE_CULLING);
  addiu $s4, $s4, 2                                  ## L:1079 |     21 | prtDmem += 2;
  STRIP_LOOP_NEXT:
  beq $s4, $s2, STRIP_LOOP_END                       ## L:1082 |     22 | if(prtDmem == prtDmemEnd)goto STRIP_LOOP_END;
  xori $v0, $v0, 1                                   ## L:1081 |    *24 | faceCull ^= 1;
  lh $a1, 4($s4)                                     ## L:1085 |     25 | idx1:s16 = load(prtDmem, 4);
  lhu $a0, 2($s4)                                    ## L:1084 |     26 | idx0     = load(prtDmem, 2);
  lhu $a2, 0($s4)                                    ## L:1086 |     27 | idx2     = load(prtDmem, 0);
  bltz $a1, STRIP_LOOP_NEW                           ## L:1089 |     28 | if(idx1:s16 < 0)goto STRIP_LOOP_NEW;
  addiu $s4, $s4, 2                                  ## L:1088 |    *30 | prtDmem += 2;
  j RDPQ_Triangle_Send_Async                         ## L:1093 |     31 | goto RDPQ_Triangle_Send_Async;
  ori $ra, $zero, %lo(STRIP_LOOP_NEXT)               ## L:1092 |    *33 | RA = STRIP_LOOP_NEXT;
  STRIP_LOOP_END:
  bgez $s2, RSPQ_Loop                                ## L:1101 |     34 | if(prtDmemEnd >= 0)goto RSPQ_Loop;
  ori $ra, $zero, %lo(RSPQ_Loop)                     ## L:1098 |    *36 | RA = RSPQ_Loop;
T3DCmd_TriSync:
  lbu $s7, %lo(CLIP_CODE_ADDR + 0)
  beq $s7, $zero, RDPQ_Triangle_Send_End
  ori $s4, $zero, %lo(CLIPPING_CODE_TARGET)
  lhu $t0, %lo(CLIP_CODE_SIZE + 0)
  or $t2, $zero, $zero
  lw $s0, %lo(CLIP_CODE_ORG_ADDR + 0)
  jal DMAExec ## Args: $t0, $t1, $s0, $s4, $t2
  addiu $t0, $t0, -1
  sb $zero, %lo(CLIP_CODE_ADDR)($zero)
  j RDPQ_Triangle_Send_End
  ori $ra, $zero, %lo(RSPQ_Loop)
T3DCmd_TriDraw_Seq:
  srl $s1, $a1, 16                                   ## L:1137 |      ^ | u16<$s1> isQuad = endIndex >> 16;
  andi $s4, $a1, 65535                               ## L:1133 |      2 | u8<$s4> baseVtxEnd = endIndex & 0xFFFF;
  lbu $v0, %lo(FACE_CULLING + 0)                     ## L:1136 |      3 | u8<$v0> faceCull = load(FACE_CULLING);
  andi $s2, $a0, 65535                               ## L:1134 |      4 | u16<$s2> baseVtx = sizeAndIndex & 0xFFFF;
  addiu $v1, $s1, 108                                ## L:1138 |      5 | u16<$v1> vtxIncr = isQuad + (36 * 3);
  SEQ_LOOP_NEXT:
  beq $s2, $s4, SEQ_LOOP_END                         ## L:1146 |      6 | if(baseVtx == baseVtxEnd)goto SEQ_LOOP_END;
  addiu $a0, $s2, 72                                 ## L:1145 |     *8 | idx0 = baseVtx + (36 * 2);
  or $a2, $zero, $s2                                 ## L:1148 |      9 | idx2 = baseVtx;
  addiu $a1, $s2, 36                                 ## L:1147 |     10 | idx1 = baseVtx + (36 * 1);
  ori $ra, $zero, %lo(SEQ_LOOP_NEXT)                 ## L:1151 |     11 | RA = SEQ_LOOP_NEXT;
  j RDPQ_Triangle_Send_Async                         ## L:1152 |     12 | goto RDPQ_Triangle_Send_Async;
  addu $s2, $s2, $v1                                 ## L:1149 |    *14 | baseVtx += vtxIncr;
  SEQ_LOOP_END:
  beq $s1, $zero, T3DCmd_TriSync                     ## L:1157 |     15 | if(isQuad) {
  ori $ra, $zero, %lo(RSPQ_Loop)                     ## L:1156 |    *17 | RA = RSPQ_Loop;
  lhu $s2, %lo(RSPQ_DMEM_BUFFER  -6)($gp)            ## L:1160 |     18 | baseVtx:u16 = load_arg(2);
  xori $v0, $v0, 1                                   ## L:1159 |     19 | faceCull ^= 1;
  addiu $s4, $s4, 36                                 ## L:1162 |     20 | baseVtxEnd += 36;
  addiu $s2, $s2, 36                                 ## L:1161 |     21 | baseVtx += 36;
  j SEQ_LOOP_NEXT                                    ## L:1163 |     22 | goto SEQ_LOOP_NEXT;
  or $s1, $zero, $zero                               ## L:1158 |    *24 | isQuad = 0;
T3DCmd_Patch:
  or $s0, $zero, $a0                                 ## L:1181 |      ^ | u32<$s0> rdramAddr = rdramAddr_;
  ori $s4, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:1182 |      2 | s16<$s4> dmemAddr = RSPQ_SCRATCH_MEM;
  sw $a1, 0($s4)                                     ## L:1184 |      3 | store(opcode0, dmemAddr, 0);
  sw $a2, 4($s4)                                     ## L:1185 |      4 | store(opcode1, dmemAddr, 4);
  j DMAOut                                           ## L:1187 |      5 | DMAOut(size, rdramAddr, dmemAddr); ## Args: $t0, $s0, $s4
  addiu $t0, $zero, 7                                ## L:1180 |     *7 | u16<$t0> size = 8 - 1;

OVERLAY_CODE_END:

#define zero $0
#define v0 $2
#define v1 $3
#define a0 $4
#define a1 $5
#define a2 $6
#define a3 $7
#define t0 $8
#define t1 $9
#define t2 $10
#define t3 $11
#define t4 $12
#define t5 $13
#define t6 $14
#define t7 $15
#define s0 $16
#define s1 $17
#define s2 $18
#define s3 $19
#define s4 $20
#define s5 $21
#define s6 $22
#define s7 $23
#define t8 $24
#define t9 $25
#define k0 $26
#define k1 $27
#define gp $28
#define sp $29
#define fp $30
#define ra $31

.set at
.set macro