.class Lcom/ltwoo/estep/view/CusWheelViewPicker$2;
.super Landroid/graphics/drawable/Drawable;
.source "CusWheelViewPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/CusWheelViewPicker;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;

.field final synthetic val$mRectFCurrentItem:Landroid/graphics/RectF;

.field final synthetic val$paintIndicator:Landroid/graphics/Paint;

.method constructor <init>(Lcom/ltwoo/estep/view/CusWheelViewPicker;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$mRectFCurrentItem",
      "val$paintIndicator"
    }
  .end annotation
  .registers 4
  .line 277
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iput-object p2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->val$mRectFCurrentItem:Landroid/graphics/RectF;
    iput-object p3, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->val$paintIndicator:Landroid/graphics/Paint;
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 8
  .line 282
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->val$mRectFCurrentItem:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelViewPicker;->viewWidth:I
    int-to-float v1, v1
    const/high16 v2, 16640
    div-float/2addr v1, v2
    iget-object v3, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-static { v3 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->\u002d$$Nest$mobtainSelectedAreaBorder(Lcom/ltwoo/estep/view/CusWheelViewPicker;)[I
    move-result-object v3
    const/4 v4, 0
    aget v3, v3, v4
    add-int/lit8 v3, v3, 16
    int-to-float v3, v3
    iget-object v4, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v4, v4, Lcom/ltwoo/estep/view/CusWheelViewPicker;->viewWidth:I
    int-to-float v4, v4
    const/high16 v5, 16608
    mul-float/2addr v4, v5
    div-float/2addr v4, v2
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-static { v2 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->\u002d$$Nest$mobtainSelectedAreaBorder(Lcom/ltwoo/estep/view/CusWheelViewPicker;)[I
    move-result-object v2
    const/4 v5, 1
    aget v2, v2, v5
    add-int/lit8 v2, v2, -16
    int-to-float v2, v2
    invoke-virtual { v0, v1, v3, v4, v2 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 283
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->val$mRectFCurrentItem:Landroid/graphics/RectF;
    const/high16 v1, 16704
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ConvertUtils;->dp2px(F)I
    move-result v2
    int-to-float v2, v2
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ConvertUtils;->dp2px(F)I
    move-result v1
    int-to-float v1, v1
    iget-object v3, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$2;->val$paintIndicator:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v2, v1, v3 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    return-void
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public setAlpha(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "alpha"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cf"
    }
  .end annotation
  .registers 2
    return-void
.end method
