.class public Lcom/luck/picture/lib/immersive/LightStatusBarUtils;
.super Ljava/lang/Object;
.source "LightStatusBarUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static initStatusBarStyle(Landroid/app/Activity;ZZ)V
  .registers 4
    if-eqz p1, :L0
    if-eqz p2, :L0
  .line 175
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    const/16 p1, 256
    invoke-virtual { p0, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L2
  :L0
    const/16 v0, 1280
    if-nez p1, :L1
    if-nez p2, :L1
  .line 177
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L2
  :L1
    if-nez p1, :L2
    if-eqz p2, :L2
  .line 181
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
  :L2
    return-void
.end method

.method private static setAndroidNativeLightStatusBar(Landroid/app/Activity;ZZZZ)V
  .catch Ljava/lang/Exception; { :L0 .. :L9 } :L9
  .registers 6
    if-eqz p3, :L7
  :L0
  .line 116
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    if-eqz p1, :L2
    if-eqz p2, :L2
    if-eqz p4, :L1
  .line 121
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    const/16 p1, 8448
    invoke-virtual { p0, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L1
  .line 124
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    const/16 p1, 256
    invoke-virtual { p0, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L2
    const/16 p3, 9472
    const/16 v0, 1280
    if-nez p1, :L4
    if-nez p2, :L4
    if-eqz p4, :L3
  .line 129
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, p3 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L3
  .line 134
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L4
    if-nez p1, :L6
    if-eqz p2, :L6
    if-eqz p4, :L5
  .line 142
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, p3 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L5
  .line 146
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L6
    return-void
  :L7
  .line 157
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    if-eqz p4, :L8
    const/16 p1, 8192
  .line 159
    invoke-virtual { p0, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L9
  :L8
    const/4 p1, 0
  .line 164
    invoke-virtual { p0, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
  :L9
    return-void
.end method

.method private static setFlymeLightStatusBar(Landroid/app/Activity;ZZZZ)Z
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L6
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 11
    const/4 v0, 0
    if-eqz p0, :L7
  .line 80
    invoke-static { p0, p1, p2 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->initStatusBarStyle(Landroid/app/Activity;ZZ)V
  :L0
  .line 82
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
  .line 83
    const-class v2, Landroid/view/WindowManager$LayoutParams;
    const-string v3, "MEIZU_FLAG_DARK_STATUS_BAR_ICON"
  .line 84
    invoke-virtual { v2, v3 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v2
  .line 85
    const-class v3, Landroid/view/WindowManager$LayoutParams;
    const-string v4, "meizuFlags"
  .line 86
    invoke-virtual { v3, v4 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v3
    const/4 v4, 1
  .line 87
    invoke-virtual { v2, v4 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 88
    invoke-virtual { v3, v4 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
    const/4 v5, 0
  .line 89
    invoke-virtual { v2, v5 }, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v2
  .line 90
    invoke-virtual { v3, v1 }, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v5
    if-eqz p4, :L1
    or-int/2addr v2, v5
    goto :L2
  :L1
    not-int v2, v2
    and-int/2addr v2, v5
  :L2
  .line 96
    invoke-virtual { v3, v1, v2 }, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
  .line 97
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
  :L3
  .line 100
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getFlymeVersion()I
    move-result v0
    const/4 v1, 7
    if-lt v0, v1, :L4
  .line 101
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;ZZZZ)V
  :L4
    move v0, v4
    goto :L7
  :L5
    move v0, v4
  :L6
  .line 104
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;ZZZZ)V
  :L7
    return v0
.end method

.method public static setLightStatusBar(Landroid/app/Activity;Z)V
  .registers 3
    const/4 v0, 0
  .line 28
    invoke-static { p0, v0, v0, v0, p1 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setLightStatusBar(Landroid/app/Activity;ZZZZ)V
    return-void
.end method

.method public static setLightStatusBar(Landroid/app/Activity;ZZZZ)V
  .registers 7
  .line 33
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getLightStatusBarAvailableRomType()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v1, 3
    if-eq v0, v1, :L0
    goto :L4
  :L0
  .line 47
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;ZZZZ)V
    goto :L4
  :L1
  .line 43
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setFlymeLightStatusBar(Landroid/app/Activity;ZZZZ)Z
    goto :L4
  :L2
  .line 35
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getMIUIVersionCode()I
    move-result v0
    const/4 v1, 7
    if-lt v0, v1, :L3
  .line 36
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;ZZZZ)V
    goto :L4
  :L3
  .line 38
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setMIUILightStatusBar(Landroid/app/Activity;ZZZZ)Z
  :L4
    return-void
.end method

.method public static setLightStatusBarAboveAPI23(Landroid/app/Activity;ZZZZ)V
  .registers 5
  .line 23
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setLightStatusBar(Landroid/app/Activity;ZZZZ)V
    return-void
.end method

.method private static setMIUILightStatusBar(Landroid/app/Activity;ZZZZ)Z
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 12
  .line 59
    invoke-static { p0, p1, p2 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->initStatusBarStyle(Landroid/app/Activity;ZZ)V
  .line 61
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const/4 v1, 0
  :L0
  .line 64
    const-string v2, "android.view.MiuiWindowManager$LayoutParams"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
  .line 65
    const-string v3, "EXTRA_FLAG_STATUS_BAR_DARK_MODE"
    invoke-virtual { v2, v3 }, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v3
  .line 66
    invoke-virtual { v3, v2 }, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v2
  .line 67
    const-string v3, "setExtraFlags"
    const/4 v4, 2
    new-array v4, v4, [Ljava/lang/Class;
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v5, v4, v1
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v6, 1
    aput-object v5, v4, v6
    invoke-virtual { v0, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 68
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v3
    if-eqz p4, :L1
    move v4, v2
    goto :L2
  :L1
    move v4, v1
  :L2
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v4, v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v0, v3, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return v6
  :L4
  .line 71
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/immersive/LightStatusBarUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;ZZZZ)V
    return v1
.end method
