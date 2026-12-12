.class public Landroidx/recyclerview/widget/BatchingListUpdateCallback;
.super Ljava/lang/Object;
.implements Landroidx/recyclerview/widget/ListUpdateCallback;
.source "BatchingListUpdateCallback.java"

.field private final static TYPE_ADD:I = 1

.field private final static TYPE_CHANGE:I = 3

.field private final static TYPE_NONE:I = 0

.field private final static TYPE_REMOVE:I = 2

.field mLastEventCount:I

.field mLastEventPayload:Ljava/lang/Object;

.field mLastEventPosition:I

.field mLastEventType:I

.field final mWrapped:Landroidx/recyclerview/widget/ListUpdateCallback;

.method public constructor <init>(Landroidx/recyclerview/widget/ListUpdateCallback;)V
  .registers 3
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 43
    iput v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    const/4 v0, -1
  .line 44
    iput v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
  .line 45
    iput v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    const/4 v0, 0
  .line 46
    iput-object v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPayload:Ljava/lang/Object;
  .line 49
    iput-object p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mWrapped:Landroidx/recyclerview/widget/ListUpdateCallback;
    return-void
.end method

.method public dispatchLastEvent()V
  .registers 5
  .line 58
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    if-nez v0, :L0
    return-void
  :L0
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    goto :L4
  :L1
  .line 69
    iget-object v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mWrapped:Landroidx/recyclerview/widget/ListUpdateCallback;
    iget v1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    iget v2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    iget-object v3, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPayload:Ljava/lang/Object;
    invoke-interface { v0, v1, v2, v3 }, Landroidx/recyclerview/widget/ListUpdateCallback;->onChanged(IILjava/lang/Object;)V
    goto :L4
  :L2
  .line 66
    iget-object v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mWrapped:Landroidx/recyclerview/widget/ListUpdateCallback;
    iget v1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    iget v2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    invoke-interface { v0, v1, v2 }, Landroidx/recyclerview/widget/ListUpdateCallback;->onRemoved(II)V
    goto :L4
  :L3
  .line 63
    iget-object v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mWrapped:Landroidx/recyclerview/widget/ListUpdateCallback;
    iget v1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    iget v2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    invoke-interface { v0, v1, v2 }, Landroidx/recyclerview/widget/ListUpdateCallback;->onInserted(II)V
  :L4
    const/4 v0, 0
  .line 72
    iput-object v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPayload:Ljava/lang/Object;
    const/4 v0, 0
  .line 73
    iput v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    return-void
.end method

.method public onChanged(IILjava/lang/Object;)V
  .registers 9
  .line 113
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    const/4 v1, 3
    if-ne v0, v1, :L0
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    iget v2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    add-int v3, v0, v2
    if-gt p1, v3, :L0
    add-int v3, p1, p2
    if-lt v3, v0, :L0
    iget-object v4, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPayload:Ljava/lang/Object;
    if-ne v4, p3, :L0
    add-int/2addr v2, v0
  .line 118
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
  .line 119
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iget p2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    sub-int/2addr p1, p2
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    return-void
  :L0
  .line 122
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->dispatchLastEvent()V
  .line 123
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
  .line 124
    iput p2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
  .line 125
    iput-object p3, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPayload:Ljava/lang/Object;
  .line 126
    iput v1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    return-void
.end method

.method public onInserted(II)V
  .registers 7
  .line 78
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    if-lt p1, v0, :L0
    iget v2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    add-int v3, v0, v2
    if-gt p1, v3, :L0
    add-int/2addr v2, p2
  .line 80
    iput v2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
  .line 81
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    return-void
  :L0
  .line 84
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->dispatchLastEvent()V
  .line 85
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
  .line 86
    iput p2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
  .line 87
    iput v1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    return-void
.end method

.method public onMoved(II)V
  .registers 4
  .line 106
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->dispatchLastEvent()V
  .line 107
    iget-object v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mWrapped:Landroidx/recyclerview/widget/ListUpdateCallback;
    invoke-interface { v0, p1, p2 }, Landroidx/recyclerview/widget/ListUpdateCallback;->onMoved(II)V
    return-void
.end method

.method public onRemoved(II)V
  .registers 6
  .line 92
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    if-lt v0, p1, :L0
    add-int v2, p1, p2
    if-gt v0, v2, :L0
  .line 94
    iget v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
    add-int/2addr v0, p2
    iput v0, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
  .line 95
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
    return-void
  :L0
  .line 98
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->dispatchLastEvent()V
  .line 99
    iput p1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventPosition:I
  .line 100
    iput p2, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventCount:I
  .line 101
    iput v1, p0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->mLastEventType:I
    return-void
.end method
