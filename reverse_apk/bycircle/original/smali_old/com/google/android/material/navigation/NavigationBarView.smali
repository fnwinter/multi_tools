.class public abstract Lcom/google/android/material/navigation/NavigationBarView;
.super Landroid/widget/FrameLayout;
.source "NavigationBarView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/navigation/NavigationBarView$OnItemSelectedListener;,
    Lcom/google/android/material/navigation/NavigationBarView$OnItemReselectedListener;,
    Lcom/google/android/material/navigation/NavigationBarView$SavedState;,
    Lcom/google/android/material/navigation/NavigationBarView$ItemIconGravity;,
    Lcom/google/android/material/navigation/NavigationBarView$ItemGravity;,
    Lcom/google/android/material/navigation/NavigationBarView$LabelVisibility;
  }
.end annotation

.field public final static ACTIVE_INDICATOR_WIDTH_MATCH_PARENT:I = -1

.field public final static ACTIVE_INDICATOR_WIDTH_WRAP_CONTENT:I = -2

.field public final static ITEM_GRAVITY_CENTER:I = 17

.field public final static ITEM_GRAVITY_START_CENTER:I = 8388627

.field public final static ITEM_GRAVITY_TOP_CENTER:I = 49

.field public final static ITEM_ICON_GRAVITY_START:I = 1

.field public final static ITEM_ICON_GRAVITY_TOP:I = 0

.field public final static LABEL_VISIBILITY_AUTO:I = -1

.field public final static LABEL_VISIBILITY_LABELED:I = 1

.field public final static LABEL_VISIBILITY_SELECTED:I = 0

.field public final static LABEL_VISIBILITY_UNLABELED:I = 2

.field private final static MENU_PRESENTER_ID:I = 1

.field private final menu:Lcom/google/android/material/navigation/NavigationBarMenu;

.field private menuInflater:Landroid/view/MenuInflater;

.field private final menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;

.field private final presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;

.field private reselectedListener:Lcom/google/android/material/navigation/NavigationBarView$OnItemReselectedListener;

.field private selectedListener:Lcom/google/android/material/navigation/NavigationBarView$OnItemSelectedListener;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 14
  .line 187
    invoke-static { p1, p2, p3, p4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 176
    new-instance p1, Lcom/google/android/material/navigation/NavigationBarPresenter;
    invoke-direct { p1 }, Lcom/google/android/material/navigation/NavigationBarPresenter;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
  .line 190
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getContext()Landroid/content/Context;
    move-result-object v6
  .line 193
    sget-object v2, Lcom/google/android/material/R$styleable;->NavigationBarView:[I
    sget v0, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceInactive:I
    sget v1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceActive:I
    filled-new-array { v0, v1 }, [I
    move-result-object v5
    move-object v0, v6
    move-object v1, p2
    move v3, p3
    move v4, p4
  .line 194
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainTintedStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroidx/appcompat/widget/TintTypedArray;
    move-result-object v0
  .line 204
    new-instance v1, Lcom/google/android/material/navigation/NavigationBarMenu;
  .line 205
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getMaxItemCount()I
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->isSubMenuSupported()Z
    move-result v4
    invoke-direct { v1, v6, v2, v3, v4 }, Lcom/google/android/material/navigation/NavigationBarMenu;-><init>(Landroid/content/Context;Ljava/lang/Class;IZ)V
    iput-object v1, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
  .line 208
    invoke-virtual { p0, v6 }, Lcom/google/android/material/navigation/NavigationBarView;->createNavigationBarMenuView(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarMenuView;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
  .line 209
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getSuggestedMinimumHeight()I
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setMinimumHeight(I)V
  .line 210
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getCollapsedMaxItemCount()I
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setCollapsedMaxItemCount(I)V
  .line 212
    invoke-virtual { p1, v2 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->setMenuView(Lcom/google/android/material/navigation/NavigationBarMenuView;)V
    const/4 v3, 1
  .line 213
    invoke-virtual { p1, v3 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->setId(I)V
  .line 214
    invoke-virtual { v2, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setPresenter(Lcom/google/android/material/navigation/NavigationBarPresenter;)V
  .line 215
    invoke-virtual { v1, p1 }, Lcom/google/android/material/navigation/NavigationBarMenu;->addMenuPresenter(Landroidx/appcompat/view/menu/MenuPresenter;)V
  .line 216
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-virtual { p1, v4, v1 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->initForMenu(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;)V
  .line 218
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemIconTint:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L0
  .line 219
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemIconTint:I
  .line 220
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 219
    invoke-virtual { v2, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setIconTintList(Landroid/content/res/ColorStateList;)V
    goto :L1
  :L0
    const p1, 16842808
  .line 223
    invoke-virtual { v2, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->createDefaultColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 222
    invoke-virtual { v2, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setIconTintList(Landroid/content/res/ColorStateList;)V
  :L1
  .line 226
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemIconSize:I
  .line 229
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$dimen;->mtrl_navigation_bar_item_default_icon_size:I
  .line 230
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 227
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 226
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemIconSize(I)V
  .line 232
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceInactive:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    const/4 v4, 0
    if-eqz p1, :L2
  .line 233
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceInactive:I
  .line 234
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
  .line 233
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemTextAppearanceInactive(I)V
  :L2
  .line 237
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceActive:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L3
  .line 238
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceActive:I
  .line 239
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
  .line 238
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemTextAppearanceActive(I)V
  :L3
  .line 242
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_horizontalItemTextAppearanceInactive:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L4
  .line 243
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_horizontalItemTextAppearanceInactive:I
  .line 244
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
  .line 243
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setHorizontalItemTextAppearanceInactive(I)V
  :L4
  .line 247
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_horizontalItemTextAppearanceActive:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L5
  .line 248
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_horizontalItemTextAppearanceActive:I
  .line 249
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
  .line 248
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setHorizontalItemTextAppearanceActive(I)V
  :L5
  .line 252
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextAppearanceActiveBoldEnabled:I
  .line 253
    invoke-virtual { v0, p1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result p1
  .line 254
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemTextAppearanceActiveBoldEnabled(Z)V
  .line 256
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextColor:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L6
  .line 257
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemTextColor:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemTextColor(Landroid/content/res/ColorStateList;)V
  :L6
  .line 261
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 262
    invoke-static { p1 }, Lcom/google/android/material/drawable/DrawableUtils;->getColorStateListOrNull(Landroid/graphics/drawable/Drawable;)Landroid/content/res/ColorStateList;
    move-result-object v5
    if-eqz p1, :L7
    if-eqz v5, :L9
  :L7
  .line 266
    invoke-static { v6, p2, p3, p4 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
  .line 267
    new-instance p2, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { p2, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    if-eqz v5, :L8
  .line 270
    invoke-virtual { p2, v5 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  :L8
  .line 272
    invoke-virtual { p2, v6 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->initializeElevationOverlay(Landroid/content/Context;)V
  .line 273
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L9
  .line 276
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemPaddingTop:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L10
  .line 277
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemPaddingTop:I
  .line 278
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 277
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemPaddingTop(I)V
  :L10
  .line 281
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemPaddingBottom:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L11
  .line 282
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemPaddingBottom:I
  .line 283
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 282
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemPaddingBottom(I)V
  :L11
  .line 286
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_activeIndicatorLabelPadding:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L12
  .line 287
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_activeIndicatorLabelPadding:I
  .line 288
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 287
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setActiveIndicatorLabelPadding(I)V
  :L12
  .line 291
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_iconLabelHorizontalSpacing:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L13
  .line 292
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_iconLabelHorizontalSpacing:I
  .line 293
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 292
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setIconLabelHorizontalSpacing(I)V
  :L13
  .line 296
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_elevation:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L14
  .line 297
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_elevation:I
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p1
    int-to-float p1, p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setElevation(F)V
  :L14
  .line 300
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_backgroundTint:I
  .line 301
    invoke-static { v6, v0, p1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 303
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p2
    invoke-virtual { p2, p1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 305
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_labelVisibilityMode:I
    const/4 p2, -1
  .line 306
    invoke-virtual { v0, p1, p2 }, Landroidx/appcompat/widget/TintTypedArray;->getInteger(II)I
    move-result p1
  .line 305
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setLabelVisibilityMode(I)V
  .line 309
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemIconGravity:I
  .line 310
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getInteger(II)I
    move-result p1
  .line 309
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemIconGravity(I)V
  .line 313
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemGravity:I
    const/16 p3, 49
  .line 314
    invoke-virtual { v0, p1, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getInteger(II)I
    move-result p1
  .line 313
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemGravity(I)V
  .line 317
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemBackground:I
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
    if-eqz p1, :L15
  .line 319
    invoke-virtual { v2, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemBackgroundRes(I)V
    goto :L16
  :L15
  .line 321
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemRippleColor:I
  .line 322
    invoke-static { v6, v0, p1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 321
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemRippleColor(Landroid/content/res/ColorStateList;)V
  :L16
  .line 326
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_measureBottomPaddingFromLabelBaseline:I
    invoke-virtual { v0, p1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result p1
    invoke-direct { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setMeasureBottomPaddingFromLabelBaseline(Z)V
  .line 329
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_labelFontScalingEnabled:I
  .line 330
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result p1
  .line 329
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setLabelFontScalingEnabled(Z)V
  .line 332
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_labelMaxLines:I
  .line 333
    invoke-virtual { v0, p1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getInteger(II)I
    move-result p1
  .line 332
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setLabelMaxLines(I)V
  .line 335
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_itemActiveIndicatorStyle:I
  .line 336
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
    if-eqz p1, :L25
  .line 339
    invoke-virtual { p0, v3 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorEnabled(Z)V
  .line 342
    sget-object p3, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator:[I
  .line 343
    invoke-virtual { v6, p1, p3 }, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 346
    sget p3, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_android_width:I
  .line 347
    invoke-virtual { p1, p3, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
  .line 349
    invoke-virtual { p0, p3 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorWidth(I)V
  .line 351
    sget p4, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_android_height:I
  .line 352
    invoke-virtual { p1, p4, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p4
  .line 354
    invoke-virtual { p0, p4 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorHeight(I)V
  .line 356
    sget p4, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_marginHorizontal:I
  .line 357
    invoke-virtual { p1, p4, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p4
  .line 359
    invoke-virtual { p0, p4 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorMarginHorizontal(I)V
  .line 362
    sget v5, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedWidth:I
  .line 363
    invoke-virtual { p1, v5 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v7, -2
    if-eqz v5, :L19
  .line 366
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v8, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L17
    goto :L20
  :L17
  .line 368
    invoke-static { v7 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p2, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L18
    goto :L19
  :L18
  .line 371
    sget p2, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedWidth:I
    invoke-virtual { p1, p2, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    goto :L20
  :L19
    move p2, v7
  :L20
  .line 377
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorExpandedWidth(I)V
  .line 379
    sget p2, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedHeight:I
  .line 380
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
  .line 383
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorExpandedHeight(I)V
  .line 385
    sget p2, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedMarginHorizontal:I
  .line 386
    invoke-virtual { p1, p2, p4 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
  .line 389
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorExpandedMarginHorizontal(I)V
  .line 391
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getResources()Landroid/content/res/Resources;
    move-result-object p2
    sget p3, Lcom/google/android/material/R$dimen;->m3_navigation_item_leading_trailing_space:I
  .line 392
    invoke-virtual { p2, p3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p2
  .line 393
    sget p3, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedActiveIndicatorPaddingStart:I
  .line 394
    invoke-virtual { p1, p3, p2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p3
  .line 397
    sget p4, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedActiveIndicatorPaddingEnd:I
  .line 398
    invoke-virtual { p1, p4, p2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
  .line 403
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getLayoutDirection()I
    move-result p4
    if-ne p4, v3, :L21
    move p4, p2
    goto :L22
  :L21
    move p4, p3
  :L22
  .line 404
    sget v5, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedActiveIndicatorPaddingTop:I
  .line 405
    invoke-virtual { p1, v5, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v5
  .line 408
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getLayoutDirection()I
    move-result v7
    if-ne v7, v3, :L23
    goto :L24
  :L23
    move p3, p2
  :L24
  .line 409
    sget p2, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_expandedActiveIndicatorPaddingBottom:I
  .line 410
    invoke-virtual { p1, p2, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
  .line 402
    invoke-virtual { p0, p4, v5, p3, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorExpandedPadding(IIII)V
  .line 414
    sget p2, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_android_color:I
  .line 415
    invoke-static { v6, p1, p2 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p2
  .line 419
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorColor(Landroid/content/res/ColorStateList;)V
  .line 421
    sget p2, Lcom/google/android/material/R$styleable;->NavigationBarActiveIndicator_shapeAppearance:I
  .line 422
    invoke-virtual { p1, p2, v4 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p2
  .line 425
    invoke-static { v6, p2, v4 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p2
  .line 426
    invoke-virtual { p0, p2 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemActiveIndicatorShapeAppearance(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 428
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  :L25
  .line 431
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_menu:I
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L26
  .line 432
    sget p1, Lcom/google/android/material/R$styleable;->NavigationBarView_menu:I
    invoke-virtual { v0, p1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->inflateMenu(I)V
  :L26
  .line 435
    invoke-virtual { v0 }, Landroidx/appcompat/widget/TintTypedArray;->recycle()V
  .line 437
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->shouldAddMenuView()Z
    move-result p1
    if-nez p1, :L27
  .line 438
    invoke-virtual { p0, v2 }, Lcom/google/android/material/navigation/NavigationBarView;->addView(Landroid/view/View;)V
  :L27
  .line 441
    new-instance p1, Lcom/google/android/material/navigation/NavigationBarView$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/navigation/NavigationBarView$1;-><init>(Lcom/google/android/material/navigation/NavigationBarView;)V
    invoke-virtual { v1, p1 }, Lcom/google/android/material/navigation/NavigationBarMenu;->setCallback(Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/navigation/NavigationBarView;)Lcom/google/android/material/navigation/NavigationBarView$OnItemReselectedListener;
  .registers 1
  .line 78
    iget-object p0, p0, Lcom/google/android/material/navigation/NavigationBarView;->reselectedListener:Lcom/google/android/material/navigation/NavigationBarView$OnItemReselectedListener;
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/navigation/NavigationBarView;)Lcom/google/android/material/navigation/NavigationBarView$OnItemSelectedListener;
  .registers 1
  .line 78
    iget-object p0, p0, Lcom/google/android/material/navigation/NavigationBarView;->selectedListener:Lcom/google/android/material/navigation/NavigationBarView$OnItemSelectedListener;
    return-object p0
.end method

.method private getMenuInflater()Landroid/view/MenuInflater;
  .registers 3
  .line 1294
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuInflater:Landroid/view/MenuInflater;
    if-nez v0, :L0
  .line 1295
    new-instance v0, Landroidx/appcompat/view/SupportMenuInflater;
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroidx/appcompat/view/SupportMenuInflater;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuInflater:Landroid/view/MenuInflater;
  :L0
  .line 1297
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuInflater:Landroid/view/MenuInflater;
    return-object v0
.end method

.method private setMeasureBottomPaddingFromLabelBaseline(Z)V
  .registers 3
  .line 736
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setMeasurePaddingFromLabelBaseline(Z)V
    return-void
.end method

.method protected abstract createNavigationBarMenuView(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarMenuView;
.end method

.method public getActiveIndicatorLabelPadding()I
  .registers 2
  .line 779
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getActiveIndicatorLabelPadding()I
    move-result v0
    return v0
.end method

.method public getBadge(I)Lcom/google/android/material/badge/BadgeDrawable;
  .registers 3
  .line 1212
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getBadge(I)Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object p1
    return-object p1
.end method

.method public getCollapsedMaxItemCount()I
  .registers 2
  .line 1281
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getMaxItemCount()I
    move-result v0
    return v0
.end method

.method public getHorizontalItemTextAppearanceActive()I
  .registers 2
  .line 1182
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getHorizontalItemTextAppearanceActive()I
    move-result v0
    return v0
.end method

.method public getHorizontalItemTextAppearanceInactive()I
  .registers 2
  .line 1160
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getHorizontalItemTextAppearanceInactive()I
    move-result v0
    return v0
.end method

.method public getIconLabelHorizontalSpacing()I
  .registers 2
  .line 796
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getIconLabelHorizontalSpacing()I
    move-result v0
    return v0
.end method

.method public getItemActiveIndicatorColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1006
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getItemActiveIndicatorExpandedHeight()I
  .registers 2
  .line 931
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorExpandedHeight()I
    move-result v0
    return v0
.end method

.method public getItemActiveIndicatorExpandedMarginHorizontal()I
  .registers 2
  .line 952
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorExpandedMarginHorizontal()I
    move-result v0
    return v0
.end method

.method public getItemActiveIndicatorExpandedWidth()I
  .registers 2
  .line 908
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorExpandedWidth()I
    move-result v0
    return v0
.end method

.method public getItemActiveIndicatorHeight()I
  .registers 2
  .line 844
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorHeight()I
    move-result v0
    return v0
.end method

.method public getItemActiveIndicatorMarginHorizontal()I
  .registers 2
  .line 864
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorMarginHorizontal()I
    move-result v0
    return v0
.end method

.method public getItemActiveIndicatorShapeAppearance()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 986
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorShapeAppearance()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
    return-object v0
.end method

.method public getItemActiveIndicatorWidth()I
  .registers 2
  .line 825
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorWidth()I
    move-result v0
    return v0
.end method

.method public getItemBackground()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 663
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getItemBackgroundResource()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 639
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemBackgroundRes()I
    move-result v0
    return v0
.end method

.method public getItemGravity()I
  .registers 2
  .line 897
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemGravity()I
    move-result v0
    return v0
.end method

.method public getItemIconGravity()I
  .registers 2
  .line 1099
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemIconGravity()I
    move-result v0
    return v0
.end method

.method public getItemIconSize()I
  .registers 2
  .line 602
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemIconSize()I
    move-result v0
    return v0
.end method

.method public getItemIconTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 557
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getIconTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getItemPaddingBottom()I
  .registers 2
  .line 725
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemPaddingBottom()I
    move-result v0
    return v0
.end method

.method public getItemPaddingTop()I
  .registers 2
  .line 709
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemPaddingTop()I
    move-result v0
    return v0
.end method

.method public getItemRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 688
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemRippleColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getItemTextAppearanceActive()I
  .registers 2
  .line 1137
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemTextAppearanceActive()I
    move-result v0
    return v0
.end method

.method public getItemTextAppearanceInactive()I
  .registers 2
  .line 1118
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemTextAppearanceInactive()I
    move-result v0
    return v0
.end method

.method public getItemTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 615
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemTextColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getLabelMaxLines(I)I
  .registers 2
  .line 764
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getLabelMaxLines()I
    move-result p1
    return p1
.end method

.method public getLabelVisibilityMode()I
  .registers 2
  .line 1075
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getLabelVisibilityMode()I
    move-result v0
    return v0
.end method

.method public abstract getMaxItemCount()I
.end method

.method public getMenu()Landroid/view/Menu;
  .registers 2
  .line 513
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
    return-object v0
.end method

.method public getMenuView()Landroidx/appcompat/view/menu/MenuView;
  .registers 2
  .line 524
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    return-object v0
.end method

.method public getMenuViewGroup()Landroid/view/ViewGroup;
  .registers 2
  .line 532
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    return-object v0
.end method

.method public getOrCreateBadge(I)Lcom/google/android/material/badge/BadgeDrawable;
  .registers 3
  .line 1225
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getOrCreateBadge(I)Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object p1
    return-object p1
.end method

.method public getPresenter()Lcom/google/android/material/navigation/NavigationBarPresenter;
  .registers 2
  .line 1308
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    return-object v0
.end method

.method public getScaleLabelTextWithFont()Z
  .registers 2
  .line 750
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getScaleLabelTextWithFont()Z
    move-result v0
    return v0
.end method

.method public getSelectedItemId()I
  .registers 2
  .line 1025
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getSelectedItemId()I
    move-result v0
    return v0
.end method

.method public inflateMenu(I)V
  .registers 5
  .line 543
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->setUpdateSuspended(Z)V
  .line 544
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getMenuInflater()Landroid/view/MenuInflater;
    move-result-object v0
    iget-object v2, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
    invoke-virtual { v0, p1, v2 }, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V
  .line 545
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->setUpdateSuspended(Z)V
  .line 546
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    invoke-virtual { p1, v1 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateMenuView(Z)V
    return-void
.end method

.method public isItemActiveIndicatorEnabled()Z
  .registers 2
  .line 806
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemActiveIndicatorEnabled()Z
    move-result v0
    return v0
.end method

.method protected isSubMenuSupported()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 1
  .line 471
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 473
    invoke-static { p0 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setParentAbsoluteElevation(Landroid/view/View;)V
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 1323
    instance-of v0, p1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;
    if-nez v0, :L0
  .line 1324
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V
    return-void
  :L0
  .line 1327
    check-cast p1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;
  .line 1328
    invoke-virtual { p1 }, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 1329
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
    iget-object p1, p1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->menuPresenterState:Landroid/os/Bundle;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenu;->restorePresenterStates(Landroid/os/Bundle;)V
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
  .registers 4
  .line 1314
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 1315
    new-instance v1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;
    invoke-direct { v1, v0 }, Lcom/google/android/material/navigation/NavigationBarView$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 1316
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    iput-object v0, v1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->menuPresenterState:Landroid/os/Bundle;
  .line 1317
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
    iget-object v2, v1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->menuPresenterState:Landroid/os/Bundle;
    invoke-virtual { v0, v2 }, Lcom/google/android/material/navigation/NavigationBarMenu;->savePresenterStates(Landroid/os/Bundle;)V
    return-object v1
.end method

.method public removeBadge(I)V
  .registers 3
  .line 1236
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->removeBadge(I)V
    return-void
.end method

.method public setActiveIndicatorLabelPadding(I)V
  .registers 3
  .line 771
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setActiveIndicatorLabelPadding(I)V
    return-void
.end method

.method public setElevation(F)V
  .registers 2
  .line 483
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setElevation(F)V
  .line 484
    invoke-static { p0, p1 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setElevation(Landroid/view/View;F)V
    return-void
.end method

.method public setHorizontalItemTextAppearanceActive(I)V
  .registers 3
  .line 1170
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setHorizontalItemTextAppearanceActive(I)V
    return-void
.end method

.method public setHorizontalItemTextAppearanceInactive(I)V
  .registers 3
  .line 1148
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setHorizontalItemTextAppearanceInactive(I)V
    return-void
.end method

.method public setIconLabelHorizontalSpacing(I)V
  .registers 3
  .line 787
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setIconLabelHorizontalSpacing(I)V
    return-void
.end method

.method public setItemActiveIndicatorColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1015
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setItemActiveIndicatorEnabled(Z)V
  .registers 3
  .line 815
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorEnabled(Z)V
    return-void
.end method

.method public setItemActiveIndicatorExpandedHeight(I)V
  .registers 3
  .line 941
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorExpandedHeight(I)V
    return-void
.end method

.method public setItemActiveIndicatorExpandedMarginHorizontal(I)V
  .registers 3
  .line 963
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorExpandedMarginHorizontal(I)V
    return-void
.end method

.method public setItemActiveIndicatorExpandedPadding(IIII)V
  .registers 6
  .line 976
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorExpandedPadding(IIII)V
    return-void
.end method

.method public setItemActiveIndicatorExpandedWidth(I)V
  .registers 3
  .line 920
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorExpandedWidth(I)V
    return-void
.end method

.method public setItemActiveIndicatorHeight(I)V
  .registers 3
  .line 853
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorHeight(I)V
    return-void
.end method

.method public setItemActiveIndicatorMarginHorizontal(I)V
  .registers 3
  .line 874
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorMarginHorizontal(I)V
    return-void
.end method

.method public setItemActiveIndicatorShapeAppearance(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 3
  .line 996
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorShapeAppearance(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method public setItemActiveIndicatorWidth(I)V
  .registers 3
  .line 834
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemActiveIndicatorWidth(I)V
    return-void
.end method

.method public setItemBackground(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 676
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setItemBackgroundResource(I)V
  .registers 3
  .line 652
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemBackgroundRes(I)V
    return-void
.end method

.method public setItemGravity(I)V
  .registers 3
  .line 884
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemGravity()I
    move-result v0
    if-eq v0, p1, :L0
  .line 885
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemGravity(I)V
  .line 886
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateMenuView(Z)V
  :L0
    return-void
.end method

.method public setItemIconGravity(I)V
  .registers 3
  .line 1087
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemIconGravity()I
    move-result v0
    if-eq v0, p1, :L0
  .line 1088
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemIconGravity(I)V
  .line 1089
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateMenuView(Z)V
  :L0
    return-void
.end method

.method public setItemIconSize(I)V
  .registers 3
  .line 579
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemIconSize(I)V
    return-void
.end method

.method public setItemIconSizeRes(I)V
  .registers 3
  .line 591
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarView;->setItemIconSize(I)V
    return-void
.end method

.method public setItemIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 567
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setIconTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setItemOnTouchListener(ILandroid/view/View$OnTouchListener;)V
  .registers 4
  .line 1199
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1, p2 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemOnTouchListener(ILandroid/view/View$OnTouchListener;)V
    return-void
.end method

.method public setItemPaddingBottom(I)V
  .registers 3
  .line 732
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemPaddingBottom(I)V
    return-void
.end method

.method public setItemPaddingTop(I)V
  .registers 3
  .line 717
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemPaddingTop(I)V
    return-void
.end method

.method public setItemRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 700
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemRippleColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setItemTextAppearanceActive(I)V
  .registers 3
  .line 1127
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemTextAppearanceActive(I)V
    return-void
.end method

.method public setItemTextAppearanceActiveBoldEnabled(Z)V
  .registers 3
  .line 1191
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemTextAppearanceActiveBoldEnabled(Z)V
    return-void
.end method

.method public setItemTextAppearanceInactive(I)V
  .registers 3
  .line 1108
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemTextAppearanceInactive(I)V
    return-void
.end method

.method public setItemTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 626
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setLabelFontScalingEnabled(Z)V
  .registers 3
  .line 743
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setLabelFontScalingEnabled(Z)V
    return-void
.end method

.method public setLabelMaxLines(I)V
  .registers 3
  .line 757
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setLabelMaxLines(I)V
    return-void
.end method

.method public setLabelVisibilityMode(I)V
  .registers 3
  .line 1061
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getLabelVisibilityMode()I
    move-result v0
    if-eq v0, p1, :L0
  .line 1062
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setLabelVisibilityMode(I)V
  .line 1063
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateMenuView(Z)V
  :L0
    return-void
.end method

.method public setOnItemReselectedListener(Lcom/google/android/material/navigation/NavigationBarView$OnItemReselectedListener;)V
  .registers 2
  .line 507
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->reselectedListener:Lcom/google/android/material/navigation/NavigationBarView$OnItemReselectedListener;
    return-void
.end method

.method public setOnItemSelectedListener(Lcom/google/android/material/navigation/NavigationBarView$OnItemSelectedListener;)V
  .registers 2
  .line 496
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView;->selectedListener:Lcom/google/android/material/navigation/NavigationBarView$OnItemSelectedListener;
    return-void
.end method

.method public setSelectedItemId(I)V
  .registers 5
  .line 1035
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenu;->findItem(I)Landroid/view/MenuItem;
    move-result-object p1
    if-eqz p1, :L1
  .line 1037
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menu:Lcom/google/android/material/navigation/NavigationBarMenu;
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarView;->presenter:Lcom/google/android/material/navigation/NavigationBarPresenter;
    const/4 v2, 0
    invoke-virtual { v0, p1, v1, v2 }, Lcom/google/android/material/navigation/NavigationBarMenu;->performItemAction(Landroid/view/MenuItem;Landroidx/appcompat/view/menu/MenuPresenter;I)Z
    move-result v0
  .line 1040
    invoke-interface { p1 }, Landroid/view/MenuItem;->isCheckable()Z
    move-result v1
    if-eqz v1, :L1
    if-eqz v0, :L0
    invoke-interface { p1 }, Landroid/view/MenuItem;->isChecked()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 1041
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarView;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setCheckedItem(Landroid/view/MenuItem;)V
  :L1
    return-void
.end method

.method public shouldAddMenuView()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method
