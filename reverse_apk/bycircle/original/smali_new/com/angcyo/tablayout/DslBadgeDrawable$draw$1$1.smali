.class final Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DslBadgeDrawable.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslBadgeDrawable;->draw(Landroid/graphics/Canvas;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Ljava/lang/Integer;",
    "Ljava/lang/Integer;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
  }
  d2 = {
    "<anonymous>",
    "",
    "centerX",
    "",
    "centerY",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $canvas:Landroid/graphics/Canvas;

.field final synthetic $drawHeight:F

.field final synthetic $drawWidth:F

.field final synthetic $textHeight:F

.field final synthetic $textWidth:F

.field final synthetic $this_with:Lcom/angcyo/tablayout/DslGravity;

.field final synthetic this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;

.method constructor <init>(Lcom/angcyo/tablayout/DslBadgeDrawable;Lcom/angcyo/tablayout/DslGravity;Landroid/graphics/Canvas;FFFF)V
  .registers 8
    iput-object p1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    iput-object p2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$this_with:Lcom/angcyo/tablayout/DslGravity;
    iput-object p3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$canvas:Landroid/graphics/Canvas;
    iput p4, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$textWidth:F
    iput p5, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$textHeight:F
    iput p6, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$drawWidth:F
    iput p7, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$drawHeight:F
    const/4 p1, 2
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 165
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->invoke(II)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(II)V
  .registers 10
  .line 167
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->isCircle()Z
    move-result v0
    if-eqz v0, :L3
  .line 168
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v0
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientSolidColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setColor(I)V
  .line 173
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$this_with:Lcom/angcyo/tablayout/DslGravity;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslGravity;->getGravity()I
    move-result v0
    invoke-static { v0 }, Lcom/angcyo/tablayout/DslGravityKt;->isCenter(I)Z
    move-result v0
    if-eqz v0, :L0
    int-to-float p1, p1
    int-to-float p2, p2
    goto :L1
  :L0
    int-to-float p1, p1
  .line 177
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$this_with:Lcom/angcyo/tablayout/DslGravity;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslGravity;->get_gravityOffsetX()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr p1, v0
    int-to-float p2, p2
  .line 178
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$this_with:Lcom/angcyo/tablayout/DslGravity;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslGravity;->get_gravityOffsetY()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr p2, v0
  :L1
  .line 182
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v0
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientSolidColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setColor(I)V
  .line 183
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$canvas:Landroid/graphics/Canvas;
  .line 186
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeCircleRadius()I
    move-result v1
    int-to-float v1, v1
  .line 187
    iget-object v2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v2
    check-cast v2, Landroid/graphics/Paint;
  .line 183
    invoke-virtual { v0, p1, p2, v1, v2 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 191
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientStrokeWidth()I
    move-result v0
    if-lez v0, :L2
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientStrokeColor()I
    move-result v0
    if-eqz v0, :L2
  .line 192
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/text/TextPaint;->getStrokeWidth()F
    move-result v0
  .line 193
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/text/TextPaint;->getStyle()Landroid/graphics/Paint$Style;
    move-result-object v1
  .line 195
    iget-object v2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v2
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientStrokeColor()I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/text/TextPaint;->setColor(I)V
  .line 196
    iget-object v2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v2
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientStrokeWidth()I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v2, v3 }, Landroid/text/TextPaint;->setStrokeWidth(F)V
  .line 197
    iget-object v2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v2
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v3 }, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 199
    iget-object v2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$canvas:Landroid/graphics/Canvas;
  .line 202
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeCircleRadius()I
    move-result v3
    int-to-float v3, v3
  .line 203
    iget-object v4, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v4 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v4
    check-cast v4, Landroid/graphics/Paint;
  .line 199
    invoke-virtual { v2, p1, p2, v3, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 206
    iget-object p1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/text/TextPaint;->setStrokeWidth(F)V
  .line 207
    iget-object p1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object p1
    invoke-virtual { p1, v1 }, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V
  :L2
    return-void
  :L3
  .line 211
    iget-object v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v0
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeTextColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setColor(I)V
    int-to-float p1, p1
  .line 213
    iget v0, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$textWidth:F
    const/4 v1, 2
    int-to-float v1, v1
    div-float/2addr v0, v1
    sub-float v0, p1, v0
    int-to-float p2, p2
  .line 214
    iget v2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$textHeight:F
    div-float/2addr v2, v1
    add-float/2addr v2, p2
  .line 216
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$this_with:Lcom/angcyo/tablayout/DslGravity;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/DslGravity;->get_gravityLeft()I
    move-result v3
  .line 217
    iget-object v4, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$this_with:Lcom/angcyo/tablayout/DslGravity;
    invoke-virtual { v4 }, Lcom/angcyo/tablayout/DslGravity;->get_gravityTop()I
    move-result v4
  .line 220
    iget-object v5, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v5 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeAutoCircle()Z
    move-result v5
    if-eqz v5, :L4
    iget-object v5, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v5 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeText()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :L4
    invoke-virtual { v5 }, Ljava/lang/String;->length()I
    move-result v5
    const/4 v6, 1
    if-ne v5, v6, :L4
  .line 221
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientSolidColor()I
    move-result v3
    if-eqz v3, :L5
  .line 222
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v3
    iget-object v4, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v4 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getGradientSolidColor()I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/text/TextPaint;->setColor(I)V
  .line 223
    iget-object v3, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$canvas:Landroid/graphics/Canvas;
  .line 226
    iget-object v4, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v4 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getMaxWidth()I
    move-result v4
    iget-object v5, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v5 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getMaxHeight()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v4, v1
  .line 227
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v1
    check-cast v1, Landroid/graphics/Paint;
  .line 223
    invoke-virtual { v3, p1, p2, v4, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    goto :L5
  :L4
  .line 231
    iget-object p1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getOriginDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eqz p1, :L5
    iget p2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$drawWidth:F
    iget v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$drawHeight:F
    iget-object v5, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$canvas:Landroid/graphics/Canvas;
    int-to-float v6, v3
    add-float/2addr v6, p2
    float-to-int p2, v6
    int-to-float v6, v4
    add-float/2addr v6, v1
    float-to-int v1, v6
  .line 232
    invoke-virtual { p1, v3, v4, p2, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 237
    invoke-virtual { p1, v5 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L5
  .line 242
    iget-object p1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object p1
    iget-object p2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeTextColor()I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/text/TextPaint;->setColor(I)V
  .line 243
    iget-object p1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->$canvas:Landroid/graphics/Canvas;
  .line 244
    iget-object p2, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeText()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 245
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeTextOffsetX()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
  .line 246
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/text/TextPaint;->descent()F
    move-result v1
    sub-float/2addr v2, v1
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getBadgeTextOffsetY()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v2, v1
  .line 247
    iget-object v1, p0, Lcom/angcyo/tablayout/DslBadgeDrawable$draw$1$1;->this$0:Lcom/angcyo/tablayout/DslBadgeDrawable;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->getTextPaint()Landroid/text/TextPaint;
    move-result-object v1
    check-cast v1, Landroid/graphics/Paint;
  .line 243
    invoke-virtual { p1, p2, v0, v2, v1 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    return-void
.end method
