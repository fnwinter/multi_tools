.class public Lcom/kongzue/dialogx/util/views/PopMenuListView;
.super Landroid/widget/ListView;
.source "PopMenuListView.java"

.field private maxHeight:F

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 20
    invoke-direct { p0, p1 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V
    const/high16 p1, -16512
  .line 17
    iput p1, p0, Lcom/kongzue/dialogx/util/views/PopMenuListView;->maxHeight:F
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
  .registers 3
  .line 24
    invoke-direct { p0, p1, p2 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/high16 p1, -16512
  .line 17
    iput p1, p0, Lcom/kongzue/dialogx/util/views/PopMenuListView;->maxHeight:F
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
  .line 28
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/high16 p1, -16512
  .line 17
    iput p1, p0, Lcom/kongzue/dialogx/util/views/PopMenuListView;->maxHeight:F
    return-void
.end method

.method public getMaxHeight()F
  .registers 2
  .line 41
    iget v0, p0, Lcom/kongzue/dialogx/util/views/PopMenuListView;->maxHeight:F
    return v0
.end method

.method public isCanScroll()Z
  .registers 5
  .line 33
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getCount()I
    move-result v0
  .line 34
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getFirstVisiblePosition()I
    move-result v1
  .line 35
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getLastVisiblePosition()I
    move-result v2
    const/4 v3, 1
    if-nez v1, :L1
    add-int/2addr v2, v3
    if-eq v0, v2, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    return v3
.end method

.method protected layoutChildren()V
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 60
    invoke-super { p0 }, Landroid/widget/ListView;->layoutChildren()V
  :L1
    return-void
  :L2
  .line 62
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v0
    check-cast v0, Landroid/widget/BaseAdapter;
    invoke-virtual { v0 }, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
  .line 63
    invoke-super { p0 }, Landroid/widget/ListView;->layoutChildren()V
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
  .registers 5
  .line 50
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 51
    iget v1, p0, Lcom/kongzue/dialogx/util/views/PopMenuListView;->maxHeight:F
    int-to-float v0, v0
    cmpg-float v0, v1, v0
    if-gtz v0, :L0
    const/high16 v0, -16512
    cmpl-float v0, v1, v0
    if-lez v0, :L0
  .line 52
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Float;->intValue()I
    move-result p2
    const/high16 v0, -32768
    invoke-static { p2, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  :L0
  .line 54
    invoke-super { p0, p1, p2 }, Landroid/widget/ListView;->onMeasure(II)V
    return-void
.end method

.method public setMaxHeight(F)Lcom/kongzue/dialogx/util/views/PopMenuListView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxHeight"
    }
  .end annotation
  .registers 2
  .line 45
    iput p1, p0, Lcom/kongzue/dialogx/util/views/PopMenuListView;->maxHeight:F
    return-object p0
.end method
