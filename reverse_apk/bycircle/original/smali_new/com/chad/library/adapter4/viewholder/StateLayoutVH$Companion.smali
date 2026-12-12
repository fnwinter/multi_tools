.class public final Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;
.super Ljava/lang/Object;
.source "StateLayoutVH.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0002\u00a8\u0006\t"
  }
  d2 = {
    "Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;",
    "",
    "()V",
    "setStateView",
    "",
    "rootView",
    "Landroid/view/ViewGroup;",
    "stateView",
    "Landroid/view/View;",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;-><init>()V
    return-void
.end method

.method public final static synthetic access$setStateView(Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;Landroid/view/ViewGroup;Landroid/view/View;)V
  .registers 3
  .line 33
    invoke-direct { p0, p1, p2 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;->setStateView(Landroid/view/ViewGroup;Landroid/view/View;)V
    return-void
.end method

.method private final setStateView(Landroid/view/ViewGroup;Landroid/view/View;)V
  .registers 5
    if-nez p2, :L0
  .line 36
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->removeAllViews()V
    return-void
  :L0
  .line 40
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 41
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 42
    invoke-static { v0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    return-void
  :L1
  .line 48
    invoke-virtual { p2 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 49
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :L2
  .line 50
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0, p2 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L2
  .line 54
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-nez v0, :L3
  .line 55
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/16 v1, 17
  .line 58
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 57
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;
  .line 55
    invoke-virtual { p2, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 62
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->removeAllViews()V
  .line 63
    invoke-virtual { p1, p2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-void
.end method
