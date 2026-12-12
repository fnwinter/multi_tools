.class public final Lcom/blankj/utilcode/util/ColorUtils;
.super Ljava/lang/Object;
.source "ColorUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static getColor(I)I
  .registers 2
  .line 32
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0, p0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p0
    return p0
.end method

.method public static getRandomColor()I
  .registers 1
    const/4 v0, 1
  .line 194
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ColorUtils;->getRandomColor(Z)I
    move-result v0
    return v0
.end method

.method public static getRandomColor(Z)I
  .registers 5
    if-eqz p0, :L0
  .line 204
    invoke-static { }, Ljava/lang/Math;->random()D
    move-result-wide v0
    const-wide/high16 v2, 16496
    mul-double/2addr v0, v2
    double-to-int p0, v0
    shl-int/lit8 p0, p0, 24
    goto :L1
  :L0
    const/high16 p0, -256
  :L1
  .line 205
    invoke-static { }, Ljava/lang/Math;->random()D
    move-result-wide v0
    const-wide/high16 v2, 16752
    mul-double/2addr v0, v2
    double-to-int v0, v0
    or-int/2addr p0, v0
    return p0
.end method

.method public static int2ArgbString(I)Ljava/lang/String;
  .registers 3
  .line 178
    invoke-static { p0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p0
  :L0
  .line 179
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 6
    if-ge v0, v1, :L1
  .line 180
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "0"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L0
  :L1
  .line 182
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 8
    if-ge v0, v1, :L2
  .line 183
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "f"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L1
  :L2
  .line 185
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "#"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static int2RgbString(I)Ljava/lang/String;
  .registers 3
    const v0, 16777215
    and-int/2addr p0, v0
  .line 164
    invoke-static { p0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p0
  :L0
  .line 165
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 6
    if-ge v0, v1, :L1
  .line 166
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "0"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L0
  :L1
  .line 168
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "#"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isLightColor(I)Z
  .registers 7
  .line 215
    invoke-static { p0 }, Landroid/graphics/Color;->red(I)I
    move-result v0
    int-to-double v0, v0
    const-wide v2, 4599057925072241033L
    mul-double/2addr v0, v2
    invoke-static { p0 }, Landroid/graphics/Color;->green(I)I
    move-result v2
    int-to-double v2, v2
    const-wide v4, 4603462445507809378L
    mul-double/2addr v2, v4
    add-double/2addr v0, v2
    invoke-static { p0 }, Landroid/graphics/Color;->blue(I)I
    move-result p0
    int-to-double v2, p0
    const-wide v4, 4592878986383488713L
    mul-double/2addr v2, v4
    add-double/2addr v0, v2
    const-wide v2, 4638672431819522048L
    cmpl-double p0, v0, v2
    if-ltz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static setAlphaComponent(IF)I
  .registers 3
    const v0, 16777215
    and-int/2addr p0, v0
    const/high16 v0, 17279
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    shl-int/lit8 p1, p1, 24
    or-int/2addr p0, p1
    return p0
.end method

.method public static setAlphaComponent(II)I
  .registers 3
    const v0, 16777215
    and-int/2addr p0, v0
    shl-int/lit8 p1, p1, 24
    or-int/2addr p0, p1
    return p0
.end method

.method public static setBlueComponent(IF)I
  .registers 3
    and-int/lit16 p0, p0, -256
    const/high16 v0, 17279
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    or-int/2addr p0, p1
    return p0
.end method

.method public static setBlueComponent(II)I
  .registers 2
    and-int/lit16 p0, p0, -256
    or-int/2addr p0, p1
    return p0
.end method

.method public static setGreenComponent(IF)I
  .registers 3
    const v0, -65281
    and-int/2addr p0, v0
    const/high16 v0, 17279
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    shl-int/lit8 p1, p1, 8
    or-int/2addr p0, p1
    return p0
.end method

.method public static setGreenComponent(II)I
  .registers 3
    const v0, -65281
    and-int/2addr p0, v0
    shl-int/lit8 p1, p1, 8
    or-int/2addr p0, p1
    return p0
.end method

.method public static setRedComponent(IF)I
  .registers 3
    const v0, -16711681
    and-int/2addr p0, v0
    const/high16 v0, 17279
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    shl-int/lit8 p1, p1, 16
    or-int/2addr p0, p1
    return p0
.end method

.method public static setRedComponent(II)I
  .registers 3
    const v0, -16711681
    and-int/2addr p0, v0
    shl-int/lit8 p1, p1, 16
    or-int/2addr p0, p1
    return p0
.end method

.method public static string2Int(Ljava/lang/String;)I
  .registers 1
  .line 153
    invoke-static { p0 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p0
    return p0
.end method
