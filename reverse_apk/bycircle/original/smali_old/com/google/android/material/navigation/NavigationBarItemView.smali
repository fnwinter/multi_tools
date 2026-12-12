.class public abstract Lcom/google/android/material/navigation/NavigationBarItemView;
.super Landroid/widget/FrameLayout;
.implements Lcom/google/android/material/navigation/NavigationBarMenuItemView;
.source "NavigationBarItemView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;,
    Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorUnlabeledTransform;
  }
.end annotation

.field private final static ACTIVE_INDICATOR_LABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;

.field private final static ACTIVE_INDICATOR_UNLABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;

.field private final static CHECKED_STATE_SET:[I

.field private final static INVALID_ITEM_POSITION:I = -1

.field private activeIndicatorAnimator:Landroid/animation/ValueAnimator;

.field private activeIndicatorDesiredHeight:I

.field private activeIndicatorDesiredWidth:I

.field private activeIndicatorEnabled:Z

.field private activeIndicatorExpandedDesiredHeight:I

.field private activeIndicatorExpandedDesiredWidth:I

.field private activeIndicatorExpandedMarginHorizontal:I

.field private activeIndicatorLabelPadding:I

.field private activeIndicatorMarginHorizontal:I

.field private activeIndicatorProgress:F

.field private activeIndicatorResizeable:Z

.field private activeIndicatorTransform:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;

.field private final activeIndicatorView:Landroid/view/View;

.field private badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;

.field private badgeFixedEdge:I

.field private boldText:Z

.field private final contentContainer:Landroid/widget/LinearLayout;

.field private currentLabelGroup:Lcom/google/android/material/internal/BaselineLayout;

.field private expanded:Z

.field private expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;

.field private expandedLabelScaleDownFactor:F

.field private expandedLabelScaleUpFactor:F

.field private expandedLabelShiftAmountY:F

.field private expandedLargeLabel:Landroid/widget/TextView;

.field private expandedSmallLabel:Landroid/widget/TextView;

.field private horizontalTextAppearanceActive:I

.field private horizontalTextAppearanceInactive:I

.field private final icon:Landroid/widget/ImageView;

.field private final iconContainer:Landroid/widget/FrameLayout;

.field private iconLabelHorizontalSpacing:I

.field private iconTint:Landroid/content/res/ColorStateList;

.field private initialized:Z

.field private final innerContentContainer:Landroid/widget/LinearLayout;

.field private isShifting:Z

.field private itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;

.field itemBackground:Landroid/graphics/drawable/Drawable;

.field private itemData:Landroidx/appcompat/view/menu/MenuItemImpl;

.field private itemGravity:I

.field private itemIconGravity:I

.field private itemPaddingBottom:I

.field private itemPaddingTop:I

.field private itemPosition:I

.field private itemRippleColor:Landroid/content/res/ColorStateList;

.field private final labelGroup:Lcom/google/android/material/internal/BaselineLayout;

.field private labelVisibilityMode:I

.field private final largeLabel:Landroid/widget/TextView;

.field private measurePaddingFromBaseline:Z

.field private onlyShowWhenExpanded:Z

.field private originalIconDrawable:Landroid/graphics/drawable/Drawable;

.field private scaleDownFactor:F

.field private scaleLabelSizeWithFont:Z

.field private scaleUpFactor:F

.field private shiftAmountY:F

.field private final smallLabel:Landroid/widget/TextView;

.field private textAppearanceActive:I

.field private textAppearanceInactive:I

.field private textColor:Landroid/content/res/ColorStateList;

.field private wrappedIconDrawable:Landroid/graphics/drawable/Drawable;

.method static constructor <clinit>()V
  .registers 2
    const v0, 16842912
  .line 89
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->CHECKED_STATE_SET:[I
  .line 138
    new-instance v0, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;-><init>(Lcom/google/android/material/navigation/NavigationBarItemView$1;)V
    sput-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->ACTIVE_INDICATOR_LABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
  .line 140
    new-instance v0, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorUnlabeledTransform;
    invoke-direct { v0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorUnlabeledTransform;-><init>(Lcom/google/android/material/navigation/NavigationBarItemView$1;)V
    sput-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->ACTIVE_INDICATOR_UNLABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 9
  .line 173
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, 0
  .line 91
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->initialized:Z
    const/4 v1, -1
  .line 124
    iput v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPosition:I
  .line 125
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceActive:I
  .line 126
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceInactive:I
  .line 127
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceActive:I
  .line 128
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceInactive:I
  .line 130
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->boldText:Z
  .line 144
    sget-object v1, Lcom/google/android/material/navigation/NavigationBarItemView;->ACTIVE_INDICATOR_LABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorTransform:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    const/4 v1, 0
  .line 145
    iput v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorProgress:F
  .line 146
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorEnabled:Z
  .line 150
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredWidth:I
  .line 151
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredHeight:I
    const/4 v1, -2
  .line 152
    iput v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredWidth:I
  .line 153
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredHeight:I
  .line 154
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorResizeable:Z
  .line 158
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorMarginHorizontal:I
  .line 159
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedMarginHorizontal:I
  .line 164
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeFixedEdge:I
    const/16 v1, 49
  .line 165
    iput v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemGravity:I
  .line 166
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expanded:Z
  .line 167
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->onlyShowWhenExpanded:Z
  .line 168
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->measurePaddingFromBaseline:Z
  .line 169
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleLabelSizeWithFont:Z
  .line 170
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
  .line 175
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getItemLayoutResId()I
    move-result v1
    const/4 v2, 1
    invoke-virtual { p1, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  .line 176
    sget p1, Lcom/google/android/material/R$id;->navigation_bar_item_content_container:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/LinearLayout;
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
  .line 177
    sget p1, Lcom/google/android/material/R$id;->navigation_bar_item_inner_content_container:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/LinearLayout;
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
  .line 179
    sget v1, Lcom/google/android/material/R$id;->navigation_bar_item_active_indicator_view:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
  .line 180
    sget v1, Lcom/google/android/material/R$id;->navigation_bar_item_icon_container:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout;
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconContainer:Landroid/widget/FrameLayout;
  .line 181
    sget v1, Lcom/google/android/material/R$id;->navigation_bar_item_icon_view:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
  .line 182
    sget v1, Lcom/google/android/material/R$id;->navigation_bar_item_labels_group:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/internal/BaselineLayout;
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
  .line 183
    sget v3, Lcom/google/android/material/R$id;->navigation_bar_item_small_label_view:I
    invoke-virtual { p0, v3 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    iput-object v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
  .line 184
    sget v4, Lcom/google/android/material/R$id;->navigation_bar_item_large_label_view:I
    invoke-virtual { p0, v4 }, Lcom/google/android/material/navigation/NavigationBarItemView;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
    iput-object v4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
  .line 185
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->initializeDefaultExpandedLabelGroupViews()V
  .line 186
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->currentLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
  .line 188
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getItemBackgroundResId()I
    move-result v5
    invoke-virtual { p0, v5 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setBackgroundResource(I)V
  .line 190
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getItemDefaultMarginResId()I
    move-result v6
    invoke-virtual { v5, v6 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v5
    iput v5, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingTop:I
  .line 191
    invoke-virtual { v1 }, Lcom/google/android/material/internal/BaselineLayout;->getPaddingBottom()I
    move-result v1
    iput v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingBottom:I
  .line 192
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorLabelPadding:I
  .line 193
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconLabelHorizontalSpacing:I
    const/4 v0, 2
  .line 198
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setImportantForAccessibility(I)V
  .line 199
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setImportantForAccessibility(I)V
  .line 200
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setImportantForAccessibility(I)V
  .line 201
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setImportantForAccessibility(I)V
  .line 202
    invoke-virtual { p0, v2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setFocusable(Z)V
  .line 203
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->calculateTextScaleFactors()V
  .line 204
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->m3_navigation_item_expanded_active_indicator_height_default:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredHeight:I
  .line 208
    new-instance v0, Lcom/google/android/material/navigation/NavigationBarItemView$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/google/android/material/navigation/NavigationBarItemView$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/navigation/NavigationBarItemView;)V
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    return-void
.end method

.method static synthetic access$200(Lcom/google/android/material/navigation/NavigationBarItemView;FF)V
  .registers 3
  .line 86
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setActiveIndicatorProgress(FF)V
    return-void
.end method

.method private addDefaultExpandedLabelGroupViews()V
  .registers 4
  .line 387
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v1, 17
  .line 389
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 390
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 391
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setExpandedLabelGroupMargins()V
    return-void
.end method

.method private calculateTextScaleFactors()V
  .registers 5
  .line 997
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextSize()F
    move-result v0
  .line 998
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getTextSize()F
    move-result v1
    sub-float v2, v0, v1
  .line 999
    iput v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->shiftAmountY:F
    const/high16 v2, 16256
    mul-float v3, v1, v2
    div-float/2addr v3, v0
  .line 1000
    iput v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleUpFactor:F
    mul-float/2addr v0, v2
    div-float/2addr v0, v1
  .line 1001
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleDownFactor:F
  .line 1003
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextSize()F
    move-result v0
  .line 1004
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getTextSize()F
    move-result v1
    sub-float v3, v0, v1
  .line 1005
    iput v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelShiftAmountY:F
    mul-float v3, v1, v2
    div-float/2addr v3, v0
  .line 1006
    iput v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelScaleUpFactor:F
    mul-float/2addr v0, v2
    div-float/2addr v0, v1
  .line 1007
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelScaleDownFactor:F
    return-void
.end method

.method private static createItemBackgroundCompat(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Drawable;
  .registers 3
  .line 1073
    invoke-static { p0 }, Lcom/google/android/material/ripple/RippleUtils;->convertToRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    move-result-object p0
  .line 1074
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;
    const/4 v1, 0
    invoke-direct { v0, p0, v1, v1 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-object v0
.end method

.method private getItemVisiblePosition()I
  .registers 7
  .line 723
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 724
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v1
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v2, v1, :L2
  .line 727
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 728
    instance-of v5, v4, Lcom/google/android/material/navigation/NavigationBarItemView;
    if-eqz v5, :L1
    invoke-virtual { v4 }, Landroid/view/View;->getVisibility()I
    move-result v4
    if-nez v4, :L1
    add-int/lit8 v3, v3, 1
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v3
.end method

.method private getSuggestedIconWidth()I
  .registers 5
  .line 1366
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 1368
    invoke-virtual { v0 }, Lcom/google/android/material/badge/BadgeDrawable;->getMinimumWidth()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    invoke-virtual { v1 }, Lcom/google/android/material/badge/BadgeDrawable;->getHorizontalOffset()I
    move-result v1
    sub-int/2addr v0, v1
  :L1
  .line 1372
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconContainer:Landroid/widget/FrameLayout;
  .line 1373
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;
  .line 1374
    iget v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
  .line 1375
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getMeasuredWidth()I
    move-result v3
    add-int/2addr v2, v3
    iget v1, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 1376
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    add-int/2addr v2, v0
    return v2
.end method

.method private hasBadge()Z
  .registers 2
  .line 1327
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private initializeDefaultExpandedLabelGroupViews()V
  .registers 7
  .line 358
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->default_navigation_text_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
  .line 360
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$dimen;->default_navigation_active_text_size:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
  .line 361
    new-instance v2, Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-direct { v2, v3 }, Lcom/google/android/material/internal/BaselineLayout;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    const/16 v3, 8
  .line 362
    invoke-virtual { v2, v3 }, Lcom/google/android/material/internal/BaselineLayout;->setVisibility(I)V
  .line 363
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Lcom/google/android/material/internal/BaselineLayout;->setDuplicateParentStateEnabled(Z)V
  .line 364
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    iget-boolean v4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->measurePaddingFromBaseline:Z
    invoke-virtual { v2, v4 }, Lcom/google/android/material/internal/BaselineLayout;->setMeasurePaddingFromBaseline(Z)V
  .line 365
    new-instance v2, Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-direct { v2, v4 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
  .line 366
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 367
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 368
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setDuplicateParentStateEnabled(Z)V
  .line 369
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    const/4 v4, 0
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 370
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    const/16 v5, 16
    invoke-virtual { v2, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 372
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 373
    new-instance v0, Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v0, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
  .line 374
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 375
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 376
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setDuplicateParentStateEnabled(Z)V
  .line 377
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 378
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 379
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 381
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 382
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/internal/BaselineLayout;->addView(Landroid/view/View;)V
  .line 383
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/internal/BaselineLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method private isActiveIndicatorResizeableAndUnlabeled()Z
  .registers 3
  .line 1228
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorResizeable:Z
    if-eqz v0, :L0
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelVisibilityMode:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private maybeAnimateActiveIndicatorToProgress(F)V
  .registers 6
  .line 539
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorEnabled:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->initialized:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->isAttachedToWindow()Z
    move-result v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 544
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
  .line 545
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
    const/4 v0, 0
  .line 546
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorAnimator:Landroid/animation/ValueAnimator;
  :L1
  .line 548
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorProgress:F
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    aput v0, v1, v2
    const/4 v0, 1
    aput p1, v1, v0
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorAnimator:Landroid/animation/ValueAnimator;
  .line 549
    new-instance v1, Lcom/google/android/material/navigation/NavigationBarItemView$2;
    invoke-direct { v1, p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView$2;-><init>(Lcom/google/android/material/navigation/NavigationBarItemView;F)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 557
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorAnimator:Landroid/animation/ValueAnimator;
  .line 559
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 558
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v0
  .line 557
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 562
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorAnimator:Landroid/animation/ValueAnimator;
  .line 564
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->motionDurationLong2:I
  .line 566
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/google/android/material/R$integer;->material_motion_duration_long_1:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v2
  .line 563
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v0
    int-to-long v0, v0
  .line 562
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 567
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L2
  .line 540
    invoke-direct { p0, p1, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setActiveIndicatorProgress(FF)V
    return-void
.end method

.method private refreshChecked()V
  .registers 2
  .line 577
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L0
  .line 578
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isChecked()Z
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setChecked(Z)V
  :L0
    return-void
.end method

.method private refreshItemBackground()V
  .registers 7
  .line 1037
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemBackground:Landroid/graphics/drawable/Drawable;
  .line 1040
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemRippleColor:Landroid/content/res/ColorStateList;
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 1
    if-eqz v1, :L1
  .line 1041
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getActiveIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 1042
    iget-boolean v5, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorEnabled:Z
    if-eqz v5, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getActiveIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v5
    if-eqz v5, :L0
    if-eqz v1, :L0
  .line 1048
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;
    iget-object v5, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemRippleColor:Landroid/content/res/ColorStateList;
  .line 1050
    invoke-static { v5 }, Lcom/google/android/material/ripple/RippleUtils;->sanitizeRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    move-result-object v5
    invoke-direct { v4, v5, v3, v1 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    move-object v3, v4
    move v4, v2
    goto :L1
  :L0
    if-nez v0, :L1
  .line 1054
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemRippleColor:Landroid/content/res/ColorStateList;
    invoke-static { v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->createItemBackgroundCompat(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
  .line 1058
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v2, v2, v2, v2 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 1059
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v3 }, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V
  .line 1060
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 1062
    invoke-virtual { p0, v4 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setDefaultFocusHighlightEnabled(Z)V
    return-void
.end method

.method private setActiveIndicatorProgress(FF)V
  .registers 5
  .line 530
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorTransform:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { v0, p1, p2, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;->updateForProgress(FFLandroid/view/View;)V
  .line 531
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorProgress:F
    return-void
.end method

.method private setExpandedLabelGroupMargins()V
  .registers 6
  .line 827
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v1, 0
    if-lez v0, :L0
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconLabelHorizontalSpacing:I
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 828
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v2 }, Lcom/google/android/material/internal/BaselineLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v2, :L6
  .line 830
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getLayoutDirection()I
    move-result v3
    const/4 v4, 1
    if-ne v3, v4, :L2
    move v3, v0
    goto :L3
  :L2
    move v3, v1
  :L3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 831
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getLayoutDirection()I
    move-result v3
    if-ne v3, v4, :L4
    goto :L5
  :L4
    move v1, v0
  :L5
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  :L6
    return-void
.end method

.method private setLabelPivots(Landroid/widget/TextView;)V
  .registers 3
  .line 611
    invoke-virtual { p1 }, Landroid/widget/TextView;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setPivotX(F)V
  .line 612
    invoke-virtual { p1 }, Landroid/widget/TextView;->getBaseline()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setPivotY(F)V
    return-void
.end method

.method private setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
  .registers 9
  .line 584
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
  .line 586
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/4 v2, 0
    if-nez v1, :L0
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingTop:I
    int-to-float v1, v1
    add-float/2addr v1, p4
    float-to-int p4, v1
    goto :L1
  :L0
    move p4, v2
  :L1
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemGravity:I
  .line 584
    invoke-static { v0, p4, v2, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setViewMarginAndGravity(Landroid/view/View;III)V
  .line 589
    iget-object p4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
  .line 591
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    if-nez v0, :L2
    move v0, v2
    goto :L3
  :L2
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
  :L3
  .line 592
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    if-nez v1, :L4
    move v1, v2
    goto :L5
  :L4
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
  :L5
  .line 593
    iget v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    if-nez v3, :L6
    const/16 v3, 17
    goto :L7
  :L6
    const v3, 8388627
  :L7
  .line 589
    invoke-static { p4, v0, v1, v3 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setViewMarginAndGravity(Landroid/view/View;III)V
  .line 596
    iget-object p4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingBottom:I
    invoke-static { p4, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateViewPaddingBottom(Landroid/view/View;I)V
  .line 597
    iget-object p4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->currentLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { p4, v2 }, Lcom/google/android/material/internal/BaselineLayout;->setVisibility(I)V
    const/high16 p4, 16256
  .line 598
    invoke-static { p1, p4, p4, v2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setViewScaleValues(Landroid/view/View;FFI)V
    const/4 p1, 4
  .line 599
    invoke-static { p2, p3, p3, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setViewScaleValues(Landroid/view/View;FFI)V
    return-void
.end method

.method private setLayoutConfigurationIconOnly()V
  .registers 5
  .line 603
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingTop:I
  .line 604
    iget v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/16 v3, 17
    if-nez v2, :L0
    move v2, v3
    goto :L1
  :L0
    iget v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemGravity:I
  :L1
  .line 603
    invoke-static { v0, v1, v1, v2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setViewMarginAndGravity(Landroid/view/View;III)V
  .line 605
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-static { v0, v1, v1, v3 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setViewMarginAndGravity(Landroid/view/View;III)V
  .line 606
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-static { v0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateViewPaddingBottom(Landroid/view/View;I)V
  .line 607
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->currentLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/google/android/material/internal/BaselineLayout;->setVisibility(I)V
    return-void
.end method

.method private setTextAppearanceForLabel(Landroid/widget/TextView;I)V
  .registers 4
  .line 856
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleLabelSizeWithFont:Z
    if-eqz v0, :L0
  .line 857
    invoke-static { p1, p2 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
    goto :L1
  :L0
  .line 859
    invoke-static { p1, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTextAppearanceWithoutFontScaling(Landroid/widget/TextView;I)V
  :L1
    return-void
.end method

.method private static setTextAppearanceWithoutFontScaling(Landroid/widget/TextView;I)V
  .registers 4
  .line 947
    invoke-static { p0, p1 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  .line 949
    invoke-virtual { p0 }, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/resources/MaterialResources;->getUnscaledTextSize(Landroid/content/Context;II)I
    move-result p1
    if-eqz p1, :L0
    int-to-float p1, p1
  .line 951
    invoke-virtual { p0, v1, p1 }, Landroid/widget/TextView;->setTextSize(IF)V
  :L0
    return-void
.end method

.method private static setViewMarginAndGravity(Landroid/view/View;III)V
  .registers 5
  .line 737
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 738
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 739
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 740
    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 741
    invoke-virtual { p0, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static setViewScaleValues(Landroid/view/View;FFI)V
  .registers 4
  .line 746
    invoke-virtual { p0, p1 }, Landroid/view/View;->setScaleX(F)V
  .line 747
    invoke-virtual { p0, p2 }, Landroid/view/View;->setScaleY(F)V
  .line 748
    invoke-virtual { p0, p3 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method private tryAttachBadgeToAnchor(Landroid/view/View;)V
  .registers 3
  .line 1338
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->hasBadge()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
    if-eqz p1, :L1
    const/4 v0, 0
  .line 1343
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setClipChildren(Z)V
  .line 1344
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setClipToPadding(Z)V
  .line 1346
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeUtils;->attachBadgeDrawable(Lcom/google/android/material/badge/BadgeDrawable;Landroid/view/View;)V
  :L1
    return-void
.end method

.method private tryRemoveBadgeFromAnchor(Landroid/view/View;)V
  .registers 3
  .line 1351
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->hasBadge()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
    if-eqz p1, :L1
    const/4 v0, 1
  .line 1356
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setClipChildren(Z)V
  .line 1357
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setClipToPadding(Z)V
  .line 1359
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeUtils;->detachBadgeDrawable(Lcom/google/android/material/badge/BadgeDrawable;Landroid/view/View;)V
  :L1
    const/4 p1, 0
  .line 1361
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    return-void
.end method

.method private tryUpdateBadgeBounds(Landroid/view/View;)V
  .registers 4
  .line 1331
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->hasBadge()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 1334
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    const/4 v1, 0
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/badge/BadgeUtils;->setBadgeDrawableBounds(Lcom/google/android/material/badge/BadgeDrawable;Landroid/view/View;Landroid/widget/FrameLayout;)V
    return-void
.end method

.method private updateActiveIndicatorTransform()V
  .registers 2
  .line 512
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->isActiveIndicatorResizeableAndUnlabeled()Z
    move-result v0
    if-eqz v0, :L0
  .line 513
    sget-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->ACTIVE_INDICATOR_UNLABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorTransform:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    goto :L1
  :L0
  .line 515
    sget-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->ACTIVE_INDICATOR_LABELED_TRANSFORM:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorTransform:Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
  :L1
    return-void
.end method

.method private updateActiveLabelBoldness()V
  .registers 4
  .line 933
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v1
    iget-boolean v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->boldText:Z
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 934
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
  .line 935
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v1
    iget-boolean v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->boldText:Z
  .line 934
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    return-void
.end method

.method private updateActiveLabelTextAppearance(Landroid/widget/TextView;I)V
  .registers 5
    if-nez p1, :L0
    return-void
  :L0
  .line 885
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTextAppearanceForLabel(Landroid/widget/TextView;I)V
  .line 886
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->calculateTextScaleFactors()V
  .line 889
    invoke-virtual { p1 }, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0
  .line 888
    invoke-static { v0, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getUnscaledLineHeight(Landroid/content/Context;II)I
    move-result p2
  .line 887
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setMinimumHeight(I)V
  .line 892
    iget-object p2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textColor:Landroid/content/res/ColorStateList;
    if-eqz p2, :L1
  .line 893
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L1
  .line 895
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveLabelBoldness()V
    return-void
.end method

.method private updateInactiveLabelTextAppearance(Landroid/widget/TextView;I)V
  .registers 5
    if-nez p1, :L0
    return-void
  :L0
  .line 868
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTextAppearanceForLabel(Landroid/widget/TextView;I)V
  .line 869
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->calculateTextScaleFactors()V
  .line 872
    invoke-virtual { p1 }, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0
  .line 871
    invoke-static { v0, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getUnscaledLineHeight(Landroid/content/Context;II)I
    move-result p2
  .line 870
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setMinimumHeight(I)V
  .line 875
    iget-object p2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textColor:Landroid/content/res/ColorStateList;
    if-eqz p2, :L1
  .line 876
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method private updateItemIconGravity()V
  .registers 10
    const/4 v0, 0
  .line 400
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeFixedEdge:I
  .line 403
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->currentLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
  .line 404
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/16 v2, 8
    const/4 v3, 1
    if-ne v1, v3, :L1
  .line 405
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/BaselineLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    if-nez v1, :L0
  .line 406
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->addDefaultExpandedLabelGroupViews()V
  :L0
  .line 408
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
  .line 409
    iget-object v4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->right:I
  .line 410
    iget-object v5, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->top:I
  .line 411
    iget-object v6, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->bottom:I
  .line 412
    iput v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeFixedEdge:I
  .line 413
    iget v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedMarginHorizontal:I
  .line 416
    iget-object v7, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    iput-object v7, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->currentLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    move v7, v6
    move v6, v5
    move v5, v4
    move v4, v3
    move v3, v0
    goto :L2
  :L1
    move v1, v0
    move v4, v1
    move v5, v4
    move v6, v5
    move v7, v6
    move v3, v2
    move v2, v7
  :L2
  .line 418
    iget-object v8, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v8, v2 }, Lcom/google/android/material/internal/BaselineLayout;->setVisibility(I)V
  .line 419
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v2, v3 }, Lcom/google/android/material/internal/BaselineLayout;->setVisibility(I)V
  .line 420
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;
  .line 421
    iget v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemGravity:I
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 422
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
  .line 423
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;
  .line 424
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 425
    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 426
    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 427
    iput v7, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 429
    invoke-virtual { p0, v4, v0, v4, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setPadding(IIII)V
  .line 430
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method private static updateViewPaddingBottom(Landroid/view/View;I)V
  .registers 5
  .line 753
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingTop()I
    move-result v1
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingRight()I
    move-result v2
  .line 752
    invoke-virtual { p0, v0, v1, v2, p1 }, Landroid/view/View;->setPadding(IIII)V
    return-void
.end method

.method private updateVisibility()V
  .registers 2
  .line 301
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L3
  .line 303
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isVisible()Z
    move-result v0
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expanded:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->onlyShowWhenExpanded:Z
    if-nez v0, :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/16 v0, 8
  :L2
  .line 302
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setVisibility(I)V
  :L3
    return-void
.end method

.method clear()V
  .registers 2
  .line 316
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->removeBadge()V
    const/4 v0, 0
  .line 317
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    const/4 v0, 0
  .line 318
    iput v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorProgress:F
    const/4 v0, 0
  .line 319
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->initialized:Z
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 1291
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorEnabled:Z
    if-eqz v0, :L0
  .line 1292
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  :L0
  .line 1294
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public getActiveIndicatorDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1275
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getBadge()Lcom/google/android/material/badge/BadgeDrawable;
  .registers 2
  .line 1319
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    return-object v0
.end method

.method public getExpandedLabelGroup()Lcom/google/android/material/internal/BaselineLayout;
  .registers 2
  .line 337
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    return-object v0
.end method

.method protected getItemBackgroundResId()I
  .registers 2
  .line 1386
    sget v0, Lcom/google/android/material/R$drawable;->mtrl_navigation_bar_item_background:I
    return v0
.end method

.method public getItemData()Landroidx/appcompat/view/menu/MenuItemImpl;
  .registers 2
  .line 466
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    return-object v0
.end method

.method protected getItemDefaultMarginResId()I
  .registers 2
  .line 1396
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_navigation_bar_item_default_margin:I
    return v0
.end method

.method protected abstract getItemLayoutResId()I
.end method

.method public getItemPosition()I
  .registers 2
  .line 327
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPosition:I
    return v0
.end method

.method public getLabelGroup()Lcom/google/android/material/internal/BaselineLayout;
  .registers 2
  .line 332
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    return-object v0
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 4
  .line 268
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 269
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v1
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
    add-int/2addr v1, v2
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
    add-int/2addr v1, v0
    return v1
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 4
  .line 250
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 253
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 254
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getMeasuredWidth()I
    move-result v1
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
    add-int/2addr v1, v2
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
    add-int/2addr v1, v0
    return v1
  :L0
  .line 258
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
  .line 259
    invoke-virtual { v0 }, Lcom/google/android/material/internal/BaselineLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 260
    iget v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
  .line 261
    invoke-virtual { v2 }, Lcom/google/android/material/internal/BaselineLayout;->getMeasuredWidth()I
    move-result v2
    add-int/2addr v1, v2
    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    add-int/2addr v1, v0
  .line 263
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getSuggestedIconWidth()I
    move-result v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method public initialize(Landroidx/appcompat/view/menu/MenuItemImpl;I)V
  .registers 3
  .line 276
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
  .line 277
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isCheckable()Z
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setCheckable(Z)V
  .line 278
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isChecked()Z
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setChecked(Z)V
  .line 279
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isEnabled()Z
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setEnabled(Z)V
  .line 280
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setIcon(Landroid/graphics/drawable/Drawable;)V
  .line 281
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTitle()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTitle(Ljava/lang/CharSequence;)V
  .line 282
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setId(I)V
  .line 283
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L0
  .line 284
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setContentDescription(Ljava/lang/CharSequence;)V
  :L0
  .line 288
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTooltipText()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L1
  .line 289
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTooltipText()Ljava/lang/CharSequence;
    move-result-object p1
    goto :L2
  :L1
  .line 290
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTitle()Ljava/lang/CharSequence;
    move-result-object p1
  :L2
  .line 294
    invoke-static { p0, p1 }, Landroidx/appcompat/widget/TooltipCompat;->setTooltipText(Landroid/view/View;Ljava/lang/CharSequence;)V
  .line 296
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateVisibility()V
    const/4 p1, 1
  .line 297
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->initialized:Z
    return-void
.end method

.method public isExpanded()Z
  .registers 2
  .line 449
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expanded:Z
    return v0
.end method

.method public isOnlyVisibleWhenExpanded()Z
  .registers 2
  .line 460
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->onlyShowWhenExpanded:Z
    return v0
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dnavigation\u002dNavigationBarItemView(Landroid/view/View;IIIIIIII)V
  .registers 10
  .line 210
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getVisibility()I
    move-result p1
    if-nez p1, :L0
  .line 211
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-direct { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->tryUpdateBadgeBounds(Landroid/view/View;)V
  :L0
  .line 213
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;
    sub-int/2addr p4, p2
  .line 214
    iget p2, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
    add-int/2addr p4, p2
    iget p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
    add-int/2addr p4, p2
    sub-int/2addr p5, p3
  .line 215
    iget p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
    add-int/2addr p5, p2
    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
    add-int/2addr p5, p1
  .line 218
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/4 p2, 1
    if-ne p1, p2, :L5
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredWidth:I
    const/4 p3, -2
    if-ne p1, p3, :L5
  .line 221
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;
  .line 223
    iget p6, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredWidth:I
    if-ne p6, p3, :L1
    iget-object p3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
  .line 224
    invoke-virtual { p3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p3
    if-eq p3, p4, :L1
  .line 225
    iget p3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredWidth:I
  .line 228
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getMeasuredWidth()I
    move-result p6
    iget p7, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorMarginHorizontal:I
    mul-int/lit8 p7, p7, 2
    sub-int/2addr p6, p7
  .line 226
    invoke-static { p3, p6 }, Ljava/lang/Math;->min(II)I
    move-result p3
  .line 229
    invoke-static { p4, p3 }, Ljava/lang/Math;->max(II)I
    move-result p3
    iput p3, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I
    move p3, p2
    goto :L2
  :L1
    const/4 p3, 0
  :L2
  .line 236
    iget-object p4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { p4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p4
    if-ge p4, p5, :L3
  .line 237
    iput p5, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I
    goto :L4
  :L3
    move p2, p3
  :L4
    if-eqz p2, :L5
  .line 242
    iget-object p2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { p2, p1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L5
    return-void
.end method

.method public onCreateDrawableState(I)[I
  .registers 3
    add-int/lit8 p1, p1, 1
  .line 769
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onCreateDrawableState(I)[I
    move-result-object p1
  .line 770
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isCheckable()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isChecked()Z
    move-result v0
    if-eqz v0, :L0
  .line 771
    sget-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->CHECKED_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->mergeDrawableStates([I[I)[I
  :L0
    return-object p1
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 8
  .line 691
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 692
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Lcom/google/android/material/badge/BadgeDrawable;->isVisible()Z
    move-result v0
    if-eqz v0, :L1
  .line 693
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTitle()Ljava/lang/CharSequence;
    move-result-object v0
  .line 694
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    invoke-virtual { v1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
  .line 695
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
  :L0
  .line 697
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
  .line 698
    invoke-virtual { v1 }, Lcom/google/android/material/badge/BadgeDrawable;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 697
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V
  :L1
  .line 700
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 705
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getItemVisiblePosition()I
    move-result v2
    const/4 v4, 0
  .line 708
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->isSelected()Z
    move-result v5
    const/4 v0, 0
    const/4 v1, 1
    const/4 v3, 1
  .line 702
    invoke-static/range { v0 .. v5 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;->obtain(IIIIZZ)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;
    move-result-object v0
  .line 701
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionItemInfo(Ljava/lang/Object;)V
  .line 709
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->isSelected()Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 0
  .line 710
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClickable(Z)V
  .line 711
    sget-object v0, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_CLICK:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->removeAction(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;)Z
  :L2
  .line 713
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->item_view_role_description:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setRoleDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 496
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 502
    new-instance p2, Lcom/google/android/material/navigation/NavigationBarItemView$1;
    invoke-direct { p2, p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView$1;-><init>(Lcom/google/android/material/navigation/NavigationBarItemView;I)V
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public prefersCondensedTitle()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method removeBadge()V
  .registers 2
  .line 1323
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->tryRemoveBadgeFromAnchor(Landroid/view/View;)V
    return-void
.end method

.method public setActiveIndicatorDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 1283
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 1284
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshItemBackground()V
    return-void
.end method

.method public setActiveIndicatorEnabled(Z)V
  .registers 3
  .line 1128
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorEnabled:Z
  .line 1129
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshItemBackground()V
  .line 1130
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    if-eqz p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
    const/16 p1, 8
  :L1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setVisibility(I)V
  .line 1131
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->requestLayout()V
    return-void
.end method

.method public setActiveIndicatorExpandedHeight(I)V
  .registers 2
  .line 1174
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredHeight:I
  .line 1175
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method public setActiveIndicatorExpandedMarginHorizontal(I)V
  .registers 4
  .line 1265
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedMarginHorizontal:I
  .line 1266
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    const/4 v0, 0
  .line 1267
    invoke-virtual { p0, p1, v0, p1, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setPadding(IIII)V
  :L0
  .line 1269
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method public setActiveIndicatorExpandedPadding(Landroid/graphics/Rect;)V
  .registers 2
  .line 1184
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemActiveIndicatorExpandedPadding:Landroid/graphics/Rect;
    return-void
.end method

.method public setActiveIndicatorExpandedWidth(I)V
  .registers 2
  .line 1163
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredWidth:I
  .line 1164
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method public setActiveIndicatorHeight(I)V
  .registers 2
  .line 1240
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredHeight:I
  .line 1241
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method public setActiveIndicatorLabelPadding(I)V
  .registers 6
  .line 1097
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorLabelPadding:I
    if-eq v0, p1, :L3
  .line 1098
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorLabelPadding:I
  .line 1099
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/BaselineLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 1100
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 1102
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/BaselineLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-eqz v0, :L3
  .line 1103
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
  .line 1104
    invoke-virtual { v0 }, Lcom/google/android/material/internal/BaselineLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 1106
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getLayoutDirection()I
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    if-ne v1, v3, :L0
    move v1, p1
    goto :L1
  :L0
    move v1, v2
  :L1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 1108
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getLayoutDirection()I
    move-result v1
    if-ne v1, v3, :L2
    move p1, v2
  :L2
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 1109
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->requestLayout()V
  :L3
    return-void
.end method

.method public setActiveIndicatorMarginHorizontal(I)V
  .registers 2
  .line 1252
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorMarginHorizontal:I
  .line 1253
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method public setActiveIndicatorResizeable(Z)V
  .registers 2
  .line 1299
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorResizeable:Z
    return-void
.end method

.method public setActiveIndicatorWidth(I)V
  .registers 2
  .line 1152
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredWidth:I
  .line 1153
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
    return-void
.end method

.method setBadge(Lcom/google/android/material/badge/BadgeDrawable;)V
  .registers 4
  .line 1303
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 1306
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->hasBadge()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    if-eqz v0, :L1
  .line 1307
    const-string v0, "NavigationBar"
    const-string v1, "Multiple badges shouldn't be attached to one item."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1308
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->tryRemoveBadgeFromAnchor(Landroid/view/View;)V
  :L1
  .line 1310
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
  .line 1311
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->badgeFixedEdge:I
    invoke-virtual { p1, v0 }, Lcom/google/android/material/badge/BadgeDrawable;->setBadgeFixedEdge(I)V
  .line 1312
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    if-eqz p1, :L2
  .line 1313
    invoke-direct { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->tryAttachBadgeToAnchor(Landroid/view/View;)V
  :L2
    return-void
.end method

.method public setCheckable(Z)V
  .registers 2
  .line 491
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshDrawableState()V
    return-void
.end method

.method public setChecked(Z)V
  .registers 11
  .line 617
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLabelPivots(Landroid/widget/TextView;)V
  .line 618
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLabelPivots(Landroid/widget/TextView;)V
  .line 619
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLabelPivots(Landroid/widget/TextView;)V
  .line 620
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLabelPivots(Landroid/widget/TextView;)V
    const/4 v0, 0
    if-eqz p1, :L0
    const/high16 v1, 16256
    goto :L1
  :L0
    move v1, v0
  :L1
  .line 623
    invoke-direct { p0, v1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->maybeAnimateActiveIndicatorToProgress(F)V
  .line 625
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
  .line 626
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
  .line 627
    iget v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->shiftAmountY:F
  .line 628
    iget v4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleUpFactor:F
  .line 629
    iget v5, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleDownFactor:F
  .line 630
    iget v6, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/4 v7, 1
    if-ne v6, v7, :L2
  .line 631
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
  .line 632
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
  .line 633
    iget v3, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelShiftAmountY:F
  .line 634
    iget v4, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelScaleUpFactor:F
  .line 635
    iget v5, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelScaleDownFactor:F
  :L2
  .line 638
    iget v6, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelVisibilityMode:I
    const/4 v8, -1
    if-eq v6, v8, :L8
    if-eqz v6, :L6
    if-eq v6, v7, :L4
    const/4 v0, 2
    if-eq v6, v0, :L3
    goto :L12
  :L3
  .line 675
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconOnly()V
    goto :L12
  :L4
    if-eqz p1, :L5
  .line 667
    invoke-direct { p0, v1, v2, v4, v3 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
    goto :L12
  :L5
  .line 670
    invoke-direct { p0, v2, v1, v5, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
    goto :L12
  :L6
    if-eqz p1, :L7
  .line 658
    invoke-direct { p0, v1, v2, v4, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
    goto :L12
  :L7
  .line 661
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconOnly()V
    goto :L12
  :L8
  .line 640
    iget-boolean v6, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->isShifting:Z
    if-eqz v6, :L10
    if-eqz p1, :L9
  .line 642
    invoke-direct { p0, v1, v2, v4, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
    goto :L12
  :L9
  .line 644
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconOnly()V
    goto :L12
  :L10
    if-eqz p1, :L11
  .line 648
    invoke-direct { p0, v1, v2, v4, v3 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
    goto :L12
  :L11
  .line 651
    invoke-direct { p0, v2, v1, v5, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setLayoutConfigurationIconAndLabel(Landroid/view/View;Landroid/view/View;FF)V
  :L12
  .line 682
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshDrawableState()V
  .line 686
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setSelected(Z)V
    return-void
.end method

.method public setEnabled(Z)V
  .registers 3
  .line 758
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setEnabled(Z)V
  .line 759
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 760
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 761
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 762
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 763
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setEnabled(Z)V
    return-void
.end method

.method public setExpanded(Z)V
  .registers 2
  .line 443
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expanded:Z
  .line 444
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateVisibility()V
    return-void
.end method

.method public setHorizontalTextAppearanceActive(I)V
  .registers 3
  .line 917
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceActive:I
  .line 918
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    if-eqz p1, :L0
    goto :L1
  :L0
  .line 921
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceActive:I
  :L1
  .line 918
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveLabelTextAppearance(Landroid/widget/TextView;I)V
    return-void
.end method

.method public setHorizontalTextAppearanceInactive(I)V
  .registers 3
  .line 909
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceInactive:I
  .line 910
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    if-eqz p1, :L0
    goto :L1
  :L0
  .line 913
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceInactive:I
  :L1
  .line 910
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateInactiveLabelTextAppearance(Landroid/widget/TextView;I)V
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 781
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->originalIconDrawable:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 786
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->originalIconDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz p1, :L3
  .line 788
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    if-nez v0, :L1
    goto :L2
  :L1
  .line 790
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  :L2
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 791
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->wrappedIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 792
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconTint:Landroid/content/res/ColorStateList;
    if-eqz v0, :L3
  .line 793
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L3
  .line 796
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setIconLabelHorizontalSpacing(I)V
  .registers 3
  .line 1119
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconLabelHorizontalSpacing:I
    if-eq v0, p1, :L0
  .line 1120
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconLabelHorizontalSpacing:I
  .line 1121
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setExpandedLabelGroupMargins()V
  .line 1122
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->requestLayout()V
  :L0
    return-void
.end method

.method public setIconSize(I)V
  .registers 3
  .line 818
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 819
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I
  .line 820
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I
  .line 821
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->icon:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 823
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setExpandedLabelGroupMargins()V
    return-void
.end method

.method public setIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 810
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->iconTint:Landroid/content/res/ColorStateList;
  .line 811
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->wrappedIconDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 812
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 813
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->wrappedIconDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
  :L0
    return-void
.end method

.method public setItemBackground(I)V
  .registers 3
    if-nez p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
  .line 1011
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
  :L1
  .line 1012
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setItemBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setItemBackground(Landroid/graphics/drawable/Drawable;)V
  .registers 3
    if-eqz p1, :L0
  .line 1016
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    if-eqz v0, :L0
  .line 1017
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  :L0
  .line 1019
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemBackground:Landroid/graphics/drawable/Drawable;
  .line 1020
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshItemBackground()V
    return-void
.end method

.method public setItemGravity(I)V
  .registers 2
  .line 1138
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemGravity:I
  .line 1139
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->requestLayout()V
    return-void
.end method

.method public setItemIconGravity(I)V
  .registers 3
  .line 434
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    if-eq v0, p1, :L0
  .line 435
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
  .line 436
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateItemIconGravity()V
  .line 437
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshItemBackground()V
  :L0
    return-void
.end method

.method public setItemPaddingBottom(I)V
  .registers 3
  .line 1089
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingBottom:I
    if-eq v0, p1, :L0
  .line 1090
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingBottom:I
  .line 1091
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshChecked()V
  :L0
    return-void
.end method

.method public setItemPaddingTop(I)V
  .registers 3
  .line 1081
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingTop:I
    if-eq v0, p1, :L0
  .line 1082
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPaddingTop:I
  .line 1083
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshChecked()V
  :L0
    return-void
.end method

.method public setItemPosition(I)V
  .registers 2
  .line 323
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemPosition:I
    return-void
.end method

.method public setItemRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 1024
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemRippleColor:Landroid/content/res/ColorStateList;
  .line 1025
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshItemBackground()V
    return-void
.end method

.method public setLabelFontScalingEnabled(Z)V
  .registers 2
  .line 848
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->scaleLabelSizeWithFont:Z
  .line 849
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceActive:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTextAppearanceActive(I)V
  .line 850
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceInactive:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTextAppearanceInactive(I)V
  .line 851
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceActive:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setHorizontalTextAppearanceActive(I)V
  .line 852
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceInactive:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setHorizontalTextAppearanceInactive(I)V
    return-void
.end method

.method public setLabelMaxLines(I)V
  .registers 5
  .line 956
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 957
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 958
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 959
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 966
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 34
    const/16 v2, 17
    if-le v0, v1, :L0
  .line 967
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 968
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setGravity(I)V
    goto :L2
  :L0
    const/4 v0, 1
    if-le p1, v0, :L1
  .line 974
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 975
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 976
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 977
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setGravity(I)V
    goto :L2
  :L1
  .line 979
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    const/16 v0, 16
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 980
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setGravity(I)V
  :L2
  .line 983
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->requestLayout()V
    return-void
.end method

.method public setLabelVisibilityMode(I)V
  .registers 3
  .line 348
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelVisibilityMode:I
    if-eq v0, p1, :L0
  .line 349
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelVisibilityMode:I
  .line 350
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorTransform()V
  .line 351
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getWidth()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveIndicatorLayoutParams(I)V
  .line 352
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshChecked()V
  :L0
    return-void
.end method

.method public setMeasureBottomPaddingFromLabelBaseline(Z)V
  .registers 3
  .line 837
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->measurePaddingFromBaseline:Z
  .line 838
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->labelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/BaselineLayout;->setMeasurePaddingFromBaseline(Z)V
  .line 839
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 840
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 841
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLabelGroup:Lcom/google/android/material/internal/BaselineLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/BaselineLayout;->setMeasurePaddingFromBaseline(Z)V
  .line 842
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 843
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 844
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->requestLayout()V
    return-void
.end method

.method public setOnlyShowWhenExpanded(Z)V
  .registers 2
  .line 454
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->onlyShowWhenExpanded:Z
  .line 455
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateVisibility()V
    return-void
.end method

.method public setShifting(Z)V
  .registers 3
  .line 341
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->isShifting:Z
    if-eq v0, p1, :L0
  .line 342
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->isShifting:Z
  .line 343
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->refreshChecked()V
  :L0
    return-void
.end method

.method public setShortcut(ZC)V
  .registers 3
    return-void
.end method

.method public setTextAppearanceActive(I)V
  .registers 3
  .line 904
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceActive:I
  .line 905
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveLabelTextAppearance(Landroid/widget/TextView;I)V
    return-void
.end method

.method public setTextAppearanceActiveBoldEnabled(Z)V
  .registers 2
  .line 925
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->boldText:Z
  .line 926
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceActive:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setTextAppearanceActive(I)V
  .line 927
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->horizontalTextAppearanceActive:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setHorizontalTextAppearanceActive(I)V
  .line 928
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateActiveLabelBoldness()V
    return-void
.end method

.method public setTextAppearanceInactive(I)V
  .registers 3
  .line 899
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textAppearanceInactive:I
  .line 900
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->updateInactiveLabelTextAppearance(Landroid/widget/TextView;I)V
    return-void
.end method

.method public setTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 987
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->textColor:Landroid/content/res/ColorStateList;
    if-eqz p1, :L0
  .line 989
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  .line 990
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  .line 991
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  .line 992
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
  .registers 3
  .line 471
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->smallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 472
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->largeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 473
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedSmallLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 474
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->expandedLargeLabel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 475
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 476
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->setContentDescription(Ljava/lang/CharSequence;)V
  :L1
  .line 480
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTooltipText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
    goto :L3
  :L2
  .line 482
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemData:Landroidx/appcompat/view/menu/MenuItemImpl;
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTooltipText()Ljava/lang/CharSequence;
    move-result-object p1
  :L3
  .line 485
    invoke-static { p0, p1 }, Landroidx/appcompat/widget/TooltipCompat;->setTooltipText(Landroid/view/View;Ljava/lang/CharSequence;)V
    return-void
.end method

.method public showsIcon()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public updateActiveIndicatorLayoutParams(I)V
  .registers 6
    if-gtz p1, :L0
  .line 1196
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 1204
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredWidth:I
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorMarginHorizontal:I
    mul-int/lit8 v1, v1, 2
    sub-int v1, p1, v1
  .line 1205
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 1206
    iget v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorDesiredHeight:I
  .line 1207
    iget v2, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->itemIconGravity:I
    const/4 v3, 1
    if-ne v2, v3, :L5
  .line 1208
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedMarginHorizontal:I
    mul-int/lit8 v0, v0, 2
    sub-int/2addr p1, v0
  .line 1209
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredWidth:I
    const/4 v1, -1
    if-ne v0, v1, :L2
  :L1
    move v0, p1
    goto :L4
  :L2
    const/4 v1, -2
    if-ne v0, v1, :L3
  .line 1212
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->contentContainer:Landroid/widget/LinearLayout;
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getMeasuredWidth()I
    move-result p1
    goto :L1
  :L3
  .line 1214
    invoke-static { v0, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    goto :L1
  :L4
  .line 1216
    iget p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorExpandedDesiredHeight:I
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->innerContentContainer:Landroid/widget/LinearLayout;
  .line 1217
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v1
    invoke-static { p1, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  :L5
  .line 1219
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;
  .line 1222
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView;->isActiveIndicatorResizeableAndUnlabeled()Z
    move-result v2
    if-eqz v2, :L6
    move v1, v0
  :L6
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I
    const/4 v1, 0
  .line 1223
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 1224
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarItemView;->activeIndicatorView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method
