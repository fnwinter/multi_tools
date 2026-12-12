.class public Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
.super Landroid/widget/RelativeLayout;
.source "MaxRelativeLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
  }
.end annotation

.field private childScrollView:Landroid/widget/ScrollView;

.field private contentView:Landroid/view/View;

.field private endAnimValue:F

.field private interceptTouch:Z

.field private lockWidth:Z

.field private maxHeight:I

.field private maxWidth:I

.field private minHeight:I

.field private minWidth:I

.field navBarHeight:I

.field navBarPaint:Landroid/graphics/Paint;

.field private onTouchListener:Landroid/view/View$OnTouchListener;

.field private onYChangedListener:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;

.field private preWidth:I

.field reInterceptTouch:Z

.field private startAnimValue:F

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
  .line 39
    invoke-direct { p0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, 1
  .line 35
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->interceptTouch:Z
    const/4 v0, 0
  .line 53
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimValue:F
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->endAnimValue:F
    const/4 v0, -1
  .line 96
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->preWidth:I
    const/4 v0, 0
  .line 40
    invoke-direct { p0, p1, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .line 44
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 1
  .line 35
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->interceptTouch:Z
    const/4 v0, 0
  .line 53
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimValue:F
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->endAnimValue:F
    const/4 v0, -1
  .line 96
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->preWidth:I
  .line 45
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 49
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p3, 1
  .line 35
    iput-boolean p3, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->interceptTouch:Z
    const/4 p3, 0
  .line 53
    iput p3, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimValue:F
    iput p3, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->endAnimValue:F
    const/4 p3, -1
  .line 96
    iput p3, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->preWidth:I
  .line 50
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;)F
  .registers 1
  .line 28
    iget p0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimValue:F
    return p0
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;)F
  .registers 1
  .line 28
    iget p0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->endAnimValue:F
    return p0
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
  .registers 1
  .line 28
    iget-object p0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->onYChangedListener:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
    return-object p0
.end method

.method private findViewWithoutTag(Ljava/lang/String;)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tag"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  :L0
  .line 154
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L2
  .line 155
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 156
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
    if-eqz p2, :L0
  .line 57
    sget-object v0, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 58
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_maxLayoutWidth:I
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxWidth:I
  .line 59
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_maxLayoutHeight:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxHeight:I
  .line 60
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_minLayoutWidth:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minWidth:I
  .line 61
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_minLayoutHeight:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minHeight:I
  .line 62
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_lockWidth:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->lockWidth:Z
  .line 63
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_interceptTouch:I
    const/4 v0, 1
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->interceptTouch:Z
  .line 65
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  :L0
  .line 67
    iget p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minWidth:I
    if-nez p1, :L1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMinimumWidth()I
    move-result p1
  :L1
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minWidth:I
  .line 68
    iget p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minHeight:I
    if-nez p1, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMinimumHeight()I
    move-result p1
  :L2
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minHeight:I
  .line 70
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->isInEditMode()Z
    move-result p1
    if-nez p1, :L3
  .line 72
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    new-instance p2, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$1;
    invoke-direct { p2, p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$1;-><init>(Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;)V
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;
  :L3
    return-void
.end method

.method public dip2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dpValue"
    }
  .end annotation
  .registers 3
  .line 177
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 3
  .line 251
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->onTouchListener:Landroid/view/View$OnTouchListener;
    if-eqz v0, :L0
  .line 252
    invoke-interface { v0, p0, p1 }, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->reInterceptTouch:Z
  :L0
  .line 254
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public getOnYChanged()Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
  .registers 2
  .line 226
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->onYChangedListener:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
    return-object v0
.end method

.method public isChildScrollViewCanScroll()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 164
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->childScrollView:Landroid/widget/ScrollView;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 165
    invoke-virtual { v0 }, Landroid/widget/ScrollView;->isEnabled()Z
    move-result v0
    if-nez v0, :L1
    return v1
  :L1
  .line 168
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->childScrollView:Landroid/widget/ScrollView;
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
  .line 170
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
  .line 171
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->childScrollView:Landroid/widget/ScrollView;
    invoke-virtual { v2 }, Landroid/widget/ScrollView;->getHeight()I
    move-result v2
    if-ge v2, v0, :L2
    const/4 v0, 1
    return v0
  :L2
    return v1
.end method

.method public isLockWidth()Z
  .registers 2
  .line 182
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->lockWidth:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 9
  .line 202
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->onDraw(Landroid/graphics/Canvas;)V
  .line 203
    iget v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->navBarHeight:I
    if-eqz v0, :L1
    sget v0, Lcom/kongzue/dialogx/DialogX;->bottomDialogNavbarColor:I
    if-eqz v0, :L1
  .line 204
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->navBarPaint:Landroid/graphics/Paint;
    if-nez v0, :L0
  .line 205
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->navBarPaint:Landroid/graphics/Paint;
  .line 206
    sget v1, Lcom/kongzue/dialogx/DialogX;->bottomDialogNavbarColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
  .line 208
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v0
    iget v1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->navBarHeight:I
    sub-int/2addr v0, v1
    int-to-float v3, v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v0
    int-to-float v4, v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v0
    int-to-float v5, v0
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->navBarPaint:Landroid/graphics/Paint;
    const/4 v2, 0
    move-object v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 2
  .line 259
    iget-boolean p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->reInterceptTouch:Z
    return p1
.end method

.method protected onMeasure(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "widthMeasureSpec",
      "heightMeasureSpec"
    }
  .end annotation
  .registers 9
  .line 100
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 101
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 103
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
  .line 104
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 106
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->preWidth:I
    const/4 v3, -1
    if-ne v2, v3, :L0
    if-eqz p1, :L0
  .line 107
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->preWidth:I
  :L0
  .line 109
    iget-boolean v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->lockWidth:Z
    if-eqz v2, :L1
  .line 110
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxWidth:I
    iget v3, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->preWidth:I
    invoke-static { p1, v3 }, Ljava/lang/Math;->min(II)I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxWidth:I
  :L1
  .line 112
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxHeight:I
    if-le p2, v2, :L2
    if-eqz v2, :L2
    move p2, v2
  :L2
  .line 115
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxWidth:I
    if-le p1, v2, :L3
    if-eqz v2, :L3
    move p1, v2
  :L3
  .line 118
    const-string v2, "blurView"
    invoke-virtual { p0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v3
  .line 119
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->contentView:Landroid/view/View;
    if-nez v4, :L4
    invoke-direct { p0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->findViewWithoutTag(Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
  :L4
    if-eqz v4, :L13
  .line 121
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    if-nez v2, :L5
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMeasuredWidth()I
    move-result v2
    goto :L6
  :L5
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
  :L6
  .line 122
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    if-nez v5, :L7
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMeasuredHeight()I
    move-result v4
    goto :L8
  :L7
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
  :L8
  .line 123
    iget v5, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minWidth:I
    if-ge v2, v5, :L9
    move v2, v5
  :L9
  .line 124
    iget v5, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->minHeight:I
    if-ge v4, v5, :L10
    move v4, v5
  :L10
    if-eqz v3, :L14
    const/high16 v5, 16384
    if-ne v0, v5, :L11
    move v4, p2
  :L11
    if-ne v1, v5, :L12
    move v2, p1
  :L12
  .line 132
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    check-cast v5, Landroid/widget/RelativeLayout$LayoutParams;
  .line 133
    iput v2, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 134
    iput v4, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 135
    invoke-virtual { v3, v5 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L14
  :L13
    if-eqz v3, :L14
  .line 139
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;
  .line 140
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMeasuredWidth()I
    move-result v4
    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 141
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMeasuredHeight()I
    move-result v4
    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 142
    invoke-virtual { v3, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L14
  .line 146
    invoke-static { p2, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 147
    invoke-static { p1, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  .line 148
    invoke-super { p0, p1, p2 }, Landroid/widget/RelativeLayout;->onMeasure(II)V
  .line 150
    sget p1, Lcom/kongzue/dialogx/R$id;->scrollView:I
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/ScrollView;
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->childScrollView:Landroid/widget/ScrollView;
    return-void
.end method

.method public setContentView(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "contentView"
    }
  .end annotation
  .registers 2
  .line 213
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->contentView:Landroid/view/View;
    return-void
.end method

.method public setLockWidth(Z)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "lockWidth"
    }
  .end annotation
  .registers 2
  .line 186
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->lockWidth:Z
    return-object p0
.end method

.method public setMaxHeight(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxHeight"
    }
  .end annotation
  .registers 2
  .line 87
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxHeight:I
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
    if-lez p1, :L0
  .line 92
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->maxWidth:I
  :L0
    return-object p0
.end method

.method public setNavBarHeight(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "height"
    }
  .end annotation
  .registers 2
  .line 196
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->navBarHeight:I
  .line 197
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->invalidate()V
    return-void
.end method

.method public setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "l"
    }
  .end annotation
  .registers 2
  .line 244
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->onTouchListener:Landroid/view/View$OnTouchListener;
    return-void
.end method

.method public setOnYChanged(Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onYChanged"
    }
  .end annotation
  .registers 2
  .line 230
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->onYChangedListener:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
    return-object p0
.end method

.method public setTranslationY(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "translationY"
    }
  .end annotation
  .registers 3
  .line 236
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->setTranslationY(F)V
  .line 237
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->onYChangedListener:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;->y(F)V
  :L0
    return-void
.end method

.method public setY(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "y"
    }
  .end annotation
  .registers 2
  .line 222
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->setY(F)V
    return-void
.end method
