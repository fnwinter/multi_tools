.class Landroidx/recyclerview/widget/OpReorderer;
.super Ljava/lang/Object;
.source "OpReorderer.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/OpReorderer$Callback;
  }
.end annotation

.field final mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;

.method constructor <init>(Landroidx/recyclerview/widget/OpReorderer$Callback;)V
  .registers 2
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    iput-object p1, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    return-void
.end method

.method private getLastMoveOutOfOrder(Ljava/util/List;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;)I"
    }
  .end annotation
  .registers 7
  .line 214
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
    const/4 v2, 0
  :L0
    if-ltz v0, :L3
  .line 215
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 216
    iget v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/16 v4, 8
    if-ne v3, v4, :L1
    if-eqz v2, :L2
    return v0
  :L1
    move v2, v1
  :L2
    add-int/lit8 v0, v0, -1
    goto :L0
  :L3
    const/4 p1, -1
    return p1
.end method

.method private swapMoveAdd(Ljava/util/List;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;I",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      "I",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ")V"
    }
  .end annotation
  .registers 9
  .line 157
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ge v0, v1, :L0
    const/4 v0, -1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 160
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ge v1, v2, :L2
    add-int/lit8 v0, v0, 1
  :L2
  .line 163
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-gt v1, v2, :L3
  .line 164
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v2
    iput v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L3
  .line 166
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-gt v1, v2, :L4
  .line 167
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v2
    iput v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L4
  .line 169
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v1, v0
    iput v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 170
    invoke-interface { p1, p2, p5 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 171
    invoke-interface { p1, p4, p3 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method private swapMoveOp(Ljava/util/List;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;II)V"
    }
  .end annotation
  .registers 11
  .line 39
    invoke-interface { p1, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    move-object v4, v0
    check-cast v4, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 40
    invoke-interface { p1, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    move-object v6, v0
    check-cast v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 41
    iget v0, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-eq v0, v1, :L0
    return-void
  :L0
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v5, p3
  .line 49
    invoke-virtual/range { v1 .. v6 }, Landroidx/recyclerview/widget/OpReorderer;->swapMoveUpdate(Ljava/util/List;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
  :L1
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v5, p3
  .line 43
    invoke-virtual/range { v1 .. v6 }, Landroidx/recyclerview/widget/OpReorderer;->swapMoveRemove(Ljava/util/List;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
  :L2
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v5, p3
  .line 46
    invoke-direct/range { v1 .. v6 }, Landroidx/recyclerview/widget/OpReorderer;->swapMoveAdd(Ljava/util/List;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
.end method

.method reorderOps(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;)V"
    }
  .end annotation
  .registers 4
  :L0
  .line 33
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/OpReorderer;->getLastMoveOutOfOrder(Ljava/util/List;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
    add-int/lit8 v1, v0, 1
  .line 34
    invoke-direct { p0, p1, v0, v1 }, Landroidx/recyclerview/widget/OpReorderer;->swapMoveOp(Ljava/util/List;II)V
    goto :L0
  :L1
    return-void
.end method

.method swapMoveRemove(Ljava/util/List;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;I",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      "I",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ")V"
    }
  .end annotation
  .registers 14
  .line 61
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    const/4 v2, 1
    const/4 v3, 0
    if-ge v0, v1, :L1
  .line 63
    iget v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ne v0, v1, :L0
    iget v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v4, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v1, v4
    if-ne v0, v1, :L0
    move v0, v3
    move v3, v2
    goto :L3
  :L0
    move v0, v3
    goto :L3
  :L1
  .line 69
    iget v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v2
    if-ne v0, v1, :L2
    iget v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v1, v4
    if-ne v0, v1, :L2
    move v0, v2
    move v3, v0
    goto :L3
  :L2
    move v0, v2
  :L3
  .line 76
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v4, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    const/4 v5, 2
    if-ge v1, v4, :L4
  .line 77
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v1, v2
    iput v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    goto :L5
  :L4
  .line 78
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v4, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v6, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v4, v6
    if-ge v1, v4, :L5
  .line 80
    iget p2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr p2, v2
    iput p2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  .line 81
    iput v5, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
  .line 82
    iput v2, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  .line 83
    iget p2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-nez p2, :L19
  .line 84
    invoke-interface { p1, p4 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 85
    iget-object p1, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    invoke-interface { p1, p5 }, Landroidx/recyclerview/widget/OpReorderer$Callback;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
  :L5
  .line 92
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    const/4 v6, 0
    if-gt v1, v4, :L6
  .line 93
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v1, v2
    iput v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    goto :L7
  :L6
  .line 94
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v7, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v4, v7
    if-ge v1, v4, :L7
  .line 95
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v4
    iget v4, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v1, v4
  .line 97
    iget-object v4, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    iget v7, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v7, v2
    invoke-interface { v4, v5, v7, v1, v6 }, Landroidx/recyclerview/widget/OpReorderer$Callback;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v6
  .line 98
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v1, v2
    iput v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L7
    if-eqz v3, :L8
  .line 103
    invoke-interface { p1, p2, p5 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 104
    invoke-interface { p1, p4 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 105
    iget-object p1, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    invoke-interface { p1, p3 }, Landroidx/recyclerview/widget/OpReorderer$Callback;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
  :L8
    if-eqz v0, :L12
    if-eqz v6, :L10
  .line 112
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-le v0, v1, :L9
  .line 113
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L9
  .line 115
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-le v0, v1, :L10
  .line 116
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L10
  .line 119
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-le v0, v1, :L11
  .line 120
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L11
  .line 122
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-le v0, v1, :L16
  .line 123
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L16
  :L12
    if-eqz v6, :L14
  .line 127
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-lt v0, v1, :L13
  .line 128
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L13
  .line 130
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-lt v0, v1, :L14
  .line 131
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, v6, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L14
  .line 134
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-lt v0, v1, :L15
  .line 135
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L15
  .line 137
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-lt v0, v1, :L16
  .line 138
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v1
    iput v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L16
  .line 142
    invoke-interface { p1, p2, p5 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 143
    iget p5, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-eq p5, v0, :L17
  .line 144
    invoke-interface { p1, p4, p3 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    goto :L18
  :L17
  .line 146
    invoke-interface { p1, p4 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  :L18
    if-eqz v6, :L19
  .line 149
    invoke-interface { p1, p2, v6 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L19
    return-void
.end method

.method swapMoveUpdate(Ljava/util/List;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;ILandroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;I",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      "I",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ")V"
    }
  .end annotation
  .registers 13
  .line 179
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    const/4 v2, 4
    const/4 v3, 1
    const/4 v4, 0
    if-ge v0, v1, :L0
  .line 180
    iget v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v0, v3
    iput v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    goto :L1
  :L0
  .line 181
    iget v0, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v5, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v5
    if-ge v0, v1, :L1
  .line 183
    iget v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v0, v3
    iput v0, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  .line 184
    iget-object v0, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget-object v5, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-interface { v0, v2, v1, v3, v5 }, Landroidx/recyclerview/widget/OpReorderer$Callback;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v0
    goto :L2
  :L1
    move-object v0, v4
  :L2
  .line 187
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v5, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-gt v1, v5, :L3
  .line 188
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v1, v3
    iput v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    goto :L4
  :L3
  .line 189
    iget v1, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v5, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v6, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v5, v6
    if-ge v1, v5, :L4
  .line 190
    iget v1, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v4
    iget v4, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v1, v4
  .line 192
    iget-object v4, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    iget v5, p3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v5, v3
    iget-object v3, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-interface { v4, v2, v5, v1, v3 }, Landroidx/recyclerview/widget/OpReorderer$Callback;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v4
  .line 195
    iget v2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v2, v1
    iput v2, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L4
  .line 197
    invoke-interface { p1, p4, p3 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 198
    iget p3, p5, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-lez p3, :L5
  .line 199
    invoke-interface { p1, p2, p5 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    goto :L6
  :L5
  .line 201
    invoke-interface { p1, p2 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 202
    iget-object p3, p0, Landroidx/recyclerview/widget/OpReorderer;->mCallback:Landroidx/recyclerview/widget/OpReorderer$Callback;
    invoke-interface { p3, p5 }, Landroidx/recyclerview/widget/OpReorderer$Callback;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  :L6
    if-eqz v0, :L7
  .line 205
    invoke-interface { p1, p2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L7
    if-eqz v4, :L8
  .line 208
    invoke-interface { p1, p2, v4 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L8
    return-void
.end method
