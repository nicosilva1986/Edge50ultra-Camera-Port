.class final Lcom/motorola/camera/custom/OffscreenBokeh;
.super Ljava/lang/Object;
.source "OffscreenBokeh.java"


# static fields
.field static final GATHER_FRAGMENT:Ljava/lang/String;

.field static final PREMULT_FRAGMENT:Ljava/lang/String;

.field static final VERTEX:Ljava/lang/String; = "#version 300 es\nprecision highp float;\nprecision highp int;\nout vec2 uv;\nvoid main(){ uv=vec2(float((gl_VertexID<<1)&2),float(gl_VertexID&2));gl_Position=vec4(uv*2.0-1.0,0.0,1.0); }"


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 26
    const/16 v0, 0x11

    new-array v1, v0, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const-string v3, "#version 300 es"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "precision highp float;"

    aput-object v5, v1, v4

    const/4 v6, 0x2

    const-string v7, "precision highp int;"

    aput-object v7, v1, v6

    const/4 v8, 0x3

    const-string v9, "in vec2 uv;"

    aput-object v9, v1, v8

    const/4 v10, 0x4

    const-string v11, "out vec4 outputColor;"

    aput-object v11, v1, v10

    const-string v12, "uniform sampler2D image, depth;"

    const/4 v13, 0x5

    aput-object v12, v1, v13

    const/4 v12, 0x6

    const-string v14, "uniform float focus;"

    aput-object v14, v1, v12

    const/4 v15, 0x7

    const-string v16, "vec3 toLin(vec3 s){ bvec3 lo=lessThanEqual(s,vec3(0.04045)); return mix(pow((s+0.055)/1.055,vec3(2.4)),s/12.92,lo); }"

    aput-object v16, v1, v15

    const/16 v17, 0x8

    const-string v18, "float coc(float d){return smoothstep(3.0/255.0,71.0/255.0,abs(d-focus));}"

    aput-object v18, v1, v17

    const/16 v19, 0x9

    const-string v20, "void main(){"

    aput-object v20, v1, v19

    const-string v21, " float d=texture(depth,uv).r;"

    const/16 v22, 0xa

    aput-object v21, v1, v22

    const/16 v21, 0xb

    const-string v23, " float c=coc(d);"

    aput-object v23, v1, v21

    const/16 v21, 0xc

    const-string v23, " float fgM=1.0-smoothstep(0.02,0.28,c);"

    aput-object v23, v1, v21

    const/16 v21, 0xd

    const-string v23, " float bgA=1.0-fgM;"

    aput-object v23, v1, v21

    const/16 v21, 0xe

    const-string v23, " vec3 lin=toLin(texture(image,uv).rgb);"

    aput-object v23, v1, v21

    const/16 v21, 0xf

    const-string v23, " outputColor=vec4(lin*bgA,bgA);"

    aput-object v23, v1, v21

    const/16 v21, 0x10

    const-string v23, "}"

    aput-object v23, v1, v21

    move/from16 v21, v0

    const-string v0, "\n"

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/motorola/camera/custom/OffscreenBokeh;->PREMULT_FRAGMENT:Ljava/lang/String;

    .line 45
    const/16 v1, 0x3b

    new-array v1, v1, [Ljava/lang/CharSequence;

    aput-object v3, v1, v2

    aput-object v5, v1, v4

    aput-object v7, v1, v6

    aput-object v9, v1, v8

    aput-object v11, v1, v10

    const-string v2, "uniform sampler2D image, depth, premultBg;"

    aput-object v2, v1, v13

    const-string v2, "uniform vec2 radius;"

    aput-object v2, v1, v12

    aput-object v14, v1, v15

    const-string v2, "uniform int style;"

    aput-object v2, v1, v17

    const-string v2, "uniform vec3 taps[32];"

    aput-object v2, v1, v19

    aput-object v16, v1, v22

    const/16 v2, 0xb

    const-string v3, "vec3 toSrgb(vec3 l){ l=clamp(l,0.0,1.0); bvec3 lo=lessThanEqual(l,vec3(0.0031308)); return mix(1.055*pow(l,vec3(1.0/2.4))-0.055,12.92*l,lo); }"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    aput-object v18, v1, v2

    const/16 v2, 0xd

    const-string v3, "float dweight(float d,float ds,float c){return (1.0-smoothstep(18.0/255.0,46.0/255.0,abs(d-ds)))*step(c*0.38,coc(ds));}"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    aput-object v20, v1, v2

    const/16 v2, 0xf

    const-string v3, " float d=texture(depth,uv).r; float c=coc(d);"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, " float fgM=1.0-smoothstep(0.02,0.28,c);"

    aput-object v3, v1, v2

    const-string v2, " vec3 origSrgb=texture(image,uv).rgb;"

    aput-object v2, v1, v21

    const/16 v2, 0x12

    const-string v3, " if(c<0.02 || fgM>=0.995){outputColor=vec4(origSrgb,1.0);return;}"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, " vec3 origLin=toLin(origSrgb);"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, " vec2 radial=uv-0.5; float edge=length(radial); vec2 n=radial/max(edge,0.0001);"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, " float a=1.7*edge*c; mat2 rot=mat2(cos(a),sin(a),-sin(a),cos(a));"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, " vec3 accRgb=vec3(0.0); float accA=0.0;"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, " for(int i=0;i<32;++i){"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "   vec2 p=taps[i].xy;"

    aput-object v3, v1, v2

    const/16 v2, 0x19

    const-string v3, "   if(style==1){p=rot*p; p-=n*dot(n,p)*edge*0.8;}"

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    const-string v3, "   else if(style!=4){p-=n*dot(n,p)*edge*edge*0.22;}"

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    const-string v3, "   vec2 at=clamp(uv+p*radius*c,vec2(0.0),vec2(1.0)); float ds=texture(depth,at).r;"

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    const-string v3, "   float dw=dweight(d,ds,c);"

    aput-object v3, v1, v2

    const/16 v2, 0x1d

    const-string v3, "   if(dw<=0.0) continue;"

    aput-object v3, v1, v2

    const/16 v2, 0x1e

    const-string v3, "   vec4 pm=texture(premultBg,at);"

    aput-object v3, v1, v2

    const/16 v2, 0x1f

    const-string v3, "   if(pm.a<=0.0001) continue;"

    aput-object v3, v1, v2

    const/16 v2, 0x20

    const-string v3, "   vec3 lin=pm.rgb/pm.a;"

    aput-object v3, v1, v2

    const/16 v2, 0x21

    const-string v3, "   float luma=dot(lin,vec3(0.2126,0.7152,0.0722));"

    aput-object v3, v1, v2

    const/16 v2, 0x22

    const-string v3, "   float spec=1.0+1.35*smoothstep(0.72,1.0,luma)*c;"

    aput-object v3, v1, v2

    const/16 v2, 0x23

    const-string v3, "   float w=taps[i].z*dw;"

    aput-object v3, v1, v2

    const/16 v2, 0x24

    const-string v3, "   accRgb+=pm.rgb*spec*w; accA+=pm.a*w;"

    aput-object v3, v1, v2

    const/16 v2, 0x25

    const-string v3, " }"

    aput-object v3, v1, v2

    const/16 v2, 0x26

    const-string v3, " vec3 bgLin=accA>0.0001?accRgb/accA:origLin;"

    aput-object v3, v1, v2

    const/16 v2, 0x27

    const-string v3, " if(style==4){"

    aput-object v3, v1, v2

    const/16 v2, 0x28

    const-string v3, "   vec2 streak=vec2(radius.x*c,0.0);"

    aput-object v3, v1, v2

    const/16 v2, 0x29

    const-string v3, "   vec3 sRgb=vec3(0.0); float sA=0.0;"

    aput-object v3, v1, v2

    const/16 v2, 0x2a

    const-string v3, "   for(int k=-1;k<=1;k+=2){"

    aput-object v3, v1, v2

    const/16 v2, 0x2b

    const-string v3, "     vec2 sat=clamp(uv+float(k)*streak,vec2(0.0),vec2(1.0));"

    aput-object v3, v1, v2

    const/16 v2, 0x2c

    const-string v3, "     float sds=texture(depth,sat).r;"

    aput-object v3, v1, v2

    const/16 v2, 0x2d

    const-string v3, "     float dw=dweight(d,sds,c);"

    aput-object v3, v1, v2

    const/16 v2, 0x2e

    const-string v3, "     if(dw>0.0){"

    aput-object v3, v1, v2

    const/16 v2, 0x2f

    const-string v3, "       vec4 spm=texture(premultBg,sat);"

    aput-object v3, v1, v2

    const/16 v2, 0x30

    const-string v3, "       if(spm.a>0.0001){ sRgb+=spm.rgb*dw; sA+=spm.a*dw; }"

    aput-object v3, v1, v2

    const/16 v2, 0x31

    const-string v3, "     }"

    aput-object v3, v1, v2

    const/16 v2, 0x32

    const-string v3, "   }"

    aput-object v3, v1, v2

    const/16 v2, 0x33

    const-string v3, "   if(sA>0.0001){"

    aput-object v3, v1, v2

    const/16 v2, 0x34

    const-string v3, "     vec3 b=sRgb/sA;"

    aput-object v3, v1, v2

    const/16 v2, 0x35

    const-string v3, "     bgLin+=0.18*c*vec3(0.45,0.85,1.0)*max(0.0,max(b.r,max(b.g,b.b))-0.68);"

    aput-object v3, v1, v2

    const/16 v2, 0x36

    const-string v3, "   }"

    aput-object v3, v1, v2

    const/16 v2, 0x37

    const-string v3, " }"

    aput-object v3, v1, v2

    const/16 v2, 0x38

    const-string v3, " vec3 outLin=mix(bgLin,origLin,fgM);"

    aput-object v3, v1, v2

    const/16 v2, 0x39

    const-string v3, " outputColor=vec4(toSrgb(outLin),1.0);"

    aput-object v3, v1, v2

    const/16 v2, 0x3a

    const-string v3, "}"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/OffscreenBokeh;->GATHER_FRAGMENT:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compile(ILjava/lang/String;)I
    .locals 2

    .line 270
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 271
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 272
    :cond_0
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 273
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 274
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 275
    const v1, 0x8b81

    invoke-static {p0, v1, p1, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 276
    aget p1, p1, v0

    if-nez p1, :cond_1

    .line 277
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 278
    return v0

    .line 280
    :cond_1
    return p0
.end method

.method private static drawTwoPassFbo([I[BIIIIF)[I
    .locals 28

    .line 129
    move-object/from16 v0, p0

    .line 130
    const/4 v10, 0x4

    new-array v11, v10, [I

    .line 131
    const/4 v12, 0x2

    new-array v13, v12, [I

    .line 133
    const/4 v14, 0x3

    const v15, 0x8d40

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "#version 300 es\nprecision highp float;\nprecision highp int;\nout vec2 uv;\nvoid main(){ uv=vec2(float((gl_VertexID<<1)&2),float(gl_VertexID&2));gl_Position=vec4(uv*2.0-1.0,0.0,1.0); }"

    const v4, 0x8b31

    invoke-static {v4, v3}, Lcom/motorola/camera/custom/OffscreenBokeh;->compile(ILjava/lang/String;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    .line 134
    :try_start_1
    sget-object v4, Lcom/motorola/camera/custom/OffscreenBokeh;->PREMULT_FRAGMENT:Ljava/lang/String;

    const v5, 0x8b30

    invoke-static {v5, v4}, Lcom/motorola/camera/custom/OffscreenBokeh;->compile(ILjava/lang/String;)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    .line 135
    :try_start_2
    sget-object v6, Lcom/motorola/camera/custom/OffscreenBokeh;->GATHER_FRAGMENT:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/motorola/camera/custom/OffscreenBokeh;->compile(ILjava/lang/String;)I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    .line 136
    const/16 v16, 0x0

    if-eqz v3, :cond_42

    if-eqz v4, :cond_42

    if-nez v5, :cond_0

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    goto/16 :goto_f

    .line 138
    :cond_0
    :try_start_3
    invoke-static {v3, v4}, Lcom/motorola/camera/custom/OffscreenBokeh;->link(II)I

    move-result v17
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    .line 139
    :try_start_4
    invoke-static {v3, v5}, Lcom/motorola/camera/custom/OffscreenBokeh;->link(II)I

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 140
    if-eqz v17, :cond_38

    if-nez v6, :cond_1

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move v14, v6

    move/from16 v8, v17

    goto/16 :goto_d

    .line 142
    :cond_1
    :try_start_5
    invoke-static {v10, v11, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 143
    invoke-static {v12, v13, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 144
    aget v7, v11, v2

    if-eqz v7, :cond_2e

    aget v7, v11, v1

    if-eqz v7, :cond_2e

    aget v7, v11, v12

    if-eqz v7, :cond_2e

    aget v7, v11, v14

    if-eqz v7, :cond_2e

    aget v7, v13, v2

    if-eqz v7, :cond_2e

    aget v7, v13, v1

    if-nez v7, :cond_2

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move v14, v6

    move/from16 v8, v17

    goto/16 :goto_9

    .line 150
    :cond_2
    aget v7, v11, v12

    const/16 v8, 0xde1

    invoke-static {v8, v7}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 151
    const/16 v7, 0x2601

    const/16 v9, 0x2801

    invoke-static {v8, v9, v7}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 152
    move/from16 v18, v14

    const/16 v14, 0x2800

    invoke-static {v8, v14, v7}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 153
    const/16 v7, 0x2802

    const v14, 0x812f

    invoke-static {v8, v7, v14}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 154
    const/16 v10, 0x2803

    invoke-static {v8, v10, v14}, Landroid/opengl/GLES20;->glTexParameteri(III)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 155
    move/from16 v20, v8

    const/16 v8, 0x140b

    move/from16 v21, v9

    const/4 v9, 0x0

    move/from16 v22, v1

    const/16 v1, 0xde1

    move/from16 v23, v2

    const/4 v2, 0x0

    move/from16 v24, v3

    const v3, 0x881a

    move/from16 v25, v6

    const/4 v6, 0x0

    move/from16 v26, v7

    const/16 v7, 0x1908

    move/from16 v21, v5

    move/from16 v10, v23

    move/from16 v14, v25

    move/from16 v5, p3

    move/from16 v23, v12

    move/from16 v12, v20

    move/from16 v20, v4

    move/from16 v4, p2

    :try_start_6
    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 157
    aget v1, v13, v10

    invoke-static {v15, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 158
    aget v1, v11, v23

    const v2, 0x8ce0

    invoke-static {v15, v2, v12, v1, v10}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 160
    invoke-static {v15}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    const v3, 0x8cd5

    if-eq v1, v3, :cond_d

    .line 161
    :try_start_7
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    .line 162
    const/16 v8, 0x1401

    const/4 v9, 0x0

    const/16 v1, 0xde1

    move v4, v2

    const/4 v2, 0x0

    move v5, v3

    const/16 v3, 0x1908

    const/4 v6, 0x0

    const/16 v7, 0x1908

    move/from16 v4, p2

    move v12, v5

    move/from16 v5, p3

    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 164
    invoke-static {v15}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eq v1, v12, :cond_c

    .line 165
    nop

    .line 239
    :try_start_8
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_3

    const/16 v27, 0x1

    aget v0, v13, v27

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_3
    const/16 v27, 0x1

    :goto_0
    move/from16 v1, v23

    invoke-static {v1, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_4
    aget v0, v11, v10

    if-nez v0, :cond_5

    aget v0, v11, v27

    if-nez v0, :cond_5

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_5

    aget v0, v11, v18

    if-eqz v0, :cond_6

    .line 243
    :cond_5
    const/4 v1, 0x4

    invoke-static {v1, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_6
    if-eqz v17, :cond_7

    invoke-static/range {v17 .. v17}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_7
    if-eqz v14, :cond_8

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_8
    if-eqz v24, :cond_9

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_9
    if-eqz v20, :cond_a

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_a
    if-eqz v21, :cond_b

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_8} :catch_0

    goto :goto_1

    .line 250
    :catch_0
    move-exception v0

    :cond_b
    :goto_1
    nop

    .line 165
    return-object v16

    .line 164
    :cond_c
    const/16 v27, 0x1

    goto :goto_2

    .line 238
    :catchall_0
    move-exception v0

    const/16 v27, 0x1

    move-object v1, v0

    move/from16 v8, v17

    move/from16 v2, v24

    move/from16 v12, v27

    goto/16 :goto_12

    .line 160
    :cond_d
    move v12, v3

    const/16 v27, 0x1

    .line 170
    :goto_2
    :try_start_9
    aget v1, v11, v18

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 171
    const/16 v1, 0x2600

    const/16 v3, 0x2801

    invoke-static {v2, v3, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 172
    const/16 v3, 0x2800

    invoke-static {v2, v3, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 173
    const/16 v1, 0x2802

    const v3, 0x812f

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 174
    const/16 v1, 0x2803

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 175
    const/16 v8, 0x1401

    const/4 v9, 0x0

    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/16 v3, 0x1908

    const/4 v6, 0x0

    const/16 v7, 0x1908

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v12, v27

    :try_start_a
    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 177
    aget v1, v13, v12

    invoke-static {v15, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 178
    aget v1, v11, v18

    const/16 v2, 0xde1

    const v4, 0x8ce0

    invoke-static {v15, v4, v2, v1, v10}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 180
    invoke-static {v15}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    const v5, 0x8cd5

    if-eq v1, v5, :cond_17

    .line 181
    nop

    .line 239
    :try_start_b
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_e

    aget v0, v13, v12

    if-eqz v0, :cond_f

    :cond_e
    const/4 v1, 0x2

    invoke-static {v1, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_f
    aget v0, v11, v10

    if-nez v0, :cond_10

    aget v0, v11, v12

    if-nez v0, :cond_10

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_10

    aget v0, v11, v18

    if-eqz v0, :cond_11

    .line 243
    :cond_10
    const/4 v1, 0x4

    invoke-static {v1, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_11
    if-eqz v17, :cond_12

    invoke-static/range {v17 .. v17}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_12
    if-eqz v14, :cond_13

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_13
    if-eqz v24, :cond_14

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_14
    if-eqz v20, :cond_15

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_15
    if-eqz v21, :cond_16

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_b .. :try_end_b} :catch_1

    goto :goto_3

    .line 250
    :catch_1
    move-exception v0

    :cond_16
    :goto_3
    nop

    .line 181
    return-object v16

    .line 184
    :cond_17
    :try_start_c
    array-length v1, v0

    const/16 v19, 0x4

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 185
    array-length v1, v0

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 186
    move v2, v10

    :goto_4
    array-length v1, v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    if-ge v2, v1, :cond_18

    .line 187
    :try_start_d
    aget v1, v0, v2

    .line 188
    ushr-int/lit8 v3, v1, 0x10

    int-to-byte v3, v3

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    ushr-int/lit8 v5, v1, 0x8

    int-to-byte v5, v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    int-to-byte v1, v1

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 189
    aget-byte v1, p1, v2

    invoke-virtual {v9, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 186
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 238
    :catchall_1
    move-exception v0

    move-object v1, v0

    move/from16 v8, v17

    goto/16 :goto_11

    .line 191
    :cond_18
    :try_start_e
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/ByteBuffer;

    .line 192
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/ByteBuffer;

    .line 195
    invoke-static/range {v17 .. v17}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 196
    const-string v2, "image"

    aget v3, v11, v10
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    const/4 v7, 0x0

    const/16 v8, 0x2601

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v1, v17

    :try_start_f
    invoke-static/range {v1 .. v8}, Lcom/motorola/camera/custom/OffscreenBokeh;->uploadTexture(ILjava/lang/String;ILjava/nio/ByteBuffer;IIII)V

    move-object/from16 v17, v4

    .line 197
    const-string v2, "depth"

    aget v3, v11, v12

    const/4 v7, 0x1

    const/16 v8, 0x2600

    move/from16 v5, p2

    move/from16 v6, p3

    move-object v4, v9

    invoke-static/range {v1 .. v8}, Lcom/motorola/camera/custom/OffscreenBokeh;->uploadTexture(ILjava/lang/String;ILjava/nio/ByteBuffer;IIII)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    move v8, v1

    move v4, v5

    move v5, v6

    .line 198
    move/from16 v1, p4

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    .line 199
    :try_start_10
    const-string v2, "focus"

    invoke-static {v8, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 200
    aget v2, v13, v10

    invoke-static {v15, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 201
    invoke-static {v10, v10, v4, v5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 202
    move/from16 v2, v18

    const/4 v3, 0x4

    invoke-static {v3, v10, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 205
    aget v2, v13, v12

    invoke-static {v15, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 206
    invoke-static {v14}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 207
    const v2, 0x84c0

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 208
    aget v2, v11, v10

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 209
    const-string v2, "image"

    invoke-static {v14, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2, v10}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 210
    const v2, 0x84c1

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 211
    aget v2, v11, v12

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 212
    const-string v2, "depth"

    invoke-static {v14, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2, v12}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 213
    const v2, 0x84c2

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 214
    const/16 v23, 0x2

    aget v2, v11, v23

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 215
    const-string v2, "premultBg"

    invoke-static {v14, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 216
    const-string v2, "style"

    invoke-static {v14, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    move/from16 v3, p5

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 217
    const-string v2, "focus"

    invoke-static {v14, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 218
    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_19

    move/from16 v1, p6

    goto :goto_5

    :cond_19
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_5
    const v2, 0x3fb9999a    # 1.45f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f333333    # 0.7f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 219
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const v6, 0x3cdd2f1b    # 0.027f

    mul-float/2addr v2, v6

    mul-float/2addr v2, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 220
    const-string v2, "radius"

    invoke-static {v14, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    int-to-float v6, v4

    div-float v6, v1, v6

    int-to-float v7, v5

    div-float/2addr v1, v7

    invoke-static {v2, v6, v1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 221
    const-string v1, "taps[0]"

    invoke-static {v14, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    .line 222
    invoke-static {v3}, Lcom/motorola/camera/custom/BokehKernel;->aperture(I)[F

    move-result-object v2

    .line 221
    const/16 v3, 0x20

    invoke-static {v1, v3, v2, v10}, Landroid/opengl/GLES20;->glUniform3fv(II[FI)V

    .line 223
    invoke-static {v10, v10, v4, v5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 224
    const/4 v1, 0x4

    const/4 v2, 0x3

    invoke-static {v1, v10, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 226
    invoke-virtual/range {v17 .. v17}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    .line 227
    const/16 v5, 0x1908

    const/16 v6, 0x1401

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v4

    move-object/from16 v7, v17

    move/from16 v4, p3

    invoke-static/range {v1 .. v7}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 228
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    if-eqz v1, :cond_23

    .line 239
    :try_start_11
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_1a

    aget v0, v13, v12

    if-eqz v0, :cond_1b

    :cond_1a
    const/4 v1, 0x2

    invoke-static {v1, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_1b
    aget v0, v11, v10

    if-nez v0, :cond_1c

    aget v0, v11, v12

    if-nez v0, :cond_1c

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_1c

    const/16 v18, 0x3

    aget v0, v11, v18

    if-eqz v0, :cond_1d

    .line 243
    :cond_1c
    const/4 v1, 0x4

    invoke-static {v1, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_1d
    if-eqz v8, :cond_1e

    invoke-static {v8}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_1e
    if-eqz v14, :cond_1f

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_1f
    if-eqz v24, :cond_20

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_20
    if-eqz v20, :cond_21

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_21
    if-eqz v21, :cond_22

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_11 .. :try_end_11} :catch_2

    goto :goto_6

    .line 250
    :catch_2
    move-exception v0

    :cond_22
    :goto_6
    nop

    .line 228
    return-object v16

    .line 229
    :cond_23
    :try_start_12
    invoke-virtual/range {v17 .. v17}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 230
    array-length v0, v0

    new-array v1, v0, [I

    .line 231
    move v2, v10

    :goto_7
    if-ge v2, v0, :cond_24

    .line 232
    invoke-virtual/range {v17 .. v17}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    .line 233
    invoke-virtual/range {v17 .. v17}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    invoke-virtual/range {v17 .. v17}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    aput v3, v1, v2

    .line 234
    invoke-virtual/range {v17 .. v17}, Ljava/nio/ByteBuffer;->get()B
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    .line 231
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 236
    :cond_24
    nop

    .line 239
    :try_start_13
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_25

    aget v0, v13, v12

    if-eqz v0, :cond_26

    :cond_25
    const/4 v3, 0x2

    invoke-static {v3, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_26
    aget v0, v11, v10

    if-nez v0, :cond_27

    aget v0, v11, v12

    if-nez v0, :cond_27

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_27

    const/16 v18, 0x3

    aget v0, v11, v18

    if-eqz v0, :cond_28

    .line 243
    :cond_27
    const/4 v3, 0x4

    invoke-static {v3, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_28
    if-eqz v8, :cond_29

    invoke-static {v8}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_29
    if-eqz v14, :cond_2a

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_2a
    if-eqz v24, :cond_2b

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_2b
    if-eqz v20, :cond_2c

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_2c
    if-eqz v21, :cond_2d

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_3
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_13} :catch_3

    goto :goto_8

    .line 250
    :catch_3
    move-exception v0

    :cond_2d
    :goto_8
    nop

    .line 236
    return-object v1

    .line 238
    :catchall_2
    move-exception v0

    goto/16 :goto_c

    :catchall_3
    move-exception v0

    move v8, v1

    goto/16 :goto_c

    :catchall_4
    move-exception v0

    goto/16 :goto_b

    :catchall_5
    move-exception v0

    move/from16 v8, v17

    move/from16 v12, v27

    goto/16 :goto_c

    :catchall_6
    move-exception v0

    move/from16 v8, v17

    const/4 v12, 0x1

    goto/16 :goto_c

    .line 144
    :cond_2e
    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move v14, v6

    move/from16 v8, v17

    .line 146
    :goto_9
    nop

    .line 239
    :try_start_14
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_2f

    aget v0, v13, v12

    if-eqz v0, :cond_30

    :cond_2f
    const/4 v1, 0x2

    invoke-static {v1, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_30
    aget v0, v11, v10

    if-nez v0, :cond_31

    aget v0, v11, v12

    if-nez v0, :cond_31

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_31

    const/16 v18, 0x3

    aget v0, v11, v18

    if-eqz v0, :cond_32

    .line 243
    :cond_31
    const/4 v1, 0x4

    invoke-static {v1, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_32
    if-eqz v8, :cond_33

    invoke-static {v8}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_33
    if-eqz v14, :cond_34

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_34
    if-eqz v24, :cond_35

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_35
    if-eqz v20, :cond_36

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_36
    if-eqz v21, :cond_37

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_14} :catch_4
    .catch Ljava/lang/LinkageError; {:try_start_14 .. :try_end_14} :catch_4

    goto :goto_a

    .line 250
    :catch_4
    move-exception v0

    :cond_37
    :goto_a
    nop

    .line 146
    return-object v16

    .line 238
    :catchall_7
    move-exception v0

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move v14, v6

    :goto_b
    move/from16 v8, v17

    :goto_c
    move-object v1, v0

    goto/16 :goto_11

    .line 140
    :cond_38
    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move v14, v6

    move/from16 v8, v17

    .line 239
    :goto_d
    :try_start_15
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_39

    aget v0, v13, v12

    if-eqz v0, :cond_3a

    :cond_39
    const/4 v1, 0x2

    invoke-static {v1, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_3a
    aget v0, v11, v10

    if-nez v0, :cond_3b

    aget v0, v11, v12

    if-nez v0, :cond_3b

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_3b

    const/16 v18, 0x3

    aget v0, v11, v18

    if-eqz v0, :cond_3c

    .line 243
    :cond_3b
    const/4 v1, 0x4

    invoke-static {v1, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_3c
    if-eqz v8, :cond_3d

    invoke-static {v8}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_3d
    if-eqz v14, :cond_3e

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_3e
    if-eqz v24, :cond_3f

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_3f
    if-eqz v20, :cond_40

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_40
    if-eqz v21, :cond_41

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_15} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_15 .. :try_end_15} :catch_5

    goto :goto_e

    .line 250
    :catch_5
    move-exception v0

    :cond_41
    :goto_e
    nop

    .line 140
    return-object v16

    .line 238
    :catchall_8
    move-exception v0

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v8, v17

    move-object v1, v0

    move v14, v10

    goto/16 :goto_11

    :catchall_9
    move-exception v0

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move-object v1, v0

    move v8, v10

    move v14, v8

    goto/16 :goto_11

    .line 136
    :cond_42
    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move/from16 v21, v5

    .line 239
    :goto_f
    :try_start_16
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_43

    aget v0, v13, v12

    if-eqz v0, :cond_44

    :cond_43
    const/4 v1, 0x2

    invoke-static {v1, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_44
    aget v0, v11, v10

    if-nez v0, :cond_45

    aget v0, v11, v12

    if-nez v0, :cond_45

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_45

    const/16 v18, 0x3

    aget v0, v11, v18

    if-eqz v0, :cond_46

    .line 243
    :cond_45
    const/4 v1, 0x4

    invoke-static {v1, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_46
    nop

    .line 246
    nop

    .line 247
    if-eqz v24, :cond_47

    invoke-static/range {v24 .. v24}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_47
    if-eqz v20, :cond_48

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_48
    if-eqz v21, :cond_49

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_16} :catch_6
    .catch Ljava/lang/LinkageError; {:try_start_16 .. :try_end_16} :catch_6

    goto :goto_10

    .line 250
    :catch_6
    move-exception v0

    :cond_49
    :goto_10
    nop

    .line 136
    return-object v16

    .line 238
    :catchall_a
    move-exception v0

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move/from16 v20, v4

    move-object v1, v0

    move v8, v10

    move v14, v8

    move/from16 v21, v14

    goto :goto_11

    :catchall_b
    move-exception v0

    move v12, v1

    move v10, v2

    move/from16 v24, v3

    move-object v1, v0

    move v8, v10

    move v14, v8

    move/from16 v20, v14

    move/from16 v21, v20

    :goto_11
    move/from16 v2, v24

    goto :goto_12

    :catchall_c
    move-exception v0

    move v12, v1

    move v10, v2

    move-object v1, v0

    move v8, v2

    move v14, v8

    move/from16 v20, v14

    move/from16 v21, v20

    .line 239
    :goto_12
    :try_start_17
    invoke-static {v15, v10}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 240
    invoke-static {v10}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    aget v0, v13, v10

    if-nez v0, :cond_4a

    aget v0, v13, v12

    if-eqz v0, :cond_4b

    :cond_4a
    const/4 v3, 0x2

    invoke-static {v3, v13, v10}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 242
    :cond_4b
    aget v0, v11, v10

    if-nez v0, :cond_4c

    aget v0, v11, v12

    if-nez v0, :cond_4c

    const/16 v23, 0x2

    aget v0, v11, v23

    if-nez v0, :cond_4c

    const/16 v18, 0x3

    aget v0, v11, v18

    if-eqz v0, :cond_4d

    .line 243
    :cond_4c
    const/4 v3, 0x4

    invoke-static {v3, v11, v10}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 245
    :cond_4d
    if-eqz v8, :cond_4e

    invoke-static {v8}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 246
    :cond_4e
    if-eqz v14, :cond_4f

    invoke-static {v14}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 247
    :cond_4f
    if-eqz v2, :cond_50

    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 248
    :cond_50
    if-eqz v20, :cond_51

    invoke-static/range {v20 .. v20}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 249
    :cond_51
    if-eqz v21, :cond_52

    invoke-static/range {v21 .. v21}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_17} :catch_7
    .catch Ljava/lang/LinkageError; {:try_start_17 .. :try_end_17} :catch_7

    goto :goto_13

    .line 250
    :catch_7
    move-exception v0

    :cond_52
    :goto_13
    nop

    .line 251
    throw v1
.end method

.method private static link(II)I
    .locals 2

    .line 255
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    .line 256
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 257
    :cond_0
    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 258
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 259
    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 260
    const/4 p0, 0x1

    new-array p0, p0, [I

    .line 261
    const p1, 0x8b82

    invoke-static {v0, p1, p0, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 262
    aget p0, p0, v1

    if-nez p0, :cond_1

    .line 263
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 264
    return v1

    .line 266
    :cond_1
    return v0
.end method

.method static render([I[BIIII)[I
    .locals 7

    .line 109
    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/motorola/camera/custom/OffscreenBokeh;->render([I[BIIIIF)[I

    move-result-object p0

    return-object p0
.end method

.method static render([I[BIIIIF)[I
    .locals 3

    .line 113
    const/4 v1, 0x0

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    if-lez p2, :cond_7

    if-lez p3, :cond_7

    array-length v0, p0

    mul-int v2, p2, p3

    if-lt v0, v2, :cond_7

    array-length v0, p1

    if-ge v0, v2, :cond_0

    goto :goto_2

    .line 118
    :cond_0
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 119
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/custom/GpuComputeContext;->acquire()Lcom/motorola/camera/custom/GpuComputeContext$Scope;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    if-eqz v2, :cond_5

    :try_start_1
    iget-boolean v0, v2, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->active:Z

    if-nez v0, :cond_2

    goto :goto_1

    .line 121
    :cond_2
    invoke-static/range {p0 .. p6}, Lcom/motorola/camera/custom/OffscreenBokeh;->drawTwoPassFbo([I[BIIIIF)[I

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    if-eqz v2, :cond_3

    :try_start_2
    invoke-virtual {v2}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0

    .line 121
    :cond_3
    return-object p0

    .line 119
    :catchall_0
    move-exception v0

    move-object p0, v0

    if-eqz v2, :cond_4

    :try_start_3
    invoke-virtual {v2}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    throw p0

    .line 122
    :cond_5
    :goto_1
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0

    .line 120
    :cond_6
    return-object v1

    .line 122
    :catch_0
    move-exception v0

    .line 123
    return-object v1

    .line 115
    :cond_7
    :goto_2
    return-object v1
.end method

.method private static uploadTexture(ILjava/lang/String;ILjava/nio/ByteBuffer;IIII)V
    .locals 12

    .line 285
    move/from16 v0, p6

    move/from16 v1, p7

    const v2, 0x84c0

    add-int/2addr v2, v0

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 286
    const/16 v2, 0xde1

    invoke-static {v2, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 287
    const/16 p2, 0x2801

    invoke-static {v2, p2, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 288
    const/16 p2, 0x2800

    invoke-static {v2, p2, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 289
    const/16 p2, 0x2802

    const v1, 0x812f

    invoke-static {v2, p2, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 290
    const/16 p2, 0x2803

    invoke-static {v2, p2, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 291
    const/16 v9, 0x1908

    const/16 v10, 0x1401

    const/16 v3, 0xde1

    const/4 v4, 0x0

    const/16 v5, 0x1908

    const/4 v8, 0x0

    move-object v11, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 293
    invoke-static/range {p0 .. p1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 294
    return-void
.end method
