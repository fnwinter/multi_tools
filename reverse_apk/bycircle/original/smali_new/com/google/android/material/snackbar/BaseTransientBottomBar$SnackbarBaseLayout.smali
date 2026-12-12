.class public Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
.super Landroid/widget/FrameLayout;
.source "BaseTransientBottomBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/snackbar/BaseTransientBottomBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 12
  name = "SnackbarBaseLayout"
.end annotation

.field private final static consumeAllTouchListener:Landroid/view/View$OnTouchListener;

.field private final actionTextColorAlpha:F

.field private addingToTargetParent:Z

.field private animationMode:I

.field private final backgroundOverlayColorAlpha:F

.field private backgroundTint:Landroid/content/res/ColorStateList;

.field private backgroundTintMode:Landroid/graphics/PorterDuff$Mode;

.field private baseTransientBottomBar:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar<",
      "*>;"
    }
  .end annotation
.end field

.field private final maxInlineActionWidth:I

.field private final maxWidth:I

.field private originalMargins:Landroid/graphics/Rect;

.field shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.method static constructor <clinit>()V
  .registers 1
  .line 1125
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout$1;
    invoke-direct { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout$1;-><init>()V
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->consumeAllTouchListener:Landroid/view/View$OnTouchListener;
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 1149
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
    const/4 v0, 0
  .line 1153
    invoke-static { p1, p2, v0, v0 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 1156
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getContext()Landroid/content/Context;
    move-result-object p1
  .line 1157
    sget-object v1, Lcom/google/android/material/R$styleable;->SnackbarLayout:[I
    invoke-virtual { p1, p2, v1 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v1
  .line 1158
    sget v2, Lcom/google/android/material/R$styleable;->SnackbarLayout_elevation:I
    invoke-virtual { v1, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L0
  .line 1159
    sget v2, Lcom/google/android/material/R$styleable;->SnackbarLayout_elevation:I
    invoke-virtual { v1, v2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { p0, v2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setElevation(F)V
  :L0
  .line 1161
    sget v2, Lcom/google/android/material/R$styleable;->SnackbarLayout_animationMode:I
    invoke-virtual { v1, v2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v2
    iput v2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->animationMode:I
  .line 1162
    sget v2, Lcom/google/android/material/R$styleable;->SnackbarLayout_shapeAppearance:I
    invoke-virtual { v1, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-nez v2, :L1
    sget v2, Lcom/google/android/material/R$styleable;->SnackbarLayout_shapeAppearanceOverlay:I
  .line 1163
    invoke-virtual { v1, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L2
  :L1
  .line 1165
    invoke-static { p1, p2, v0, v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p2
  .line 1167
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p2
    iput-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  :L2
  .line 1169
    sget p2, Lcom/google/android/material/R$styleable;->SnackbarLayout_backgroundOverlayColorAlpha:I
    const/high16 v0, 16256
  .line 1170
    invoke-virtual { v1, p2, v0 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
    iput p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundOverlayColorAlpha:F
  .line 1171
    sget p2, Lcom/google/android/material/R$styleable;->SnackbarLayout_backgroundTint:I
  .line 1172
    invoke-static { p1, v1, p2 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 1171
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .line 1174
    sget p1, Lcom/google/android/material/R$styleable;->SnackbarLayout_backgroundTintMode:I
    const/4 p2, -1
  .line 1176
    invoke-virtual { v1, p1, p2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 1175
    invoke-static { p1, v2 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object p1
  .line 1174
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .line 1177
    sget p1, Lcom/google/android/material/R$styleable;->SnackbarLayout_actionTextColorAlpha:I
    invoke-virtual { v1, p1, v0 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->actionTextColorAlpha:F
  .line 1178
    sget p1, Lcom/google/android/material/R$styleable;->SnackbarLayout_android_maxWidth:I
    invoke-virtual { v1, p1, p2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->maxWidth:I
  .line 1179
    sget p1, Lcom/google/android/material/R$styleable;->SnackbarLayout_maxActionInlineWidth:I
  .line 1180
    invoke-virtual { v1, p1, p2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->maxInlineActionWidth:I
  .line 1181
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 1183
    sget-object p1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->consumeAllTouchListener:Landroid/view/View$OnTouchListener;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    const/4 p1, 1
  .line 1184
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setFocusable(Z)V
  .line 1186
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-nez p1, :L3
  .line 1187
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->createThemedBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L3
    return-void
.end method

.method static synthetic access$1000(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;)Landroid/graphics/Rect;
  .registers 1
  .line 1124
    iget-object p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->originalMargins:Landroid/graphics/Rect;
    return-object p0
.end method

.method static synthetic access$500(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .registers 2
  .line 1124
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setBaseTransientBottomBar(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    return-void
.end method

.method private createThemedBackground()Landroid/graphics/drawable/Drawable;
  .registers 4
  .line 1328
    sget v0, Lcom/google/android/material/R$attr;->colorSurface:I
    sget v1, Lcom/google/android/material/R$attr;->colorOnSurface:I
  .line 1330
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackgroundOverlayColorAlpha()F
    move-result v2
  .line 1329
    invoke-static { p0, v0, v1, v2 }, Lcom/google/android/material/color/MaterialColors;->layer(Landroid/view/View;IIF)I
    move-result v0
  .line 1334
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-eqz v1, :L0
  .line 1335
    invoke-static { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->access$1800(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    goto :L1
  :L0
  .line 1336
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->access$1900(ILandroid/content/res/Resources;)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v0
  :L1
  .line 1337
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTint:Landroid/content/res/ColorStateList;
    if-eqz v1, :L2
  .line 1338
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 1339
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTint:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
    return-object v0
  :L2
  .line 1342
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method private setBaseTransientBottomBar(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar<",
      "*>;)V"
    }
  .end annotation
  .registers 2
  .line 1318
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->baseTransientBottomBar:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    return-void
.end method

.method private updateOriginalMargins(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .registers 6
  .line 1322
    new-instance v0, Landroid/graphics/Rect;
    iget v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    iget v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v3, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    invoke-direct { v0, v1, v2, v3, p1 }, Landroid/graphics/Rect;-><init>(IIII)V
    iput-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->originalMargins:Landroid/graphics/Rect;
    return-void
.end method

.method addToTargetParent(Landroid/view/ViewGroup;)V
  .registers 3
    const/4 v0, 1
  .line 1312
    iput-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->addingToTargetParent:Z
  .line 1313
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    const/4 p1, 0
  .line 1314
    iput-boolean p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->addingToTargetParent:Z
    return-void
.end method

.method getActionTextColorAlpha()F
  .registers 2
  .line 1300
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->actionTextColorAlpha:F
    return v0
.end method

.method getAnimationMode()I
  .registers 2
  .line 1288
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->animationMode:I
    return v0
.end method

.method getBackgroundOverlayColorAlpha()F
  .registers 2
  .line 1296
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundOverlayColorAlpha:F
    return v0
.end method

.method getMaxInlineActionWidth()I
  .registers 2
  .line 1308
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->maxInlineActionWidth:I
    return v0
.end method

.method getMaxWidth()I
  .registers 2
  .line 1304
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->maxWidth:I
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 1257
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 1258
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->baseTransientBottomBar:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    if-eqz v0, :L0
  .line 1259
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onAttachedToWindow()V
  :L0
  .line 1261
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->requestApplyInsets()V
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 1266
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 1267
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->baseTransientBottomBar:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    if-eqz v0, :L0
  .line 1268
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onDetachedFromWindow()V
  :L0
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 1249
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
    move-object p1, p0
  .line 1250
    iget-object p2, p1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->baseTransientBottomBar:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    if-eqz p2, :L0
  .line 1251
    invoke-virtual { p2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onLayoutChange()V
  :L0
    return-void
.end method

.method protected onMeasure(II)V
  .registers 4
  .line 1240
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 1241
    iget p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->maxWidth:I
    if-lez p1, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getMeasuredWidth()I
    move-result p1
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->maxWidth:I
    if-le p1, v0, :L0
    const/high16 p1, 16384
  .line 1242
    invoke-static { v0, p1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  .line 1243
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  :L0
    return-void
.end method

.method setAnimationMode(I)V
  .registers 2
  .line 1292
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->animationMode:I
    return-void
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 1193
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
    if-eqz p1, :L0
  .line 1198
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTint:Landroid/content/res/ColorStateList;
    if-eqz v0, :L0
  .line 1199
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 1200
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTint:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 1201
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  :L0
  .line 1203
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1208
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTint:Landroid/content/res/ColorStateList;
  .line 1209
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 1210
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 1211
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 1212
    iget-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .line 1213
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eq v0, p1, :L0
  .line 1214
    invoke-super { p0, v0 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method public setBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 1221
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 1222
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 1223
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 1224
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .line 1225
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eq v0, p1, :L0
  .line 1226
    invoke-super { p0, v0 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 3
  .line 1274
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 1275
    iget-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->addingToTargetParent:Z
    if-nez v0, :L0
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v0, :L0
  .line 1279
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->updateOriginalMargins(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .line 1280
    iget-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->baseTransientBottomBar:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    if-eqz p1, :L0
  .line 1281
    invoke-static { p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->access$900(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  :L0
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 1234
    sget-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->consumeAllTouchListener:Landroid/view/View$OnTouchListener;
  :L1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 1235
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method
