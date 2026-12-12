.class Lcom/google/android/material/shape/ShapeableDelegateV33$1;
.super Landroid/view/ViewOutlineProvider;
.source "ShapeableDelegateV33.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/shape/ShapeableDelegateV33;->initMaskOutlineProvider(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/shape/ShapeableDelegateV33;

.method constructor <init>(Lcom/google/android/material/shape/ShapeableDelegateV33;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 61
    iput-object p1, p0, Lcom/google/android/material/shape/ShapeableDelegateV33$1;->this$0:Lcom/google/android/material/shape/ShapeableDelegateV33;
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 3
  .line 64
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeableDelegateV33$1;->this$0:Lcom/google/android/material/shape/ShapeableDelegateV33;
    iget-object p1, p1, Lcom/google/android/material/shape/ShapeableDelegateV33;->shapePath:Landroid/graphics/Path;
    invoke-virtual { p1 }, Landroid/graphics/Path;->isEmpty()Z
    move-result p1
    if-nez p1, :L0
  .line 65
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeableDelegateV33$1;->this$0:Lcom/google/android/material/shape/ShapeableDelegateV33;
    iget-object p1, p1, Lcom/google/android/material/shape/ShapeableDelegateV33;->shapePath:Landroid/graphics/Path;
    invoke-virtual { p2, p1 }, Landroid/graphics/Outline;->setPath(Landroid/graphics/Path;)V
  :L0
    return-void
.end method
