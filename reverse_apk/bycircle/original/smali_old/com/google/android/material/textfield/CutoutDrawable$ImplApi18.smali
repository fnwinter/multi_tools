.class Lcom/google/android/material/textfield/CutoutDrawable$ImplApi18;
.super Lcom/google/android/material/textfield/CutoutDrawable;
.source "CutoutDrawable.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/textfield/CutoutDrawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ImplApi18"
.end annotation

.method constructor <init>(Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;)V
  .registers 3
    const/4 v0, 0
  .line 86
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/textfield/CutoutDrawable;-><init>(Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;Lcom/google/android/material/textfield/CutoutDrawable$1;)V
    return-void
.end method

.method protected drawStrokeShape(Landroid/graphics/Canvas;)V
  .registers 3
  .line 91
    iget-object v0, p0, Lcom/google/android/material/textfield/CutoutDrawable$ImplApi18;->drawableState:Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;
    invoke-static { v0 }, Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;->access$200(Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;)Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 92
    invoke-super { p0, p1 }, Lcom/google/android/material/textfield/CutoutDrawable;->drawStrokeShape(Landroid/graphics/Canvas;)V
    goto :L1
  :L0
  .line 95
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 97
    iget-object v0, p0, Lcom/google/android/material/textfield/CutoutDrawable$ImplApi18;->drawableState:Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;
    invoke-static { v0 }, Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;->access$200(Lcom/google/android/material/textfield/CutoutDrawable$CutoutDrawableState;)Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipOutRect(Landroid/graphics/RectF;)Z
  .line 101
    invoke-super { p0, p1 }, Lcom/google/android/material/textfield/CutoutDrawable;->drawStrokeShape(Landroid/graphics/Canvas;)V
  .line 102
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L1
    return-void
.end method
