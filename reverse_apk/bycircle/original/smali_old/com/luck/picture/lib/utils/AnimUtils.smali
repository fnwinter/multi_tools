.class public Lcom/luck/picture/lib/utils/AnimUtils;
.super Ljava/lang/Object;
.source "AnimUtils.java"

.field public final static DURATION:I = 250

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static rotateArrow(Landroid/widget/ImageView;Z)V
  .registers 6
    const/4 v0, 0
    const/high16 v1, 17204
    if-eqz p1, :L0
    goto :L1
  :L0
    move v3, v1
    move v1, v0
    move v0, v3
  :L1
    const/4 p1, 2
  .line 32
    new-array p1, p1, [F
    const/4 v2, 0
    aput v0, p1, v2
    const/4 v0, 1
    aput v1, p1, v0
    const-string v0, "rotation"
    invoke-static { p0, v0, p1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p0
    const-wide/16 v0, 250
  .line 33
    invoke-virtual { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 34
    new-instance p1, Landroid/view/animation/LinearInterpolator;
    invoke-direct { p1 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { p0, p1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 35
    invoke-virtual { p0 }, Landroid/animation/ObjectAnimator;->start()V
    return-void
.end method

.method public static selectZoom(Landroid/view/View;)V
  .registers 5
  .line 44
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
    const/4 v1, 3
  .line 45
    new-array v2, v1, [F
    fill-array-data v2, :L0
    const-string v3, "scaleX"
    invoke-static { p0, v3, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 46
    new-array v1, v1, [F
    fill-array-data v1, :L1
    const-string v3, "scaleY"
    invoke-static { p0, v3, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p0
    const/4 v1, 2
  .line 47
    new-array v1, v1, [Landroid/animation/Animator;
    const/4 v3, 0
    aput-object v2, v1, v3
    const/4 v2, 1
    aput-object p0, v1, v2
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
    const-wide/16 v1, 250
  .line 48
    invoke-virtual { v0, v1, v2 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 49
    new-instance p0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { p0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { v0, p0 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 50
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
    return-void
  :L0
  .array-data 4
    0t 0t -128t 63t
    102t 102t -122t 63t
    0t 0t -128t 63t
  .end array-data
  :L1
  .array-data 4
    0t 0t -128t 63t
    102t 102t -122t 63t
    0t 0t -128t 63t
  .end array-data
.end method
