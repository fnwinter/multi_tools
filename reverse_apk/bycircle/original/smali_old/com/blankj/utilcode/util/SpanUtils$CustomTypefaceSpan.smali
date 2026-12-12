.class Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;
.super Landroid/text/style/TypefaceSpan;
.source "SpanUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/SpanUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "CustomTypefaceSpan"
.end annotation

.field private final newType:Landroid/graphics/Typeface;

.method private constructor <init>(Landroid/graphics/Typeface;)V
  .registers 3
  .line 1225
    const-string v0, ""
    invoke-direct { p0, v0 }, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V
  .line 1226
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;->newType:Landroid/graphics/Typeface;
    return-void
.end method

.method synthetic constructor <init>(Landroid/graphics/Typeface;Lcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 3
  .line 1220
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;-><init>(Landroid/graphics/Typeface;)V
    return-void
.end method

.method private apply(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V
  .registers 5
  .line 1241
    invoke-virtual { p1 }, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 1245
    invoke-virtual { v0 }, Landroid/graphics/Typeface;->getStyle()I
    move-result v0
  :L1
  .line 1248
    invoke-virtual { p2 }, Landroid/graphics/Typeface;->getStyle()I
    move-result v1
    not-int v1, v1
    and-int/2addr v0, v1
    and-int/lit8 v1, v0, 1
    if-eqz v1, :L2
    const/4 v1, 1
  .line 1250
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setFakeBoldText(Z)V
  :L2
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L3
    const/high16 v0, -16768
  .line 1254
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setTextSkewX(F)V
  :L3
  .line 1257
    invoke-virtual { p1 }, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;
  .line 1259
    invoke-virtual { p1, p2 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
  .registers 3
  .line 1231
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;->newType:Landroid/graphics/Typeface;
    invoke-direct { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;->apply(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V
    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
  .registers 3
  .line 1236
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;->newType:Landroid/graphics/Typeface;
    invoke-direct { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;->apply(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V
    return-void
.end method
