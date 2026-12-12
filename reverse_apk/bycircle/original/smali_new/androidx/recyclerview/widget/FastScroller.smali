.class Landroidx/recyclerview/widget/FastScroller;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.implements Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
.source "FastScroller.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/FastScroller$AnimatorUpdater;,
    Landroidx/recyclerview/widget/FastScroller$AnimatorListener;
  }
.end annotation

.field private final static ANIMATION_STATE_FADING_IN:I = 1

.field private final static ANIMATION_STATE_FADING_OUT:I = 3

.field private final static ANIMATION_STATE_IN:I = 2

.field private final static ANIMATION_STATE_OUT:I = 0

.field private final static DRAG_NONE:I = 0

.field private final static DRAG_X:I = 1

.field private final static DRAG_Y:I = 2

.field private final static EMPTY_STATE_SET:[I

.field private final static HIDE_DELAY_AFTER_DRAGGING_MS:I = 1200

.field private final static HIDE_DELAY_AFTER_VISIBLE_MS:I = 1500

.field private final static HIDE_DURATION_MS:I = 500

.field private final static PRESSED_STATE_SET:[I

.field private final static SCROLLBAR_FULL_OPAQUE:I = 255

.field private final static SHOW_DURATION_MS:I = 500

.field private final static STATE_DRAGGING:I = 2

.field private final static STATE_HIDDEN:I = 0

.field private final static STATE_VISIBLE:I = 1

.field mAnimationState:I

.field private mDragState:I

.field private final mHideRunnable:Ljava/lang/Runnable;

.field mHorizontalDragX:F

.field private final mHorizontalRange:[I

.field mHorizontalThumbCenterX:I

.field private final mHorizontalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;

.field private final mHorizontalThumbHeight:I

.field mHorizontalThumbWidth:I

.field private final mHorizontalTrackDrawable:Landroid/graphics/drawable/Drawable;

.field private final mHorizontalTrackHeight:I

.field private final mMargin:I

.field private mNeedHorizontalScrollbar:Z

.field private mNeedVerticalScrollbar:Z

.field private final mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mRecyclerViewHeight:I

.field private mRecyclerViewWidth:I

.field private final mScrollbarMinimumRange:I

.field final mShowHideAnimator:Landroid/animation/ValueAnimator;

.field private mState:I

.field mVerticalDragY:F

.field private final mVerticalRange:[I

.field mVerticalThumbCenterY:I

.field final mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;

.field mVerticalThumbHeight:I

.field private final mVerticalThumbWidth:I

.field final mVerticalTrackDrawable:Landroid/graphics/drawable/Drawable;

.field private final mVerticalTrackWidth:I

.method static constructor <clinit>()V
  .registers 1
    const v0, 16842919
  .line 74
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/recyclerview/widget/FastScroller;->PRESSED_STATE_SET:[I
    const/4 v0, 0
  .line 75
    new-array v0, v0, [I
    sput-object v0, Landroidx/recyclerview/widget/FastScroller;->EMPTY_STATE_SET:[I
    return-void
.end method

.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;III)V
  .registers 12
  .line 141
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V
    const/4 v0, 0
  .line 104
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
  .line 105
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
  .line 112
    iput-boolean v0, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedVerticalScrollbar:Z
  .line 113
    iput-boolean v0, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedHorizontalScrollbar:Z
  .line 114
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
  .line 115
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
    const/4 v1, 2
  .line 117
    new-array v2, v1, [I
    iput-object v2, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalRange:[I
  .line 118
    new-array v2, v1, [I
    iput-object v2, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalRange:[I
  .line 119
    new-array v1, v1, [F
    fill-array-data v1, :L0
  .line 120
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
  .line 121
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mAnimationState:I
  .line 123
    new-instance v0, Landroidx/recyclerview/widget/FastScroller$1;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/FastScroller$1;-><init>(Landroidx/recyclerview/widget/FastScroller;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mHideRunnable:Ljava/lang/Runnable;
  .line 129
    new-instance v0, Landroidx/recyclerview/widget/FastScroller$2;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/FastScroller$2;-><init>(Landroidx/recyclerview/widget/FastScroller;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
  .line 142
    iput-object p2, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
  .line 143
    iput-object p3, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackDrawable:Landroid/graphics/drawable/Drawable;
  .line 144
    iput-object p4, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
  .line 145
    iput-object p5, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalTrackDrawable:Landroid/graphics/drawable/Drawable;
  .line 146
    invoke-virtual { p2 }, Landroid/graphics/drawable/StateListDrawable;->getIntrinsicWidth()I
    move-result v0
    invoke-static { p6, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbWidth:I
  .line 147
    invoke-virtual { p3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    invoke-static { p6, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackWidth:I
  .line 149
    invoke-virtual { p4 }, Landroid/graphics/drawable/StateListDrawable;->getIntrinsicWidth()I
    move-result p4
    invoke-static { p6, p4 }, Ljava/lang/Math;->max(II)I
    move-result p4
    iput p4, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbHeight:I
  .line 151
    invoke-virtual { p5 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p4
    invoke-static { p6, p4 }, Ljava/lang/Math;->max(II)I
    move-result p4
    iput p4, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalTrackHeight:I
  .line 152
    iput p7, p0, Landroidx/recyclerview/widget/FastScroller;->mScrollbarMinimumRange:I
  .line 153
    iput p8, p0, Landroidx/recyclerview/widget/FastScroller;->mMargin:I
    const/16 p4, 255
  .line 154
    invoke-virtual { p2, p4 }, Landroid/graphics/drawable/StateListDrawable;->setAlpha(I)V
  .line 155
    invoke-virtual { p3, p4 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 157
    new-instance p2, Landroidx/recyclerview/widget/FastScroller$AnimatorListener;
    invoke-direct { p2, p0 }, Landroidx/recyclerview/widget/FastScroller$AnimatorListener;-><init>(Landroidx/recyclerview/widget/FastScroller;)V
    invoke-virtual { v1, p2 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 158
    new-instance p2, Landroidx/recyclerview/widget/FastScroller$AnimatorUpdater;
    invoke-direct { p2, p0 }, Landroidx/recyclerview/widget/FastScroller$AnimatorUpdater;-><init>(Landroidx/recyclerview/widget/FastScroller;)V
    invoke-virtual { v1, p2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 160
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/FastScroller;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method private cancelHide()V
  .registers 3
  .line 258
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHideRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private destroyCallbacks()V
  .registers 3
  .line 183
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
  .line 184
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->removeOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V
  .line 185
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .line 186
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->cancelHide()V
    return-void
.end method

.method private drawHorizontalScrollbar(Landroid/graphics/Canvas;)V
  .registers 8
  .line 316
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
  .line 318
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbHeight:I
    sub-int/2addr v0, v1
  .line 319
    iget v2, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbCenterX:I
    iget v3, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbWidth:I
    div-int/lit8 v4, v3, 2
    sub-int/2addr v2, v4
  .line 320
    iget-object v4, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    const/4 v5, 0
    invoke-virtual { v4, v5, v5, v3, v1 }, Landroid/graphics/drawable/StateListDrawable;->setBounds(IIII)V
  .line 321
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalTrackDrawable:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
    iget v4, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalTrackHeight:I
  .line 322
    invoke-virtual { v1, v5, v5, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    int-to-float v1, v0
    const/4 v3, 0
  .line 324
    invoke-virtual { p1, v3, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 325
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalTrackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    int-to-float v1, v2
  .line 326
    invoke-virtual { p1, v1, v3 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 327
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/StateListDrawable;->draw(Landroid/graphics/Canvas;)V
    neg-int v1, v2
    int-to-float v1, v1
    neg-int v0, v0
    int-to-float v0, v0
  .line 328
    invoke-virtual { p1, v1, v0 }, Landroid/graphics/Canvas;->translate(FF)V
    return-void
.end method

.method private drawVerticalScrollbar(Landroid/graphics/Canvas;)V
  .registers 8
  .line 291
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
  .line 293
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbWidth:I
    sub-int/2addr v0, v1
  .line 294
    iget v2, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbCenterY:I
    iget v3, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbHeight:I
    div-int/lit8 v4, v3, 2
    sub-int/2addr v2, v4
  .line 295
    iget-object v4, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    const/4 v5, 0
    invoke-virtual { v4, v5, v5, v1, v3 }, Landroid/graphics/drawable/StateListDrawable;->setBounds(IIII)V
  .line 296
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackDrawable:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackWidth:I
    iget v4, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
  .line 297
    invoke-virtual { v1, v5, v5, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 299
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->isLayoutRTL()Z
    move-result v1
    if-eqz v1, :L0
  .line 300
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 301
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbWidth:I
    int-to-float v0, v0
    int-to-float v1, v2
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
    const/high16 v0, -16512
    const/high16 v1, 16256
  .line 302
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 303
    iget-object v3, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    invoke-virtual { v3, p1 }, Landroid/graphics/drawable/StateListDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 304
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 305
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbWidth:I
    neg-int v0, v0
    int-to-float v0, v0
    neg-int v1, v2
    int-to-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
    return-void
  :L0
    int-to-float v1, v0
    const/4 v3, 0
  .line 307
    invoke-virtual { p1, v1, v3 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 308
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    int-to-float v1, v2
  .line 309
    invoke-virtual { p1, v3, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 310
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/StateListDrawable;->draw(Landroid/graphics/Canvas;)V
    neg-int v0, v0
    int-to-float v0, v0
    neg-int v1, v2
    int-to-float v1, v1
  .line 311
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
    return-void
.end method

.method private getHorizontalRange()[I
  .registers 4
  .line 542
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalRange:[I
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mMargin:I
    const/4 v2, 0
    aput v1, v0, v2
  .line 543
    iget v2, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
    sub-int/2addr v2, v1
    const/4 v1, 1
    aput v2, v0, v1
    return-object v0
.end method

.method private getVerticalRange()[I
  .registers 4
  .line 533
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalRange:[I
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mMargin:I
    const/4 v2, 0
    aput v1, v0, v2
  .line 534
    iget v2, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
    sub-int/2addr v2, v1
    const/4 v1, 1
    aput v2, v0, v1
    return-object v0
.end method

.method private horizontalScrollTo(F)V
  .registers 10
  .line 461
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->getHorizontalRange()[I
    move-result-object v3
    const/4 v7, 0
  .line 462
    aget v0, v3, v7
    int-to-float v0, v0
    const/4 v1, 1
    aget v1, v3, v1
    int-to-float v1, v1
    invoke-static { v1, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 463
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbCenterX:I
    int-to-float p1, p1
    sub-float/2addr p1, v2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    const/high16 v0, 16384
    cmpg-float p1, p1, v0
    if-gez p1, :L0
    return-void
  :L0
  .line 467
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalDragX:F
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 468
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollRange()I
    move-result v4
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 469
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I
    move-result v5
    iget v6, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
    move-object v0, p0
  .line 467
    invoke-direct/range { v0 .. v6 }, Landroidx/recyclerview/widget/FastScroller;->scrollTo(FF[IIII)I
    move-result p1
    if-eqz p1, :L1
  .line 471
    iget-object v1, v0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1, p1, v7 }, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V
  :L1
  .line 474
    iput v2, v0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalDragX:F
    return-void
.end method

.method private isLayoutRTL()Z
  .registers 3
  .line 216
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method private resetHideDelay(I)V
  .registers 6
  .line 262
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->cancelHide()V
  .line 263
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHideRunnable:Ljava/lang/Runnable;
    int-to-long v2, p1
    invoke-virtual { v0, v1, v2, v3 }, Landroidx/recyclerview/widget/RecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method private scrollTo(FF[IIII)I
  .registers 9
    const/4 v0, 1
  .line 479
    aget v0, p3, v0
    const/4 v1, 0
    aget p3, p3, v1
    sub-int/2addr v0, p3
    if-nez v0, :L0
    return v1
  :L0
    sub-float/2addr p2, p1
    int-to-float p1, v0
    div-float/2addr p2, p1
    sub-int/2addr p4, p6
    int-to-float p1, p4
    mul-float/2addr p2, p1
    float-to-int p1, p2
    add-int/2addr p5, p1
    if-ge p5, p4, :L1
    if-ltz p5, :L1
    return p1
  :L1
    return v1
.end method

.method private setupCallbacks()V
  .registers 3
  .line 177
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
  .line 178
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V
  .line 179
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
    return-void
.end method

.method private verticalScrollTo(F)V
  .registers 10
  .line 446
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->getVerticalRange()[I
    move-result-object v3
    const/4 v7, 0
  .line 447
    aget v0, v3, v7
    int-to-float v0, v0
    const/4 v1, 1
    aget v1, v3, v1
    int-to-float v1, v1
    invoke-static { v1, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 448
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbCenterY:I
    int-to-float p1, p1
    sub-float/2addr p1, v2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    const/high16 v0, 16384
    cmpg-float p1, p1, v0
    if-gez p1, :L0
    return-void
  :L0
  .line 451
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalDragY:F
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 452
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I
    move-result v4
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 453
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I
    move-result v5
    iget v6, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
    move-object v0, p0
  .line 451
    invoke-direct/range { v0 .. v6 }, Landroidx/recyclerview/widget/FastScroller;->scrollTo(FF[IIII)I
    move-result p1
    if-eqz p1, :L1
  .line 455
    iget-object v1, v0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1, v7, p1 }, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V
  :L1
  .line 457
    iput v2, v0, Landroidx/recyclerview/widget/FastScroller;->mVerticalDragY:F
    return-void
.end method

.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 164
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-ne v0, p1, :L0
    goto :L2
  :L0
    if-eqz v0, :L1
  .line 168
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->destroyCallbacks()V
  :L1
  .line 170
    iput-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz p1, :L2
  .line 172
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->setupCallbacks()V
  :L2
    return-void
.end method

.method getHorizontalThumbDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 516
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    return-object v0
.end method

.method getHorizontalTrackDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 511
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalTrackDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method getVerticalThumbDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 526
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    return-object v0
.end method

.method getVerticalTrackDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 521
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalTrackDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method hide(I)V
  .registers 7
  .line 244
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mAnimationState:I
    const/4 v1, 2
    const/4 v2, 1
    if-eq v0, v2, :L0
    if-eq v0, v1, :L1
    return-void
  :L0
  .line 246
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
    const/4 v0, 3
  .line 249
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mAnimationState:I
  .line 250
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Float;
    invoke-virtual { v3 }, Ljava/lang/Float;->floatValue()F
    move-result v3
    new-array v1, v1, [F
    const/4 v4, 0
    aput v3, v1, v4
    const/4 v3, 0
    aput v3, v1, v2
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 251
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    int-to-long v1, p1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 252
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method public isDragging()Z
  .registers 3
  .line 220
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isPointInsideHorizontalThumb(FF)Z
  .registers 5
  .line 504
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbHeight:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    cmpl-float p2, p2, v0
    if-ltz p2, :L0
    iget p2, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbCenterX:I
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbWidth:I
    div-int/lit8 v1, v0, 2
    sub-int v1, p2, v1
    int-to-float v1, v1
    cmpl-float v1, p1, v1
    if-ltz v1, :L0
    div-int/lit8 v0, v0, 2
    add-int/2addr p2, v0
    int-to-float p2, p2
    cmpg-float p1, p1, p2
    if-gtz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method isPointInsideVerticalThumb(FF)Z
  .registers 5
  .line 496
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->isLayoutRTL()Z
    move-result v0
    if-eqz v0, :L0
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbWidth:I
    int-to-float v0, v0
    cmpg-float p1, p1, v0
    if-gtz p1, :L2
    goto :L1
  :L0
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbWidth:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    cmpl-float p1, p1, v0
    if-ltz p1, :L2
  :L1
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbCenterY:I
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbHeight:I
    div-int/lit8 v1, v0, 2
    sub-int v1, p1, v1
    int-to-float v1, v1
    cmpl-float v1, p2, v1
    if-ltz v1, :L2
    div-int/lit8 v0, v0, 2
    add-int/2addr p1, v0
    int-to-float p1, p1
    cmpg-float p1, p2, p1
    if-gtz p1, :L2
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method isVisible()Z
  .registers 3
  .line 224
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 4
  .line 268
    iget p2, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
    iget-object p3, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result p3
    if-ne p2, p3, :L3
    iget p2, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
    iget-object p3, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 269
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result p3
    if-eq p2, p3, :L0
    goto :L3
  :L0
  .line 280
    iget p2, p0, Landroidx/recyclerview/widget/FastScroller;->mAnimationState:I
    if-eqz p2, :L2
  .line 281
    iget-boolean p2, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedVerticalScrollbar:Z
    if-eqz p2, :L1
  .line 282
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/FastScroller;->drawVerticalScrollbar(Landroid/graphics/Canvas;)V
  :L1
  .line 284
    iget-boolean p2, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedHorizontalScrollbar:Z
    if-eqz p2, :L2
  .line 285
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/FastScroller;->drawHorizontalScrollbar(Landroid/graphics/Canvas;)V
  :L2
    return-void
  :L3
  .line 270
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
  .line 271
    iget-object p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
    const/4 p1, 0
  .line 276
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/FastScroller;->setState(I)V
    return-void
.end method

.method public onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
  .registers 8
  .line 381
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    const/4 v0, 0
    const/4 v1, 2
    const/4 v2, 1
    if-ne p1, v2, :L4
  .line 382
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    invoke-virtual { p0, p1, v3 }, Landroidx/recyclerview/widget/FastScroller;->isPointInsideVerticalThumb(FF)Z
    move-result p1
  .line 383
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    invoke-virtual { p0, v3, v4 }, Landroidx/recyclerview/widget/FastScroller;->isPointInsideHorizontalThumb(FF)Z
    move-result v3
  .line 384
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v4
    if-nez v4, :L3
    if-nez p1, :L0
    if-eqz v3, :L3
  :L0
    if-eqz v3, :L1
  .line 387
    iput v2, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
  .line 388
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    float-to-int p1, p1
    int-to-float p1, p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalDragX:F
    goto :L2
  :L1
    if-eqz p1, :L2
  .line 390
    iput v1, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
  .line 391
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    float-to-int p1, p1
    int-to-float p1, p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalDragY:F
  :L2
  .line 394
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/FastScroller;->setState(I)V
    return v2
  :L3
    return v0
  :L4
    if-ne p1, v1, :L5
    return v2
  :L5
    return v0
.end method

.method public onRequestDisallowInterceptTouchEvent(Z)V
  .registers 2
    return-void
.end method

.method public onTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V
  .registers 7
  .line 409
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-nez p1, :L0
    goto/16 :L7
  :L0
  .line 413
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 v0, 1
    const/4 v1, 2
    if-nez p1, :L4
  .line 414
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-virtual { p0, p1, v2 }, Landroidx/recyclerview/widget/FastScroller;->isPointInsideVerticalThumb(FF)Z
    move-result p1
  .line 415
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    invoke-virtual { p0, v2, v3 }, Landroidx/recyclerview/widget/FastScroller;->isPointInsideHorizontalThumb(FF)Z
    move-result v2
    if-nez p1, :L1
    if-eqz v2, :L7
  :L1
    if-eqz v2, :L2
  .line 418
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
  .line 419
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    float-to-int p1, p1
    int-to-float p1, p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalDragX:F
    goto :L3
  :L2
    if-eqz p1, :L3
  .line 421
    iput v1, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
  .line 422
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    float-to-int p1, p1
    int-to-float p1, p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalDragY:F
  :L3
  .line 424
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/FastScroller;->setState(I)V
    return-void
  :L4
  .line 426
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-ne p1, v0, :L5
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-ne p1, v1, :L5
    const/4 p1, 0
  .line 427
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalDragY:F
  .line 428
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalDragX:F
  .line 429
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/FastScroller;->setState(I)V
    const/4 p1, 0
  .line 430
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
    return-void
  :L5
  .line 431
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-ne p1, v1, :L7
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-ne p1, v1, :L7
  .line 432
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/FastScroller;->show()V
  .line 433
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
    if-ne p1, v0, :L6
  .line 434
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/FastScroller;->horizontalScrollTo(F)V
  :L6
  .line 436
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mDragState:I
    if-ne p1, v1, :L7
  .line 437
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/FastScroller;->verticalScrollTo(F)V
  :L7
    return-void
.end method

.method requestRedraw()V
  .registers 2
  .line 191
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
    return-void
.end method

.method setState(I)V
  .registers 5
    const/4 v0, 2
    if-ne p1, v0, :L0
  .line 195
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-eq v1, v0, :L0
  .line 196
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    sget-object v2, Landroidx/recyclerview/widget/FastScroller;->PRESSED_STATE_SET:[I
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/StateListDrawable;->setState([I)Z
  .line 197
    invoke-direct { p0 }, Landroidx/recyclerview/widget/FastScroller;->cancelHide()V
  :L0
    if-nez p1, :L1
  .line 201
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/FastScroller;->requestRedraw()V
    goto :L2
  :L1
  .line 203
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/FastScroller;->show()V
  :L2
  .line 206
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-ne v1, v0, :L3
    if-eq p1, v0, :L3
  .line 207
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbDrawable:Landroid/graphics/drawable/StateListDrawable;
    sget-object v1, Landroidx/recyclerview/widget/FastScroller;->EMPTY_STATE_SET:[I
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/StateListDrawable;->setState([I)Z
    const/16 v0, 1200
  .line 208
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/FastScroller;->resetHideDelay(I)V
    goto :L4
  :L3
    const/4 v0, 1
    if-ne p1, v0, :L4
    const/16 v0, 1500
  .line 210
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/FastScroller;->resetHideDelay(I)V
  :L4
  .line 212
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    return-void
.end method

.method public show()V
  .registers 6
  .line 228
    iget v0, p0, Landroidx/recyclerview/widget/FastScroller;->mAnimationState:I
    if-eqz v0, :L1
    const/4 v1, 3
    if-eq v0, v1, :L0
    return-void
  :L0
  .line 230
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
    const/4 v0, 1
  .line 233
    iput v0, p0, Landroidx/recyclerview/widget/FastScroller;->mAnimationState:I
  .line 234
    iget-object v1, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Float;
    invoke-virtual { v2 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput v2, v3, v4
    const/high16 v2, 16256
    aput v2, v3, v0
    invoke-virtual { v1, v3 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 235
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 500
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 236
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 0
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  .line 237
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mShowHideAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method updateScrollPosition(II)V
  .registers 11
  .line 339
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I
    move-result v0
  .line 340
    iget v1, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewHeight:I
    sub-int v2, v0, v1
    const/4 v3, 0
    const/4 v4, 1
    if-lez v2, :L0
  .line 341
    iget v2, p0, Landroidx/recyclerview/widget/FastScroller;->mScrollbarMinimumRange:I
    if-lt v1, v2, :L0
    move v2, v4
    goto :L1
  :L0
    move v2, v3
  :L1
    iput-boolean v2, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedVerticalScrollbar:Z
  .line 344
    iget-object v2, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollRange()I
    move-result v2
  .line 345
    iget v5, p0, Landroidx/recyclerview/widget/FastScroller;->mRecyclerViewWidth:I
    sub-int v6, v2, v5
    if-lez v6, :L2
  .line 346
    iget v6, p0, Landroidx/recyclerview/widget/FastScroller;->mScrollbarMinimumRange:I
    if-lt v5, v6, :L2
    move v6, v4
    goto :L3
  :L2
    move v6, v3
  :L3
    iput-boolean v6, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedHorizontalScrollbar:Z
  .line 349
    iget-boolean v7, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedVerticalScrollbar:Z
    if-nez v7, :L4
    if-nez v6, :L4
  .line 350
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-eqz p1, :L7
  .line 351
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/FastScroller;->setState(I)V
    return-void
  :L4
    const/high16 v3, 16384
    if-eqz v7, :L5
    int-to-float p2, p2
    int-to-float v6, v1
    div-float v7, v6, v3
    add-float/2addr p2, v7
    mul-float/2addr v6, p2
    int-to-float p2, v0
    div-float/2addr v6, p2
    float-to-int p2, v6
  .line 358
    iput p2, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbCenterY:I
    mul-int p2, v1, v1
  .line 360
    div-int/2addr p2, v0
    invoke-static { v1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    iput p2, p0, Landroidx/recyclerview/widget/FastScroller;->mVerticalThumbHeight:I
  :L5
  .line 364
    iget-boolean p2, p0, Landroidx/recyclerview/widget/FastScroller;->mNeedHorizontalScrollbar:Z
    if-eqz p2, :L6
    int-to-float p1, p1
    int-to-float p2, v5
    div-float v0, p2, v3
    add-float/2addr p1, v0
    mul-float/2addr p2, p1
    int-to-float p1, v2
    div-float/2addr p2, p1
    float-to-int p1, p2
  .line 366
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbCenterX:I
    mul-int p1, v5, v5
  .line 368
    div-int/2addr p1, v2
    invoke-static { v5, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/FastScroller;->mHorizontalThumbWidth:I
  :L6
  .line 372
    iget p1, p0, Landroidx/recyclerview/widget/FastScroller;->mState:I
    if-eqz p1, :L8
    if-ne p1, v4, :L7
    goto :L8
  :L7
    return-void
  :L8
  .line 373
    invoke-virtual { p0, v4 }, Landroidx/recyclerview/widget/FastScroller;->setState(I)V
    return-void
.end method
