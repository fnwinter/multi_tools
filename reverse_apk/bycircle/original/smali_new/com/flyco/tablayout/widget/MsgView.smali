.class public Lcom/flyco/tablayout/widget/MsgView;
.super Landroid/widget/TextView;
.source "MsgView.java"

.field private backgroundColor:I

.field private context:Landroid/content/Context;

.field private cornerRadius:I

.field private gd_background:Landroid/graphics/drawable/GradientDrawable;

.field private isRadiusHalfHeight:Z

.field private isWidthHeightEqual:Z

.field private strokeColor:I

.field private strokeWidth:I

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
  .line 26
    invoke-direct { p0, p1, v0 }, Lcom/flyco/tablayout/widget/MsgView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .line 30
    invoke-direct { p0, p1, p2, v0 }, Lcom/flyco/tablayout/widget/MsgView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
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
  .line 34
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 17
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { p3 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    iput-object p3, p0, Lcom/flyco/tablayout/widget/MsgView;->gd_background:Landroid/graphics/drawable/GradientDrawable;
  .line 35
    iput-object p1, p0, Lcom/flyco/tablayout/widget/MsgView;->context:Landroid/content/Context;
  .line 36
    invoke-direct { p0, p1, p2 }, Lcom/flyco/tablayout/widget/MsgView;->obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .line 40
    sget-object v0, Lcom/flyco/tablayout/R$styleable;->MsgView:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 41
    sget p2, Lcom/flyco/tablayout/R$styleable;->MsgView_mv_backgroundColor:I
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/flyco/tablayout/widget/MsgView;->backgroundColor:I
  .line 42
    sget p2, Lcom/flyco/tablayout/R$styleable;->MsgView_mv_cornerRadius:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/flyco/tablayout/widget/MsgView;->cornerRadius:I
  .line 43
    sget p2, Lcom/flyco/tablayout/R$styleable;->MsgView_mv_strokeWidth:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeWidth:I
  .line 44
    sget p2, Lcom/flyco/tablayout/R$styleable;->MsgView_mv_strokeColor:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeColor:I
  .line 45
    sget p2, Lcom/flyco/tablayout/R$styleable;->MsgView_mv_isRadiusHalfHeight:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/flyco/tablayout/widget/MsgView;->isRadiusHalfHeight:Z
  .line 46
    sget p2, Lcom/flyco/tablayout/R$styleable;->MsgView_mv_isWidthHeightEqual:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/flyco/tablayout/widget/MsgView;->isWidthHeightEqual:Z
  .line 48
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private setDrawable(Landroid/graphics/drawable/GradientDrawable;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "gd",
      "color",
      "strokeColor"
    }
  .end annotation
  .registers 4
  .line 139
    invoke-virtual { p1, p2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 140
    iget p2, p0, Lcom/flyco/tablayout/widget/MsgView;->cornerRadius:I
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 141
    iget p2, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeWidth:I
    invoke-virtual { p1, p2, p3 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    return-void
.end method

.method protected dp2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dp"
    }
  .end annotation
  .registers 3
  .line 129
    iget-object v0, p0, Lcom/flyco/tablayout/widget/MsgView;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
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

.method public getBackgroundColor()I
  .registers 2
  .line 105
    iget v0, p0, Lcom/flyco/tablayout/widget/MsgView;->backgroundColor:I
    return v0
.end method

.method public getCornerRadius()I
  .registers 2
  .line 109
    iget v0, p0, Lcom/flyco/tablayout/widget/MsgView;->cornerRadius:I
    return v0
.end method

.method public getStrokeColor()I
  .registers 2
  .line 117
    iget v0, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeColor:I
    return v0
.end method

.method public getStrokeWidth()I
  .registers 2
  .line 113
    iget v0, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeWidth:I
    return v0
.end method

.method public isRadiusHalfHeight()Z
  .registers 2
  .line 121
    iget-boolean v0, p0, Lcom/flyco/tablayout/widget/MsgView;->isRadiusHalfHeight:Z
    return v0
.end method

.method public isWidthHeightEqual()Z
  .registers 2
  .line 125
    iget-boolean v0, p0, Lcom/flyco/tablayout/widget/MsgView;->isWidthHeightEqual:Z
    return v0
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
      "left",
      "top",
      "right",
      "bottom"
    }
  .end annotation
  .registers 6
  .line 65
    invoke-super/range { p0 .. p5 }, Landroid/widget/TextView;->onLayout(ZIIII)V
    move-object p1, p0
  .line 66
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->isRadiusHalfHeight()Z
    move-result p2
    if-eqz p2, :L0
  .line 67
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getHeight()I
    move-result p2
    div-int/lit8 p2, p2, 2
    invoke-virtual { p0, p2 }, Lcom/flyco/tablayout/widget/MsgView;->setCornerRadius(I)V
    return-void
  :L0
  .line 69
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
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
  .registers 4
  .line 53
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->isWidthHeightEqual()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getWidth()I
    move-result v0
    if-lez v0, :L0
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getHeight()I
    move-result v0
    if-lez v0, :L0
  .line 54
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getWidth()I
    move-result p1
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getHeight()I
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    const/high16 p2, 16384
  .line 55
    invoke-static { p1, p2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  .line 56
    invoke-super { p0, p1, p1 }, Landroid/widget/TextView;->onMeasure(II)V
    return-void
  :L0
  .line 60
    invoke-super { p0, p1, p2 }, Landroid/widget/TextView;->onMeasure(II)V
    return-void
.end method

.method public setBackgroundColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 75
    iput p1, p0, Lcom/flyco/tablayout/widget/MsgView;->backgroundColor:I
  .line 76
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
.end method

.method public setBgSelector()V
  .registers 5
  .line 145
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 147
    iget-object v1, p0, Lcom/flyco/tablayout/widget/MsgView;->gd_background:Landroid/graphics/drawable/GradientDrawable;
    iget v2, p0, Lcom/flyco/tablayout/widget/MsgView;->backgroundColor:I
    iget v3, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeColor:I
    invoke-direct { p0, v1, v2, v3 }, Lcom/flyco/tablayout/widget/MsgView;->setDrawable(Landroid/graphics/drawable/GradientDrawable;II)V
    const v1, -16842919
  .line 148
    filled-new-array { v1 }, [I
    move-result-object v1
    iget-object v2, p0, Lcom/flyco/tablayout/widget/MsgView;->gd_background:Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 151
    invoke-virtual { p0, v0 }, Lcom/flyco/tablayout/widget/MsgView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setCornerRadius(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cornerRadius"
    }
  .end annotation
  .registers 2
    int-to-float p1, p1
  .line 80
    invoke-virtual { p0, p1 }, Lcom/flyco/tablayout/widget/MsgView;->dp2px(F)I
    move-result p1
    iput p1, p0, Lcom/flyco/tablayout/widget/MsgView;->cornerRadius:I
  .line 81
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
.end method

.method public setIsRadiusHalfHeight(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "isRadiusHalfHeight"
    }
  .end annotation
  .registers 2
  .line 95
    iput-boolean p1, p0, Lcom/flyco/tablayout/widget/MsgView;->isRadiusHalfHeight:Z
  .line 96
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
.end method

.method public setIsWidthHeightEqual(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "isWidthHeightEqual"
    }
  .end annotation
  .registers 2
  .line 100
    iput-boolean p1, p0, Lcom/flyco/tablayout/widget/MsgView;->isWidthHeightEqual:Z
  .line 101
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
.end method

.method public setStrokeColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "strokeColor"
    }
  .end annotation
  .registers 2
  .line 90
    iput p1, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeColor:I
  .line 91
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
.end method

.method public setStrokeWidth(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "strokeWidth"
    }
  .end annotation
  .registers 2
    int-to-float p1, p1
  .line 85
    invoke-virtual { p0, p1 }, Lcom/flyco/tablayout/widget/MsgView;->dp2px(F)I
    move-result p1
    iput p1, p0, Lcom/flyco/tablayout/widget/MsgView;->strokeWidth:I
  .line 86
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->setBgSelector()V
    return-void
.end method

.method protected sp2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sp"
    }
  .end annotation
  .registers 3
  .line 134
    iget-object v0, p0, Lcom/flyco/tablayout/widget/MsgView;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method
