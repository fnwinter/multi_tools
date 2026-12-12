.class public final Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/animation/ItemAnimator;
.source "SlideInLeftAnimation.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0011\u0008\u0007\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
  }
  d2 = {
    "Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;",
    "Lcom/chad/library/adapter4/animation/ItemAnimator;",
    "duration",
    "",
    "(J)V",
    "interpolator",
    "Landroid/view/animation/DecelerateInterpolator;",
    "animator",
    "Landroid/animation/Animator;",
    "view",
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

.field private final duration:J

.field private final interpolator:Landroid/view/animation/DecelerateInterpolator;

.method public constructor <init>()V
  .registers 5
    const/4 v0, 1
    const/4 v1, 0
    const-wide/16 v2, 0
    invoke-direct { p0, v2, v3, v0, v1 }, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;-><init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(J)V
  .registers 3
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 13
    iput-wide p1, p0, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;->duration:J
  .line 16
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;
    const p2, 1072064102
    invoke-direct { p1, p2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    iput-object p1, p0, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;->interpolator:Landroid/view/animation/DecelerateInterpolator;
    return-void
.end method

.method public synthetic constructor <init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 1
    if-eqz p3, :L0
    const-wide/16 p1, 400
  :L0
  .line 12
    invoke-direct { p0, p1, p2 }, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;-><init>(J)V
    return-void
.end method

.method public animator(Landroid/view/View;)Landroid/animation/Animator;
  .registers 5
    const-string/jumbo v0, "view"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-virtual { p1 }, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    neg-float v0, v0
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    aput v0, v1, v2
    const/4 v0, 0
    const/4 v2, 1
    aput v0, v1, v2
    const-string/jumbo v0, "translationX"
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 20
    iget-wide v0, p0, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;->duration:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 21
    iget-object v0, p0, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;->interpolator:Landroid/view/animation/DecelerateInterpolator;
    check-cast v0, Landroid/animation/TimeInterpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 22
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Landroid/animation/Animator;
    return-object p1
.end method
