.class Landroidx/transition/ChangeImageTransform$1;
.super Ljava/lang/Object;
.implements Landroid/animation/TypeEvaluator;
.source "ChangeImageTransform.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/ChangeImageTransform;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/animation/TypeEvaluator<",
    "Landroid/graphics/Matrix;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public evaluate(FLandroid/graphics/Matrix;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;
  .registers 4
    const/4 p1, 0
    return-object p1
.end method

.method public bridge synthetic evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
  .line 56
    check-cast p2, Landroid/graphics/Matrix;
    check-cast p3, Landroid/graphics/Matrix;
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/transition/ChangeImageTransform$1;->evaluate(FLandroid/graphics/Matrix;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;
    move-result-object p1
    return-object p1
.end method
