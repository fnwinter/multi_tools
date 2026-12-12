.class final Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;
.super Lcom/blankj/utilcode/util/ToastUtils$AbsToast;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ToastUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "WindowManagerToast"
.end annotation

.field private mParams:Landroid/view/WindowManager$LayoutParams;

.field private mWM:Landroid/view/WindowManager;

.method constructor <init>(Lcom/blankj/utilcode/util/ToastUtils;I)V
  .registers 4
  .line 589
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;-><init>(Lcom/blankj/utilcode/util/ToastUtils;)V
  .line 590
    new-instance p1, Landroid/view/WindowManager$LayoutParams;
    invoke-direct { p1 }, Landroid/view/WindowManager$LayoutParams;-><init>()V
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
  .line 591
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p1
    const-string/jumbo v0, "window"
    invoke-virtual { p1, v0 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/WindowManager;
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mWM:Landroid/view/WindowManager;
  .line 592
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->type:I
    return-void
.end method

.method constructor <init>(Lcom/blankj/utilcode/util/ToastUtils;Landroid/view/WindowManager;I)V
  .registers 4
  .line 596
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;-><init>(Lcom/blankj/utilcode/util/ToastUtils;)V
  .line 597
    new-instance p1, Landroid/view/WindowManager$LayoutParams;
    invoke-direct { p1 }, Landroid/view/WindowManager$LayoutParams;-><init>()V
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
  .line 598
    iput-object p2, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mWM:Landroid/view/WindowManager;
  .line 599
    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->type:I
    return-void
.end method

.method public cancel()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 3
  :L0
  .line 645
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mWM:Landroid/view/WindowManager;
    if-eqz v0, :L1
  .line 646
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToastView:Landroid/view/View;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    const/4 v0, 0
  .line 647
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mWM:Landroid/view/WindowManager;
  :L1
  .line 650
    invoke-super { p0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->cancel()V
    return-void
.end method

.method public show(I)V
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L4
  .registers 5
  .line 604
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
    if-nez v0, :L0
    return-void
  :L0
  .line 605
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -2
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 606
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 607
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -3
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I
  .line 608
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    const v1, 16973828
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
  .line 609
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    const-string v1, "ToastWithoutNotification"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 610
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    const/16 v1, 152
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  .line 613
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;
  .line 615
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getGravity()I
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 616
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
    const/4 v1, 7
    and-int/2addr v0, v1
    const/high16 v2, 16256
    if-ne v0, v1, :L1
  .line 617
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->horizontalWeight:F
  :L1
  .line 619
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
    const/16 v1, 112
    and-int/2addr v0, v1
    if-ne v0, v1, :L2
  .line 620
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->verticalWeight:F
  :L2
  .line 623
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getXOffset()I
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I
  .line 624
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getYOffset()I
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 625
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getHorizontalMargin()F
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F
  .line 626
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getVerticalMargin()F
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F
  :L3
  .line 629
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mWM:Landroid/view/WindowManager;
    if-eqz v0, :L4
  .line 630
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToastView:Landroid/view/View;
    iget-object v2, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mParams:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 634
    new-instance v0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast$1;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast$1;-><init>(Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;)V
    if-nez p1, :L5
    const-wide/16 v1, 2000
    goto :L6
  :L5
    const-wide/16 v1, 3500
  :L6
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/UtilsBridge;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
