.class Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "ClickUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ClickUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "OnUtilsTouchListener"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener$LazyHolder;
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 530
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/blankj/utilcode/util/ClickUtils$1;)V
  .registers 2
  .line 524
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;-><init>()V
    return-void
.end method

.method public static getInstance()Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;
  .registers 1
  .line 527
    invoke-static { }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener$LazyHolder;->access$100()Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;
    move-result-object v0
    return-object v0
.end method

.method private processAlpha(Landroid/view/View;Z)V
  .registers 4
    if-eqz p2, :L0
    const/4 p2, -2
    goto :L1
  :L0
    const/4 p2, -3
  :L1
  .line 558
    invoke-virtual { p1, p2 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p2
  .line 559
    instance-of v0, p2, Ljava/lang/Float;
    if-nez v0, :L2
    return-void
  :L2
  .line 560
    check-cast p2, Ljava/lang/Float;
    invoke-virtual { p2 }, Ljava/lang/Float;->floatValue()F
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
    return-void
.end method

.method private processScale(Landroid/view/View;Z)V
  .registers 5
    const/4 v0, -1
  .line 547
    invoke-virtual { p1, v0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v0
  .line 548
    instance-of v1, v0, Ljava/lang/Float;
    if-nez v1, :L0
    return-void
  :L0
    const/high16 v1, 16256
    if-eqz p2, :L1
  .line 549
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result p2
    add-float/2addr v1, p2
  :L1
  .line 550
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 551
    invoke-virtual { p1, v1 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 552
    invoke-virtual { p1, v1 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const-wide/16 v0, 200
  .line 553
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 554
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 5
  .line 534
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p2
    const/4 v0, 0
    const/4 v1, 1
    if-nez p2, :L0
  .line 536
    invoke-direct { p0, p1, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;->processScale(Landroid/view/View;Z)V
  .line 537
    invoke-direct { p0, p1, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;->processAlpha(Landroid/view/View;Z)V
    goto :L2
  :L0
    if-eq p2, v1, :L1
    const/4 v1, 3
    if-ne p2, v1, :L2
  :L1
  .line 540
    invoke-direct { p0, p1, v0 }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;->processScale(Landroid/view/View;Z)V
  .line 541
    invoke-direct { p0, p1, v0 }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;->processAlpha(Landroid/view/View;Z)V
  :L2
    return v0
.end method
