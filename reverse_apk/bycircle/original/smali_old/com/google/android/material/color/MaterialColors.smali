.class public Lcom/google/android/material/color/MaterialColors;
.super Ljava/lang/Object;
.source "MaterialColors.java"

.field public final static ALPHA_DISABLED:F = 0.38F

.field public final static ALPHA_DISABLED_LOW:F = 0.12F

.field public final static ALPHA_FULL:F = 1.0F

.field public final static ALPHA_LOW:F = 0.32F

.field public final static ALPHA_MEDIUM:F = 0.54F

.field private final static CHROMA_NEUTRAL:I = 6

.field private final static TONE_ACCENT_CONTAINER_DARK:I = 30

.field private final static TONE_ACCENT_CONTAINER_LIGHT:I = 90

.field private final static TONE_ACCENT_DARK:I = 80

.field private final static TONE_ACCENT_LIGHT:I = 40

.field private final static TONE_ON_ACCENT_CONTAINER_DARK:I = 90

.field private final static TONE_ON_ACCENT_CONTAINER_LIGHT:I = 10

.field private final static TONE_ON_ACCENT_DARK:I = 20

.field private final static TONE_ON_ACCENT_LIGHT:I = 100

.field private final static TONE_SURFACE_CONTAINER_DARK:I = 12

.field private final static TONE_SURFACE_CONTAINER_HIGH_DARK:I = 17

.field private final static TONE_SURFACE_CONTAINER_HIGH_LIGHT:I = 92

.field private final static TONE_SURFACE_CONTAINER_LIGHT:I = 94

.method private constructor <init>()V
  .registers 1
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static compositeARGBWithAlpha(II)I
  .registers 3
  .line 245
    invoke-static { p0 }, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    mul-int/2addr v0, p1
    div-int/lit16 v0, v0, 255
  .line 246
    invoke-static { p0, v0 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result p0
    return p0
.end method

.method public static getColor(Landroid/content/Context;II)I
  .registers 3
  .line 115
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->getColorOrNull(Landroid/content/Context;I)Ljava/lang/Integer;
    move-result-object p0
    if-eqz p0, :L0
  .line 116
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p2
  :L0
    return p2
.end method

.method public static getColor(Landroid/content/Context;ILjava/lang/String;)I
  .registers 3
  .line 94
    invoke-static { p0, p1, p2 }, Lcom/google/android/material/resources/MaterialAttributes;->resolveTypedValueOrThrow(Landroid/content/Context;ILjava/lang/String;)Landroid/util/TypedValue;
    move-result-object p1
  .line 92
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->resolveColor(Landroid/content/Context;Landroid/util/TypedValue;)I
    move-result p0
    return p0
.end method

.method public static getColor(Landroid/view/View;I)I
  .registers 3
  .line 80
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 81
    invoke-static { p0, p1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolveTypedValueOrThrow(Landroid/view/View;I)Landroid/util/TypedValue;
    move-result-object p0
  .line 79
    invoke-static { v0, p0 }, Lcom/google/android/material/color/MaterialColors;->resolveColor(Landroid/content/Context;Landroid/util/TypedValue;)I
    move-result p0
    return p0
.end method

.method public static getColor(Landroid/view/View;II)I
  .registers 3
  .line 105
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;II)I
    move-result p0
    return p0
.end method

.method public static getColorOrNull(Landroid/content/Context;I)Ljava/lang/Integer;
  .registers 2
  .line 126
    invoke-static { p0, p1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolve(Landroid/content/Context;I)Landroid/util/TypedValue;
    move-result-object p1
    if-eqz p1, :L0
  .line 127
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->resolveColor(Landroid/content/Context;Landroid/util/TypedValue;)I
    move-result p0
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return-object p0
.end method

.method private static getColorRole(II)I
  .registers 4
  .line 357
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Hct;->fromInt(I)Lcom/google/android/material/color/utilities/Hct;
    move-result-object p0
    int-to-double v0, p1
  .line 358
    invoke-virtual { p0, v0, v1 }, Lcom/google/android/material/color/utilities/Hct;->setTone(D)V
  .line 359
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->toInt()I
    move-result p0
    return p0
.end method

.method private static getColorRole(III)I
  .registers 3
  .line 365
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Hct;->fromInt(I)Lcom/google/android/material/color/utilities/Hct;
    move-result-object p0
    int-to-double p1, p2
  .line 366
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/color/utilities/Hct;->setChroma(D)V
  .line 367
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->toInt()I
    move-result p0
    return p0
.end method

.method public static getColorRoles(IZ)Lcom/google/android/material/color/ColorRoles;
  .registers 6
    const/16 v0, 90
    if-eqz p1, :L0
  .line 302
    new-instance p1, Lcom/google/android/material/color/ColorRoles;
    const/16 v1, 40
  .line 303
    invoke-static { p0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result v1
    const/16 v2, 100
  .line 304
    invoke-static { p0, v2 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result v2
  .line 305
    invoke-static { p0, v0 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result v0
    const/16 v3, 10
  .line 306
    invoke-static { p0, v3 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result p0
    invoke-direct { p1, v1, v2, v0, p0 }, Lcom/google/android/material/color/ColorRoles;-><init>(IIII)V
    goto :L1
  :L0
  .line 307
    new-instance p1, Lcom/google/android/material/color/ColorRoles;
    const/16 v1, 80
  .line 308
    invoke-static { p0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result v1
    const/16 v2, 20
  .line 309
    invoke-static { p0, v2 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result v2
    const/16 v3, 30
  .line 310
    invoke-static { p0, v3 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result v3
  .line 311
    invoke-static { p0, v0 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(II)I
    move-result p0
    invoke-direct { p1, v1, v2, v3, p0 }, Lcom/google/android/material/color/ColorRoles;-><init>(IIII)V
  :L1
    return-object p1
.end method

.method public static getColorRoles(Landroid/content/Context;I)Lcom/google/android/material/color/ColorRoles;
  .registers 2
  .line 290
    invoke-static { p0 }, Lcom/google/android/material/color/MaterialColors;->isLightTheme(Landroid/content/Context;)Z
    move-result p0
    invoke-static { p1, p0 }, Lcom/google/android/material/color/MaterialColors;->getColorRoles(IZ)Lcom/google/android/material/color/ColorRoles;
    move-result-object p0
    return-object p0
.end method

.method public static getColorStateList(Landroid/content/Context;ILandroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
  .registers 3
  .line 140
    invoke-static { p0, p1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolve(Landroid/content/Context;I)Landroid/util/TypedValue;
    move-result-object p1
    if-eqz p1, :L0
  .line 142
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->resolveColorStateList(Landroid/content/Context;Landroid/util/TypedValue;)Landroid/content/res/ColorStateList;
    move-result-object p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    if-nez p0, :L2
    goto :L3
  :L2
    move-object p2, p0
  :L3
    return-object p2
.end method

.method public static getColorStateListOrNull(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
  .registers 4
  .line 154
    invoke-static { p0, p1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolve(Landroid/content/Context;I)Landroid/util/TypedValue;
    move-result-object p1
    const/4 v0, 0
    if-nez p1, :L0
    return-object v0
  :L0
  .line 157
    iget v1, p1, Landroid/util/TypedValue;->resourceId:I
    if-eqz v1, :L1
  .line 158
    iget p1, p1, Landroid/util/TypedValue;->resourceId:I
    invoke-static { p0, p1 }, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
  :L1
  .line 159
    iget p0, p1, Landroid/util/TypedValue;->data:I
    if-eqz p0, :L2
  .line 160
    iget p0, p1, Landroid/util/TypedValue;->data:I
    invoke-static { p0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
  :L2
    return-object v0
.end method

.method public static getSurfaceContainerFromSeed(Landroid/content/Context;I)I
  .registers 3
  .line 326
    invoke-static { p0 }, Lcom/google/android/material/color/MaterialColors;->isLightTheme(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :L0
    const/16 p0, 94
    goto :L1
  :L0
    const/16 p0, 12
  :L1
    const/4 v0, 6
  .line 327
    invoke-static { p1, p0, v0 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(III)I
    move-result p0
    return p0
.end method

.method public static getSurfaceContainerHighFromSeed(Landroid/content/Context;I)I
  .registers 3
  .line 344
    invoke-static { p0 }, Lcom/google/android/material/color/MaterialColors;->isLightTheme(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :L0
    const/16 p0, 92
    goto :L1
  :L0
    const/16 p0, 17
  :L1
    const/4 v0, 6
  .line 347
    invoke-static { p1, p0, v0 }, Lcom/google/android/material/color/MaterialColors;->getColorRole(III)I
    move-result p0
    return p0
.end method

.method public static harmonize(II)I
  .registers 2
  .line 279
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/Blend;->harmonize(II)I
    move-result p0
    return p0
.end method

.method public static harmonizeWithPrimary(Landroid/content/Context;I)I
  .registers 4
  .line 262
    sget v0, Landroidx/appcompat/R$attr;->colorPrimary:I
    const-class v1, Lcom/google/android/material/color/MaterialColors;
  .line 267
    invoke-virtual { v1 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v1
  .line 264
    invoke-static { p0, v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;ILjava/lang/String;)I
    move-result p0
  .line 262
    invoke-static { p1, p0 }, Lcom/google/android/material/color/MaterialColors;->harmonize(II)I
    move-result p0
    return p0
.end method

.method public static isColorLight(I)Z
  .registers 5
    if-eqz p0, :L0
  .line 251
    invoke-static { p0 }, Landroidx/core/graphics/ColorUtils;->calculateLuminance(I)D
    move-result-wide v0
    const-wide/high16 v2, 16352
    cmpl-double p0, v0, v2
    if-lez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static isLightTheme(Landroid/content/Context;)Z
  .registers 3
  .line 351
    sget v0, Landroidx/appcompat/R$attr;->isLightTheme:I
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolveBoolean(Landroid/content/Context;IZ)Z
    move-result p0
    return p0
.end method

.method public static layer(II)I
  .registers 2
  .line 231
    invoke-static { p1, p0 }, Landroidx/core/graphics/ColorUtils;->compositeColors(II)I
    move-result p0
    return p0
.end method

.method public static layer(IIF)I
  .registers 4
  .line 220
    invoke-static { p1 }, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, p2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result p2
  .line 221
    invoke-static { p1, p2 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result p1
  .line 222
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->layer(II)I
    move-result p0
    return p0
.end method

.method public static layer(Landroid/view/View;II)I
  .registers 4
    const/high16 v0, 16256
  .line 193
    invoke-static { p0, p1, p2, v0 }, Lcom/google/android/material/color/MaterialColors;->layer(Landroid/view/View;IIF)I
    move-result p0
    return p0
.end method

.method public static layer(Landroid/view/View;IIF)I
  .registers 4
  .line 206
    invoke-static { p0, p1 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result p1
  .line 207
    invoke-static { p0, p2 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result p0
  .line 208
    invoke-static { p1, p0, p3 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result p0
    return p0
.end method

.method private static resolveColor(Landroid/content/Context;Landroid/util/TypedValue;)I
  .registers 3
  .line 166
    iget v0, p1, Landroid/util/TypedValue;->resourceId:I
    if-eqz v0, :L0
  .line 168
    iget p1, p1, Landroid/util/TypedValue;->resourceId:I
    invoke-static { p0, p1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p0
    return p0
  :L0
  .line 171
    iget p0, p1, Landroid/util/TypedValue;->data:I
    return p0
.end method

.method private static resolveColorStateList(Landroid/content/Context;Landroid/util/TypedValue;)Landroid/content/res/ColorStateList;
  .registers 3
  .line 177
    iget v0, p1, Landroid/util/TypedValue;->resourceId:I
    if-eqz v0, :L0
  .line 178
    iget p1, p1, Landroid/util/TypedValue;->resourceId:I
    invoke-static { p0, p1 }, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
  :L0
  .line 180
    iget p0, p1, Landroid/util/TypedValue;->data:I
    invoke-static { p0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
.end method
