.class public Lcom/google/android/material/dialog/MaterialDialogs;
.super Ljava/lang/Object;
.source "MaterialDialogs.java"

.method private constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getDialogBackgroundInsets(Landroid/content/Context;II)Landroid/graphics/Rect;
  .registers 9
  .line 57
    sget-object v2, Lcom/google/android/material/R$styleable;->MaterialAlertDialog:[I
    const/4 v0, 0
    new-array v5, v0, [I
    const/4 v1, 0
    move-object v0, p0
    move v3, p1
    move v4, p2
  .line 58
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 65
    sget p2, Lcom/google/android/material/R$styleable;->MaterialAlertDialog_backgroundInsetStart:I
  .line 69
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->mtrl_alert_dialog_background_inset_start:I
  .line 70
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 66
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
  .line 71
    sget v0, Lcom/google/android/material/R$styleable;->MaterialAlertDialog_backgroundInsetTop:I
  .line 75
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$dimen;->mtrl_alert_dialog_background_inset_top:I
  .line 76
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 72
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
  .line 78
    sget v1, Lcom/google/android/material/R$styleable;->MaterialAlertDialog_backgroundInsetEnd:I
  .line 82
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/google/android/material/R$dimen;->mtrl_alert_dialog_background_inset_end:I
  .line 83
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
  .line 79
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
  .line 84
    sget v2, Lcom/google/android/material/R$styleable;->MaterialAlertDialog_backgroundInsetBottom:I
  .line 88
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    sget v4, Lcom/google/android/material/R$dimen;->mtrl_alert_dialog_background_inset_bottom:I
  .line 89
    invoke-virtual { v3, v4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v3
  .line 85
    invoke-virtual { p1, v2, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
  .line 91
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 93
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Configuration;->getLayoutDirection()I
    move-result p0
    const/4 p1, 1
    if-ne p0, p1, :L0
    move v3, v1
    goto :L1
  :L0
    move v3, p2
  :L1
    if-ne p0, p1, :L2
    goto :L3
  :L2
    move p2, v1
  :L3
  .line 100
    new-instance p0, Landroid/graphics/Rect;
    invoke-direct { p0, v3, v0, p2, v2 }, Landroid/graphics/Rect;-><init>(IIII)V
    return-object p0
.end method

.method public static insetDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)Landroid/graphics/drawable/InsetDrawable;
  .registers 9
  .line 46
    new-instance v6, Landroid/graphics/drawable/InsetDrawable;
    iget v2, p1, Landroid/graphics/Rect;->left:I
    iget v3, p1, Landroid/graphics/Rect;->top:I
    iget v4, p1, Landroid/graphics/Rect;->right:I
    iget v5, p1, Landroid/graphics/Rect;->bottom:I
    move-object v0, v6
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V
    return-object v6
.end method
