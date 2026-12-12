.class public Lcom/kongzue/dialogx/util/views/MaxLinearLayout;
.super Landroid/widget/LinearLayout;
.source "MaxLinearLayout.java"

.field private maxHeight:I

.field private maxWidth:I

.field private minHeight:I

.field private minWidth:I

.field private preWidth:I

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
  .line 32
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, -1
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->preWidth:I
    const/4 v0, 0
  .line 33
    invoke-direct { p0, p1, v0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .line 37
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, -1
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->preWidth:I
  .line 38
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .line 42
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p3, -1
  .line 70
    iput p3, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->preWidth:I
  .line 43
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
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
  .line 123
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L2
  .line 124
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 125
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getChildAt(I)Landroid/view/View;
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
  .line 48
    sget-object v0, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 49
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_maxLayoutWidth:I
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->maxWidth:I
  .line 50
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_maxLayoutHeight:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->maxHeight:I
  .line 51
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_minLayoutWidth:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minWidth:I
  .line 52
    sget p2, Lcom/kongzue/dialogx/R$styleable;->DialogXMaxLayout_minLayoutHeight:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minHeight:I
  .line 54
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  :L0
  .line 56
    iget p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minWidth:I
    if-nez p1, :L1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getMinimumWidth()I
    move-result p1
  :L1
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minWidth:I
  .line 57
    iget p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minHeight:I
    if-nez p1, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getMinimumHeight()I
    move-result p1
  :L2
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minHeight:I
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
  .line 132
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getResources()Landroid/content/res/Resources;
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
  .line 74
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 75
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 77
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
  .line 78
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 80
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->preWidth:I
    const/4 v3, -1
    if-ne v2, v3, :L0
    if-eqz p1, :L0
  .line 81
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->preWidth:I
  :L0
  .line 83
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->maxHeight:I
    if-lez v2, :L1
  .line 84
    invoke-static { p2, v2 }, Ljava/lang/Math;->max(II)I
    move-result p2
  :L1
  .line 86
    iget v2, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->maxWidth:I
    if-lez v2, :L2
  .line 87
    invoke-static { p1, v2 }, Ljava/lang/Math;->max(II)I
    move-result p1
  :L2
  .line 89
    const-string v2, "blurView"
    invoke-virtual { p0, v2 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v3
  .line 90
    invoke-direct { p0, v2 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->findViewWithoutTag(Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L11
  .line 92
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    if-nez v4, :L3
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getMeasuredWidth()I
    move-result v4
    goto :L4
  :L3
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
  :L4
  .line 93
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    if-nez v5, :L5
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getMeasuredHeight()I
    move-result v2
    goto :L6
  :L5
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
  :L6
  .line 94
    iget v5, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minWidth:I
    if-ge v4, v5, :L7
    move v4, v5
  :L7
  .line 95
    iget v5, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minHeight:I
    if-ge v2, v5, :L8
    move v2, v5
  :L8
    if-eqz v3, :L12
    const/high16 v5, 16384
    if-ne v0, v5, :L9
    move v2, p2
  :L9
    if-ne v1, v5, :L10
    move v4, p1
  :L10
  .line 103
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
  .line 104
    iput v4, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 105
    iput v2, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 106
    invoke-virtual { v3, v5 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L12
  :L11
    if-eqz v3, :L12
  .line 110
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 111
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getMeasuredWidth()I
    move-result v4
    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 112
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->getMeasuredHeight()I
    move-result v4
    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 113
    invoke-virtual { v3, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L12
  .line 117
    invoke-static { p2, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 118
    invoke-static { p1, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  .line 119
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
    return-void
.end method

.method public setMaxHeight(I)Lcom/kongzue/dialogx/util/views/MaxLinearLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxHeight"
    }
  .end annotation
  .registers 2
  .line 61
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->maxHeight:I
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxLinearLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 66
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->maxWidth:I
    return-object p0
.end method

.method public setMinimumHeight(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "minHeight"
    }
  .end annotation
  .registers 2
  .line 138
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minHeight:I
  .line 139
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
    return-void
.end method

.method public setMinimumWidth(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "minWidth"
    }
  .end annotation
  .registers 2
  .line 144
    iput p1, p0, Lcom/kongzue/dialogx/util/views/MaxLinearLayout;->minWidth:I
  .line 145
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->setMinimumWidth(I)V
    return-void
.end method
