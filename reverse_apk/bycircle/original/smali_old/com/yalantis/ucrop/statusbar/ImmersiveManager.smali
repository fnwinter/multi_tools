.class public Lcom/yalantis/ucrop/statusbar/ImmersiveManager;
.super Ljava/lang/Object;
.source "ImmersiveManager.java"

.field private final static TAG_FAKE_STATUS_BAR_VIEW:Ljava/lang/String; = "TAG_FAKE_STATUS_BAR_VIEW"

.field private final static TAG_MARGIN_ADDED:Ljava/lang/String; = "TAG_MARGIN_ADDED"

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static immersiveAboveAPI23(Landroidx/appcompat/app/AppCompatActivity;IIZ)V
  .registers 10
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    move v3, p1
    move v4, p2
    move v5, p3
  .line 36
    invoke-static/range { v0 .. v5 }, Lcom/yalantis/ucrop/statusbar/ImmersiveManager;->immersiveAboveAPI23(Landroidx/appcompat/app/AppCompatActivity;ZZIIZ)V
    return-void
.end method

.method public static immersiveAboveAPI23(Landroidx/appcompat/app/AppCompatActivity;ZZIIZ)V
  .catch Ljava/lang/Exception; { :L0 .. :L9 } :L11
  .registers 11
  :L0
  .line 48
    invoke-virtual { p0 }, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, -32768
    const/high16 v2, 3072
    const/4 v3, 0
    const/4 v4, 1
    if-eqz p1, :L2
    if-eqz p2, :L2
  .line 61
    invoke-virtual { v0, v2 }, Landroid/view/Window;->clearFlags(I)V
    if-nez p3, :L1
    move v3, v4
  :L1
  .line 63
    invoke-static { p0, v4, v4, v3, p5 }, Lcom/yalantis/ucrop/statusbar/LightStatusBarUtils;->setLightStatusBar(Landroid/app/Activity;ZZZZ)V
  .line 68
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
    goto :L8
  :L2
    if-nez p1, :L5
    if-nez p2, :L5
  .line 73
    invoke-virtual { v0, v4 }, Landroid/view/Window;->requestFeature(I)Z
  .line 74
    invoke-virtual { v0, v2 }, Landroid/view/Window;->clearFlags(I)V
    if-nez p3, :L3
    goto :L4
  :L3
    move v4, v3
  :L4
  .line 77
    invoke-static { p0, v3, v3, v4, p5 }, Lcom/yalantis/ucrop/statusbar/LightStatusBarUtils;->setLightStatusBar(Landroid/app/Activity;ZZZZ)V
  .line 82
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
    goto :L8
  :L5
    if-nez p1, :L10
  .line 85
    invoke-virtual { v0, v4 }, Landroid/view/Window;->requestFeature(I)Z
  .line 86
    invoke-virtual { v0, v2 }, Landroid/view/Window;->clearFlags(I)V
    if-nez p3, :L6
    move p1, v4
    goto :L7
  :L6
    move p1, v3
  :L7
  .line 88
    invoke-static { p0, v3, v4, p1, p5 }, Lcom/yalantis/ucrop/statusbar/LightStatusBarUtils;->setLightStatusBar(Landroid/app/Activity;ZZZZ)V
  .line 93
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  :L8
  .line 99
    invoke-virtual { v0, p3 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 100
    invoke-virtual { v0, p4 }, Landroid/view/Window;->setNavigationBarColor(I)V
  :L9
    goto :L12
  :L10
    return-void
  :L11
    move-exception p0
  .line 104
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L12
    return-void
.end method

.method private static initBarBelowLOLLIPOP(Landroid/app/Activity;)V
  .registers 3
  .line 110
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, 1024
  .line 111
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 113
    invoke-static { p0 }, Lcom/yalantis/ucrop/statusbar/ImmersiveManager;->setupStatusBarView(Landroid/app/Activity;)V
    return-void
.end method

.method private static setupStatusBarView(Landroid/app/Activity;)V
  .registers 6
  .line 117
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
  .line 118
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    const-string v2, "TAG_FAKE_STATUS_BAR_VIEW"
    invoke-virtual { v1, v2 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v1
    const/4 v2, 0
    if-nez v1, :L0
  .line 120
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 121
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -1
  .line 122
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/DensityUtil;->getStatusBarHeight(Landroid/content/Context;)I
    move-result p0
    invoke-direct { v3, v4, p0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/16 p0, 48
  .line 123
    iput p0, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 124
    invoke-virtual { v1, v3 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 125
    invoke-virtual { v1, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 126
    const-string p0, "TAG_MARGIN_ADDED"
    invoke-virtual { v1, p0 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 127
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    check-cast p0, Landroid/view/ViewGroup;
    invoke-virtual { p0, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 129
    invoke-virtual { v1, v2 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method
