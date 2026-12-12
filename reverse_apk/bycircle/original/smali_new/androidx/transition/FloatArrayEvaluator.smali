.class Landroidx/transition/FloatArrayEvaluator;
.super Ljava/lang/Object;
.implements Landroid/animation/TypeEvaluator;
.source "FloatArrayEvaluator.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/animation/TypeEvaluator<",
    "[F>;"
  }
.end annotation

.field private mArray:[F

.method constructor <init>([F)V
  .registers 2
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 40
    iput-object p1, p0, Landroidx/transition/FloatArrayEvaluator;->mArray:[F
    return-void
.end method

.method public bridge synthetic evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
  .line 27
    check-cast p2, [F
    check-cast p3, [F
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/transition/FloatArrayEvaluator;->evaluate(F[F[F)[F
    move-result-object p1
    return-object p1
.end method

.method public evaluate(F[F[F)[F
  .registers 8
  .line 57
    iget-object v0, p0, Landroidx/transition/FloatArrayEvaluator;->mArray:[F
    if-nez v0, :L0
  .line 59
    array-length v0, p2
    new-array v0, v0, [F
  :L0
    const/4 v1, 0
  :L1
  .line 62
    array-length v2, v0
    if-ge v1, v2, :L2
  .line 63
    aget v2, p2, v1
  .line 64
    aget v3, p3, v1
    sub-float/2addr v3, v2
    mul-float/2addr v3, p1
    add-float/2addr v2, v3
  .line 65
    aput v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    return-object v0
.end method
