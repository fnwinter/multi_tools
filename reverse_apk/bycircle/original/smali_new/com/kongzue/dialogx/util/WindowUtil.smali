.class public Lcom/kongzue/dialogx/util/WindowUtil;
.super Ljava/lang/Object;
.source "WindowUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/view/View;Z)V
  .registers 3
  .line 31
    invoke-static { p0, p1, p2 }, Lcom/kongzue/dialogx/util/WindowUtil;->showNow(Landroid/app/Activity;Landroid/view/View;Z)V
    return-void
.end method

.method public static dismiss(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogView"
    }
  .end annotation
  .registers 3
  .line 107
    invoke-virtual { p0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    if-eqz v0, :L0
  .line 108
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v1
    if-eqz v1, :L0
  .line 109
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v0
    const-string/jumbo v1, "window"
    invoke-virtual { v0, v1 }, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
  .line 110
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
    check-cast p0, Landroid/view/View;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L0
    return-void
.end method

.method public static show(Landroid/app/Activity;Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "dialogView",
      "touchEnable"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 5
  :L0
  .line 35
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L1
  .line 36
    invoke-static { p0, p1, p2 }, Lcom/kongzue/dialogx/util/WindowUtil;->showNow(Landroid/app/Activity;Landroid/view/View;Z)V
    return-void
  :L1
  .line 38
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/kongzue/dialogx/util/WindowUtil$1;
    invoke-direct { v1, p0, p1, p2 }, Lcom/kongzue/dialogx/util/WindowUtil$1;-><init>(Landroid/app/Activity;Landroid/view/View;Z)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L2
    return-void
  :L3
    if-eqz p0, :L4
  .line 46
    invoke-virtual { p0 }, Landroid/app/Activity;->isDestroyed()Z
    move-result v0
    if-nez v0, :L4
  .line 47
    invoke-static { p0, p1, p2 }, Lcom/kongzue/dialogx/util/WindowUtil;->showNow(Landroid/app/Activity;Landroid/view/View;Z)V
  :L4
    return-void
.end method

.method private static showNow(Landroid/app/Activity;Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "dialogView",
      "touchEnable"
    }
  .end annotation
  .registers 8
  .line 53
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->globalHoverWindow:Z
    const/4 v1, 1
    if-eqz v0, :L0
    invoke-static { p0 }, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L0
  .line 54
    const-string/jumbo p1, "\u4f7f\u7528 DialogX.globalHoverWindow \u5fc5\u987b\u5f00\u542f\u60ac\u6d6e\u7a97\u6743\u9650"
    invoke-static { p0, p1, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/widget/Toast;->show()V
  .line 55
    new-instance p1, Landroid/content/Intent;
    invoke-direct { p1 }, Landroid/content/Intent;-><init>()V
  .line 56
    const-string p2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"
    invoke-virtual { p1, p2 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
  .line 57
    invoke-virtual { p0, p1 }, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L0
  .line 60
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 61
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    if-eqz v2, :L1
  .line 62
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
    invoke-virtual { v2, p1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L1
  .line 64
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -1
    invoke-direct { v2, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, p1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 65
    const-string/jumbo v2, "window"
    invoke-virtual { p0, v2 }, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/WindowManager;
  .line 66
    new-instance v3, Landroid/view/WindowManager$LayoutParams;
    invoke-direct { v3 }, Landroid/view/WindowManager$LayoutParams;-><init>()V
    const/16 v4, 16
  .line 67
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I
    const/4 v4, -2
  .line 68
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->format:I
  .line 69
    sget-boolean v4, Lcom/kongzue/dialogx/DialogX;->globalHoverWindow:Z
    if-eqz v4, :L2
    const/16 v4, 2038
  .line 71
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->type:I
    goto :L3
  :L2
    const/16 v4, 1003
  .line 76
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->type:I
  :L3
    const v4, 201327872
  .line 78
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I
    if-nez p2, :L4
  .line 84
    new-instance p2, Lcom/kongzue/dialogx/util/WindowUtil$2;
    invoke-direct { p2, p0 }, Lcom/kongzue/dialogx/util/WindowUtil$2;-><init>(Landroid/app/Activity;)V
    invoke-virtual { p1, p2 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  :L4
  .line 100
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 p1, 28
    if-lt p0, p1, :L5
  .line 101
    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I
  :L5
  .line 103
    invoke-interface { v2, v0, v3 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method
