.class public final Lcom/google/android/material/drawable/DrawableUtils;
.super Ljava/lang/Object;
.source "DrawableUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatR;,
    Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatL;
  }
.end annotation

.field public final static INTRINSIC_SIZE:I = -1

.field private final static UNSPECIFIED_HEIGHT:I = -1

.field private final static UNSPECIFIED_WIDTH:I = -1

.method private constructor <init>()V
  .registers 1
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static compositeTwoLayeredDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
  .registers 3
    const/4 v0, -1
  .line 227
    invoke-static { p0, p1, v0, v0 }, Lcom/google/android/material/drawable/DrawableUtils;->compositeTwoLayeredDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method public static compositeTwoLayeredDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;
  .registers 8
    if-nez p0, :L0
    return-object p1
  :L0
    if-nez p1, :L1
    return-object p0
  :L1
    const/4 v0, -1
    if-ne p2, v0, :L2
  .line 262
    invoke-static { p0, p1 }, Lcom/google/android/material/drawable/DrawableUtils;->getTopLayerIntrinsicWidth(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)I
    move-result p2
  :L2
    if-ne p3, v0, :L3
  .line 265
    invoke-static { p0, p1 }, Lcom/google/android/material/drawable/DrawableUtils;->getTopLayerIntrinsicHeight(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)I
    move-result p3
  :L3
  .line 270
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    if-gt p2, v0, :L4
  .line 271
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    if-gt p3, v0, :L4
    goto :L6
  :L4
    int-to-float p2, p2
    int-to-float p3, p3
    div-float/2addr p2, p3
  .line 279
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p3
    int-to-float p3, p3
  .line 280
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p3, v0
    cmpl-float p3, p2, p3
    if-ltz p3, :L5
  .line 284
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p3
    int-to-float v0, p3
    div-float/2addr v0, p2
    float-to-int p2, v0
    move v3, p3
    move p3, p2
    move p2, v3
    goto :L6
  :L5
  .line 289
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p3
    int-to-float v0, p3
    mul-float/2addr p2, v0
    float-to-int p2, p2
  :L6
  .line 296
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;
    const/4 v1, 2
    new-array v1, v1, [Landroid/graphics/drawable/Drawable;
    const/4 v2, 0
    aput-object p0, v1, v2
    const/4 p0, 1
    aput-object p1, v1, p0
    invoke-direct { v0, v1 }, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V
  .line 298
    invoke-virtual { v0, p0, p2, p3 }, Landroid/graphics/drawable/LayerDrawable;->setLayerSize(III)V
    const/16 p1, 17
  .line 299
    invoke-virtual { v0, p0, p1 }, Landroid/graphics/drawable/LayerDrawable;->setLayerGravity(II)V
    return-object v0
.end method

.method public static createTintableDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
  .registers 4
    const/4 v0, 0
  .line 174
    invoke-static { p0, p1, p2, v0 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableMutatedDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;Z)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method public static createTintableMutatedDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
  .registers 4
    const/4 v0, 0
  .line 190
    invoke-static { p0, p1, p2, v0 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableMutatedDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;Z)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method private static createTintableMutatedDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;Z)Landroid/graphics/drawable/Drawable;
  .registers 4
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    if-eqz p1, :L2
  .line 204
    invoke-static { p0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p0
    if-eqz p2, :L1
  .line 206
    invoke-virtual { p0, p2 }, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  :L1
    return-object p0
  :L2
    if-eqz p3, :L3
  .line 209
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
  :L3
    return-object p0
.end method

.method public static getCheckedState([I)[I
  .registers 4
    const/4 v0, 0
  :L0
  .line 334
    array-length v1, p0
    const v2, 16842912
    if-ge v0, v1, :L3
  .line 335
    aget v1, p0, v0
    if-ne v1, v2, :L1
    return-object p0
  :L1
    if-nez v1, :L2
  .line 338
    invoke-virtual { p0 }, [I->clone()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [I
  .line 339
    aput v2, p0, v0
    return-object p0
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 343
    array-length v0, p0
    add-int/lit8 v0, v0, 1
    invoke-static { p0, v0 }, Ljava/util/Arrays;->copyOf([II)[I
    move-result-object v0
  .line 344
    array-length p0, p0
    aput v2, v0, p0
    return-object v0
.end method

.method public static getColorStateListOrNull(Landroid/graphics/drawable/Drawable;)Landroid/content/res/ColorStateList;
  .registers 3
  .line 394
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;
    if-eqz v0, :L0
  .line 395
    check-cast p0, Landroid/graphics/drawable/ColorDrawable;
    invoke-virtual { p0 }, Landroid/graphics/drawable/ColorDrawable;->getColor()I
    move-result p0
    invoke-static { p0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
  :L0
  .line 398
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L1
  .line 399
    instance-of v0, p0, Landroid/graphics/drawable/ColorStateListDrawable;
    if-eqz v0, :L1
  .line 400
    check-cast p0, Landroid/graphics/drawable/ColorStateListDrawable;
    invoke-virtual { p0 }, Landroid/graphics/drawable/ColorStateListDrawable;->getColorStateList()Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method private static getTopLayerIntrinsicHeight(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)I
  .registers 3
  .line 326
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p1
    const/4 v0, -1
    if-eq p1, v0, :L0
    return p1
  :L0
  .line 328
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p0
    return p0
.end method

.method private static getTopLayerIntrinsicWidth(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)I
  .registers 3
  .line 319
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p1
    const/4 v0, -1
    if-eq p1, v0, :L0
    return p1
  :L0
  .line 321
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p0
    return p0
.end method

.method public static getUncheckedState([I)[I
  .registers 7
  .line 351
    array-length v0, p0
    new-array v0, v0, [I
  .line 353
    array-length v1, p0
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v2, v1, :L2
    aget v4, p0, v2
    const v5, 16842912
    if-eq v4, v5, :L1
    add-int/lit8 v5, v3, 1
  .line 355
    aput v4, v0, v3
    move v3, v5
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return-object v0
.end method

.method public static parseDrawableXml(Landroid/content/Context;ILjava/lang/CharSequence;)Landroid/util/AttributeSet;
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L0 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L0 .. :L5 } :L5
  .registers 6
  :L0
  .line 127
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;
    move-result-object p0
  :L1
  .line 131
    invoke-interface { p0 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result v0
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v2, 1
    if-ne v0, v2, :L1
  :L2
    if-ne v0, v1, :L4
  .line 137
    invoke-interface { p0 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L3
  .line 141
    invoke-static { p0 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object p0
    return-object p0
  :L3
  .line 138
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Must have a <"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, "> start tag"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p0, p2 }, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V
    throw p0
  :L4
  .line 134
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;
    const-string p2, "No start tag found"
    invoke-direct { p0, p2 }, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V
    throw p0
  :L5
    move-exception p0
    goto :L7
  :L6
    move-exception p0
  :L7
  .line 145
    new-instance p2, Landroid/content/res/Resources$NotFoundException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Can't load badge resource ID #0x"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 146
    invoke-static { p1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V
  .line 147
    invoke-virtual { p2, p0 }, Landroid/content/res/Resources$NotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 148
    throw p2
.end method

.method public static setOutlineToPath(Landroid/graphics/Outline;Landroid/graphics/Path;)V
  .catch Ljava/lang/IllegalArgumentException; { :L1 .. :L2 } :L4
  .registers 4
  .line 363
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    if-lt v0, v1, :L0
  .line 364
    invoke-static { p0, p1 }, Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatR;->setPath(Landroid/graphics/Outline;Landroid/graphics/Path;)V
    return-void
  :L0
  .line 365
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L3
  :L1
  .line 369
    invoke-static { p0, p1 }, Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatL;->setConvexPath(Landroid/graphics/Outline;Landroid/graphics/Path;)V
  :L2
    return-void
  :L3
  .line 374
    invoke-virtual { p1 }, Landroid/graphics/Path;->isConvex()Z
    move-result v0
    if-eqz v0, :L4
  .line 375
    invoke-static { p0, p1 }, Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatL;->setConvexPath(Landroid/graphics/Outline;Landroid/graphics/Path;)V
  :L4
    return-void
.end method

.method public static setRippleDrawableRadius(Landroid/graphics/drawable/RippleDrawable;I)V
  .registers 2
  .line 154
    invoke-virtual { p0, p1 }, Landroid/graphics/drawable/RippleDrawable;->setRadius(I)V
    return-void
.end method

.method public static setTint(Landroid/graphics/drawable/Drawable;I)V
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
  .line 102
    invoke-virtual { p0, p1 }, Landroid/graphics/drawable/Drawable;->setTint(I)V
    return-void
  :L2
    const/4 p1, 0
  .line 104
    invoke-virtual { p0, p1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public static updateTintFilter(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
  .registers 4
    if-eqz p1, :L1
    if-nez p2, :L0
    goto :L1
  :L0
  .line 119
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getState()[I
    move-result-object p0
    const/4 v0, 0
    invoke-virtual { p1, p0, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p0
  .line 120
    new-instance p1, Landroid/graphics/PorterDuffColorFilter;
    invoke-direct { p1, p0, p2 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
    return-object p1
  :L1
    const/4 p0, 0
    return-object p0
.end method
