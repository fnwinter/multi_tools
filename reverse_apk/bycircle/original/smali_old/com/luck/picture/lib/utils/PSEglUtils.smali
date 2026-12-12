.class public Lcom/luck/picture/lib/utils/PSEglUtils;
.super Ljava/lang/Object;
.source "PSEglUtils.java"

.field private final static TAG:Ljava/lang/String; = "EglUtils"

.method private constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static getMaxTextureEgl10()I
  .registers 11
  .line 93
    invoke-static { }, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;
    move-result-object v0
    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;
  .line 95
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;
    invoke-interface { v0, v1 }, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;
    move-result-object v7
    const/4 v1, 2
  .line 96
    new-array v1, v1, [I
  .line 97
    invoke-interface { v0, v7, v1 }, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z
    const/4 v1, 7
  .line 99
    new-array v3, v1, [I
    fill-array-data v3, :L1
    const/4 v8, 1
  .line 105
    new-array v9, v8, [Ljavax/microedition/khronos/egl/EGLConfig;
  .line 106
    new-array v10, v8, [I
    const/4 v5, 1
    move-object v1, v0
    move-object v2, v7
    move-object v4, v9
    move-object v6, v10
  .line 107
    invoke-interface/range { v1 .. v6 }, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z
    const/4 v1, 0
  .line 108
    aget v2, v10, v1
    if-nez v2, :L0
    return v1
  :L0
  .line 111
    aget-object v2, v9, v1
    const/16 v3, 12375
    const/16 v4, 12374
    const/16 v5, 64
    const/16 v6, 12344
  .line 113
    filled-new-array { v3, v5, v4, v5, v6 }, [I
    move-result-object v3
  .line 118
    invoke-interface { v0, v7, v2, v3 }, Ljavax/microedition/khronos/egl/EGL10;->eglCreatePbufferSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;[I)Ljavax/microedition/khronos/egl/EGLSurface;
    move-result-object v3
    const/16 v4, 12440
  .line 120
    filled-new-array { v4, v8, v6 }, [I
    move-result-object v4
  .line 124
    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;
    invoke-interface { v0, v7, v2, v5, v4 }, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;
    move-result-object v2
  .line 125
    invoke-interface { v0, v7, v3, v3, v2 }, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z
  .line 126
    new-array v4, v8, [I
    const/16 v5, 3379
  .line 127
    invoke-static { v5, v4, v1 }, Landroid/opengl/GLES10;->glGetIntegerv(I[II)V
  .line 128
    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;
    sget-object v6, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;
    sget-object v8, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;
    invoke-interface { v0, v7, v5, v6, v8 }, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z
  .line 130
    invoke-interface { v0, v7, v3 }, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z
  .line 131
    invoke-interface { v0, v7, v2 }, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z
  .line 132
    invoke-interface { v0, v7 }, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z
  .line 134
    aget v0, v4, v1
    return v0
  :L1
  .array-data 4
    63t 48t 0t 0t
    -114t 48t 0t 0t
    41t 48t 0t 0t
    0t 0t 0t 0t
    51t 48t 0t 0t
    1t 0t 0t 0t
    56t 48t 0t 0t
  .end array-data
.end method

.method private static getMaxTextureEgl14()I
  .registers 14
    const/4 v0, 0
  .line 44
    invoke-static { v0 }, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;
    move-result-object v9
    const/4 v10, 2
  .line 45
    new-array v1, v10, [I
    const/4 v11, 1
  .line 46
    invoke-static { v9, v1, v0, v1, v11 }, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z
    const/16 v1, 9
  .line 48
    new-array v2, v1, [I
    fill-array-data v2, :L1
  .line 55
    new-array v12, v11, [Landroid/opengl/EGLConfig;
  .line 56
    new-array v13, v11, [I
    const/4 v6, 1
    const/4 v8, 0
    const/4 v3, 0
    const/4 v5, 0
    move-object v1, v9
    move-object v4, v12
    move-object v7, v13
  .line 57
    invoke-static/range { v1 .. v8 }, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z
  .line 59
    aget v1, v13, v0
    if-nez v1, :L0
    return v0
  :L0
  .line 62
    aget-object v1, v12, v0
    const/16 v2, 12375
    const/16 v3, 12374
    const/16 v4, 64
    const/16 v5, 12344
  .line 64
    filled-new-array { v2, v4, v3, v4, v5 }, [I
    move-result-object v2
  .line 69
    invoke-static { v9, v1, v2, v0 }, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;
    move-result-object v2
    const/16 v3, 12440
  .line 71
    filled-new-array { v3, v10, v5 }, [I
    move-result-object v3
  .line 75
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    invoke-static { v9, v1, v4, v3, v0 }, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;
    move-result-object v1
  .line 77
    invoke-static { v9, v2, v2, v1 }, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z
  .line 79
    new-array v3, v11, [I
    const/16 v4, 3379
  .line 80
    invoke-static { v4, v3, v0 }, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V
  .line 82
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    invoke-static { v9, v4, v5, v6 }, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z
  .line 84
    invoke-static { v9, v2 }, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z
  .line 85
    invoke-static { v9, v1 }, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z
  .line 86
    invoke-static { v9 }, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z
  .line 88
    aget v0, v3, v0
    return v0
  :L1
  .array-data 4
    63t 48t 0t 0t
    -114t 48t 0t 0t
    41t 48t 0t 0t
    0t 0t 0t 0t
    64t 48t 0t 0t
    4t 0t 0t 0t
    51t 48t 0t 0t
    1t 0t 0t 0t
    56t 48t 0t 0t
  .end array-data
.end method

.method public static getMaxTextureSize()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 32
    invoke-static { }, Lcom/luck/picture/lib/utils/PSEglUtils;->getMaxTextureEgl14()I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 37
    const-string v1, "EglUtils"
    const-string v2, "getMaxTextureSize: "
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const/4 v0, 0
    return v0
.end method
