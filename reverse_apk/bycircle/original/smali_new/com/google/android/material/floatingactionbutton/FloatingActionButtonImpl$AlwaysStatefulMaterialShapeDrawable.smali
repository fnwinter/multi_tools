.class Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$AlwaysStatefulMaterialShapeDrawable;
.super Lcom/google/android/material/shape/MaterialShapeDrawable;
.source "FloatingActionButtonImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "AlwaysStatefulMaterialShapeDrawable"
.end annotation

.method constructor <init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 2
  .line 888
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method public isStateful()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
