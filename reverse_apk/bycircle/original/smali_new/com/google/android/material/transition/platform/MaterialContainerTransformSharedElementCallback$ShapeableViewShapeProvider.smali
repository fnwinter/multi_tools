.class public Lcom/google/android/material/transition/platform/MaterialContainerTransformSharedElementCallback$ShapeableViewShapeProvider;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/platform/MaterialContainerTransformSharedElementCallback$ShapeProvider;
.source "MaterialContainerTransformSharedElementCallback.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/transition/platform/MaterialContainerTransformSharedElementCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ShapeableViewShapeProvider"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 73
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public provideShape(Landroid/view/View;)Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 3
  .line 77
    instance-of v0, p1, Lcom/google/android/material/shape/Shapeable;
    if-eqz v0, :L0
  .line 78
    check-cast p1, Lcom/google/android/material/shape/Shapeable;
    invoke-interface { p1 }, Lcom/google/android/material/shape/Shapeable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method
