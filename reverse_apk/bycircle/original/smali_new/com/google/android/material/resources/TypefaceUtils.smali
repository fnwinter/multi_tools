.class public Lcom/google/android/material/resources/TypefaceUtils;
.super Ljava/lang/Object;
.source "TypefaceUtils.java"

.method private constructor <init>()V
  .registers 1
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static maybeCopyWithFontWeightAdjustment(Landroid/content/Context;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .registers 2
  .line 45
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/google/android/material/resources/TypefaceUtils;->maybeCopyWithFontWeightAdjustment(Landroid/content/res/Configuration;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    move-result-object p0
    return-object p0
.end method

.method public static maybeCopyWithFontWeightAdjustment(Landroid/content/res/Configuration;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .registers 4
  .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 31
    if-lt v0, v1, :L0
    iget v0, p0, Landroid/content/res/Configuration;->fontWeightAdjustment:I
    const v1, 2147483647
    if-eq v0, v1, :L0
    iget v0, p0, Landroid/content/res/Configuration;->fontWeightAdjustment:I
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 58
    invoke-virtual { p1 }, Landroid/graphics/Typeface;->getWeight()I
    move-result v0
    iget p0, p0, Landroid/content/res/Configuration;->fontWeightAdjustment:I
    add-int/2addr v0, p0
    const/4 p0, 1
    const/16 v1, 1000
  .line 57
    invoke-static { v0, p0, v1 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result p0
  .line 61
    invoke-virtual { p1 }, Landroid/graphics/Typeface;->isItalic()Z
    move-result v0
    invoke-static { p1, p0, v0 }, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;
    move-result-object p0
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method
