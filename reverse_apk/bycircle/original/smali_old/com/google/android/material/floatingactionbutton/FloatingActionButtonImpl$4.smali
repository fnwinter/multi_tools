.class Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$4;
.super Ljava/lang/Object;
.implements Landroid/animation/TypeEvaluator;
.source "FloatingActionButtonImpl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl;->workAroundOreoBug(Landroid/animation/ObjectAnimator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/animation/TypeEvaluator<",
    "Ljava/lang/Float;",
    ">;"
  }
.end annotation

.field final floatEvaluator:Landroid/animation/FloatEvaluator;

.field final synthetic this$0:Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl;

.method constructor <init>(Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 714
    iput-object p1, p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$4;->this$0:Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 715
    new-instance p1, Landroid/animation/FloatEvaluator;
    invoke-direct { p1 }, Landroid/animation/FloatEvaluator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$4;->floatEvaluator:Landroid/animation/FloatEvaluator;
    return-void
.end method

.method public evaluate(FLjava/lang/Float;Ljava/lang/Float;)Ljava/lang/Float;
  .registers 5
  .line 719
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$4;->floatEvaluator:Landroid/animation/FloatEvaluator;
    invoke-virtual { v0, p1, p2, p3 }, Landroid/animation/FloatEvaluator;->evaluate(FLjava/lang/Number;Ljava/lang/Number;)Ljava/lang/Float;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const p2, 1036831949
    cmpg-float p2, p1, p2
    if-gez p2, :L0
    const/4 p1, 0
  :L0
  .line 720
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 714
    check-cast p2, Ljava/lang/Float;
    check-cast p3, Ljava/lang/Float;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$4;->evaluate(FLjava/lang/Float;Ljava/lang/Float;)Ljava/lang/Float;
    move-result-object p1
    return-object p1
.end method
