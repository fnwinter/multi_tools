.class public Lcom/blankj/utilcode/util/ClickUtils;
.super Ljava/lang/Object;
.source "ClickUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;,
    Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;,
    Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;,
    Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;,
    Lcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;
  }
.end annotation

.field private final static DEBOUNCING_DEFAULT_VALUE:J = 1000L

.field private final static PRESSED_BG_ALPHA_DEFAULT_VALUE:F = 0.9F

.field private final static PRESSED_BG_ALPHA_STYLE:I = 4

.field private final static PRESSED_BG_DARK_DEFAULT_VALUE:F = 0.9F

.field private final static PRESSED_BG_DARK_STYLE:I = 5

.field private final static PRESSED_VIEW_ALPHA_DEFAULT_VALUE:F = 0.8F

.field private final static PRESSED_VIEW_ALPHA_SRC_TAG:I = -3

.field private final static PRESSED_VIEW_ALPHA_TAG:I = -2

.field private final static PRESSED_VIEW_SCALE_DEFAULT_VALUE:F = -0.06F

.field private final static PRESSED_VIEW_SCALE_TAG:I = -1

.field private final static TIP_DURATION:J = 2000L

.field private static sClickCount:I

.field private static sLastClickMillis:J

.method private constructor <init>()V
  .registers 3
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static applyDebouncing([Landroid/view/View;ZJLandroid/view/View$OnClickListener;)V
  .registers 9
    if-eqz p0, :L4
  .line 332
    array-length v0, p0
    if-eqz v0, :L4
    if-nez p4, :L0
    goto :L4
  :L0
  .line 333
    array-length v0, p0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
    aget-object v2, p0, v1
    if-nez v2, :L2
    goto :L3
  :L2
  .line 335
    new-instance v3, Lcom/blankj/utilcode/util/ClickUtils$1;
    invoke-direct { v3, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/ClickUtils$1;-><init>(ZJLandroid/view/View$OnClickListener;)V
    invoke-virtual { v2, v3 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    return-void
.end method

.method public static applyGlobalDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .registers 6
    const/4 v0, 1
  .line 301
    new-array v0, v0, [Landroid/view/View;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ClickUtils;->applyGlobalDebouncing([Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applyGlobalDebouncing(Landroid/view/View;Landroid/view/View$OnClickListener;)V
  .registers 4
    const/4 v0, 1
  .line 289
    new-array v0, v0, [Landroid/view/View;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->applyGlobalDebouncing([Landroid/view/View;Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applyGlobalDebouncing([Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .registers 5
    const/4 v0, 1
  .line 325
    invoke-static { p0, v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ClickUtils;->applyDebouncing([Landroid/view/View;ZJLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applyGlobalDebouncing([Landroid/view/View;Landroid/view/View$OnClickListener;)V
  .registers 4
    const-wide/16 v0, 1000
  .line 312
    invoke-static { p0, v0, v1, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->applyGlobalDebouncing([Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applyPressedBgAlpha(Landroid/view/View;)V
  .registers 2
    const v0, 1063675494
  .line 148
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedBgAlpha(Landroid/view/View;F)V
    return-void
.end method

.method public static applyPressedBgAlpha(Landroid/view/View;F)V
  .registers 3
    const/4 v0, 4
  .line 158
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedBgStyle(Landroid/view/View;IF)V
    return-void
.end method

.method public static applyPressedBgDark(Landroid/view/View;)V
  .registers 2
    const v0, 1063675494
  .line 167
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedBgDark(Landroid/view/View;F)V
    return-void
.end method

.method public static applyPressedBgDark(Landroid/view/View;F)V
  .registers 3
    const/4 v0, 5
  .line 177
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedBgStyle(Landroid/view/View;IF)V
    return-void
.end method

.method private static applyPressedBgStyle(Landroid/view/View;IF)V
  .registers 7
    if-nez p0, :L0
    return-void
  :L0
  .line 182
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    neg-int v1, p1
  .line 183
    invoke-virtual { p0, v1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v2
  .line 184
    instance-of v3, v2, Landroid/graphics/drawable/Drawable;
    if-eqz v3, :L1
  .line 185
    check-cast v2, Landroid/graphics/drawable/Drawable;
    invoke-static { p0, v2 }, Landroidx/core/view/ViewCompat;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    goto :L2
  :L1
  .line 187
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ClickUtils;->createStyleDrawable(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 188
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
  .line 189
    invoke-virtual { p0, v1, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  :L2
    return-void
.end method

.method public static applyPressedViewAlpha(Landroid/view/View;F)V
  .registers 3
    if-nez p0, :L0
    return-void
  :L0
    const/4 v0, -2
  .line 136
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 137
    invoke-virtual { p0 }, Landroid/view/View;->getAlpha()F
    move-result p1
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    const/4 v0, -3
    invoke-virtual { p0, v0, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    const/4 p1, 1
  .line 138
    invoke-virtual { p0, p1 }, Landroid/view/View;->setClickable(Z)V
  .line 139
    invoke-static { }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;->getInstance()Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
.end method

.method public static varargs applyPressedViewAlpha([Landroid/view/View;)V
  .registers 2
    const/4 v0, 0
  .line 105
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewAlpha([Landroid/view/View;[F)V
    return-void
.end method

.method public static applyPressedViewAlpha([Landroid/view/View;[F)V
  .registers 5
    if-eqz p0, :L5
  .line 115
    array-length v0, p0
    if-nez v0, :L0
    goto :L5
  :L0
    const/4 v0, 0
  :L1
  .line 116
    array-length v1, p0
    if-ge v0, v1, :L5
    if-eqz p1, :L3
  .line 117
    array-length v1, p1
    if-lt v0, v1, :L2
    goto :L3
  :L2
  .line 120
    aget-object v1, p0, v0
    aget v2, p1, v0
    invoke-static { v1, v2 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewAlpha(Landroid/view/View;F)V
    goto :L4
  :L3
  .line 118
    aget-object v1, p0, v0
    const v2, 1061997773
    invoke-static { v1, v2 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewAlpha(Landroid/view/View;F)V
  :L4
    add-int/lit8 v0, v0, 1
    goto :L1
  :L5
    return-void
.end method

.method public static applyPressedViewScale(Landroid/view/View;F)V
  .registers 3
    if-nez p0, :L0
    return-void
  :L0
    const/4 v0, -1
  .line 94
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    const/4 p1, 1
  .line 95
    invoke-virtual { p0, p1 }, Landroid/view/View;->setClickable(Z)V
  .line 96
    invoke-static { }, Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;->getInstance()Lcom/blankj/utilcode/util/ClickUtils$OnUtilsTouchListener;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
.end method

.method public static varargs applyPressedViewScale([Landroid/view/View;)V
  .registers 2
    const/4 v0, 0
  .line 62
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewScale([Landroid/view/View;[F)V
    return-void
.end method

.method public static applyPressedViewScale([Landroid/view/View;[F)V
  .registers 5
    if-eqz p0, :L5
  .line 72
    array-length v0, p0
    if-nez v0, :L0
    goto :L5
  :L0
    const/4 v0, 0
  :L1
  .line 75
    array-length v1, p0
    if-ge v0, v1, :L5
    if-eqz p1, :L3
  .line 76
    array-length v1, p1
    if-lt v0, v1, :L2
    goto :L3
  :L2
  .line 79
    aget-object v1, p0, v0
    aget v2, p1, v0
    invoke-static { v1, v2 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewScale(Landroid/view/View;F)V
    goto :L4
  :L3
  .line 77
    aget-object v1, p0, v0
    const v2, -1116355953
    invoke-static { v1, v2 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewScale(Landroid/view/View;F)V
  :L4
    add-int/lit8 v0, v0, 1
    goto :L1
  :L5
    return-void
.end method

.method public static applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .registers 6
    const/4 v0, 1
  .line 256
    new-array v0, v0, [Landroid/view/View;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing([Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applySingleDebouncing(Landroid/view/View;Landroid/view/View$OnClickListener;)V
  .registers 4
    const/4 v0, 1
  .line 244
    new-array v0, v0, [Landroid/view/View;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing([Landroid/view/View;Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applySingleDebouncing([Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .registers 5
    const/4 v0, 0
  .line 279
    invoke-static { p0, v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ClickUtils;->applyDebouncing([Landroid/view/View;ZJLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static applySingleDebouncing([Landroid/view/View;Landroid/view/View$OnClickListener;)V
  .registers 4
    const-wide/16 v0, 1000
  .line 266
    invoke-static { p0, v0, v1, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing([Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public static back2HomeFriendly(Ljava/lang/CharSequence;)V
  .registers 4
    const-wide/16 v0, 2000
  .line 383
    sget-object v2, Lcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;->DEFAULT:Lcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;
    invoke-static { p0, v0, v1, v2 }, Lcom/blankj/utilcode/util/ClickUtils;->back2HomeFriendly(Ljava/lang/CharSequence;JLcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;)V
    return-void
.end method

.method public static back2HomeFriendly(Ljava/lang/CharSequence;JLcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;)V
  .registers 8
  .line 389
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
  .line 390
    sget-wide v2, Lcom/blankj/utilcode/util/ClickUtils;->sLastClickMillis:J
    sub-long v2, v0, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->abs(J)J
    move-result-wide v2
    cmp-long v2, v2, p1
    const/4 v3, 1
    if-gez v2, :L0
  .line 391
    sget p0, Lcom/blankj/utilcode/util/ClickUtils;->sClickCount:I
    add-int/2addr p0, v3
    sput p0, Lcom/blankj/utilcode/util/ClickUtils;->sClickCount:I
    const/4 p1, 2
    if-ne p0, p1, :L1
  .line 393
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->startHomeActivity()V
  .line 394
    invoke-interface { p3 }, Lcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;->dismiss()V
    const-wide/16 p0, 0
  .line 395
    sput-wide p0, Lcom/blankj/utilcode/util/ClickUtils;->sLastClickMillis:J
    goto :L1
  :L0
  .line 398
    sput v3, Lcom/blankj/utilcode/util/ClickUtils;->sClickCount:I
  .line 399
    invoke-interface { p3, p0, p1, p2 }, Lcom/blankj/utilcode/util/ClickUtils$Back2HomeFriendlyListener;->show(Ljava/lang/CharSequence;J)V
  .line 400
    sput-wide v0, Lcom/blankj/utilcode/util/ClickUtils;->sLastClickMillis:J
  :L1
    return-void
.end method

.method private static createAlphaDrawable(Landroid/graphics/drawable/Drawable;F)Landroid/graphics/drawable/Drawable;
  .registers 3
  .line 217
    new-instance v0, Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V
    const/high16 p0, 17279
    mul-float/2addr p1, p0
    float-to-int p0, p1
  .line 218
    invoke-virtual { v0, p0 }, Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;->setAlpha(I)V
    return-object v0
.end method

.method private static createDarkDrawable(Landroid/graphics/drawable/Drawable;F)Landroid/graphics/drawable/Drawable;
  .registers 3
  .line 223
    new-instance v0, Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V
  .line 224
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ClickUtils;->getDarkColorFilter(F)Landroid/graphics/ColorMatrixColorFilter;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/blankj/utilcode/util/ClickUtils$ClickDrawableWrapper;->setColorFilter(Landroid/graphics/ColorFilter;)V
    return-object v0
.end method

.method private static createStyleDrawable(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;
  .registers 5
    if-nez p0, :L0
  .line 195
    new-instance p0, Landroid/graphics/drawable/ColorDrawable;
    const/4 v0, 0
    invoke-direct { p0, v0 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  :L0
  .line 197
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    if-nez v0, :L1
    return-object p0
  :L1
  .line 199
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    const/4 v1, 4
    if-ne p1, v1, :L2
  .line 201
    invoke-static { v0, p2 }, Lcom/blankj/utilcode/util/ClickUtils;->createAlphaDrawable(Landroid/graphics/drawable/Drawable;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L3
  :L2
    const/4 v1, 5
    if-ne p1, v1, :L3
  .line 203
    invoke-static { v0, p2 }, Lcom/blankj/utilcode/util/ClickUtils;->createDarkDrawable(Landroid/graphics/drawable/Drawable;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L3
  .line 206
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    const/high16 p2, 16128
  .line 207
    invoke-static { p1, p2 }, Lcom/blankj/utilcode/util/ClickUtils;->createAlphaDrawable(Landroid/graphics/drawable/Drawable;F)Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 209
    new-instance p2, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { p2 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
    const v1, 16842919
  .line 210
    filled-new-array { v1 }, [I
    move-result-object v1
    invoke-virtual { p2, v1, v0 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    const v0, -16842910
  .line 211
    filled-new-array { v0 }, [I
    move-result-object v0
    invoke-virtual { p2, v0, p1 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 212
    sget-object p1, Landroid/util/StateSet;->WILD_CARD:[I
    invoke-virtual { p2, p1, p0 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    return-object p2
.end method

.method public static expandClickArea(Landroid/view/View;I)V
  .registers 2
  .line 351
    invoke-static { p0, p1, p1, p1, p1 }, Lcom/blankj/utilcode/util/ClickUtils;->expandClickArea(Landroid/view/View;IIII)V
    return-void
.end method

.method public static expandClickArea(Landroid/view/View;IIII)V
  .registers 14
  .line 359
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    if-nez v0, :L0
  .line 361
    const-string p0, "ClickUtils"
    const-string p1, "expandClickArea must have parent view."
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 364
    new-instance v8, Lcom/blankj/utilcode/util/ClickUtils$2;
    move-object v1, v8
    move-object v2, p0
    move v3, p1
    move v4, p4
    move v5, p2
    move v6, p3
    move-object v7, v0
    invoke-direct/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ClickUtils$2;-><init>(Landroid/view/View;IIIILandroid/view/View;)V
    invoke-virtual { v0, v8 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private static getDarkColorFilter(F)Landroid/graphics/ColorMatrixColorFilter;
  .registers 6
  .line 229
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;
    new-instance v1, Landroid/graphics/ColorMatrix;
    const/16 v2, 20
    new-array v2, v2, [F
    const/4 v3, 0
    aput p0, v2, v3
    const/4 v3, 1
    const/4 v4, 0
    aput v4, v2, v3
    const/4 v3, 2
    aput v4, v2, v3
    const/4 v3, 3
    aput v4, v2, v3
    const/4 v3, 4
    aput v4, v2, v3
    const/4 v3, 5
    aput v4, v2, v3
    const/4 v3, 6
    aput p0, v2, v3
    const/4 v3, 7
    aput v4, v2, v3
    const/16 v3, 8
    aput v4, v2, v3
    const/16 v3, 9
    aput v4, v2, v3
    const/16 v3, 10
    aput v4, v2, v3
    const/16 v3, 11
    aput v4, v2, v3
    const/16 v3, 12
    aput p0, v2, v3
    const/16 p0, 13
    aput v4, v2, p0
    const/16 p0, 14
    aput v4, v2, p0
    const/16 p0, 15
    aput v4, v2, p0
    const/16 p0, 16
    aput v4, v2, p0
    const/16 p0, 17
    aput v4, v2, p0
    const/high16 p0, 16384
    const/16 v3, 18
    aput p0, v2, v3
    const/16 p0, 19
    aput v4, v2, p0
    invoke-direct { v1, v2 }, Landroid/graphics/ColorMatrix;-><init>([F)V
    invoke-direct { v0, v1 }, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V
    return-object v0
.end method
