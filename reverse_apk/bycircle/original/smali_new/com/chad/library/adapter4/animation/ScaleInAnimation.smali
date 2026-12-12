.class public final Lcom/chad/library/adapter4/animation/ScaleInAnimation;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/animation/ItemAnimator;
.source "ScaleInAnimation.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/animation/ScaleInAnimation$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u001b\u0008\u0007\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/chad/library/adapter4/animation/ScaleInAnimation;",
    "Lcom/chad/library/adapter4/animation/ItemAnimator;",
    "duration",
    "",
    "mFrom",
    "",
    "(JF)V",
    "interpolator",
    "Landroid/view/animation/DecelerateInterpolator;",
    "animator",
    "Landroid/animation/Animator;",
    "view",
    "Landroid/view/View;",
    "Companion",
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

.field public final static Companion:Lcom/chad/library/adapter4/animation/ScaleInAnimation$Companion;

.field private final static DEFAULT_SCALE_FROM:F = 0.5F

.field private final duration:J

.field private final interpolator:Landroid/view/animation/DecelerateInterpolator;

.field private final mFrom:F

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/chad/library/adapter4/animation/ScaleInAnimation$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/chad/library/adapter4/animation/ScaleInAnimation$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->Companion:Lcom/chad/library/adapter4/animation/ScaleInAnimation$Companion;
    return-void
.end method

.method public constructor <init>()V
  .registers 7
    const/4 v4, 3
    const/4 v5, 0
    const-wide/16 v1, 0
    const/4 v3, 0
    move-object v0, p0
    invoke-direct/range { v0 .. v5 }, Lcom/chad/library/adapter4/animation/ScaleInAnimation;-><init>(JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(J)V
  .registers 9
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p0
    move-wide v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/chad/library/adapter4/animation/ScaleInAnimation;-><init>(JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(JF)V
  .registers 4
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    iput-wide p1, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->duration:J
  .line 15
    iput p3, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->mFrom:F
  .line 18
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { p1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    iput-object p1, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->interpolator:Landroid/view/animation/DecelerateInterpolator;
    return-void
.end method

.method public synthetic constructor <init>(JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    and-int/lit8 p5, p4, 1
    if-eqz p5, :L0
    const-wide/16 p1, 300
  :L0
    and-int/lit8 p4, p4, 2
    if-eqz p4, :L1
    const/high16 p3, 16128
  :L1
  .line 13
    invoke-direct { p0, p1, p2, p3 }, Lcom/chad/library/adapter4/animation/ScaleInAnimation;-><init>(JF)V
    return-void
.end method

.method public animator(Landroid/view/View;)Landroid/animation/Animator;
  .registers 8
    const-string/jumbo v0, "view"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 21
    iget v0, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->mFrom:F
    const/4 v1, 2
    new-array v2, v1, [F
    const/4 v3, 0
    aput v0, v2, v3
    const/4 v0, 1
    const/high16 v4, 16256
    aput v4, v2, v0
    const-string v5, "scaleX"
    invoke-static { p1, v5, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 23
    iget v5, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->mFrom:F
    new-array v1, v1, [F
    aput v5, v1, v3
    aput v4, v1, v0
    const-string v0, "scaleY"
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 25
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 26
    iget-wide v3, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->duration:J
    invoke-virtual { v0, v3, v4 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 27
    iget-object v1, p0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;->interpolator:Landroid/view/animation/DecelerateInterpolator;
    check-cast v1, Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 28
    check-cast v2, Landroid/animation/Animator;
    invoke-virtual { v0, v2 }, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;
    move-result-object v1
    check-cast p1, Landroid/animation/Animator;
    invoke-virtual { v1, p1 }, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;
  .line 30
    check-cast v0, Landroid/animation/Animator;
    return-object v0
.end method
