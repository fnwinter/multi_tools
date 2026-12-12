.class Lcom/kongzue/dialogx/util/views/BlurView$2;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "BlurView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/util/views/BlurView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/BlurView;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/BlurView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 286
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreDraw()Z
  .catch Ljava/lang/Exception; { :L2 .. :L4 } :L6
  .catchall { :L2 .. :L4 } :L5
  .catchall { :L7 .. :L8 } :L5
  .registers 12
    const/4 v0, 2
  .line 289
    new-array v0, v0, [I
  .line 290
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v1 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$100(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 291
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$200(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/view/View;
    move-result-object v2
    const/4 v3, 1
    if-eqz v2, :L11
  .line 292
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->isShown()Z
    move-result v4
    if-eqz v4, :L11
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->prepare()Z
    move-result v4
    if-eqz v4, :L11
  .line 293
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$100(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v4
    const/4 v5, 0
    if-eq v4, v1, :L0
    move v1, v3
    goto :L1
  :L0
    move v1, v5
  :L1
  .line 294
    invoke-virtual { v2, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 295
    aget v4, v0, v5
    neg-int v4, v4
  .line 296
    aget v6, v0, v3
    neg-int v6, v6
  .line 298
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v7, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getLocationOnScreen([I)V
  .line 299
    aget v7, v0, v5
    add-int/2addr v4, v7
  .line 300
    aget v0, v0, v3
    add-int/2addr v6, v0
  .line 303
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$400(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v0
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v7 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$300(Lcom/kongzue/dialogx/util/views/BlurView;)I
    move-result v7
    const v8, 16777215
    and-int/2addr v7, v8
    invoke-virtual { v0, v7 }, Landroid/graphics/Bitmap;->eraseColor(I)V
  .line 305
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 306
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v7, v3 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$602(Lcom/kongzue/dialogx/util/views/BlurView;Z)Z
  .line 307
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->access$708()I
  :L2
  .line 309
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v7 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v7
    iget-object v8, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v8 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$400(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v8
    invoke-virtual { v8 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v8
    int-to-float v8, v8
    const/high16 v9, 16256
    mul-float/2addr v8, v9
    iget-object v10, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v10 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v10
    int-to-float v10, v10
    div-float/2addr v8, v10
    iget-object v10, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v10 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$400(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v10
    invoke-virtual { v10 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v10
    int-to-float v10, v10
    mul-float/2addr v10, v9
    iget-object v9, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v9 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v9
    int-to-float v9, v9
    div-float/2addr v10, v9
    invoke-virtual { v7, v8, v10 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 310
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v7 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v7
    neg-int v4, v4
    int-to-float v4, v4
    neg-int v6, v6
    int-to-float v6, v6
    invoke-virtual { v7, v4, v6 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 311
    invoke-virtual { v2 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    if-eqz v4, :L3
  .line 312
    invoke-virtual { v2 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v6 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v6
    invoke-virtual { v4, v6 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L3
  .line 314
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v4
    invoke-virtual { v2, v4 }, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
  :L4
    goto :L8
  :L5
    move-exception v1
    goto :L10
  :L6
    move-exception v2
  :L7
  .line 316
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->isDebug()Z
    move-result v4
    if-eqz v4, :L8
    invoke-virtual { v2 }, Ljava/lang/Exception;->printStackTrace()V
  :L8
  .line 318
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v2, v5 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$602(Lcom/kongzue/dialogx/util/views/BlurView;Z)Z
  .line 319
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->access$710()I
  .line 320
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 323
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$400(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v2
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$100(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-virtual { v0, v2, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->blur(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    if-nez v1, :L9
  .line 325
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$800(Lcom/kongzue/dialogx/util/views/BlurView;)Z
    move-result v0
    if-eqz v0, :L11
  :L9
  .line 326
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->invalidate()V
    goto :L11
  :L10
  .line 318
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v2, v5 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$602(Lcom/kongzue/dialogx/util/views/BlurView;Z)Z
  .line 319
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->access$710()I
  .line 320
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView$2;->this$0:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-static { v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 321
    throw v1
  :L11
    return v3
.end method
