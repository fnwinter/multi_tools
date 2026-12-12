.class final Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;
.super Lcom/blankj/utilcode/util/ToastUtils$AbsToast;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ToastUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "ActivityToast"
.end annotation

.field private static sShowingIndex:I

.field private iToast:Lcom/blankj/utilcode/util/ToastUtils$IToast;

.field private mActivityLifecycleCallbacks:Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method constructor <init>(Lcom/blankj/utilcode/util/ToastUtils;)V
  .registers 2
  .line 662
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;-><init>(Lcom/blankj/utilcode/util/ToastUtils;)V
    return-void
.end method

.method static synthetic access$200(Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;)Z
  .registers 1
  .line 654
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->isShowing()Z
    move-result p0
    return p0
.end method

.method static synthetic access$300(Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;Landroid/app/Activity;IZ)V
  .registers 4
  .line 654
    invoke-direct { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->showWithActivityView(Landroid/app/Activity;IZ)V
    return-void
.end method

.method private isShowing()Z
  .registers 2
  .line 782
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mActivityLifecycleCallbacks:Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private registerLifecycleCallback()V
  .registers 3
  .line 764
    sget v0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->sShowingIndex:I
  .line 765
    new-instance v1, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$2;
    invoke-direct { v1, p0, v0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$2;-><init>(Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;I)V
    iput-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mActivityLifecycleCallbacks:Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;
  .line 773
    invoke-static { v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->addActivityLifecycleCallbacks(Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;)V
    return-void
.end method

.method private showSystemToast(I)Lcom/blankj/utilcode/util/ToastUtils$IToast;
  .registers 4
  .line 729
    new-instance v0, Lcom/blankj/utilcode/util/ToastUtils$SystemToast;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-direct { v0, v1 }, Lcom/blankj/utilcode/util/ToastUtils$SystemToast;-><init>(Lcom/blankj/utilcode/util/ToastUtils;)V
  .line 730
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    iput-object v1, v0, Lcom/blankj/utilcode/util/ToastUtils$SystemToast;->mToast:Landroid/widget/Toast;
  .line 731
    invoke-virtual { v0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$SystemToast;->show(I)V
    return-object v0
.end method

.method private showWithActivityView(Landroid/app/Activity;IZ)V
  .registers 7
  .line 744
    invoke-virtual { p1 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-eqz p1, :L1
  .line 746
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/view/ViewGroup;
  .line 747
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 750
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getGravity()I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 751
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getYOffset()I
    move-result v1
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getNavBarHeight()I
    move-result v2
    add-int/2addr v1, v2
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 752
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getYOffset()I
    move-result v1
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getStatusBarHeight()I
    move-result v2
    add-int/2addr v1, v2
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 753
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v1 }, Landroid/widget/Toast;->getXOffset()I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 754
    invoke-virtual { p0, p2 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->getToastViewSnapshot(I)Landroid/view/View;
    move-result-object p2
    if-eqz p3, :L0
    const/4 p3, 0
  .line 756
    invoke-virtual { p2, p3 }, Landroid/view/View;->setAlpha(F)V
  .line 757
    invoke-virtual { p2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p3
    const/high16 v1, 16256
    invoke-virtual { p3, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p3
    const-wide/16 v1, 200
    invoke-virtual { p3, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p3
    invoke-virtual { p3 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L0
  .line 759
    invoke-virtual { p1, p2, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
    return-void
.end method

.method private showWithActivityWindow(Landroid/app/Activity;I)Lcom/blankj/utilcode/util/ToastUtils$IToast;
  .registers 6
  .line 736
    new-instance v0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-virtual { p1 }, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object p1
    const/16 v2, 99
    invoke-direct { v0, v1, p1, v2 }, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;-><init>(Lcom/blankj/utilcode/util/ToastUtils;Landroid/view/WindowManager;I)V
    const/4 p1, -1
  .line 737
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->getToastViewSnapshot(I)Landroid/view/View;
    move-result-object p1
    iput-object p1, v0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToastView:Landroid/view/View;
  .line 738
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    iput-object p1, v0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->mToast:Landroid/widget/Toast;
  .line 739
    invoke-virtual { v0, p2 }, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->show(I)V
    return-object v0
.end method

.method private unregisterLifecycleCallback()V
  .registers 2
  .line 777
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mActivityLifecycleCallbacks:Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->removeActivityLifecycleCallbacks(Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;)V
    const/4 v0, 0
  .line 778
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mActivityLifecycleCallbacks:Lcom/blankj/utilcode/util/Utils$ActivityLifecycleCallbacks;
    return-void
.end method

.method public cancel()V
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L0
  .registers 5
  .line 703
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->isShowing()Z
    move-result v0
    if-eqz v0, :L4
  .line 704
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->unregisterLifecycleCallback()V
  .line 705
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getActivityList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/Activity;
  .line 706
    invoke-static { v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->isActivityAlive(Landroid/app/Activity;)Z
    move-result v2
    if-nez v2, :L1
    goto :L0
  :L1
  .line 709
    invoke-virtual { v1 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :L0
  .line 711
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
  .line 712
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "TAG_TOAST"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget v3, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->sShowingIndex:I
    add-int/lit8 v3, v3, -1
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  :L2
  .line 715
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L3
    goto :L0
  :L4
  .line 721
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->iToast:Lcom/blankj/utilcode/util/ToastUtils$IToast;
    if-eqz v0, :L5
  .line 722
    invoke-interface { v0 }, Lcom/blankj/utilcode/util/ToastUtils$IToast;->cancel()V
    const/4 v0, 0
  .line 723
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->iToast:Lcom/blankj/utilcode/util/ToastUtils$IToast;
  :L5
  .line 725
    invoke-super { p0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->cancel()V
    return-void
.end method

.method public show(I)V
  .registers 7
  .line 667
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->mToast:Landroid/widget/Toast;
    if-nez v0, :L0
    return-void
  :L0
  .line 668
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->isAppForeground()Z
    move-result v0
    if-nez v0, :L1
  .line 670
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->showSystemToast(I)Lcom/blankj/utilcode/util/ToastUtils$IToast;
    move-result-object p1
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->iToast:Lcom/blankj/utilcode/util/ToastUtils$IToast;
    return-void
  :L1
  .line 674
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getActivityList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/Activity;
  .line 675
    invoke-static { v2 }, Lcom/blankj/utilcode/util/UtilsBridge;->isActivityAlive(Landroid/app/Activity;)Z
    move-result v4
    if-nez v4, :L3
    goto :L2
  :L3
    if-nez v1, :L4
  .line 680
    invoke-direct { p0, v2, p1 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->showWithActivityWindow(Landroid/app/Activity;I)Lcom/blankj/utilcode/util/ToastUtils$IToast;
    move-result-object v1
    iput-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->iToast:Lcom/blankj/utilcode/util/ToastUtils$IToast;
    move v1, v3
    goto :L2
  :L4
  .line 682
    sget v4, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->sShowingIndex:I
    invoke-direct { p0, v2, v4, v3 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->showWithActivityView(Landroid/app/Activity;IZ)V
    goto :L2
  :L5
    if-eqz v1, :L8
  .line 686
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->registerLifecycleCallback()V
  .line 687
    new-instance v0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$1;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$1;-><init>(Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;)V
    if-nez p1, :L6
    const-wide/16 v1, 2000
    goto :L7
  :L6
    const-wide/16 v1, 3500
  :L7
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/UtilsBridge;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 694
    sget p1, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->sShowingIndex:I
    add-int/2addr p1, v3
    sput p1, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->sShowingIndex:I
    goto :L9
  :L8
  .line 697
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->showSystemToast(I)Lcom/blankj/utilcode/util/ToastUtils$IToast;
    move-result-object p1
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->iToast:Lcom/blankj/utilcode/util/ToastUtils$IToast;
  :L9
    return-void
.end method
