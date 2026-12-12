.class Lcom/ashokvarma/bottomnavigation/BadgeTextView;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "BadgeTextView.java"

.field private mAreDimensOverridden:Z

.field private mDesiredHeight:I

.field private mDesiredWidth:I

.field private mShapeBadgeItem:Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 26
    invoke-direct { p0, p1, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 30
    invoke-direct { p0, p1, p2, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 34
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/16 p1, 100
  .line 22
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredWidth:I
  .line 23
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredHeight:I
  .line 35
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->init()V
    return-void
.end method

.method private init()V
  .registers 1
    return-void
.end method

.method clearPrevious()V
  .registers 2
    const/4 v0, 0
  .line 46
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mAreDimensOverridden:Z
    const/4 v0, 0
  .line 47
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mShapeBadgeItem:Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 3
  .line 82
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V
  .line 83
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mShapeBadgeItem:Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
    if-eqz v0, :L0
  .line 84
    invoke-virtual { v0, p1 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->draw(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method

.method protected onMeasure(II)V
  .registers 7
  .line 93
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mAreDimensOverridden:Z
    if-eqz v0, :L6
  .line 94
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 95
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 96
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 97
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
    const/high16 v2, -32768
    const/high16 v3, 16384
    if-ne v0, v3, :L0
    goto :L2
  :L0
    if-ne v0, v2, :L1
  .line 108
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredWidth:I
    invoke-static { v0, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    goto :L2
  :L1
  .line 111
    iget p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredWidth:I
  :L2
    if-ne v1, v3, :L3
    goto :L5
  :L3
    if-ne v1, v2, :L4
  .line 120
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredHeight:I
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    goto :L5
  :L4
  .line 123
    iget p2, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredHeight:I
  :L5
  .line 127
    invoke-virtual { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setMeasuredDimension(II)V
    goto :L7
  :L6
  .line 129
    invoke-super { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatTextView;->onMeasure(II)V
  :L7
    return-void
.end method

.method recallOnDraw()V
  .registers 1
  .line 74
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->invalidate()V
    return-void
.end method

.method setDimens(II)V
  .registers 4
    const/4 v0, 1
  .line 64
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mAreDimensOverridden:Z
  .line 65
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredWidth:I
  .line 66
    iput p2, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mDesiredHeight:I
  .line 67
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->requestLayout()V
    return-void
.end method

.method setShapeBadgeItem(Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;)V
  .registers 2
  .line 54
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->mShapeBadgeItem:Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
    return-void
.end method
