.class public Lcom/ltwoo/estep/view/ViewPagerForScrollView;
.super Landroidx/viewpager/widget/ViewPager;
.source "ViewPagerForScrollView.java"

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
  .line 12
    invoke-direct { p0, p1 }, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;)V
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
  .line 16
    invoke-direct { p0, p1, p2 }, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .registers 7
    const/4 p2, 0
    move v0, p2
    move v1, v0
  :L0
  .line 23
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L2
  .line 24
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 25
    invoke-static { p2, p2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v2, p1, v3 }, Landroid/view/View;->measure(II)V
  .line 26
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    if-le v2, v1, :L1
    move v1, v2
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    const/high16 p2, 16384
  .line 32
    invoke-static { v1, p2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 34
    invoke-super { p0, p1, p2 }, Landroidx/viewpager/widget/ViewPager;->onMeasure(II)V
    return-void
.end method
