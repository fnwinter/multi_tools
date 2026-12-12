.class Lcom/google/android/material/shape/MaterialShapeDrawable$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;
.source "MaterialShapeDrawable.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/shape/MaterialShapeDrawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/shape/MaterialShapeDrawable;

.method constructor <init>(Lcom/google/android/material/shape/MaterialShapeDrawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 125
    iput-object p1, p0, Lcom/google/android/material/shape/MaterialShapeDrawable$1;->this$0:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public apply(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/CornerSize;
  .registers 4
  .line 131
    instance-of v0, p1, Lcom/google/android/material/shape/RelativeCornerSize;
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 133
    new-instance v0, Lcom/google/android/material/shape/AdjustedCornerSize;
    iget-object v1, p0, Lcom/google/android/material/shape/MaterialShapeDrawable$1;->this$0:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-static { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->access$000(Lcom/google/android/material/shape/MaterialShapeDrawable;)F
    move-result v1
    neg-float v1, v1
    invoke-direct { v0, v1, p1 }, Lcom/google/android/material/shape/AdjustedCornerSize;-><init>(FLcom/google/android/material/shape/CornerSize;)V
    move-object p1, v0
  :L1
    return-object p1
.end method
