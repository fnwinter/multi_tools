.class Landroidx/transition/Transition$Impl26;
.super Ljava/lang/Object;
.source "Transition.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/Transition;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Impl26"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 2713
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static getTotalDuration(Landroid/animation/Animator;)J
  .registers 3
  .line 2716
    invoke-virtual { p0 }, Landroid/animation/Animator;->getTotalDuration()J
    move-result-wide v0
    return-wide v0
.end method

.method static setCurrentPlayTime(Landroid/animation/Animator;J)V
  .registers 3
  .line 2721
    check-cast p0, Landroid/animation/AnimatorSet;
    invoke-virtual { p0, p1, p2 }, Landroid/animation/AnimatorSet;->setCurrentPlayTime(J)V
    return-void
.end method
