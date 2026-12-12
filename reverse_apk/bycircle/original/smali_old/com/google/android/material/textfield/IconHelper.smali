.class Lcom/google/android/material/textfield/IconHelper;
.super Ljava/lang/Object;
.source "IconHelper.java"

.method private constructor <init>()V
  .registers 1
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  .registers 6
  .line 80
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L2
  .line 82
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz p2, :L0
  .line 83
    invoke-virtual { p2 }, Landroid/content/res/ColorStateList;->isStateful()Z
    move-result v1
    if-eqz v1, :L0
  .line 87
    invoke-static { p0, p1 }, Lcom/google/android/material/textfield/IconHelper;->mergeIconState(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;)[I
    move-result-object p0
    invoke-virtual { p2 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
  .line 86
    invoke-virtual { p2, p0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p0
  .line 88
    invoke-static { p0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
    goto :L1
  :L0
  .line 90
    invoke-virtual { v0, p2 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L1
    if-eqz p3, :L2
  .line 93
    invoke-virtual { v0, p3 }, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  :L2
  .line 97
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p0
    if-eq p0, v0, :L3
  .line 98
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
    return-void
.end method

.method static convertScaleType(I)Landroid/widget/ImageView$ScaleType;
  .registers 2
    if-eqz p0, :L5
    const/4 v0, 1
    if-eq p0, v0, :L4
    const/4 v0, 2
    if-eq p0, v0, :L3
    const/4 v0, 3
    if-eq p0, v0, :L2
    const/4 v0, 5
    if-eq p0, v0, :L1
    const/4 v0, 6
    if-eq p0, v0, :L0
  .line 173
    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    return-object p0
  :L0
  .line 171
    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    return-object p0
  :L1
  .line 169
    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    return-object p0
  :L2
  .line 167
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;
    return-object p0
  :L3
  .line 165
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    return-object p0
  :L4
  .line 163
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;
    return-object p0
  :L5
  .line 161
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    return-object p0
.end method

.method private static mergeIconState(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;)[I
  .registers 5
  .line 126
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getDrawableState()[I
    move-result-object p0
  .line 127
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawableState()[I
    move-result-object p1
  .line 129
    array-length v0, p0
  .line 130
    array-length v1, p0
    array-length v2, p1
    add-int/2addr v1, v2
    invoke-static { p0, v1 }, Ljava/util/Arrays;->copyOf([II)[I
    move-result-object p0
    const/4 v1, 0
  .line 132
    array-length v2, p1
    invoke-static { p1, v1, p0, v0, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object p0
.end method

.method static refreshIconDrawableState(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;)V
  .registers 5
  .line 109
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 110
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :L1
    if-eqz p2, :L1
    invoke-virtual { p2 }, Landroid/content/res/ColorStateList;->isStateful()Z
    move-result v1
    if-nez v1, :L0
    goto :L1
  :L0
  .line 116
    invoke-static { p0, p1 }, Lcom/google/android/material/textfield/IconHelper;->mergeIconState(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;)[I
    move-result-object p0
    invoke-virtual { p2 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
  .line 115
    invoke-virtual { p2, p0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p0
  .line 118
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p2
  .line 119
    invoke-static { p0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    invoke-virtual { p2, p0 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 120
    invoke-virtual { p1, p2 }, Lcom/google/android/material/internal/CheckableImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
.end method

.method static setCompatRippleBackgroundIfNeeded(Lcom/google/android/material/internal/CheckableImageButton;)V
  .registers 1
    return-void
.end method

.method private static setIconClickable(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V
  .registers 5
  .line 58
    invoke-virtual { p0 }, Lcom/google/android/material/internal/CheckableImageButton;->hasOnClickListeners()Z
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-eqz p1, :L0
    move p1, v2
    goto :L1
  :L0
    move p1, v1
  :L1
    if-nez v0, :L2
    if-eqz p1, :L3
  :L2
    move v1, v2
  :L3
  .line 61
    invoke-virtual { p0, v1 }, Lcom/google/android/material/internal/CheckableImageButton;->setFocusable(Z)V
  .line 62
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setClickable(Z)V
  .line 63
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setPressable(Z)V
  .line 64
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setLongClickable(Z)V
    if-eqz v1, :L4
    goto :L5
  :L4
    const/4 v2, 2
  :L5
  .line 65
    invoke-virtual { p0, v2 }, Lcom/google/android/material/internal/CheckableImageButton;->setImportantForAccessibility(I)V
    return-void
.end method

.method static setIconMinSize(Lcom/google/android/material/internal/CheckableImageButton;I)V
  .registers 2
  .line 149
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setMinimumWidth(I)V
  .line 150
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setMinimumHeight(I)V
    return-void
.end method

.method static setIconOnClickListener(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 46
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 47
    invoke-static { p0, p2 }, Lcom/google/android/material/textfield/IconHelper;->setIconClickable(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method static setIconOnLongClickListener(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .line 52
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 53
    invoke-static { p0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconClickable(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method static setIconScaleType(Lcom/google/android/material/internal/CheckableImageButton;Landroid/widget/ImageView$ScaleType;)V
  .registers 2
  .line 155
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method
