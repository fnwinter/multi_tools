.class public Lcom/google/android/material/ripple/RippleUtils;
.super Ljava/lang/Object;
.source "RippleUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/ripple/RippleUtils$RippleUtilsLollipop;
  }
.end annotation

.field private final static ENABLED_PRESSED_STATE_SET:[I

.field private final static FOCUSED_STATE_SET:[I

.field final static LOG_TAG:Ljava/lang/String;

.field private final static PRESSED_STATE_SET:[I

.field private final static SELECTED_PRESSED_STATE_SET:[I

.field private final static SELECTED_STATE_SET:[I

.field final static TRANSPARENT_DEFAULT_COLOR_WARNING:Ljava/lang/String; = "Use a non-transparent color for the default color as it will be used to finish ripple animations."

.field public final static USE_FRAMEWORK_RIPPLE:Z = true
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
    const v0, 16842919
  .line 55
    filled-new-array { v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/android/material/ripple/RippleUtils;->PRESSED_STATE_SET:[I
    const v1, 16842908
  .line 58
    filled-new-array { v1 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/android/material/ripple/RippleUtils;->FOCUSED_STATE_SET:[I
    const v1, 16842913
  .line 62
    filled-new-array { v1, v0 }, [I
    move-result-object v2
    sput-object v2, Lcom/google/android/material/ripple/RippleUtils;->SELECTED_PRESSED_STATE_SET:[I
  .line 65
    filled-new-array { v1 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/android/material/ripple/RippleUtils;->SELECTED_STATE_SET:[I
    const v1, 16842910
  .line 69
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/ripple/RippleUtils;->ENABLED_PRESSED_STATE_SET:[I
  .line 73
    const-string v0, "RippleUtils"
    sput-object v0, Lcom/google/android/material/ripple/RippleUtils;->LOG_TAG:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 80
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static convertToRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
  .registers 5
    const/4 v0, 3
  .line 110
    new-array v1, v0, [[I
  .line 111
    new-array v0, v0, [I
  .line 120
    sget-object v2, Lcom/google/android/material/ripple/RippleUtils;->SELECTED_STATE_SET:[I
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 121
    sget-object v2, Lcom/google/android/material/ripple/RippleUtils;->SELECTED_PRESSED_STATE_SET:[I
    invoke-static { p0, v2 }, Lcom/google/android/material/ripple/RippleUtils;->getColorForState(Landroid/content/res/ColorStateList;[I)I
    move-result v2
    aput v2, v0, v3
  .line 124
    sget-object v2, Lcom/google/android/material/ripple/RippleUtils;->FOCUSED_STATE_SET:[I
    const/4 v3, 1
    aput-object v2, v1, v3
  .line 125
    invoke-static { p0, v2 }, Lcom/google/android/material/ripple/RippleUtils;->getColorForState(Landroid/content/res/ColorStateList;[I)I
    move-result v2
    aput v2, v0, v3
  .line 129
    sget-object v2, Landroid/util/StateSet;->NOTHING:[I
    const/4 v3, 2
    aput-object v2, v1, v3
  .line 130
    sget-object v2, Lcom/google/android/material/ripple/RippleUtils;->PRESSED_STATE_SET:[I
    invoke-static { p0, v2 }, Lcom/google/android/material/ripple/RippleUtils;->getColorForState(Landroid/content/res/ColorStateList;[I)I
    move-result p0
    aput p0, v0, v3
  .line 133
    new-instance p0, Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1, v0 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object p0
.end method

.method public static createOvalRippleLollipop(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 194
    invoke-static { p0, p1 }, Lcom/google/android/material/ripple/RippleUtils$RippleUtilsLollipop;->access$000(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method private static doubleAlpha(I)I
  .registers 3
  .line 214
    invoke-static { p0 }, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    mul-int/lit8 v0, v0, 2
    const/16 v1, 255
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 215
    invoke-static { p0, v0 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result p0
    return p0
.end method

.method private static getColorForState(Landroid/content/res/ColorStateList;[I)I
  .registers 3
    if-eqz p0, :L0
  .line 201
    invoke-virtual { p0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
    invoke-virtual { p0, p1, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
  .line 205
    invoke-static { p0 }, Lcom/google/android/material/ripple/RippleUtils;->doubleAlpha(I)I
    move-result p0
    return p0
.end method

.method public static sanitizeRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
  .registers 4
    const/4 v0, 0
    if-eqz p0, :L1
  .line 152
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 27
    if-gt v1, v2, :L0
  .line 154
    invoke-virtual { p0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    invoke-static { v1 }, Landroid/graphics/Color;->alpha(I)I
    move-result v1
    if-nez v1, :L0
    sget-object v1, Lcom/google/android/material/ripple/RippleUtils;->ENABLED_PRESSED_STATE_SET:[I
  .line 155
    invoke-virtual { p0, v1, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    invoke-static { v0 }, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    if-eqz v0, :L0
  .line 157
    sget-object v0, Lcom/google/android/material/ripple/RippleUtils;->LOG_TAG:Ljava/lang/String;
    const-string v1, "Use a non-transparent color for the default color as it will be used to finish ripple animations."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-object p0
  :L1
  .line 161
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    return-object p0
.end method

.method public static shouldDrawRippleCompat([I)Z
  .registers 9
  .line 172
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
    move v4, v3
  :L0
    const/4 v5, 1
    if-ge v2, v0, :L6
    aget v6, p0, v2
    const v7, 16842910
    if-ne v6, v7, :L1
    move v3, v5
    goto :L5
  :L1
    const v7, 16842908
    if-ne v6, v7, :L3
  :L2
    move v4, v5
    goto :L5
  :L3
    const v7, 16842919
    if-ne v6, v7, :L4
    goto :L2
  :L4
    const v7, 16843623
    if-ne v6, v7, :L5
    goto :L2
  :L5
    add-int/lit8 v2, v2, 1
    goto :L0
  :L6
    if-eqz v3, :L7
    if-eqz v4, :L7
    move v1, v5
  :L7
    return v1
.end method
