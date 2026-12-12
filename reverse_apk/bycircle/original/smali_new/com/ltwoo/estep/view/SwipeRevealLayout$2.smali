.class Lcom/ltwoo/estep/view/SwipeRevealLayout$2;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "SwipeRevealLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/SwipeRevealLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;

.method constructor <init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 862
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-direct { p0 }, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V
    return-void
.end method

.method private getSlideOffset()F
  .registers 3
  .line 1038
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L4
    const/4 v1, 2
    if-eq v0, v1, :L3
    const/4 v1, 4
    if-eq v0, v1, :L2
    const/16 v1, 8
    if-eq v0, v1, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 1049
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  :L1
    int-to-float v1, v1
    div-float/2addr v0, v1
    return v0
  :L2
  .line 1046
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    goto :L1
  :L3
  .line 1043
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    goto :L1
  :L4
  .line 1040
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    goto :L1
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "child",
      "left",
      "dx"
    }
  .end annotation
  .registers 5
  .line 896
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p3
    const/4 v0, 1
    if-eq p3, v0, :L1
    const/4 v0, 2
    if-eq p3, v0, :L0
  .line 910
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p1
    return p1
  :L0
  .line 898
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p1
    iget p1, p1, Landroid/graphics/Rect;->left:I
  .line 899
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iget-object p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->left:I
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p3
  .line 900
    invoke-virtual { p3 }, Landroid/view/View;->getWidth()I
    move-result p3
    sub-int/2addr p2, p3
  .line 898
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    return p1
  :L1
  .line 904
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p1
    iget p1, p1, Landroid/graphics/Rect;->left:I
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p3
  .line 905
    invoke-virtual { p3 }, Landroid/view/View;->getWidth()I
    move-result p3
    add-int/2addr p1, p3
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iget-object p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->left:I
  .line 904
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "child",
      "top",
      "dy"
    }
  .end annotation
  .registers 5
  .line 876
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p3
    const/4 v0, 4
    if-eq p3, v0, :L1
    const/16 v0, 8
    if-eq p3, v0, :L0
  .line 890
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    return p1
  :L0
  .line 884
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p1
    iget p1, p1, Landroid/graphics/Rect;->top:I
  .line 885
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iget-object p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p3
  .line 886
    invoke-virtual { p3 }, Landroid/view/View;->getHeight()I
    move-result p3
    sub-int/2addr p2, p3
  .line 884
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    return p1
  :L1
  .line 878
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p1
    iget p1, p1, Landroid/graphics/Rect;->top:I
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p3
  .line 879
    invoke-virtual { p3 }, Landroid/view/View;->getHeight()I
    move-result p3
    add-int/2addr p1, p3
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iget-object p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
  .line 878
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    return p1
.end method

.method public onEdgeDragStarted(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "edgeFlags",
      "pointerId"
    }
  .end annotation
  .registers 11
  .line 985
    invoke-super { p0, p1, p2 }, Landroidx/customview/widget/ViewDragHelper$Callback;->onEdgeDragStarted(II)V
  .line 987
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmLockDrag(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L8
  :L0
  .line 991
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v0
    const/4 v1, 2
    const/4 v2, 0
    const/4 v3, 1
    if-ne v0, v1, :L1
    if-ne p1, v3, :L1
    move v0, v3
    goto :L2
  :L1
    move v0, v2
  :L2
  .line 994
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v4
    if-ne v4, v3, :L3
    if-ne p1, v1, :L3
    move v1, v3
    goto :L4
  :L3
    move v1, v2
  :L4
  .line 997
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v4
    const/4 v5, 4
    const/16 v6, 8
    if-ne v4, v6, :L5
    if-ne p1, v5, :L5
    move v4, v3
    goto :L6
  :L5
    move v4, v2
  :L6
  .line 1000
    iget-object v7, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v7 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v7
    if-ne v7, v5, :L7
    if-ne p1, v6, :L7
    move v2, v3
  :L7
    if-nez v0, :L9
    if-nez v1, :L9
    if-nez v4, :L9
    if-eqz v2, :L8
    goto :L9
  :L8
    return-void
  :L9
  .line 1004
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragHelper(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object p1
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0, p2 }, Landroidx/customview/widget/ViewDragHelper;->captureChildView(Landroid/view/View;I)V
    return-void
.end method

.method public onViewDragStateChanged(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "state"
    }
  .end annotation
  .registers 6
  .line 1058
    invoke-super { p0, p1 }, Landroidx/customview/widget/ViewDragHelper$Callback;->onViewDragStateChanged(I)V
  .line 1059
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v0
    const/4 v1, 1
    if-eqz p1, :L1
    if-eq p1, v1, :L0
    goto :L6
  :L0
  .line 1063
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    const/4 v1, 4
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
    goto :L6
  :L1
  .line 1069
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p1
    const/4 v2, 0
    const/4 v3, 2
    if-eq p1, v1, :L4
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p1
    if-ne p1, v3, :L2
    goto :L4
  :L2
  .line 1079
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    if-ne p1, v1, :L3
  .line 1080
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
    goto :L6
  :L3
  .line 1082
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1, v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
    goto :L6
  :L4
  .line 1070
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p1
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    if-ne p1, v1, :L5
  .line 1071
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
    goto :L6
  :L5
  .line 1073
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1, v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
  :L6
  .line 1088
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragStateChangeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
    move-result-object p1
    if-eqz p1, :L7
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmAborted(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Z
    move-result p1
    if-nez p1, :L7
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p1
    if-eq v0, p1, :L7
  .line 1089
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragStateChangeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
    move-result-object p1
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v0
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;->onDragStateChanged(I)V
  :L7
    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "changedView",
      "left",
      "top",
      "dx",
      "dy"
    }
  .end annotation
  .registers 7
  .line 1010
    invoke-super/range { p0 .. p5 }, Landroidx/customview/widget/ViewDragHelper$Callback;->onViewPositionChanged(Landroid/view/View;IIII)V
    move-object p1, p0
  .line 1011
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMode(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p2
    const/4 p3, 1
    if-ne p2, p3, :L2
  .line 1012
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p2
    if-eq p2, p3, :L1
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p2
    const/4 v0, 2
    if-ne p2, v0, :L0
    goto :L1
  :L0
  .line 1015
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, p5 }, Landroid/view/View;->offsetTopAndBottom(I)V
    goto :L2
  :L1
  .line 1013
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, p4 }, Landroid/view/View;->offsetLeftAndRight(I)V
  :L2
  .line 1019
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/View;->getLeft()I
    move-result p2
    iget-object p4, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmLastMainLeft(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p4
    if-ne p2, p4, :L4
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p2
    iget-object p4, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmLastMainTop(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p4
    if-eq p2, p4, :L3
    goto :L4
  :L3
    const/4 p3, 0
  :L4
  .line 1020
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSwipeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
    move-result-object p2
    if-eqz p2, :L7
    if-eqz p3, :L7
  .line 1021
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/View;->getLeft()I
    move-result p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p3
    iget p3, p3, Landroid/graphics/Rect;->left:I
    if-ne p2, p3, :L5
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p3
    iget p3, p3, Landroid/graphics/Rect;->top:I
    if-ne p2, p3, :L5
  .line 1022
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSwipeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
    move-result-object p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-interface { p2, p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;->onClosed(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    goto :L7
  :L5
  .line 1024
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/View;->getLeft()I
    move-result p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainOpen(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p3
    iget p3, p3, Landroid/graphics/Rect;->left:I
    if-ne p2, p3, :L6
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmRectMainOpen(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
    move-result-object p3
    iget p3, p3, Landroid/graphics/Rect;->top:I
    if-ne p2, p3, :L6
  .line 1025
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSwipeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
    move-result-object p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-interface { p2, p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;->onOpened(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    goto :L7
  :L6
  .line 1028
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmSwipeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
    move-result-object p2
    iget-object p3, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->getSlideOffset()F
    move-result p4
    invoke-interface { p2, p3, p4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;->onSlide(Lcom/ltwoo/estep/view/SwipeRevealLayout;F)V
  :L7
  .line 1032
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p3
    invoke-virtual { p3 }, Landroid/view/View;->getLeft()I
    move-result p3
    invoke-static { p2, p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmLastMainLeft(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
  .line 1033
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p3
    invoke-virtual { p3 }, Landroid/view/View;->getTop()I
    move-result p3
    invoke-static { p2, p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmLastMainTop(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
  .line 1034
    iget-object p2, p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p2 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "releasedChild",
      "xvel",
      "yvel"
    }
  .end annotation
  .registers 10
  .line 916
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    float-to-int p2, p2
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mpxToDp(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)I
    move-result p1
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMinFlingVelocity(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-lt p1, v0, :L0
    move p1, v2
    goto :L1
  :L0
    move p1, v1
  :L1
  .line 917
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mpxToDp(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)I
    move-result p2
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMinFlingVelocity(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v0
    neg-int v0, v0
    if-gt p2, v0, :L2
    move p2, v2
    goto :L3
  :L2
    move p2, v1
  :L3
  .line 918
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    float-to-int p3, p3
    invoke-static { v0, p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mpxToDp(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)I
    move-result v0
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMinFlingVelocity(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v3
    neg-int v3, v3
    if-gt v0, v3, :L4
    move v0, v2
    goto :L5
  :L4
    move v0, v1
  :L5
  .line 919
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v3, p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mpxToDp(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)I
    move-result p3
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMinFlingVelocity(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v3
    if-lt p3, v3, :L6
    move v1, v2
  :L6
  .line 921
    iget-object p3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mgetHalfwayPivotHorizontal(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p3
  .line 922
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mgetHalfwayPivotVertical(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v3
  .line 924
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result v4
    if-eq v4, v2, :L19
    const/4 v5, 2
    if-eq v4, v5, :L15
    const/4 p1, 4
    if-eq v4, p1, :L11
    const/16 p1, 8
    if-eq v4, p1, :L7
    return-void
  :L7
    if-eqz v0, :L8
  .line 969
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L8
    if-eqz v1, :L9
  .line 971
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L9
  .line 973
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getBottom()I
    move-result p1
    if-ge p1, v3, :L10
  .line 974
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L10
  .line 976
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L11
    if-eqz v0, :L12
  .line 955
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L12
    if-eqz v1, :L13
  .line 957
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L13
  .line 959
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    if-ge p1, v3, :L14
  .line 960
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L14
  .line 962
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L15
    if-eqz p1, :L16
  .line 927
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L16
    if-eqz p2, :L17
  .line 929
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L17
  .line 931
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getRight()I
    move-result p1
    if-ge p1, p3, :L18
  .line 932
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L18
  .line 934
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L19
    if-eqz p1, :L20
  .line 941
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
  :L20
    if-eqz p2, :L21
  .line 943
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L21
  .line 945
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p1
    if-ge p1, p3, :L22
  .line 946
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
    return-void
  :L22
  .line 948
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "child",
      "pointerId"
    }
  .end annotation
  .registers 5
  .line 865
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmAborted(Lcom/ltwoo/estep/view/SwipeRevealLayout;Z)V
  .line 867
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmLockDrag(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Z
    move-result p1
    if-eqz p1, :L0
    return v0
  :L0
  .line 870
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmDragHelper(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object p1
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { p1, v1, p2 }, Landroidx/customview/widget/ViewDragHelper;->captureChildView(Landroid/view/View;I)V
    return v0
.end method
