.class public Lcom/google/android/material/appbar/CollapsingToolbarLayout;
.super Landroid/widget/FrameLayout;
.source "CollapsingToolbarLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;,
    Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;,
    Lcom/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer;,
    Lcom/google/android/material/appbar/CollapsingToolbarLayout$CollapsedTitleGravityMode;,
    Lcom/google/android/material/appbar/CollapsingToolbarLayout$TitleCollapseMode;
  }
.end annotation

.field private final static COLLAPSED_TITLE_GRAVITY_AVAILABLE_SPACE:I = 1

.field private final static COLLAPSED_TITLE_GRAVITY_ENTIRE_SPACE:I = 0

.field private final static DEFAULT_SCRIM_ANIMATION_DURATION:I = 600

.field private final static DEF_STYLE_RES:I = 0

.field public final static TITLE_COLLAPSE_MODE_FADE:I = 1

.field public final static TITLE_COLLAPSE_MODE_SCALE:I

.field private final collapsedTitleGravityMode:I

.field final collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;

.field private collapsingTitleEnabled:Z

.field final collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;

.field private contentScrim:Landroid/graphics/drawable/Drawable;

.field currentOffset:I

.field private drawCollapsingTitle:Z

.field private dummyView:Landroid/view/View;

.field final elevationOverlayProvider:Lcom/google/android/material/elevation/ElevationOverlayProvider;

.field private expandedMarginBottom:I

.field private expandedMarginEnd:I

.field private expandedMarginStart:I

.field private expandedMarginTop:I

.field private expandedTitleSpacing:I

.field private extraHeightForTitles:I

.field private extraMultilineHeightEnabled:Z

.field private extraMultilineSubtitleHeight:I

.field private extraMultilineTitleHeight:I

.field private forceApplySystemWindowInsetTop:Z

.field lastInsets:Landroidx/core/view/WindowInsetsCompat;

.field private onOffsetChangedListener:Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;

.field private refreshToolbar:Z

.field private screenOrientation:I

.field private scrimAlpha:I

.field private scrimAnimationDuration:J

.field private final scrimAnimationFadeInInterpolator:Landroid/animation/TimeInterpolator;

.field private final scrimAnimationFadeOutInterpolator:Landroid/animation/TimeInterpolator;

.field private scrimAnimator:Landroid/animation/ValueAnimator;

.field private scrimVisibleHeightTrigger:I

.field private scrimsAreShown:Z

.field statusBarScrim:Landroid/graphics/drawable/Drawable;

.field private titleCollapseMode:I

.field private final tmpRect:Landroid/graphics/Rect;

.field private toolbar:Landroid/view/ViewGroup;

.field private toolbarDirectChild:Landroid/view/View;

.field private toolbarId:I

.field private topInsetApplied:I

.method static constructor <clinit>()V
  .registers 1
  .line 132
    sget v0, Lcom/google/android/material/R$style;->Widget_Design_CollapsingToolbar:I
    sput v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 227
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 231
    sget v0, Lcom/google/android/material/R$attr;->collapsingToolbarLayoutStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 14
  .line 236
    sget v4, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 1
  .line 178
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->refreshToolbar:Z
  .line 190
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    const/4 v6, -1
  .line 206
    iput v6, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimVisibleHeightTrigger:I
    const/4 v7, 0
  .line 217
    iput v7, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->topInsetApplied:I
  .line 220
    iput v7, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineTitleHeight:I
  .line 221
    iput v7, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineSubtitleHeight:I
  .line 224
    iput v7, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraHeightForTitles:I
  .line 238
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getContext()Landroid/content/Context;
    move-result-object v8
  .line 240
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->screenOrientation:I
  .line 242
    new-instance v9, Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-direct { v9, p0 }, Lcom/google/android/material/internal/CollapsingTextHelper;-><init>(Landroid/view/View;)V
    iput-object v9, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 243
    sget-object v0, Lcom/google/android/material/animation/AnimationUtils;->DECELERATE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v9, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setTextSizeInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 244
    invoke-virtual { v9, v7 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setRtlTextDirectionHeuristicsEnabled(Z)V
  .line 246
    new-instance v0, Lcom/google/android/material/elevation/ElevationOverlayProvider;
    invoke-direct { v0, v8 }, Lcom/google/android/material/elevation/ElevationOverlayProvider;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->elevationOverlayProvider:Lcom/google/android/material/elevation/ElevationOverlayProvider;
  .line 248
    sget-object v2, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout:[I
    new-array v5, v7, [I
    move-object v0, v8
    move-object v1, p2
    move v3, p3
  .line 249
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 252
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleGravity:I
    const v0, 8388691
  .line 253
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
  .line 256
    sget v0, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedTitleGravity:I
    const v1, 8388627
  .line 257
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
  .line 260
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedTitleGravityMode:I
  .line 261
    invoke-virtual { p2, v1, p1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsedTitleGravityMode:I
  .line 265
    invoke-virtual { v9, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextGravity(I)V
  .line 266
    invoke-virtual { v9, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
  .line 268
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMargin:I
  .line 272
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
  .line 275
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginStart:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L0
  .line 276
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginStart:I
  .line 277
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
  :L0
  .line 279
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginEnd:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L1
  .line 280
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginEnd:I
  .line 281
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
  :L1
  .line 283
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginTop:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 284
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginTop:I
  .line 285
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
  :L2
  .line 287
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginBottom:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L3
  .line 288
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleMarginBottom:I
  .line 289
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
  :L3
  .line 291
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleSpacing:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L4
  .line 292
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleSpacing:I
  .line 293
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedTitleSpacing:I
  :L4
  .line 296
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titleEnabled:I
    invoke-virtual { p2, v1, p1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
  .line 297
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_title:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V
  .line 300
    sget v1, Lcom/google/android/material/R$style;->TextAppearance_Design_CollapsingToolbar_Expanded:I
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextAppearance(I)V
  .line 302
    sget v1, Landroidx/appcompat/R$style;->TextAppearance_AppCompat_Widget_ActionBar_Title:I
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
  .line 306
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleTextAppearance:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L5
  .line 307
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleTextAppearance:I
  .line 308
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v1
  .line 307
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextAppearance(I)V
  :L5
  .line 310
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedTitleTextAppearance:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L6
  .line 311
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedTitleTextAppearance:I
  .line 312
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v1
  .line 311
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
  :L6
  .line 316
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titleTextEllipsize:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L7
  .line 317
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titleTextEllipsize:I
  .line 319
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
  .line 318
    invoke-direct { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->convertEllipsizeToTruncateAt(I)Landroid/text/TextUtils$TruncateAt;
    move-result-object v1
  .line 317
    invoke-virtual { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitleEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  :L7
  .line 322
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleTextColor:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L8
  .line 323
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedTitleTextColor:I
  .line 324
    invoke-static { v8, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  .line 323
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextColor(Landroid/content/res/ColorStateList;)V
  :L8
  .line 327
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedTitleTextColor:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L9
  .line 328
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedTitleTextColor:I
  .line 329
    invoke-static { v8, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  .line 328
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextColor(Landroid/content/res/ColorStateList;)V
  :L9
  .line 333
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_scrimVisibleHeightTrigger:I
  .line 334
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimVisibleHeightTrigger:I
  .line 336
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titleMaxLines:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L10
  .line 337
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titleMaxLines:I
  .line 338
    invoke-virtual { p2, v1, p1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
  .line 337
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedMaxLines(I)V
    goto :L11
  :L10
  .line 339
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_maxLines:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L11
  .line 340
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_maxLines:I
  .line 341
    invoke-virtual { p2, v1, p1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
  .line 340
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedMaxLines(I)V
  :L11
  .line 344
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titlePositionInterpolator:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L12
  .line 345
    sget v1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titlePositionInterpolator:I
  .line 348
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v1
  .line 346
    invoke-static { v8, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v1
  .line 345
    invoke-virtual { v9, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setPositionInterpolator(Landroid/animation/TimeInterpolator;)V
  :L12
  .line 351
    new-instance v1, Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-direct { v1, p0 }, Lcom/google/android/material/internal/CollapsingTextHelper;-><init>(Landroid/view/View;)V
    iput-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 352
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->DECELERATE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setTextSizeInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 353
    invoke-virtual { v1, v7 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setRtlTextDirectionHeuristicsEnabled(Z)V
  .line 355
    sget v2, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_subtitle:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L13
  .line 356
    sget v2, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_subtitle:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { p0, v2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setSubtitle(Ljava/lang/CharSequence;)V
  :L13
  .line 359
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextGravity(I)V
  .line 360
    invoke-virtual { v1, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
  .line 361
    sget p3, Landroidx/appcompat/R$style;->TextAppearance_AppCompat_Headline:I
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextAppearance(I)V
  .line 363
    sget p3, Landroidx/appcompat/R$style;->TextAppearance_AppCompat_Widget_ActionBar_Subtitle:I
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
  .line 365
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedSubtitleTextAppearance:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L14
  .line 366
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedSubtitleTextAppearance:I
  .line 367
    invoke-virtual { p2, p3, v7 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
  .line 366
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextAppearance(I)V
  :L14
  .line 369
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedSubtitleTextAppearance:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L15
  .line 370
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedSubtitleTextAppearance:I
  .line 371
    invoke-virtual { p2, p3, v7 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
  .line 370
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
  :L15
  .line 373
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedSubtitleTextColor:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L16
  .line 374
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_expandedSubtitleTextColor:I
  .line 375
    invoke-static { v8, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p3
  .line 374
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextColor(Landroid/content/res/ColorStateList;)V
  :L16
  .line 378
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedSubtitleTextColor:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L17
  .line 379
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_collapsedSubtitleTextColor:I
  .line 380
    invoke-static { v8, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p3
  .line 379
    invoke-virtual { v1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextColor(Landroid/content/res/ColorStateList;)V
  :L17
  .line 383
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_subtitleMaxLines:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L18
  .line 384
    sget p3, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_subtitleMaxLines:I
  .line 385
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
  .line 384
    invoke-virtual { v1, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedMaxLines(I)V
  :L18
  .line 387
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titlePositionInterpolator:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L19
  .line 388
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titlePositionInterpolator:I
  .line 391
    invoke-virtual { p2, p1, v7 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
  .line 389
    invoke-static { v8, p1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object p1
  .line 388
    invoke-virtual { v1, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setPositionInterpolator(Landroid/animation/TimeInterpolator;)V
  :L19
  .line 394
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_scrimAnimationDuration:I
    const/16 p3, 600
  .line 395
    invoke-virtual { p2, p1, p3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    int-to-long v0, p1
    iput-wide v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationDuration:J
  .line 398
    sget p1, Lcom/google/android/material/R$attr;->motionEasingStandardInterpolator:I
    sget-object p3, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_LINEAR_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 399
    invoke-static { v8, p1, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationFadeInInterpolator:Landroid/animation/TimeInterpolator;
  .line 403
    sget p1, Lcom/google/android/material/R$attr;->motionEasingStandardInterpolator:I
    sget-object p3, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 404
    invoke-static { v8, p1, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationFadeOutInterpolator:Landroid/animation/TimeInterpolator;
  .line 409
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_contentScrim:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setContentScrim(Landroid/graphics/drawable/Drawable;)V
  .line 410
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_statusBarScrim:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setStatusBarScrim(Landroid/graphics/drawable/Drawable;)V
  .line 412
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_titleCollapseMode:I
  .line 413
    invoke-virtual { p2, p1, v7 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
  .line 412
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitleCollapseMode(I)V
  .line 415
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_toolbarId:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarId:I
  .line 417
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_forceApplySystemWindowInsetTop:I
  .line 418
    invoke-virtual { p2, p1, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->forceApplySystemWindowInsetTop:Z
  .line 420
    sget p1, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_extraMultilineHeightEnabled:I
  .line 421
    invoke-virtual { p2, p1, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineHeightEnabled:Z
  .line 423
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 425
    invoke-virtual { p0, v7 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setWillNotDraw(Z)V
  .line 427
    new-instance p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$1;-><init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout;)V
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    return-void
.end method

.method private animateScrim(I)V
  .registers 5
  .line 1186
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->ensureToolbar()V
  .line 1187
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L2
  .line 1188
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
  .line 1190
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    if-le p1, v1, :L0
  .line 1191
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationFadeInInterpolator:Landroid/animation/TimeInterpolator;
    goto :L1
  :L0
  .line 1192
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationFadeOutInterpolator:Landroid/animation/TimeInterpolator;
  :L1
  .line 1189
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1193
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$2;-><init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    goto :L3
  :L2
  .line 1200
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L3
  .line 1201
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
  .line 1204
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
    iget-wide v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationDuration:J
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1205
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    filled-new-array { v1, p1 }, [I
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/animation/ValueAnimator;->setIntValues([I)V
  .line 1206
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method private convertEllipsizeToTruncateAt(I)Landroid/text/TextUtils$TruncateAt;
  .registers 3
    if-eqz p1, :L2
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-eq p1, v0, :L0
  .line 1148
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    return-object p1
  :L0
  .line 1145
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    return-object p1
  :L1
  .line 1143
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;
    return-object p1
  :L2
  .line 1141
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;
    return-object p1
.end method

.method private disableLiftOnScrollIfNeeded(Lcom/google/android/material/appbar/AppBarLayout;)V
  .registers 3
  .line 590
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isTitleCollapseFadeMode()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 591
    invoke-virtual { p1, v0 }, Lcom/google/android/material/appbar/AppBarLayout;->setLiftOnScroll(Z)V
  :L0
    return-void
.end method

.method private ensureToolbar()V
  .registers 7
  .line 611
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->refreshToolbar:Z
    if-nez v0, :L0
    return-void
  :L0
    const/4 v0, 0
  .line 616
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
  .line 617
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarDirectChild:Landroid/view/View;
  .line 619
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarId:I
    const/4 v2, -1
    if-eq v1, v2, :L1
  .line 621
    invoke-virtual { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    iput-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-eqz v1, :L1
  .line 623
    invoke-direct { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->findDirectChild(Landroid/view/View;)Landroid/view/View;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarDirectChild:Landroid/view/View;
  :L1
  .line 627
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    const/4 v2, 0
    if-nez v1, :L5
  .line 631
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildCount()I
    move-result v1
    move v3, v2
  :L2
    if-ge v3, v1, :L4
  .line 632
    invoke-virtual { p0, v3 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 633
    invoke-static { v4 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isToolbar(Landroid/view/View;)Z
    move-result v5
    if-eqz v5, :L3
  .line 634
    move-object v0, v4
    check-cast v0, Landroid/view/ViewGroup;
    goto :L4
  :L3
    add-int/lit8 v3, v3, 1
    goto :L2
  :L4
  .line 638
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
  :L5
  .line 641
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateDummyView()V
  .line 642
    iput-boolean v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->refreshToolbar:Z
    return-void
.end method

.method private findDirectChild(Landroid/view/View;)Landroid/view/View;
  .registers 4
  .line 660
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
    if-eq v0, p0, :L2
    if-eqz v0, :L2
  .line 661
    instance-of v1, v0, Landroid/view/View;
    if-eqz v1, :L1
  .line 662
    move-object p1, v0
    check-cast p1, Landroid/view/View;
  :L1
  .line 660
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L2
    return-object p1
.end method

.method private getDefaultContentScrimColorForTitleCollapseFadeMode()I
  .registers 3
  .line 1073
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->colorSurfaceContainer:I
    invoke-static { v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColorStateListOrNull(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    if-eqz v0, :L0
  .line 1075
    invoke-virtual { v0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
    return v0
  :L0
  .line 1077
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->design_appbar_elevation:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
  .line 1078
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->elevationOverlayProvider:Lcom/google/android/material/elevation/ElevationOverlayProvider;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/elevation/ElevationOverlayProvider;->compositeOverlayWithThemeSurfaceColorIfNeeded(F)I
    move-result v0
    return v0
.end method

.method private static getHeightWithMargins(Landroid/view/View;)I
  .registers 3
  .line 983
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 984
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v1, :L0
  .line 985
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 986
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr p0, v1
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr p0, v0
    return p0
  :L0
  .line 988
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    return p0
.end method

.method private static getToolbarSubtitle(Landroid/view/View;)Ljava/lang/CharSequence;
  .registers 2
  .line 973
    instance-of v0, p0, Landroidx/appcompat/widget/Toolbar;
    if-eqz v0, :L0
  .line 974
    check-cast p0, Landroidx/appcompat/widget/Toolbar;
    invoke-virtual { p0 }, Landroidx/appcompat/widget/Toolbar;->getSubtitle()Ljava/lang/CharSequence;
    move-result-object p0
    return-object p0
  :L0
  .line 975
    instance-of v0, p0, Landroid/widget/Toolbar;
    if-eqz v0, :L1
  .line 976
    check-cast p0, Landroid/widget/Toolbar;
    invoke-virtual { p0 }, Landroid/widget/Toolbar;->getSubtitle()Ljava/lang/CharSequence;
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method private static getToolbarTitle(Landroid/view/View;)Ljava/lang/CharSequence;
  .registers 2
  .line 962
    instance-of v0, p0, Landroidx/appcompat/widget/Toolbar;
    if-eqz v0, :L0
  .line 963
    check-cast p0, Landroidx/appcompat/widget/Toolbar;
    invoke-virtual { p0 }, Landroidx/appcompat/widget/Toolbar;->getTitle()Ljava/lang/CharSequence;
    move-result-object p0
    return-object p0
  :L0
  .line 964
    instance-of v0, p0, Landroid/widget/Toolbar;
    if-eqz v0, :L1
  .line 965
    check-cast p0, Landroid/widget/Toolbar;
    invoke-virtual { p0 }, Landroid/widget/Toolbar;->getTitle()Ljava/lang/CharSequence;
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method static getViewOffsetHelper(Landroid/view/View;)Lcom/google/android/material/appbar/ViewOffsetHelper;
  .registers 3
  .line 993
    sget v0, Lcom/google/android/material/R$id;->view_offset_helper:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/appbar/ViewOffsetHelper;
    if-nez v0, :L0
  .line 995
    new-instance v0, Lcom/google/android/material/appbar/ViewOffsetHelper;
    invoke-direct { v0, p0 }, Lcom/google/android/material/appbar/ViewOffsetHelper;-><init>(Landroid/view/View;)V
  .line 996
    sget v1, Lcom/google/android/material/R$id;->view_offset_helper:I
    invoke-virtual { p0, v1, v0 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  :L0
    return-object v0
.end method

.method private isTitleCollapseFadeMode()Z
  .registers 3
  .line 584
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->titleCollapseMode:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method private static isToolbar(Landroid/view/View;)Z
  .registers 2
  .line 646
    instance-of v0, p0, Landroidx/appcompat/widget/Toolbar;
    if-nez v0, :L1
    instance-of p0, p0, Landroid/widget/Toolbar;
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private isToolbarChild(Landroid/view/View;)Z
  .registers 5
  .line 651
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarDirectChild:Landroid/view/View;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L1
    if-ne v0, p0, :L0
    goto :L1
  :L0
    if-ne p1, v0, :L2
    goto :L3
  :L1
  .line 652
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-ne p1, v0, :L2
    goto :L3
  :L2
    move v1, v2
  :L3
    return v1
.end method

.method private updateCollapsedBounds(Z)V
  .registers 11
  .line 887
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarDirectChild:Landroid/view/View;
    if-eqz v0, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
  :L1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMaxOffsetForPinChild(Landroid/view/View;)I
    move-result v0
  .line 888
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    invoke-static { p0, v1, v2 }, Lcom/google/android/material/internal/DescendantOffsetUtils;->getDescendantRect(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/Rect;)V
  .line 893
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    instance-of v2, v1, Landroidx/appcompat/widget/Toolbar;
    if-eqz v2, :L2
  .line 894
    check-cast v1, Landroidx/appcompat/widget/Toolbar;
  .line 895
    invoke-virtual { v1 }, Landroidx/appcompat/widget/Toolbar;->getTitleMarginStart()I
    move-result v2
  .line 896
    invoke-virtual { v1 }, Landroidx/appcompat/widget/Toolbar;->getTitleMarginEnd()I
    move-result v3
  .line 897
    invoke-virtual { v1 }, Landroidx/appcompat/widget/Toolbar;->getTitleMarginTop()I
    move-result v4
  .line 898
    invoke-virtual { v1 }, Landroidx/appcompat/widget/Toolbar;->getTitleMarginBottom()I
    move-result v1
    goto :L4
  :L2
  .line 899
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    instance-of v2, v1, Landroid/widget/Toolbar;
    if-eqz v2, :L3
  .line 900
    check-cast v1, Landroid/widget/Toolbar;
  .line 901
    invoke-virtual { v1 }, Landroid/widget/Toolbar;->getTitleMarginStart()I
    move-result v2
  .line 902
    invoke-virtual { v1 }, Landroid/widget/Toolbar;->getTitleMarginEnd()I
    move-result v3
  .line 903
    invoke-virtual { v1 }, Landroid/widget/Toolbar;->getTitleMarginTop()I
    move-result v4
  .line 904
    invoke-virtual { v1 }, Landroid/widget/Toolbar;->getTitleMarginBottom()I
    move-result v1
    goto :L4
  :L3
    const/4 v2, 0
    move v1, v2
    move v3, v1
    move v4, v3
  :L4
  .line 911
    iget-object v5, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->left:I
    if-eqz p1, :L5
    move v6, v3
    goto :L6
  :L5
    move v6, v2
  :L6
    add-int/2addr v5, v6
  .line 912
    iget-object v6, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->right:I
    if-eqz p1, :L7
    move v7, v2
    goto :L8
  :L7
    move v7, v3
  :L8
    sub-int/2addr v6, v7
  .line 913
    iget-object v7, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v7, v7, Landroid/graphics/Rect;->top:I
    add-int/2addr v7, v0
    add-int/2addr v7, v4
  .line 914
    iget-object v4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v4, v0
    sub-int/2addr v4, v1
    int-to-float v0, v4
  .line 915
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 916
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedFullSingleLineHeight()F
    move-result v1
    sub-float/2addr v0, v1
    float-to-int v0, v0
    int-to-float v1, v7
  .line 917
    iget-object v8, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v8 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedFullSingleLineHeight()F
    move-result v8
    add-float/2addr v1, v8
    float-to-int v1, v1
  .line 920
    iget-object v8, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v8 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object v8
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :L9
  .line 921
    iget-object v8, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v8, v5, v7, v6, v4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBounds(IIII)V
    goto :L10
  :L9
  .line 924
    iget-object v8, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v8, v5, v7, v6, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBounds(IIII)V
  .line 929
    iget-object v8, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v8, v5, v1, v6, v4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBounds(IIII)V
  :L10
  .line 938
    iget v5, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsedTitleGravityMode:I
    if-nez v5, :L16
  .line 939
    iget-object v5, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    invoke-static { p0, p0, v5 }, Lcom/google/android/material/internal/DescendantOffsetUtils;->getDescendantRect(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/Rect;)V
  .line 940
    iget-object v5, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->left:I
    if-eqz p1, :L11
    move v6, v3
    goto :L12
  :L11
    move v6, v2
  :L12
    add-int/2addr v5, v6
  .line 941
    iget-object v6, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->right:I
    if-eqz p1, :L13
    goto :L14
  :L13
    move v2, v3
  :L14
    sub-int/2addr v6, v2
  .line 942
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L15
  .line 943
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, v5, v7, v6, v4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBoundsForOffsets(IIII)V
    goto :L16
  :L15
  .line 946
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, v5, v7, v6, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBoundsForOffsets(IIII)V
  .line 951
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, v5, v1, v6, v4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBoundsForOffsets(IIII)V
  :L16
    return-void
.end method

.method private updateContentDescriptionFromTitle()V
  .registers 2
  .line 2170
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getTitle()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private updateContentScrimBounds(Landroid/graphics/drawable/Drawable;II)V
  .registers 5
  .line 596
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    invoke-direct { p0, p1, v0, p2, p3 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateContentScrimBounds(Landroid/graphics/drawable/Drawable;Landroid/view/View;II)V
    return-void
.end method

.method private updateContentScrimBounds(Landroid/graphics/drawable/Drawable;Landroid/view/View;II)V
  .registers 6
  .line 604
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isTitleCollapseFadeMode()Z
    move-result v0
    if-eqz v0, :L0
    if-eqz p2, :L0
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v0, :L0
  .line 605
    invoke-virtual { p2 }, Landroid/view/View;->getBottom()I
    move-result p4
  :L0
    const/4 p2, 0
  .line 607
    invoke-virtual { p1, p2, p2, p3, p4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    return-void
.end method

.method private updateDummyView()V
  .registers 4
  .line 669
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    if-eqz v0, :L0
  .line 671
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 672
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :L0
  .line 673
    check-cast v0, Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
  .line 676
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-eqz v0, :L2
  .line 677
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    if-nez v0, :L1
  .line 678
    new-instance v0, Landroid/view/View;
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
  :L1
  .line 680
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-nez v0, :L2
  .line 681
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    const/4 v2, -1
    invoke-virtual { v0, v1, v2, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V
  :L2
    return-void
.end method

.method private updateTextBounds(IIIIZ)V
  .registers 15
  .line 815
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    if-eqz v0, :L9
  .line 818
    invoke-virtual { v0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->dummyView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    move v0, v2
    goto :L1
  :L0
    move v0, v1
  :L1
    iput-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->drawCollapsingTitle:Z
    if-nez v0, :L2
    if-eqz p5, :L9
  :L2
  .line 821
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getLayoutDirection()I
    move-result v0
    if-ne v0, v2, :L3
    move v1, v2
  :L3
  .line 824
    invoke-direct { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateCollapsedBounds(Z)V
    if-eqz v1, :L4
  .line 827
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
    goto :L5
  :L4
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
  :L5
  .line 828
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->tmpRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    iget v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
    add-int v8, v2, v3
    sub-int/2addr p3, p1
    if-eqz v1, :L6
  .line 830
    iget p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
    goto :L7
  :L6
    iget p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
  :L7
    sub-int p1, p3, p1
    sub-int/2addr p4, p2
  .line 831
    iget p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
    sub-int p2, p4, p2
  .line 832
    iget-object p3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object p3
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p3
    if-eqz p3, :L8
  .line 833
    iget-object p3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p3, v0, v8, p1, p2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedBounds(IIII)V
  .line 837
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, p5 }, Lcom/google/android/material/internal/CollapsingTextHelper;->recalculate(Z)V
    goto :L9
  :L8
  .line 839
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    int-to-float p3, p2
    iget-object p4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 845
    invoke-virtual { p4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result p4
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineSubtitleHeight:I
    int-to-float v1, v1
    add-float/2addr p4, v1
    sub-float/2addr p3, p4
    iget p4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedTitleSpacing:I
    int-to-float p4, p4
    sub-float/2addr p3, p4
    float-to-int v6, p3
    const/4 v7, 0
    move v3, v0
    move v4, v8
    move v5, p1
  .line 839
    invoke-virtual/range { v2 .. v7 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedBounds(IIIIZ)V
  .line 849
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    int-to-float p3, v8
    iget-object p4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 853
    invoke-virtual { p4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result p4
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineTitleHeight:I
    int-to-float v1, v1
    add-float/2addr p4, v1
    add-float/2addr p3, p4
    iget p4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedTitleSpacing:I
    int-to-float p4, p4
    add-float/2addr p3, p4
    float-to-int v4, p3
    move v6, p2
  .line 849
    invoke-virtual/range { v2 .. v7 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedBounds(IIIIZ)V
  .line 861
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, p5 }, Lcom/google/android/material/internal/CollapsingTextHelper;->recalculate(Z)V
  .line 862
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, p5 }, Lcom/google/android/material/internal/CollapsingTextHelper;->recalculate(Z)V
  :L9
    return-void
.end method

.method private updateTitleFromToolbarIfNeeded()V
  .registers 3
  .line 869
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-eqz v0, :L1
  .line 870
    iget-boolean v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v1, :L1
  .line 871
    invoke-static { v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getToolbarTitle(Landroid/view/View;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 872
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
  .line 874
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V
  :L0
  .line 876
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    invoke-static { v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getToolbarSubtitle(Landroid/view/View;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 877
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
  .line 879
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setSubtitle(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
  .registers 2
  .line 2023
    instance-of p1, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
    return p1
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 8
  .line 494
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V
  .line 498
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->ensureToolbar()V
  .line 499
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    if-lez v1, :L0
  .line 500
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 501
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 505
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->drawCollapsingTitle:Z
    if-eqz v0, :L2
  .line 506
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    if-lez v0, :L1
  .line 509
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isTitleCollapseFadeMode()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 510
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpansionFraction()F
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 511
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getFadeModeThresholdFraction()F
    move-result v1
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 513
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 514
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    sget-object v2, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z
  .line 515
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->draw(Landroid/graphics/Canvas;)V
  .line 516
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->draw(Landroid/graphics/Canvas;)V
  .line 517
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    goto :L2
  :L1
  .line 519
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->draw(Landroid/graphics/Canvas;)V
  .line 520
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->draw(Landroid/graphics/Canvas;)V
  :L2
  .line 525
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L5
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    if-lez v0, :L5
  .line 526
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-virtual { v0 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v0
    goto :L4
  :L3
    move v0, v1
  :L4
    if-lez v0, :L5
  .line 528
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->currentOffset:I
    neg-int v3, v3
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getWidth()I
    move-result v4
    iget v5, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->currentOffset:I
    sub-int/2addr v0, v5
    invoke-virtual { v2, v1, v3, v4, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 529
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 530
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L5
    return-void
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
  .registers 10
  .line 566
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L0
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    if-lez v0, :L0
    invoke-direct { p0, p2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isToolbarChild(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 567
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v4
    invoke-direct { p0, v0, p2, v3, v4 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateContentScrimBounds(Landroid/graphics/drawable/Drawable;Landroid/view/View;II)V
  .line 568
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iget v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 569
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 572
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result p1
    if-nez p1, :L3
    if-eqz v0, :L2
    goto :L3
  :L2
    move v1, v2
  :L3
    return v1
.end method

.method protected drawableStateChanged()V
  .registers 5
  .line 1311
    invoke-super { p0 }, Landroid/widget/FrameLayout;->drawableStateChanged()V
  .line 1313
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getDrawableState()[I
    move-result-object v0
  .line 1316
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L0
  .line 1317
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result v2
    if-eqz v2, :L0
  .line 1318
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
    move-result v1
    goto :L1
  :L0
    const/4 v1, 0
  :L1
  .line 1320
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v2, :L2
  .line 1321
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result v3
    if-eqz v3, :L2
  .line 1322
    invoke-virtual { v2, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
    move-result v2
    or-int/2addr v1, v2
  :L2
  .line 1324
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    if-eqz v2, :L3
  .line 1325
    invoke-virtual { v2, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setState([I)Z
    move-result v0
    or-int/2addr v1, v0
  :L3
    if-eqz v1, :L4
  .line 1329
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->invalidate()V
  :L4
    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 2
  .line 130
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->generateDefaultLayoutParams()Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
  .registers 2
  .line 130
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->generateDefaultLayoutParams()Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method protected generateDefaultLayoutParams()Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
  .registers 3
  .line 2028
    new-instance v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
    const/4 v1, -1
    invoke-direct { v0, v1, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 130
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    move-result-object p1
    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 130
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;
    move-result-object p1
    return-object p1
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
  .registers 4
  .line 2033
    new-instance v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;
  .registers 3
  .line 2038
    new-instance v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
    invoke-direct { v0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method public getCollapsedSubtitleTextSize()F
  .registers 2
  .line 1595
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextSize()F
    move-result v0
    return v0
.end method

.method public getCollapsedSubtitleTypeface()Landroid/graphics/Typeface;
  .registers 2
  .line 1625
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method public getCollapsedTitleGravity()I
  .registers 2
  .line 1462
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextGravity()I
    move-result v0
    return v0
.end method

.method public getCollapsedTitleTextSize()F
  .registers 2
  .line 1590
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextSize()F
    move-result v0
    return v0
.end method

.method public getCollapsedTitleTypeface()Landroid/graphics/Typeface;
  .registers 2
  .line 1619
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method public getContentScrim()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1277
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getExpandedSubtitleTextSize()F
  .registers 2
  .line 1567
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextSize()F
    move-result v0
    return v0
.end method

.method public getExpandedSubtitleTypeface()Landroid/graphics/Typeface;
  .registers 2
  .line 1655
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method public getExpandedTitleGravity()I
  .registers 2
  .line 1539
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextGravity()I
    move-result v0
    return v0
.end method

.method public getExpandedTitleMarginBottom()I
  .registers 2
  .line 1755
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
    return v0
.end method

.method public getExpandedTitleMarginEnd()I
  .registers 2
  .line 1732
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
    return v0
.end method

.method public getExpandedTitleMarginStart()I
  .registers 2
  .line 1686
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
    return v0
.end method

.method public getExpandedTitleMarginTop()I
  .registers 2
  .line 1709
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
    return v0
.end method

.method public getExpandedTitleSpacing()I
  .registers 2
  .line 1778
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedTitleSpacing:I
    return v0
.end method

.method public getExpandedTitleTextSize()F
  .registers 2
  .line 1562
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextSize()F
    move-result v0
    return v0
.end method

.method public getExpandedTitleTypeface()Landroid/graphics/Typeface;
  .registers 2
  .line 1649
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method public getHyphenationFrequency()I
  .registers 2
  .line 1860
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getHyphenationFrequency()I
    move-result v0
    return v0
.end method

.method public getLineCount()I
  .registers 2
  .line 1809
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getLineCount()I
    move-result v0
    return v0
.end method

.method public getLineSpacingAdd()F
  .registers 2
  .line 1826
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getLineSpacingAdd()F
    move-result v0
    return v0
.end method

.method public getLineSpacingMultiplier()F
  .registers 2
  .line 1843
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getLineSpacingMultiplier()F
    move-result v0
    return v0
.end method

.method public getMaxLines()I
  .registers 2
  .line 1803
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedMaxLines()I
    move-result v0
    return v0
.end method

.method final getMaxOffsetForPinChild(Landroid/view/View;)I
  .registers 5
  .line 2163
    invoke-static { p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getViewOffsetHelper(Landroid/view/View;)Lcom/google/android/material/appbar/ViewOffsetHelper;
    move-result-object v0
  .line 2164
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
  .line 2165
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v2
    invoke-virtual { v0 }, Lcom/google/android/material/appbar/ViewOffsetHelper;->getLayoutTop()I
    move-result v0
    sub-int/2addr v2, v0
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    sub-int/2addr v2, p1
    iget p1, v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->bottomMargin:I
    sub-int/2addr v2, p1
    return v2
.end method

.method getScrimAlpha()I
  .registers 2
  .line 1221
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    return v0
.end method

.method public getScrimAnimationDuration()J
  .registers 3
  .line 2018
    iget-wide v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationDuration:J
    return-wide v0
.end method

.method public getScrimVisibleHeightTrigger()I
  .registers 3
  .line 1961
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimVisibleHeightTrigger:I
    if-ltz v0, :L0
  .line 1963
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->topInsetApplied:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineTitleHeight:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineSubtitleHeight:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraHeightForTitles:I
    add-int/2addr v0, v1
    return v0
  :L0
  .line 1971
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v0
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 1973
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMinimumHeight()I
    move-result v1
    if-lez v1, :L3
    mul-int/lit8 v1, v1, 2
    add-int/2addr v1, v0
  .line 1976
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
  :L3
  .line 1981
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 3
    return v0
.end method

.method public getStatusBarScrim()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1383
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getSubtitle()Ljava/lang/CharSequence;
  .registers 2
  .line 1043
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
  .registers 2
  .line 1021
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getTitleCollapseMode()I
  .registers 2
  .line 1090
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->titleCollapseMode:I
    return v0
.end method

.method public getTitlePositionInterpolator()Landroid/animation/TimeInterpolator;
  .registers 2
  .line 2002
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getPositionInterpolator()Landroid/animation/TimeInterpolator;
    move-result-object v0
    return-object v0
.end method

.method public getTitleTextEllipsize()Landroid/text/TextUtils$TruncateAt;
  .registers 2
  .line 1134
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getTitleTextEllipsize()Landroid/text/TextUtils$TruncateAt;
    move-result-object v0
    return-object v0
.end method

.method public isExtraMultilineHeightEnabled()Z
  .registers 2
  .line 1932
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineHeightEnabled:Z
    return v0
.end method

.method public isForceApplySystemWindowInsetTop()Z
  .registers 2
  .line 1914
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->forceApplySystemWindowInsetTop:Z
    return v0
.end method

.method public isRtlTextDirectionHeuristicsEnabled()Z
  .registers 2
  .line 1896
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->isRtlTextDirectionHeuristicsEnabled()Z
    move-result v0
    return v0
.end method

.method public isTitleEnabled()Z
  .registers 2
  .line 1118
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .line 440
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 443
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 444
    instance-of v1, v0, Lcom/google/android/material/appbar/AppBarLayout;
    if-eqz v1, :L1
  .line 445
    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;
  .line 447
    invoke-direct { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->disableLiftOnScrollIfNeeded(Lcom/google/android/material/appbar/AppBarLayout;)V
  .line 450
    invoke-virtual { v0 }, Lcom/google/android/material/appbar/AppBarLayout;->getFitsSystemWindows()Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setFitsSystemWindows(Z)V
  .line 452
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->onOffsetChangedListener:Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
    if-nez v1, :L0
  .line 453
    new-instance v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;
    invoke-direct { v1, p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;-><init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout;)V
    iput-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->onOffsetChangedListener:Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
  :L0
  .line 455
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->onOffsetChangedListener:Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->addOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;)V
  .line 458
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestApplyInsets()V
  :L1
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .line 537
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 538
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->maybeUpdateFontWeightAdjustment(Landroid/content/res/Configuration;)V
  .line 545
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->screenOrientation:I
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I
    if-eq v0, v1, :L0
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineHeightEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 547
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpansionFraction()F
    move-result v0
    const/high16 v1, 16256
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 548
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 549
    instance-of v1, v0, Lcom/google/android/material/appbar/AppBarLayout;
    if-eqz v1, :L0
  .line 550
    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;
  .line 551
    invoke-virtual { v0 }, Lcom/google/android/material/appbar/AppBarLayout;->getPendingAction()I
    move-result v1
    if-nez v1, :L0
    const/4 v1, 2
  .line 552
    invoke-virtual { v0, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->setPendingAction(I)V
  :L0
  .line 557
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->screenOrientation:I
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 4
  .line 465
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 466
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->onOffsetChangedListener:Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
    if-eqz v1, :L0
    instance-of v2, v0, Lcom/google/android/material/appbar/AppBarLayout;
    if-eqz v2, :L0
  .line 467
    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->removeOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;)V
  :L0
  .line 470
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 14
  .line 778
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 780
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    const/4 v0, 0
    if-eqz p1, :L2
  .line 782
    invoke-virtual { p1 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result p1
  .line 783
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildCount()I
    move-result v1
    move v2, v0
  :L0
    if-ge v2, v1, :L2
  .line 784
    invoke-virtual { p0, v2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 785
    invoke-virtual { v3 }, Landroid/view/View;->getFitsSystemWindows()Z
    move-result v4
    if-nez v4, :L1
  .line 786
    invoke-virtual { v3 }, Landroid/view/View;->getTop()I
    move-result v4
    if-ge v4, p1, :L1
  .line 789
    invoke-static { v3, p1 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 796
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildCount()I
    move-result p1
    move v1, v0
  :L3
    if-ge v1, p1, :L4
  .line 797
    invoke-virtual { p0, v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getViewOffsetHelper(Landroid/view/View;)Lcom/google/android/material/appbar/ViewOffsetHelper;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/ViewOffsetHelper;->onViewLayout()V
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
    const/4 v7, 0
    move-object v2, p0
    move v3, p2
    move v4, p3
    move v5, p4
    move v6, p5
  .line 800
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateTextBounds(IIIIZ)V
  .line 802
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateTitleFromToolbarIfNeeded()V
  .line 804
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateScrimVisibility()V
  .line 807
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildCount()I
    move-result p1
  :L5
    if-ge v0, p1, :L6
  .line 808
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p2
    invoke-static { p2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getViewOffsetHelper(Landroid/view/View;)Lcom/google/android/material/appbar/ViewOffsetHelper;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/ViewOffsetHelper;->applyOffsets()V
    add-int/lit8 v0, v0, 1
    goto :L5
  :L6
    return-void
.end method

.method protected onMeasure(II)V
  .registers 12
  .line 688
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->ensureToolbar()V
  .line 689
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 691
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result p2
  .line 692
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v0
    goto :L1
  :L0
    move v0, v1
  :L1
    const/high16 v2, 16384
    if-eqz p2, :L2
  .line 693
    iget-boolean p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->forceApplySystemWindowInsetTop:Z
    if-eqz p2, :L3
  :L2
    if-lez v0, :L3
  .line 696
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->topInsetApplied:I
  .line 697
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMeasuredHeight()I
    move-result p2
    add-int/2addr p2, v0
  .line 698
    invoke-static { p2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 699
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  :L3
  .line 702
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateTitleFromToolbarIfNeeded()V
  .line 704
    iget-boolean p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eqz p2, :L12
    iget-object p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L12
  .line 705
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMeasuredHeight()I
    move-result p2
  .line 707
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMeasuredWidth()I
    move-result v6
    const/4 v8, 1
    const/4 v4, 0
    const/4 v5, 0
    move-object v3, p0
    move v7, p2
    invoke-direct/range { v3 .. v8 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateTextBounds(IIIIZ)V
  .line 710
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->topInsetApplied:I
    iget v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
    add-int/2addr v0, v3
    int-to-float v0, v0
    iget-object v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 714
    invoke-virtual { v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result v3
    add-float/2addr v0, v3
  .line 715
    iget-object v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getText()Ljava/lang/CharSequence;
    move-result-object v3
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L4
    const/4 v3, 0
    goto :L5
  :L4
  .line 718
    iget v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedTitleSpacing:I
    int-to-float v3, v3
    iget-object v4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result v4
    add-float/2addr v3, v4
  :L5
    add-float/2addr v0, v3
    iget v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
    int-to-float v3, v3
    add-float/2addr v0, v3
    float-to-int v0, v0
    if-le v0, p2, :L6
    sub-int/2addr v0, p2
  .line 721
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraHeightForTitles:I
    goto :L7
  :L6
  .line 723
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraHeightForTitles:I
  :L7
  .line 726
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineHeightEnabled:Z
    if-eqz v0, :L11
  .line 728
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedMaxLines()I
    move-result v0
    const/4 v3, 1
    if-le v0, v3, :L9
  .line 729
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedLineCount()I
    move-result v0
    if-le v0, v3, :L8
  .line 732
    iget-object v4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 733
    invoke-virtual { v4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result v4
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    sub-int/2addr v0, v3
    mul-int/2addr v4, v0
  .line 734
    iput v4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineTitleHeight:I
    goto :L9
  :L8
  .line 736
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineTitleHeight:I
  :L9
  .line 740
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedMaxLines()I
    move-result v0
    if-le v0, v3, :L11
  .line 741
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedLineCount()I
    move-result v0
    if-le v0, v3, :L10
  .line 745
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 746
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    sub-int/2addr v0, v3
    mul-int/2addr v1, v0
  .line 747
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineSubtitleHeight:I
    goto :L11
  :L10
  .line 749
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineSubtitleHeight:I
  :L11
  .line 754
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraHeightForTitles:I
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineTitleHeight:I
    add-int v3, v0, v1
    iget v4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineSubtitleHeight:I
    add-int/2addr v3, v4
    if-lez v3, :L12
    add-int/2addr p2, v0
    add-int/2addr p2, v1
    add-int/2addr p2, v4
  .line 756
    invoke-static { p2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 762
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  :L12
  .line 767
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-eqz p1, :L15
  .line 768
    iget-object p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbarDirectChild:Landroid/view/View;
    if-eqz p2, :L14
    if-ne p2, p0, :L13
    goto :L14
  :L13
  .line 771
    invoke-static { p2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeightWithMargins(Landroid/view/View;)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setMinimumHeight(I)V
    goto :L15
  :L14
  .line 769
    invoke-static { p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeightWithMargins(Landroid/view/View;)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setMinimumHeight(I)V
  :L15
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 577
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 578
    iget-object p3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz p3, :L0
  .line 579
    invoke-direct { p0, p3, p1, p2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateContentScrimBounds(Landroid/graphics/drawable/Drawable;II)V
  :L0
    return-void
.end method

.method onWindowInsetChanged(Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
  .registers 4
  .line 476
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getFitsSystemWindows()Z
    move-result v0
    if-eqz v0, :L0
    move-object v0, p1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 482
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    invoke-static { v1, v0 }, Landroidx/core/util/ObjectsCompat;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
  .line 483
    iput-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
  .line 484
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
  :L2
  .line 489
    invoke-virtual { p1 }, Landroidx/core/view/WindowInsetsCompat;->consumeSystemWindowInsets()Landroidx/core/view/WindowInsetsCompat;
    move-result-object p1
    return-object p1
.end method

.method public setCollapsedSubtitleTextAppearance(I)V
  .registers 3
  .line 1405
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
    return-void
.end method

.method public setCollapsedSubtitleTextColor(I)V
  .registers 2
  .line 1432
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setCollapsedSubtitleTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCollapsedSubtitleTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1441
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCollapsedSubtitleTextSize(F)V
  .registers 3
  .line 1585
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextSize(F)V
    return-void
.end method

.method public setCollapsedSubtitleTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 1613
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTypeface(Landroid/graphics/Typeface;)V
    return-void
.end method

.method public setCollapsedTitleGravity(I)V
  .registers 3
  .line 1452
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
  .line 1453
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
    return-void
.end method

.method public setCollapsedTitleTextAppearance(I)V
  .registers 3
  .line 1394
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
    return-void
.end method

.method public setCollapsedTitleTextColor(I)V
  .registers 2
  .line 1414
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setCollapsedTitleTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCollapsedTitleTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1423
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setCollapsedTitleTextSize(F)V
  .registers 3
  .line 1576
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextSize(F)V
    return-void
.end method

.method public setCollapsedTitleTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 1604
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTypeface(Landroid/graphics/Typeface;)V
    return-void
.end method

.method public setContentScrim(Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .line 1233
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eq v0, p1, :L3
    const/4 v1, 0
    if-eqz v0, :L0
  .line 1235
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  :L0
    if-eqz p1, :L1
  .line 1237
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  :L1
    iput-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L2
  .line 1239
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getWidth()I
    move-result p1
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v0
    invoke-direct { p0, v1, p1, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateContentScrimBounds(Landroid/graphics/drawable/Drawable;II)V
  .line 1240
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, p0 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  .line 1241
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L2
  .line 1243
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->postInvalidateOnAnimation()V
  :L3
    return-void
.end method

.method public setContentScrimColor(I)V
  .registers 3
  .line 1255
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v0, p1 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setContentScrim(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setContentScrimResource(I)V
  .registers 3
  .line 1266
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setContentScrim(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setExpandedSubtitleColor(I)V
  .registers 2
  .line 1510
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setExpandedSubtitleTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setExpandedSubtitleTextAppearance(I)V
  .registers 3
  .line 1483
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextAppearance(I)V
    return-void
.end method

.method public setExpandedSubtitleTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1519
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setExpandedSubtitleTextSize(F)V
  .registers 3
  .line 1557
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextSize(F)V
    return-void
.end method

.method public setExpandedSubtitleTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 1643
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTypeface(Landroid/graphics/Typeface;)V
    return-void
.end method

.method public setExpandedTitleColor(I)V
  .registers 2
  .line 1492
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setExpandedTitleTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setExpandedTitleGravity(I)V
  .registers 3
  .line 1529
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextGravity(I)V
  .line 1530
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextGravity(I)V
    return-void
.end method

.method public setExpandedTitleMargin(IIII)V
  .registers 5
  .line 1672
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
  .line 1673
    iput p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
  .line 1674
    iput p3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
  .line 1675
    iput p4, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
  .line 1676
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
    return-void
.end method

.method public setExpandedTitleMarginBottom(I)V
  .registers 2
  .line 1767
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginBottom:I
  .line 1768
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
    return-void
.end method

.method public setExpandedTitleMarginEnd(I)V
  .registers 2
  .line 1744
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginEnd:I
  .line 1745
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
    return-void
.end method

.method public setExpandedTitleMarginStart(I)V
  .registers 2
  .line 1698
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginStart:I
  .line 1699
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
    return-void
.end method

.method public setExpandedTitleMarginTop(I)V
  .registers 2
  .line 1721
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedMarginTop:I
  .line 1722
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
    return-void
.end method

.method public setExpandedTitleSpacing(I)V
  .registers 2
  .line 1789
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->expandedTitleSpacing:I
  .line 1790
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
    return-void
.end method

.method public setExpandedTitleTextAppearance(I)V
  .registers 3
  .line 1472
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextAppearance(I)V
    return-void
.end method

.method public setExpandedTitleTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1501
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setExpandedTitleTextSize(F)V
  .registers 3
  .line 1548
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextSize(F)V
    return-void
.end method

.method public setExpandedTitleTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 1634
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTypeface(Landroid/graphics/Typeface;)V
    return-void
.end method

.method public setExtraMultilineHeightEnabled(Z)V
  .registers 2
  .line 1923
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->extraMultilineHeightEnabled:Z
    return-void
.end method

.method public setForceApplySystemWindowInsetTop(Z)V
  .registers 2
  .line 1905
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->forceApplySystemWindowInsetTop:Z
    return-void
.end method

.method public setHyphenationFrequency(I)V
  .registers 3
  .line 1853
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setHyphenationFrequency(I)V
    return-void
.end method

.method public setLineSpacingAdd(F)V
  .registers 3
  .line 1819
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setLineSpacingAdd(F)V
    return-void
.end method

.method public setLineSpacingMultiplier(F)V
  .registers 3
  .line 1836
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setLineSpacingMultiplier(F)V
    return-void
.end method

.method public setMaxLines(I)V
  .registers 3
  .line 1796
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedMaxLines(I)V
  .line 1797
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedMaxLines(I)V
    return-void
.end method

.method public setRtlTextDirectionHeuristicsEnabled(Z)V
  .registers 3
  .line 1887
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setRtlTextDirectionHeuristicsEnabled(Z)V
    return-void
.end method

.method setScrimAlpha(I)V
  .registers 3
  .line 1210
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    if-eq p1, v0, :L1
  .line 1211
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 1212
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->toolbar:Landroid/view/ViewGroup;
    if-eqz v0, :L0
  .line 1213
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->postInvalidateOnAnimation()V
  :L0
  .line 1215
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
  .line 1216
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->postInvalidateOnAnimation()V
  :L1
    return-void
.end method

.method public setScrimAnimationDuration(J)V
  .registers 3
  .line 2013
    iput-wide p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAnimationDuration:J
    return-void
.end method

.method public setScrimVisibleHeightTrigger(I)V
  .registers 3
  .line 1947
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimVisibleHeightTrigger:I
    if-eq v0, p1, :L0
  .line 1948
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimVisibleHeightTrigger:I
  .line 1950
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateScrimVisibility()V
  :L0
    return-void
.end method

.method public setScrimsShown(Z)V
  .registers 3
  .line 1162
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isLaidOut()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isInEditMode()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setScrimsShown(ZZ)V
    return-void
.end method

.method public setScrimsShown(ZZ)V
  .registers 5
  .line 1175
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimsAreShown:Z
    if-eq v0, p1, :L6
    const/16 v0, 255
    const/4 v1, 0
    if-eqz p2, :L2
    if-eqz p1, :L0
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 1177
    invoke-direct { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->animateScrim(I)V
    goto :L5
  :L2
    if-eqz p1, :L3
    goto :L4
  :L3
    move v0, v1
  :L4
  .line 1179
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setScrimAlpha(I)V
  :L5
  .line 1181
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimsAreShown:Z
  :L6
    return-void
.end method

.method public setStaticLayoutBuilderConfigurer(Lcom/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer;)V
  .registers 3
  .line 1878
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setStaticLayoutBuilderConfigurer(Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;)V
    return-void
.end method

.method public setStatusBarScrim(Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .line 1291
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eq v0, p1, :L6
    const/4 v1, 0
    if-eqz v0, :L0
  .line 1293
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  :L0
    if-eqz p1, :L1
  .line 1295
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  :L1
    iput-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L5
  .line 1297
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result p1
    if-eqz p1, :L2
  .line 1298
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getDrawableState()[I
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
  :L2
  .line 1300
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getLayoutDirection()I
    move-result v0
    invoke-static { p1, v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->setLayoutDirection(Landroid/graphics/drawable/Drawable;I)Z
  .line 1301
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getVisibility()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L3
    const/4 v0, 1
    goto :L4
  :L3
    move v0, v1
  :L4
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
  .line 1302
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, p0 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  .line 1303
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->scrimAlpha:I
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L5
  .line 1305
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->postInvalidateOnAnimation()V
  :L6
    return-void
.end method

.method public setStatusBarScrimColor(I)V
  .registers 3
  .line 1361
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v0, p1 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setStatusBarScrim(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setStatusBarScrimResource(I)V
  .registers 3
  .line 1372
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setStatusBarScrim(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setSubtitle(Ljava/lang/CharSequence;)V
  .registers 3
  .line 1032
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
  .registers 3
  .line 1009
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setText(Ljava/lang/CharSequence;)V
  .line 1010
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateContentDescriptionFromTitle()V
    return-void
.end method

.method public setTitleCollapseMode(I)V
  .registers 4
  .line 1053
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->titleCollapseMode:I
  .line 1055
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->isTitleCollapseFadeMode()Z
    move-result p1
  .line 1056
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setFadeModeEnabled(Z)V
  .line 1057
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setFadeModeEnabled(Z)V
  .line 1059
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 1060
    instance-of v1, v0, Lcom/google/android/material/appbar/AppBarLayout;
    if-eqz v1, :L0
  .line 1061
    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-direct { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->disableLiftOnScrollIfNeeded(Lcom/google/android/material/appbar/AppBarLayout;)V
  :L0
    if-eqz p1, :L1
  .line 1065
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-nez p1, :L1
  .line 1066
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getDefaultContentScrimColorForTitleCollapseFadeMode()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setContentScrimColor(I)V
  :L1
    return-void
.end method

.method public setTitleEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .registers 3
  .line 1128
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setTitleTextEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    return-void
.end method

.method public setTitleEnabled(Z)V
  .registers 3
  .line 1103
    iget-boolean v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
    if-eq p1, v0, :L0
  .line 1104
    iput-boolean p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleEnabled:Z
  .line 1105
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateContentDescriptionFromTitle()V
  .line 1106
    invoke-direct { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateDummyView()V
  .line 1107
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->requestLayout()V
  :L0
    return-void
.end method

.method public setTitlePositionInterpolator(Landroid/animation/TimeInterpolator;)V
  .registers 3
  .line 1993
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setPositionInterpolator(Landroid/animation/TimeInterpolator;)V
    return-void
.end method

.method public setVisibility(I)V
  .registers 4
  .line 1340
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
    const/4 v0, 0
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 1343
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L2
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->isVisible()Z
    move-result v1
    if-eq v1, p1, :L2
  .line 1344
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, p1, v0 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
  :L2
  .line 1346
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L3
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->isVisible()Z
    move-result v1
    if-eq v1, p1, :L3
  .line 1347
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, p1, v0 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
  :L3
    return-void
.end method

.method final updateScrimVisibility()V
  .registers 3
  .line 2157
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L3
  :L0
  .line 2158
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v0
    iget v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->currentOffset:I
    add-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getScrimVisibleHeightTrigger()I
    move-result v1
    if-ge v0, v1, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setScrimsShown(Z)V
  :L3
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
  .registers 3
  .line 1335
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->contentScrim:Landroid/graphics/drawable/Drawable;
    if-eq p1, v0, :L1
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method
