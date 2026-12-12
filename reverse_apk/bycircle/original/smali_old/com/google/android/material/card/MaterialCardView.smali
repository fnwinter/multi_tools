.class public Lcom/google/android/material/card/MaterialCardView;
.super Landroidx/cardview/widget/CardView;
.implements Landroid/widget/Checkable;
.implements Lcom/google/android/material/shape/Shapeable;
.source "MaterialCardView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;,
    Lcom/google/android/material/card/MaterialCardView$CheckedIconGravity;
  }
.end annotation

.field private final static ACCESSIBILITY_CLASS_NAME:Ljava/lang/String; = "androidx.cardview.widget.CardView"

.field private final static CHECKABLE_STATE_SET:[I

.field public final static CHECKED_ICON_GRAVITY_BOTTOM_END:I = 8388693

.field public final static CHECKED_ICON_GRAVITY_BOTTOM_START:I = 8388691

.field public final static CHECKED_ICON_GRAVITY_TOP_END:I = 8388661

.field public final static CHECKED_ICON_GRAVITY_TOP_START:I = 8388659

.field private final static CHECKED_STATE_SET:[I

.field private final static DEF_STYLE_RES:I = 0

.field private final static DRAGGED_STATE_SET:[I

.field private final static LOG_TAG:Ljava/lang/String; = "MaterialCardView"

.field private final cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;

.field private checked:Z

.field private dragged:Z

.field private isParentCardViewDoneInitializing:Z

.field private onCheckedChangeListener:Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;

.method static constructor <clinit>()V
  .registers 1
    const v0, 16842911
  .line 98
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/card/MaterialCardView;->CHECKABLE_STATE_SET:[I
    const v0, 16842912
  .line 99
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/card/MaterialCardView;->CHECKED_STATE_SET:[I
  .line 100
    sget v0, Lcom/google/android/material/R$attr;->state_dragged:I
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/card/MaterialCardView;->DRAGGED_STATE_SET:[I
  .line 102
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_CardView:I
    sput v0, Lcom/google/android/material/card/MaterialCardView;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 161
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 165
    sget v0, Lcom/google/android/material/R$attr;->materialCardViewStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
  .line 169
    sget v6, Lcom/google/android/material/card/MaterialCardView;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v6 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroidx/cardview/widget/CardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 156
    iput-boolean p1, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
  .line 157
    iput-boolean p1, p0, Lcom/google/android/material/card/MaterialCardView;->dragged:Z
    const/4 v0, 1
  .line 170
    iput-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->isParentCardViewDoneInitializing:Z
  .line 172
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 174
    sget-object v2, Lcom/google/android/material/R$styleable;->MaterialCardView:[I
    new-array v5, p1, [I
    move-object v1, p2
    move v3, p3
    move v4, v6
  .line 175
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 179
    new-instance v0, Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-direct { v0, p0, p2, p3, v6 }, Lcom/google/android/material/card/MaterialCardViewHelper;-><init>(Lcom/google/android/material/card/MaterialCardView;Landroid/util/AttributeSet;II)V
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
  .line 180
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->getCardBackgroundColor()Landroid/content/res/ColorStateList;
    move-result-object p2
    invoke-virtual { v0, p2 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCardBackgroundColor(Landroid/content/res/ColorStateList;)V
  .line 182
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->getContentPaddingLeft()I
    move-result p2
  .line 183
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->getContentPaddingTop()I
    move-result p3
  .line 184
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->getContentPaddingRight()I
    move-result v1
  .line 185
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->getContentPaddingBottom()I
    move-result v2
  .line 181
    invoke-virtual { v0, p2, p3, v1, v2 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setUserContentPadding(IIII)V
  .line 188
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->loadFromAttributes(Landroid/content/res/TypedArray;)V
  .line 190
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method static synthetic access$001(Lcom/google/android/material/card/MaterialCardView;)F
  .registers 1
  .line 85
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->getRadius()F
    move-result p0
    return p0
.end method

.method private forceRippleRedrawIfNeeded()V
  .registers 3
  .line 684
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 26
    if-le v0, v1, :L0
  .line 685
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->forceRippleRedraw()V
  :L0
    return-void
.end method

.method private getBoundsAsRectF()Landroid/graphics/RectF;
  .registers 3
  .line 661
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
  .line 662
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getBackground()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V
    return-object v0
.end method

.method public getCardBackgroundColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 341
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCardBackgroundColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getCardForegroundColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 363
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCardForegroundColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method getCardViewRadius()F
  .registers 2
  .line 275
    invoke-static { p0 }, Lcom/google/android/material/card/MaterialCardView;->access$001(Lcom/google/android/material/card/MaterialCardView;)F
    move-result v0
    return v0
.end method

.method public getCheckedIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 565
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCheckedIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getCheckedIconGravity()I
  .registers 2
  .line 698
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCheckedIconGravity()I
    move-result v0
    return v0
.end method

.method public getCheckedIconMargin()I
  .registers 2
  .line 639
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCheckedIconMargin()I
    move-result v0
    return v0
.end method

.method public getCheckedIconSize()I
  .registers 2
  .line 612
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCheckedIconSize()I
    move-result v0
    return v0
.end method

.method public getCheckedIconTint()Landroid/content/res/ColorStateList;
  .registers 2
  .line 596
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCheckedIconTint()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getContentPaddingBottom()I
  .registers 2
  .line 325
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getUserContentPadding()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    return v0
.end method

.method public getContentPaddingLeft()I
  .registers 2
  .line 310
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getUserContentPadding()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->left:I
    return v0
.end method

.method public getContentPaddingRight()I
  .registers 2
  .line 320
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getUserContentPadding()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->right:I
    return v0
.end method

.method public getContentPaddingTop()I
  .registers 2
  .line 315
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getUserContentPadding()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->top:I
    return v0
.end method

.method public getProgress()F
  .registers 2
  .line 296
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getProgress()F
    move-result v0
    return v0
.end method

.method public getRadius()F
  .registers 2
  .line 271
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCornerRadius()F
    move-result v0
    return v0
.end method

.method public getRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 554
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getRippleColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 680
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
    return-object v0
.end method

.method public getStrokeColor()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 238
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getStrokeColor()I
    move-result v0
    return v0
.end method

.method public getStrokeColorStateList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 244
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getStrokeColorStateList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getStrokeWidth()I
  .registers 2
  .line 260
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getStrokeWidth()I
    move-result v0
    return v0
.end method

.method public isCheckable()Z
  .registers 2
  .line 467
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isCheckable()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isChecked()Z
  .registers 2
  .line 432
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
    return v0
.end method

.method public isDragged()Z
  .registers 2
  .line 457
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->dragged:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 376
    invoke-super { p0 }, Landroidx/cardview/widget/CardView;->onAttachedToWindow()V
  .line 378
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateClickable()V
  .line 379
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getBackground()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setParentAbsoluteElevation(Landroid/view/View;Lcom/google/android/material/shape/MaterialShapeDrawable;)V
    return-void
.end method

.method protected onCreateDrawableState(I)[I
  .registers 3
    add-int/lit8 p1, p1, 3
  .line 495
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->onCreateDrawableState(I)[I
    move-result-object p1
  .line 496
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isCheckable()Z
    move-result v0
    if-eqz v0, :L0
  .line 497
    sget-object v0, Lcom/google/android/material/card/MaterialCardView;->CHECKABLE_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/card/MaterialCardView;->mergeDrawableStates([I[I)[I
  :L0
  .line 500
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isChecked()Z
    move-result v0
    if-eqz v0, :L1
  .line 501
    sget-object v0, Lcom/google/android/material/card/MaterialCardView;->CHECKED_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/card/MaterialCardView;->mergeDrawableStates([I[I)[I
  :L1
  .line 504
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isDragged()Z
    move-result v0
    if-eqz v0, :L2
  .line 505
    sget-object v0, Lcom/google/android/material/card/MaterialCardView;->DRAGGED_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/card/MaterialCardView;->mergeDrawableStates([I[I)[I
  :L2
    return-object p1
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .line 204
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 205
    const-string v0, "androidx.cardview.widget.CardView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
  .line 206
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isChecked()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setChecked(Z)V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 3
  .line 195
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 196
    const-string v0, "androidx.cardview.widget.CardView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V
  .line 197
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isCheckable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V
  .line 198
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isClickable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V
  .line 199
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isChecked()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V
    return-void
.end method

.method protected onMeasure(II)V
  .registers 4
  .line 211
    invoke-super { p0, p1, p2 }, Landroidx/cardview/widget/CardView;->onMeasure(II)V
  .line 212
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getMeasuredWidth()I
    move-result p2
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getMeasuredHeight()I
    move-result v0
    invoke-virtual { p1, p2, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->recalculateCheckedIconPosition(II)V
    return-void
.end method

.method setAncestorContentPadding(IIII)V
  .registers 5
  .line 305
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/cardview/widget/CardView;->setContentPadding(IIII)V
    return-void
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 410
    invoke-virtual { p0, p1 }, Lcom/google/android/material/card/MaterialCardView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .line 415
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->isParentCardViewDoneInitializing:Z
    if-eqz v0, :L1
  .line 416
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isBackgroundOverwritten()Z
    move-result v0
    if-nez v0, :L0
  .line 417
    const-string v0, "MaterialCardView"
    const-string v1, "Setting a custom background is not supported."
    invoke-static { v0, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 418
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setBackgroundOverwritten(Z)V
  :L0
  .line 420
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
.end method

.method setBackgroundInternal(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 427
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setCardBackgroundColor(I)V
  .registers 3
  .line 330
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCardBackgroundColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCardBackgroundColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 335
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCardBackgroundColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCardElevation(F)V
  .registers 2
  .line 384
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setCardElevation(F)V
  .line 385
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateElevation()V
    return-void
.end method

.method public setCardForegroundColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 352
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCardForegroundColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCheckable(Z)V
  .registers 3
  .line 477
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckable(Z)V
    return-void
.end method

.method public setChecked(Z)V
  .registers 3
  .line 437
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
    if-eq v0, p1, :L0
  .line 438
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->toggle()V
  :L0
    return-void
.end method

.method public setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 585
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setCheckedIconGravity(I)V
  .registers 3
  .line 709
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getCheckedIconGravity()I
    move-result v0
    if-eq v0, p1, :L0
  .line 710
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconGravity(I)V
  :L0
    return-void
.end method

.method public setCheckedIconMargin(I)V
  .registers 3
  .line 643
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconMargin(I)V
    return-void
.end method

.method public setCheckedIconMarginResource(I)V
  .registers 4
    const/4 v0, -1
    if-eq p1, v0, :L0
  .line 654
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
  .line 655
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
  .line 654
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconMargin(I)V
  :L0
    return-void
.end method

.method public setCheckedIconResource(I)V
  .registers 4
  .line 575
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setCheckedIconSize(I)V
  .registers 3
  .line 622
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconSize(I)V
    return-void
.end method

.method public setCheckedIconSizeResource(I)V
  .registers 4
    if-eqz p1, :L0
  .line 633
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconSize(I)V
  :L0
    return-void
.end method

.method public setCheckedIconTint(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 607
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconTint(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setClickable(Z)V
  .registers 2
  .line 368
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setClickable(Z)V
  .line 369
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    if-eqz p1, :L0
  .line 370
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateClickable()V
  :L0
    return-void
.end method

.method public setContentPadding(IIII)V
  .registers 6
  .line 301
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setUserContentPadding(IIII)V
    return-void
.end method

.method public setDragged(Z)V
  .registers 3
  .line 448
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->dragged:Z
    if-eq v0, p1, :L0
  .line 449
    iput-boolean p1, p0, Lcom/google/android/material/card/MaterialCardView;->dragged:Z
  .line 450
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->refreshDrawableState()V
  .line 451
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardView;->forceRippleRedrawIfNeeded()V
  .line 452
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->invalidate()V
  :L0
    return-void
.end method

.method public setMaxCardElevation(F)V
  .registers 2
  .line 390
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setMaxCardElevation(F)V
  .line 391
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateInsets()V
    return-void
.end method

.method public setOnCheckedChangeListener(Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;)V
  .registers 2
  .line 517
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->onCheckedChangeListener:Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;
    return-void
.end method

.method public setPreventCornerOverlap(Z)V
  .registers 2
  .line 403
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setPreventCornerOverlap(Z)V
  .line 404
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateInsets()V
  .line 405
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateContentPadding()V
    return-void
.end method

.method public setProgress(F)V
  .registers 3
  .line 285
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setProgress(F)V
    return-void
.end method

.method public setRadius(F)V
  .registers 3
  .line 265
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setRadius(F)V
  .line 266
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCornerRadius(F)V
    return-void
.end method

.method public setRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 529
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setRippleColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setRippleColorResource(I)V
  .registers 4
  .line 541
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
  .line 542
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 541
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setRippleColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 3
  .line 668
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardView;->getBoundsAsRectF()Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->isRoundRect(Landroid/graphics/RectF;)Z
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/card/MaterialCardView;->setClipToOutline(Z)V
  .line 669
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method public setStrokeColor(I)V
  .registers 2
  .line 221
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setStrokeColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 230
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setStrokeColor(Landroid/content/res/ColorStateList;)V
  .line 231
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->invalidate()V
    return-void
.end method

.method public setStrokeWidth(I)V
  .registers 3
  .line 253
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setStrokeWidth(I)V
  .line 254
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->invalidate()V
    return-void
.end method

.method public setUseCompatPadding(Z)V
  .registers 2
  .line 396
    invoke-super { p0, p1 }, Landroidx/cardview/widget/CardView;->setUseCompatPadding(Z)V
  .line 397
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateInsets()V
  .line 398
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateContentPadding()V
    return-void
.end method

.method public toggle()V
  .registers 4
  .line 482
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isCheckable()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 483
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
    const/4 v1, 1
    xor-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
  .line 484
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardView;->refreshDrawableState()V
  .line 485
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardView;->forceRippleRedrawIfNeeded()V
  .line 486
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->cardViewHelper:Lcom/google/android/material/card/MaterialCardViewHelper;
    iget-boolean v2, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
    invoke-virtual { v0, v2, v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setChecked(ZZ)V
  .line 487
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardView;->onCheckedChangeListener:Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;
    if-eqz v0, :L0
  .line 488
    iget-boolean v1, p0, Lcom/google/android/material/card/MaterialCardView;->checked:Z
    invoke-interface { v0, p0, v1 }, Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;->onCheckedChanged(Lcom/google/android/material/card/MaterialCardView;Z)V
  :L0
    return-void
.end method
