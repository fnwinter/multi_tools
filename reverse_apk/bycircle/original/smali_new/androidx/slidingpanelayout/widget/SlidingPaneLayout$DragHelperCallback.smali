.class Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "DragHelperCallback"
.end annotation

.field final synthetic this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;

.method constructor <init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout;)V
  .registers 2
  .line 1515
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-direct { p0 }, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V
    return-void
.end method

.method private isDraggable()Z
  .registers 5
  .line 1622
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-boolean v0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mIsUnableToDrag:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 1625
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getLockMode()I
    move-result v0
    const/4 v2, 3
    if-ne v0, v2, :L1
    return v1
  :L1
  .line 1628
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isOpen()Z
    move-result v0
    const/4 v2, 1
    if-eqz v0, :L2
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getLockMode()I
    move-result v0
    if-ne v0, v2, :L2
    return v1
  :L2
  .line 1631
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isOpen()Z
    move-result v0
    if-nez v0, :L3
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getLockMode()I
    move-result v0
    const/4 v3, 2
    if-ne v0, v3, :L3
    return v1
  :L3
    return v2
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
  .registers 5
  .line 1583
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 1585
    iget-object p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p3 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result p3
    if-eqz p3, :L0
  .line 1586
    iget-object p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p3 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result p3
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
  .line 1587
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v0
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr v0, p1
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    add-int/2addr v0, p1
    sub-int/2addr p3, v0
  .line 1588
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    sub-int p1, p3, p1
  .line 1589
    invoke-static { p2, p3 }, Ljava/lang/Math;->min(II)I
    move-result p2
    invoke-static { p2, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    return p1
  :L0
  .line 1591
    iget-object p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p3 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result p3
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    add-int/2addr p3, p1
  .line 1592
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    add-int/2addr p1, p3
  .line 1593
    invoke-static { p2, p3 }, Ljava/lang/Math;->max(II)I
    move-result p2
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
  .registers 4
  .line 1602
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    return p1
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
  .registers 2
  .line 1577
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    return p1
.end method

.method public onEdgeDragStarted(II)V
  .registers 4
  .line 1615
    invoke-direct { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->isDraggable()Z
    move-result p1
    if-nez p1, :L0
    return-void
  :L0
  .line 1618
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object v0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1, v0, p2 }, Landroidx/customview/widget/ViewDragHelper;->captureChildView(Landroid/view/View;I)V
    return-void
.end method

.method public onEdgeTouched(II)V
  .registers 4
  .line 1607
    invoke-direct { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->isDraggable()Z
    move-result p1
    if-nez p1, :L0
    return-void
  :L0
  .line 1610
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object v0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1, v0, p2 }, Landroidx/customview/widget/ViewDragHelper;->captureChildView(Landroid/view/View;I)V
    return-void
.end method

.method public onViewCaptured(Landroid/view/View;I)V
  .registers 3
  .line 1544
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setAllChildrenVisible()V
    return-void
.end method

.method public onViewDragStateChanged(I)V
  .registers 3
  .line 1529
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroidx/customview/widget/ViewDragHelper;->getViewDragState()I
    move-result p1
    if-nez p1, :L1
  .line 1530
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    const/high16 v0, 16256
    cmpl-float p1, p1, v0
    if-nez p1, :L0
  .line 1531
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->updateObscuredViewsVisibility(Landroid/view/View;)V
  .line 1532
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->dispatchOnPanelClosed(Landroid/view/View;)V
  .line 1533
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    const/4 v0, 0
    iput-boolean v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
    return-void
  :L0
  .line 1535
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->dispatchOnPanelOpened(Landroid/view/View;)V
  .line 1536
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    const/4 v0, 1
    iput-boolean v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  :L1
    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
  .registers 6
  .line 1549
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p1, p2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->onPanelDragged(I)V
  .line 1550
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->invalidate()V
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
  .registers 7
  .line 1555
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p3
    check-cast p3, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 1558
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v0
    const/high16 v1, 16128
    const/4 v2, 0
    if-eqz v0, :L2
  .line 1559
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v0
    iget p3, p3, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr v0, p3
    cmpg-float p3, p2, v2
    if-ltz p3, :L0
    cmpl-float p2, p2, v2
    if-nez p2, :L1
  .line 1560
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p2, p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    cmpl-float p2, p2, v1
    if-lez p2, :L1
  :L0
  .line 1561
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p2, p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    add-int/2addr v0, p2
  :L1
  .line 1563
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p2, p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getWidth()I
    move-result p2
  .line 1564
    iget-object p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p3 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result p3
    sub-int/2addr p3, v0
    sub-int/2addr p3, p2
    goto :L4
  :L2
  .line 1566
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v0
    iget p3, p3, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    add-int/2addr p3, v0
    cmpl-float p2, p2, v2
    if-gtz p2, :L3
    if-nez p2, :L4
  .line 1567
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p2, p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    cmpl-float p2, p2, v1
    if-lez p2, :L4
  :L3
  .line 1568
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget p2, p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    add-int/2addr p3, p2
  :L4
  .line 1571
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iget-object p2, p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    invoke-virtual { p2, p3, p1 }, Landroidx/customview/widget/ViewDragHelper;->settleCapturedViewAt(II)Z
  .line 1572
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->invalidate()V
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
  .registers 3
  .line 1520
    invoke-direct { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;->isDraggable()Z
    move-result p2
    if-nez p2, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1524
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    iget-boolean p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->slideable:Z
    return p1
.end method
