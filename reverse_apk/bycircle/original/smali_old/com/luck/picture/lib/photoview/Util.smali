.class Lcom/luck/picture/lib/photoview/Util;
.super Ljava/lang/Object;
.source "Util.java"

.method constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static checkZoomLevels(FFF)V
  .registers 3
    cmpl-float p0, p0, p1
    if-gez p0, :L1
    cmpl-float p0, p1, p2
    if-gez p0, :L0
    return-void
  :L0
  .line 14
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Medium zoom has to be less than Maximum zoom. Call setMaximumZoom() with a more appropriate value"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
  .line 11
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Minimum zoom has to be less than Medium zoom. Call setMinimumZoom() with a more appropriate value"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static getPointerIndex(I)I
  .registers 2
    const v0, 65280
    and-int/2addr p0, v0
    shr-int/lit8 p0, p0, 8
    return p0
.end method

.method static hasDrawable(Landroid/widget/ImageView;)Z
  .registers 1
  .line 20
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static isSupportedScaleType(Landroid/widget/ImageView$ScaleType;)Z
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 27
    sget-object v0, Lcom/luck/picture/lib/photoview/Util$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    invoke-virtual { p0 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result p0
    aget p0, v0, p0
    const/4 v0, 1
    if-eq p0, v0, :L1
    return v0
  :L1
  .line 29
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string v0, "Matrix scale type is not supported"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
