.class Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "BottomSheetBehavior.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

.field private viewCapturedMillis:J

.method constructor <init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1900
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-direct { p0 }, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V
    return-void
.end method

.method private releasedLow(Landroid/view/View;)Z
  .registers 4
  .line 1938
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result v1
    add-int/2addr v0, v1
    div-int/lit8 v0, v0, 2
    if-le p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
  .registers 4
  .line 2044
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p1
    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
  .registers 4
  .line 2039
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p3
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->getViewVerticalDragRange(Landroid/view/View;)I
    move-result p1
    invoke-static { p2, p3, p1 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result p1
    return p1
.end method

.method public getViewVerticalDragRange(Landroid/view/View;)I
  .registers 2
  .line 2049
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1600(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p1
    if-eqz p1, :L0
  .line 2050
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    return p1
  :L0
  .line 2052
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    return p1
.end method

.method public onViewDragStateChanged(I)V
  .registers 3
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 1931
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1300(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p1
    if-eqz p1, :L0
  .line 1932
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
  :L0
    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
  .registers 6
  .line 1926
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p1, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dispatchOnSlide(I)V
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
  .registers 11
    const/4 v0, 0
    cmpg-float v1, p3, v0
    const/4 v2, 6
    const/4 v3, 3
    const/4 v4, 4
    if-gez v1, :L3
  .line 1945
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p2
    if-eqz p2, :L1
  :L0
    move v2, v3
    goto/16 :L16
  :L1
  .line 1948
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
  .line 1949
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->viewCapturedMillis:J
    sub-long/2addr v0, v5
  .line 1951
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipHalfExpandedStateWhenDragging()Z
    move-result p3
    if-eqz p3, :L2
    int-to-float p2, p2
    const/high16 p3, 17096
    mul-float/2addr p2, p3
  .line 1952
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    int-to-float p3, p3
    div-float/2addr p2, p3
  .line 1954
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p3, v0, v1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldExpandOnUpwardDrag(JF)Z
    move-result p2
    if-eqz p2, :L10
    goto :L0
  :L2
  .line 1960
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    if-le p2, p3, :L0
    goto/16 :L16
  :L3
  .line 1967
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-boolean v1, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz v1, :L8
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { v1, p1, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldHide(Landroid/view/View;F)Z
    move-result v1
    if-eqz v1, :L8
  .line 1970
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpg-float p2, p2, v0
    if-gez p2, :L4
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1500(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)I
    move-result p2
    int-to-float p2, p2
    cmpl-float p2, p3, p2
    if-gtz p2, :L5
  :L4
  .line 1971
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->releasedLow(Landroid/view/View;)Z
    move-result p2
    if-eqz p2, :L6
  :L5
    const/4 v2, 5
    goto/16 :L16
  :L6
  .line 1973
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p2
    if-eqz p2, :L7
    goto :L0
  :L7
  .line 1975
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p3
    sub-int/2addr p2, p3
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
  .line 1976
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p3
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    sub-int/2addr p3, v0
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p3
    if-ge p2, p3, :L16
    goto/16 :L0
  :L8
    cmpl-float v0, p3, v0
    if-eqz v0, :L12
  .line 1981
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result p3
    cmpl-float p2, p2, p3
    if-lez p2, :L9
    goto :L12
  :L9
  .line 2017
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p2
    if-eqz p2, :L11
  :L10
    move v2, v4
    goto/16 :L16
  :L11
  .line 2021
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
  .line 2022
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    sub-int p3, p2, p3
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p3
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p2, v0
  .line 2023
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    if-ge p3, p2, :L10
  .line 2024
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipHalfExpandedStateWhenDragging()Z
    move-result p2
    if-eqz p2, :L16
    goto :L10
  :L12
  .line 1984
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
  .line 1985
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-static { p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p3
    if-eqz p3, :L13
  .line 1986
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContentsOffset:I
    sub-int p3, p2, p3
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p3
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p2, v0
  .line 1987
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    if-ge p3, p2, :L10
    goto/16 :L0
  :L13
  .line 1993
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    if-ge p2, p3, :L15
  .line 1994
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int p3, p2, p3
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p3
    if-ge p2, p3, :L14
    goto/16 :L0
  :L14
  .line 1997
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipHalfExpandedStateWhenDragging()Z
    move-result p2
    if-eqz p2, :L16
    goto :L10
  :L15
  .line 2004
    iget-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget p3, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    sub-int p3, p2, p3
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p3
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p2, v0
  .line 2005
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    if-ge p3, p2, :L10
  .line 2006
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipHalfExpandedStateWhenDragging()Z
    move-result p2
    if-eqz p2, :L16
    goto/16 :L10
  :L16
  .line 2034
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipSmoothAnimation()Z
    move-result p3
    invoke-static { p2, p1, v2, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$100(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Landroid/view/View;IZ)V
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
  .registers 8
  .line 1906
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L0
    return v1
  :L0
  .line 1909
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-boolean v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->touchingScrollingChild:Z
    if-eqz v0, :L1
    return v1
  :L1
  .line 1912
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v3, 3
    if-ne v0, v3, :L4
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->activePointerId:I
    if-ne v0, p2, :L4
  .line 1913
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object p2, p2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    if-eqz p2, :L2
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object p2, p2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/view/View;
    goto :L3
  :L2
    const/4 p2, 0
  :L3
    if-eqz p2, :L4
    const/4 v0, -1
  .line 1914
    invoke-virtual { p2, v0 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result p2
    if-eqz p2, :L4
    return v1
  :L4
  .line 1919
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v3
    iput-wide v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->viewCapturedMillis:J
  .line 1920
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object p2, p2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz p2, :L5
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object p2, p2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p2
    if-ne p2, p1, :L5
    move v1, v2
  :L5
    return v1
.end method
