.class public Lcom/futuremind/recyclerviewfastscroll/FastScroller;
.super Landroid/widget/LinearLayout;
.source "FastScroller.java"

.field private final static STYLE_NONE:I = -1

.field private bubble:Landroid/view/View;

.field private bubbleColor:I

.field private bubbleOffset:I

.field private bubbleTextAppearance:I

.field private bubbleTextView:Landroid/widget/TextView;

.field private handle:Landroid/view/View;

.field private handleColor:I

.field private manuallyChangingPosition:Z

.field private maxVisibility:I

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private final scrollListener:Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;

.field private scrollerOrientation:I

.field private titleProvider:Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;

.field private viewProvider:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 48
    invoke-direct { p0, p1, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 52
    invoke-direct { p0, p1, p2, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyle"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 6
  .line 56
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 26
    new-instance p3, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;
    invoke-direct { p3, p0 }, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;-><init>(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
    iput-object p3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->scrollListener:Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;
    const/4 p3, 0
  .line 57
    invoke-virtual { p0, p3 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setClipChildren(Z)V
  .line 58
    sget-object v0, Lcom/hbb20/R$styleable;->fastscroll__fastScroller:[I
    sget v1, Lcom/hbb20/R$attr;->fastscroll__style:I
    invoke-virtual { p1, p2, v0, v1, p3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p1
  :L0
  .line 60
    sget p2, Lcom/hbb20/R$styleable;->fastscroll__fastScroller_fastscroll__bubbleColor:I
    const/4 p3, -1
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleColor:I
  .line 61
    sget p2, Lcom/hbb20/R$styleable;->fastscroll__fastScroller_fastscroll__handleColor:I
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handleColor:I
  .line 62
    sget p2, Lcom/hbb20/R$styleable;->fastscroll__fastScroller_fastscroll__bubbleTextAppearance:I
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p2
    iput p2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextAppearance:I
  :L1
  .line 64
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 66
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getVisibility()I
    move-result p1
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->maxVisibility:I
  .line 67
    new-instance p1, Lcom/futuremind/recyclerviewfastscroll/viewprovider/DefaultScrollerViewProvider;
    invoke-direct { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/DefaultScrollerViewProvider;-><init>()V
    invoke-virtual { p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setViewProvider(Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;)V
    return-void
  :L2
    move-exception p2
  .line 64
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 65
    throw p2
.end method

.method static synthetic access$000(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
  .registers 1
  .line 23
    invoke-direct { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->invalidateVisibility()V
    return-void
.end method

.method static synthetic access$100(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
  .registers 1
  .line 23
    iget-object p0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->titleProvider:Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
    return-object p0
.end method

.method static synthetic access$200(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
  .registers 1
  .line 23
    iget-object p0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->viewProvider:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    return-object p0
.end method

.method static synthetic access$302(Lcom/futuremind/recyclerviewfastscroll/FastScroller;Z)Z
  .registers 2
  .line 23
    iput-boolean p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->manuallyChangingPosition:Z
    return p1
.end method

.method static synthetic access$400(Lcom/futuremind/recyclerviewfastscroll/FastScroller;Landroid/view/MotionEvent;)F
  .registers 2
  .line 23
    invoke-direct { p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getRelativeTouchPosition(Landroid/view/MotionEvent;)F
    move-result p0
    return p0
.end method

.method static synthetic access$500(Lcom/futuremind/recyclerviewfastscroll/FastScroller;F)V
  .registers 2
  .line 23
    invoke-direct { p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setRecyclerViewPosition(F)V
    return-void
.end method

.method private applyStyling()V
  .registers 4
  .line 169
    iget v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleColor:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    iget-object v2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextView:Landroid/widget/TextView;
    invoke-direct { p0, v2, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setBackgroundTint(Landroid/view/View;I)V
  :L0
  .line 170
    iget v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handleColor:I
    if-eq v0, v1, :L1
    iget-object v2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-direct { p0, v2, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setBackgroundTint(Landroid/view/View;I)V
  :L1
  .line 171
    iget v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextAppearance:I
    if-eq v0, v1, :L2
  .line 172
    iget-object v1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextView:Landroid/widget/TextView;
    invoke-static { v1, v0 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  :L2
    return-void
.end method

.method private getRelativeTouchPosition(Landroid/view/MotionEvent;)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "event"
    }
  .end annotation
  .registers 4
  .line 206
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
  .line 207
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result p1
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-static { v0 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getViewRawY(Landroid/view/View;)F
    move-result v0
    sub-float/2addr p1, v0
  .line 208
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getHeight()I
    move-result v0
    iget-object v1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  :L0
    sub-int/2addr v0, v1
    int-to-float v0, v0
    div-float/2addr p1, v0
    return p1
  :L1
  .line 210
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result p1
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-static { v0 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getViewRawX(Landroid/view/View;)F
    move-result v0
    sub-float/2addr p1, v0
  .line 211
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    goto :L0
.end method

.method private initHandleMovement()V
  .registers 3
  .line 183
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    new-instance v1, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;
    invoke-direct { v1, p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;-><init>(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
.end method

.method private invalidateVisibility()V
  .registers 3
  .line 222
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 223
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 224
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    const/4 v1, 0
  .line 225
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L1
  .line 226
    invoke-direct { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->isRecyclerViewNotScrollable()Z
    move-result v0
    if-nez v0, :L1
    iget v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->maxVisibility:I
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 231
    invoke-super { p0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    goto :L2
  :L1
    const/4 v0, 4
  .line 229
    invoke-super { p0, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  :L2
    return-void
.end method

.method private isRecyclerViewNotScrollable()Z
  .registers 5
  .line 236
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->isVertical()Z
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 237
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v3
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v3
    mul-int/2addr v0, v3
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v3
    if-gt v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 239
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v3
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v3
    mul-int/2addr v0, v3
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v3
    if-gt v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
.end method

.method private setBackgroundTint(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "color"
    }
  .end annotation
  .registers 5
  .line 176
    invoke-virtual { p1 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 178
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-static { v1, p2 }, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V
  .line 179
    invoke-static { p1, v0 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private setRecyclerViewPosition(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "relativePos"
    }
  .end annotation
  .registers 4
  .line 244
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-nez v0, :L0
    return-void
  :L0
  .line 245
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    add-int/lit8 v1, v0, -1
    int-to-float v1, v1
    int-to-float v0, v0
    mul-float/2addr p1, v0
    float-to-int p1, p1
    int-to-float p1, p1
    const/4 v0, 0
  .line 246
    invoke-static { v0, v1, p1 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getValueInRange(FFF)F
    move-result p1
    float-to-int p1, p1
  .line 247
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  .line 248
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->titleProvider:Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
    if-eqz v0, :L1
    iget-object v1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextView:Landroid/widget/TextView;
    if-eqz v1, :L1
  .line 249
    invoke-interface { v0, p1 }, Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;->getSectionTitle(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method

.method public addScrollerListener(Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "listener"
    }
  .end annotation
  .registers 3
  .line 149
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->scrollListener:Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;
    invoke-virtual { v0, p1 }, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->addScrollerListener(Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;)V
    return-void
.end method

.method getViewProvider()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
  .registers 2
  .line 287
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->viewProvider:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    return-object v0
.end method

.method public isVertical()Z
  .registers 3
  .line 279
    iget v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->scrollerOrientation:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method protected onLayout(ZIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "changed",
      "l",
      "t",
      "r",
      "b"
    }
  .end annotation
  .registers 6
  .line 154
    invoke-super/range { p0 .. p5 }, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
  .line 156
    invoke-direct { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->initHandleMovement()V
  .line 157
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->viewProvider:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleOffset()I
    move-result p1
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleOffset:I
  .line 159
    invoke-direct { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->applyStyling()V
  .line 161
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->isInEditMode()Z
    move-result p1
    if-nez p1, :L0
  .line 163
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->scrollListener:Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;
    iget-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1, p2 }, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->updateHandlePosition(Landroidx/recyclerview/widget/RecyclerView;)V
  :L0
    return-void
.end method

.method public setBubbleColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 2
  .line 118
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleColor:I
  .line 119
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->invalidate()V
    return-void
.end method

.method public setBubbleTextAppearance(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "textAppearanceResourceId"
    }
  .end annotation
  .registers 2
  .line 138
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextAppearance:I
  .line 139
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->invalidate()V
    return-void
.end method

.method public setHandleColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 2
  .line 128
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handleColor:I
  .line 129
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->invalidate()V
    return-void
.end method

.method public setOrientation(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "orientation"
    }
  .end annotation
  .registers 2
  .line 106
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->scrollerOrientation:I
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 109
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
    return-void
.end method

.method public setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "recyclerView"
    }
  .end annotation
  .registers 3
  .line 78
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 79
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    instance-of v0, v0, Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
    if-eqz v0, :L0
  .line 80
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    check-cast v0, Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
    iput-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->titleProvider:Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
  :L0
  .line 81
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->scrollListener:Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .line 82
    invoke-direct { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->invalidateVisibility()V
  .line 83
    new-instance v0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$1;
    invoke-direct { v0, p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller$1;-><init>(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V
    return-void
.end method

.method setScrollerPosition(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "relativePos"
    }
  .end annotation
  .registers 7
  .line 253
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->isVertical()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
  .line 254
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubble:Landroid/view/View;
  .line 256
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getHeight()I
    move-result v2
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubble:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getHeight()I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v2, v2
  .line 257
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getHeight()I
    move-result v3
    iget-object v4, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getHeight()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    mul-float/2addr v3, p1
    iget v4, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleOffset:I
    int-to-float v4, v4
    add-float/2addr v3, v4
  .line 254
    invoke-static { v1, v2, v3 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getValueInRange(FFF)F
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setY(F)V
  .line 259
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
  .line 261
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getHeight()I
    move-result v2
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getHeight()I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v2, v2
  .line 262
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getHeight()I
    move-result v3
    iget-object v4, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getHeight()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    mul-float/2addr p1, v3
  .line 259
    invoke-static { v1, v2, p1 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getValueInRange(FFF)F
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setY(F)V
    goto :L1
  :L0
  .line 265
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubble:Landroid/view/View;
  .line 267
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubble:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getWidth()I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v2, v2
  .line 268
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getWidth()I
    move-result v3
    iget-object v4, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    mul-float/2addr v3, p1
    iget v4, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleOffset:I
    int-to-float v4, v4
    add-float/2addr v3, v4
  .line 265
    invoke-static { v1, v2, v3 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getValueInRange(FFF)F
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setX(F)V
  .line 270
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
  .line 272
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getWidth()I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v2, v2
  .line 273
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getWidth()I
    move-result v3
    iget-object v4, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    mul-float/2addr p1, v3
  .line 270
    invoke-static { v1, v2, p1 }, Lcom/futuremind/recyclerviewfastscroll/Utils;->getValueInRange(FFF)F
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setX(F)V
  :L1
    return-void
.end method

.method public setViewProvider(Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "viewProvider"
    }
  .end annotation
  .registers 3
  .line 296
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->removeAllViews()V
  .line 297
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->viewProvider:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
  .line 298
    invoke-virtual { p1, p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->setFastScroller(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
  .line 299
    invoke-virtual { p1, p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->provideBubbleView(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubble:Landroid/view/View;
  .line 300
    invoke-virtual { p1, p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->provideHandleView(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
  .line 301
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->provideBubbleTextView()Landroid/widget/TextView;
    move-result-object p1
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubbleTextView:Landroid/widget/TextView;
  .line 302
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->bubble:Landroid/view/View;
    invoke-virtual { p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->addView(Landroid/view/View;)V
  .line 303
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    invoke-virtual { p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->addView(Landroid/view/View;)V
    return-void
.end method

.method public setVisibility(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "visibility"
    }
  .end annotation
  .registers 2
  .line 217
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->maxVisibility:I
  .line 218
    invoke-direct { p0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->invalidateVisibility()V
    return-void
.end method

.method shouldUpdateHandlePosition()Z
  .registers 2
  .line 283
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->handle:Landroid/view/View;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->manuallyChangingPosition:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
