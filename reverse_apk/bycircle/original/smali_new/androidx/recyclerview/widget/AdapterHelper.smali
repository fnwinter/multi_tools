.class final Landroidx/recyclerview/widget/AdapterHelper;
.super Ljava/lang/Object;
.implements Landroidx/recyclerview/widget/OpReorderer$Callback;
.source "AdapterHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/AdapterHelper$Callback;,
    Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  }
.end annotation

.field private final static DEBUG:Z = false

.field final static POSITION_TYPE_INVISIBLE:I = 0

.field final static POSITION_TYPE_NEW_OR_LAID_OUT:I = 1

.field private final static TAG:Ljava/lang/String; = "AHT"

.field final mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;

.field final mDisableRecycler:Z

.field private mExistingUpdateTypes:I

.field mOnItemProcessedCallback:Ljava/lang/Runnable;

.field final mOpReorderer:Landroidx/recyclerview/widget/OpReorderer;

.field final mPendingUpdates:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;"
    }
  .end annotation
.end field

.field final mPostponedList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;"
    }
  .end annotation
.end field

.field private mUpdateOpPool:Landroidx/core/util/Pools$Pool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/core/util/Pools$Pool<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Landroidx/recyclerview/widget/AdapterHelper$Callback;)V
  .registers 3
    const/4 v0, 0
  .line 72
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/AdapterHelper;-><init>(Landroidx/recyclerview/widget/AdapterHelper$Callback;Z)V
    return-void
.end method

.method constructor <init>(Landroidx/recyclerview/widget/AdapterHelper$Callback;Z)V
  .registers 5
  .line 75
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    new-instance v0, Landroidx/core/util/Pools$SimplePool;
    const/16 v1, 30
    invoke-direct { v0, v1 }, Landroidx/core/util/Pools$SimplePool;-><init>(I)V
    iput-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mUpdateOpPool:Landroidx/core/util/Pools$Pool;
  .line 57
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
  .line 59
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    const/4 v0, 0
  .line 69
    iput v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
  .line 76
    iput-object p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
  .line 77
    iput-boolean p2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mDisableRecycler:Z
  .line 78
    new-instance p1, Landroidx/recyclerview/widget/OpReorderer;
    invoke-direct { p1, p0 }, Landroidx/recyclerview/widget/OpReorderer;-><init>(Landroidx/recyclerview/widget/OpReorderer$Callback;)V
    iput-object p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mOpReorderer:Landroidx/recyclerview/widget/OpReorderer;
    return-void
.end method

.method private applyAdd(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 2
  .line 432
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
.end method

.method private applyMove(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 2
  .line 130
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
.end method

.method private applyRemove(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 12
  .line 134
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 136
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v2
  .line 138
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    const/4 v3, 0
    const/4 v4, -1
    move v5, v3
  :L0
    const/4 v6, 0
    const/4 v7, 2
    if-ge v2, v1, :L10
  .line 140
    iget-object v8, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v8, v2 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->findViewHolder(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v8
    const/4 v9, 1
    if-nez v8, :L4
  .line 141
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->canFindInPreLayout(I)Z
    move-result v8
    if-eqz v8, :L1
    goto :L4
  :L1
    if-ne v4, v9, :L2
  .line 162
    invoke-virtual { p0, v7, v0, v5, v6 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v4
  .line 163
    invoke-direct { p0, v4 }, Landroidx/recyclerview/widget/AdapterHelper;->postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    move v4, v9
    goto :L3
  :L2
    move v4, v3
  :L3
    move v6, v3
    goto :L7
  :L4
    if-nez v4, :L5
  .line 151
    invoke-virtual { p0, v7, v0, v5, v6 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v4
  .line 152
    invoke-direct { p0, v4 }, Landroidx/recyclerview/widget/AdapterHelper;->dispatchAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    move v4, v9
    goto :L6
  :L5
    move v4, v3
  :L6
    move v6, v9
  :L7
    if-eqz v4, :L8
    sub-int/2addr v2, v5
    sub-int/2addr v1, v5
    move v5, v9
    goto :L9
  :L8
    add-int/lit8 v5, v5, 1
  :L9
    add-int/2addr v2, v9
    move v4, v6
    goto :L0
  :L10
  .line 176
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-eq v5, v1, :L11
  .line 177
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 178
    invoke-virtual { p0, v7, v0, v5, v6 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
  :L11
    if-nez v4, :L12
  .line 181
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->dispatchAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
  :L12
  .line 183
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
.end method

.method private applyUpdate(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 11
  .line 188
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 190
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v1, v2
  .line 192
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    const/4 v3, 0
    const/4 v4, -1
    move v5, v3
  :L0
    const/4 v6, 4
    if-ge v2, v1, :L6
  .line 193
    iget-object v7, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v7, v2 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->findViewHolder(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v7
    const/4 v8, 1
    if-nez v7, :L3
  .line 194
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->canFindInPreLayout(I)Z
    move-result v7
    if-eqz v7, :L1
    goto :L3
  :L1
    if-ne v4, v8, :L2
  .line 205
    iget-object v4, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-virtual { p0, v6, v0, v5, v4 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v0
  .line 207
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    move v0, v2
    move v5, v3
  :L2
    move v4, v3
    goto :L5
  :L3
    if-nez v4, :L4
  .line 196
    iget-object v4, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-virtual { p0, v6, v0, v5, v4 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v0
  .line 198
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->dispatchAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    move v0, v2
    move v5, v3
  :L4
    move v4, v8
  :L5
    add-int/2addr v5, v8
    add-int/lit8 v2, v2, 1
    goto :L0
  :L6
  .line 215
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-eq v5, v1, :L7
  .line 216
    iget-object v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
  .line 217
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 218
    invoke-virtual { p0, v6, v0, v5, v1 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
  :L7
    if-nez v4, :L8
  .line 221
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->dispatchAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
  :L8
  .line 223
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    return-void
.end method

.method private canFindInPreLayout(I)Z
  .registers 9
  .line 411
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L5
  .line 413
    iget-object v3, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 414
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/16 v5, 8
    const/4 v6, 1
    if-ne v4, v5, :L1
  .line 415
    iget v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/lit8 v4, v2, 1
    invoke-virtual { p0, v3, v4 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(II)I
    move-result v3
    if-ne v3, p1, :L4
    return v6
  :L1
  .line 418
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    if-ne v4, v6, :L4
  .line 420
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v5, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v4, v5
  .line 421
    iget v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L2
    if-ge v3, v4, :L4
    add-int/lit8 v5, v2, 1
  .line 422
    invoke-virtual { p0, v3, v5 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(II)I
    move-result v5
    if-ne v5, p1, :L3
    return v6
  :L3
    add-int/lit8 v3, v3, 1
    goto :L2
  :L4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
    return v1
.end method

.method private dispatchAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 13
  .line 231
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v1, 1
    if-eq v0, v1, :L12
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/16 v2, 8
    if-eq v0, v2, :L12
  .line 245
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    invoke-direct { p0, v0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->updatePositionWithPostponed(II)I
    move-result v0
  .line 250
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 252
    iget v3, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v4, 2
    const/4 v5, 4
    if-eq v3, v4, :L1
    if-ne v3, v5, :L0
    move v3, v1
    goto :L2
  :L0
  .line 260
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "op should be remove or update."
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    const/4 v3, 0
  :L2
    move v6, v1
    move v7, v6
  :L3
  .line 262
    iget v8, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-ge v6, v8, :L10
  .line 263
    iget v8, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    mul-int v9, v3, v6
    add-int/2addr v8, v9
  .line 264
    iget v9, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    invoke-direct { p0, v8, v9 }, Landroidx/recyclerview/widget/AdapterHelper;->updatePositionWithPostponed(II)I
    move-result v8
  .line 269
    iget v9, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    if-eq v9, v4, :L5
    if-eq v9, v5, :L4
    goto :L7
  :L4
    add-int/lit8 v9, v0, 1
    if-ne v8, v9, :L7
    goto :L6
  :L5
    if-ne v8, v0, :L7
  :L6
    add-int/lit8 v7, v7, 1
    goto :L9
  :L7
  .line 281
    iget v9, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    iget-object v10, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-virtual { p0, v9, v0, v7, v10 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object v0
  .line 285
    invoke-virtual { p0, v0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->dispatchFirstPassAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;I)V
  .line 286
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 287
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    if-ne v0, v5, :L8
    add-int/2addr v2, v7
  :L8
    move v7, v1
    move v0, v8
  :L9
    add-int/lit8 v6, v6, 1
    goto :L3
  :L10
  .line 294
    iget-object v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
  .line 295
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    if-lez v7, :L11
  .line 297
    iget p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    invoke-virtual { p0, p1, v0, v7, v1 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
  .line 301
    invoke-virtual { p0, p1, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->dispatchFirstPassAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;I)V
  .line 302
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  :L11
    return-void
  :L12
  .line 232
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "should not dispatch add or move for pre layout"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private postponeAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 5
  .line 439
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 440
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/16 v1, 8
    if-ne v0, v1, :L0
  .line 445
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v0, v1, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForMove(II)V
    return-void
  :L0
  .line 455
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unknown update op type for "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 452
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v2, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget-object p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-interface { v0, v1, v2, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->markViewHoldersUpdated(IILjava/lang/Object;)V
    return-void
  :L2
  .line 448
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v0, v1, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForRemovingLaidOutOrNewView(II)V
    return-void
  :L3
  .line 442
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v0, v1, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForAdd(II)V
    return-void
.end method

.method private updatePositionWithPostponed(II)I
  .registers 9
  .line 330
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
  :L0
    const/16 v2, 8
    if-ltz v0, :L15
  .line 332
    iget-object v3, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 333
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v5, 2
    if-ne v4, v2, :L10
  .line 335
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-ge v2, v4, :L1
  .line 336
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 337
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L2
  :L1
  .line 339
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  .line 340
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L2
    if-lt p1, v2, :L8
    if-gt p1, v4, :L8
  .line 344
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ne v2, v4, :L5
    if-ne p2, v1, :L3
  .line 346
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L4
  :L3
    if-ne p2, v5, :L4
  .line 348
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  :L4
    add-int/lit8 p1, p1, 1
    goto :L14
  :L5
    if-ne p2, v1, :L6
  .line 354
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    goto :L7
  :L6
    if-ne p2, v5, :L7
  .line 356
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L7
    add-int/lit8 p1, p1, -1
    goto :L14
  :L8
  .line 361
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ge p1, v2, :L14
    if-ne p2, v1, :L9
  .line 364
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 365
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L14
  :L9
    if-ne p2, v5, :L14
  .line 367
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 368
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L14
  :L10
  .line 372
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-gt v2, p1, :L12
  .line 373
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    if-ne v2, v1, :L11
  .line 374
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr p1, v2
    goto :L14
  :L11
  .line 375
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    if-ne v2, v5, :L14
  .line 376
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr p1, v2
    goto :L14
  :L12
    if-ne p2, v1, :L13
  .line 380
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    add-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    goto :L14
  :L13
    if-ne p2, v5, :L14
  .line 382
    iget v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    sub-int/2addr v2, v1
    iput v2, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  :L14
    add-int/lit8 v0, v0, -1
    goto/16 :L0
  :L15
  .line 395
    iget-object p2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result p2
    sub-int/2addr p2, v1
  :L16
    if-ltz p2, :L20
  .line 396
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 397
    iget v1, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    if-ne v1, v2, :L18
  .line 398
    iget v1, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget v3, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-eq v1, v3, :L17
    iget v1, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-gez v1, :L19
  :L17
  .line 399
    iget-object v1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v1, p2 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  .line 400
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    goto :L19
  :L18
  .line 402
    iget v1, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-gtz v1, :L19
  .line 403
    iget-object v1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v1, p2 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  .line 404
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  :L19
    add-int/lit8 p2, p2, -1
    goto :L16
  :L20
    return p1
.end method

.method varargs addUpdateOp([Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)Landroidx/recyclerview/widget/AdapterHelper;
  .registers 3
  .line 82
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-static { v0, p1 }, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    return-object p0
.end method

.method public applyPendingUpdatesToPosition(I)I
  .registers 7
  .line 588
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L8
  .line 590
    iget-object v2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 591
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v4, 1
    if-eq v3, v4, :L6
    const/4 v4, 2
    if-eq v3, v4, :L4
    const/16 v4, 8
    if-eq v3, v4, :L1
    goto :L7
  :L1
  .line 607
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ne v3, p1, :L2
  .line 608
    iget p1, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L7
  :L2
  .line 610
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ge v3, p1, :L3
    add-int/lit8 p1, p1, -1
  :L3
  .line 613
    iget v2, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-gt v2, p1, :L7
    add-int/lit8 p1, p1, 1
    goto :L7
  :L4
  .line 598
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-gt v3, p1, :L7
  .line 599
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v4, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v3, v4
    if-le v3, p1, :L5
    const/4 p1, -1
    return p1
  :L5
  .line 603
    iget v2, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr p1, v2
    goto :L7
  :L6
  .line 593
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-gt v3, p1, :L7
  .line 594
    iget v2, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr p1, v2
  :L7
    add-int/lit8 v1, v1, 1
    goto :L0
  :L8
    return p1
.end method

.method consumePostponedUpdates()V
  .registers 6
  .line 119
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L1
  .line 121
    iget-object v3, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v4, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    invoke-interface { v3, v4 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->onDispatchSecondPass(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 123
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOpsAndClearList(Ljava/util/List;)V
  .line 124
    iput v1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    return-void
.end method

.method consumeUpdatesInOnePass()V
  .registers 8
  .line 557
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/AdapterHelper;->consumePostponedUpdates()V
  .line 558
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L7
  .line 560
    iget-object v3, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 561
    iget v4, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v5, 1
    if-eq v4, v5, :L4
    const/4 v5, 2
    if-eq v4, v5, :L3
    const/4 v5, 4
    if-eq v4, v5, :L2
    const/16 v5, 8
    if-eq v4, v5, :L1
    goto :L5
  :L1
  .line 575
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v4, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->onDispatchSecondPass(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 576
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v5, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v4, v5, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForMove(II)V
    goto :L5
  :L2
  .line 571
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v4, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->onDispatchSecondPass(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 572
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v5, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v6, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget-object v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-interface { v4, v5, v6, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->markViewHoldersUpdated(IILjava/lang/Object;)V
    goto :L5
  :L3
  .line 567
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v4, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->onDispatchSecondPass(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 568
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v5, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v4, v5, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForRemovingInvisible(II)V
    goto :L5
  :L4
  .line 563
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v4, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->onDispatchSecondPass(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 564
    iget-object v4, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v5, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v3, v3, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v4, v5, v3 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForAdd(II)V
  :L5
  .line 579
    iget-object v3, p0, Landroidx/recyclerview/widget/AdapterHelper;->mOnItemProcessedCallback:Ljava/lang/Runnable;
    if-eqz v3, :L6
  .line 580
    invoke-interface { v3 }, Ljava/lang/Runnable;->run()V
  :L6
    add-int/lit8 v2, v2, 1
    goto :L0
  :L7
  .line 583
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOpsAndClearList(Ljava/util/List;)V
  .line 584
    iput v1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    return-void
.end method

.method dispatchFirstPassAndUpdateViewHolders(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;I)V
  .registers 5
  .line 315
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    invoke-interface { v0, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->onDispatchFirstPass(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .line 316
    iget v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-ne v0, v1, :L0
  .line 321
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget v1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    iget-object p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    invoke-interface { v0, p2, v1, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->markViewHoldersUpdated(IILjava/lang/Object;)V
    return-void
  :L0
  .line 324
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "only remove and update ops can be dispatched in first pass"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 318
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mCallback:Landroidx/recyclerview/widget/AdapterHelper$Callback;
    iget p1, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    invoke-interface { v0, p2, p1 }, Landroidx/recyclerview/widget/AdapterHelper$Callback;->offsetPositionsForRemovingInvisible(II)V
    return-void
.end method

.method findPositionOffset(I)I
  .registers 3
    const/4 v0, 0
  .line 468
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(II)I
    move-result p1
    return p1
.end method

.method findPositionOffset(II)I
  .registers 7
  .line 472
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L0
    if-ge p2, v0, :L7
  .line 474
    iget-object v1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v1, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 475
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/16 v3, 8
    if-ne v2, v3, :L3
  .line 476
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ne v2, p1, :L1
  .line 477
    iget p1, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    goto :L6
  :L1
  .line 479
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-ge v2, p1, :L2
    add-int/lit8 p1, p1, -1
  :L2
  .line 482
    iget v1, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    if-gt v1, p1, :L6
    add-int/lit8 p1, p1, 1
    goto :L6
  :L3
  .line 486
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    if-gt v2, p1, :L6
  .line 487
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v3, 2
    if-ne v2, v3, :L5
  .line 488
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
    iget v3, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr v2, v3
    if-ge p1, v2, :L4
    const/4 p1, -1
    return p1
  :L4
  .line 491
    iget v1, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    sub-int/2addr p1, v1
    goto :L6
  :L5
  .line 492
    iget v2, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v3, 1
    if-ne v2, v3, :L6
  .line 493
    iget v1, v1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
    add-int/2addr p1, v1
  :L6
    add-int/lit8 p2, p2, 1
    goto :L0
  :L7
    return p1
.end method

.method hasAnyUpdateTypes(I)Z
  .registers 3
  .line 464
    iget v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    and-int/2addr p1, v0
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method hasPendingUpdates()Z
  .registers 2
  .line 460
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method hasUpdates()Z
  .registers 2
  .line 624
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .registers 6
  .line 727
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mUpdateOpPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0 }, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    if-nez v0, :L0
  .line 729
    new-instance v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    invoke-direct { v0, p1, p2, p3, p4 }, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;-><init>(IIILjava/lang/Object;)V
    return-object v0
  :L0
  .line 731
    iput p1, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
  .line 732
    iput p2, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->positionStart:I
  .line 733
    iput p3, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->itemCount:I
  .line 734
    iput-object p4, v0, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
    return-object v0
.end method

.method onItemRangeChanged(IILjava/lang/Object;)Z
  .registers 8
    const/4 v0, 0
    const/4 v1, 1
    if-ge p2, v1, :L0
    return v0
  :L0
  .line 507
    iget-object v2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    const/4 v3, 4
    invoke-virtual { p0, v3, p1, p2, p3 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 508
    iget p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    or-int/2addr p1, v3
    iput p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
  .line 509
    iget-object p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-ne p1, v1, :L1
    return v1
  :L1
    return v0
.end method

.method onItemRangeInserted(II)Z
  .registers 7
    const/4 v0, 0
    const/4 v1, 1
    if-ge p2, v1, :L0
    return v0
  :L0
  .line 519
    iget-object v2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    const/4 v3, 0
    invoke-virtual { p0, v1, p1, p2, v3 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 520
    iget p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    or-int/2addr p1, v1
    iput p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
  .line 521
    iget-object p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-ne p1, v1, :L1
    return v1
  :L1
    return v0
.end method

.method onItemRangeMoved(III)Z
  .registers 8
    const/4 v0, 0
    if-ne p1, p2, :L0
    return v0
  :L0
    const/4 v1, 1
    if-ne p3, v1, :L2
  .line 546
    iget-object p3, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    const/4 v2, 0
    const/16 v3, 8
    invoke-virtual { p0, v3, p1, p2, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
    invoke-virtual { p3, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 547
    iget p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    or-int/2addr p1, v3
    iput p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
  .line 548
    iget-object p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-ne p1, v1, :L1
    return v1
  :L1
    return v0
  :L2
  .line 544
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Moving more than 1 item is not supported yet"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method onItemRangeRemoved(II)Z
  .registers 8
    const/4 v0, 0
    const/4 v1, 1
    if-ge p2, v1, :L0
    return v0
  :L0
  .line 531
    iget-object v2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    const/4 v3, 0
    const/4 v4, 2
    invoke-virtual { p0, v4, p1, p2, v3 }, Landroidx/recyclerview/widget/AdapterHelper;->obtainUpdateOp(IIILjava/lang/Object;)Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    move-result-object p1
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 532
    iget p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    or-int/2addr p1, v4
    iput p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
  .line 533
    iget-object p1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-ne p1, v1, :L1
    return v1
  :L1
    return v0
.end method

.method preProcess()V
  .registers 6
  .line 93
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mOpReorderer:Landroidx/recyclerview/widget/OpReorderer;
    iget-object v1, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/OpReorderer;->reorderOps(Ljava/util/List;)V
  .line 94
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L7
  .line 96
    iget-object v2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
  .line 97
    iget v3, v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->cmd:I
    const/4 v4, 1
    if-eq v3, v4, :L4
    const/4 v4, 2
    if-eq v3, v4, :L3
    const/4 v4, 4
    if-eq v3, v4, :L2
    const/16 v4, 8
    if-eq v3, v4, :L1
    goto :L5
  :L1
  .line 108
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->applyMove(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    goto :L5
  :L2
  .line 105
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->applyUpdate(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    goto :L5
  :L3
  .line 102
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->applyRemove(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    goto :L5
  :L4
  .line 99
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->applyAdd(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  :L5
  .line 111
    iget-object v2, p0, Landroidx/recyclerview/widget/AdapterHelper;->mOnItemProcessedCallback:Ljava/lang/Runnable;
    if-eqz v2, :L6
  .line 112
    invoke-interface { v2 }, Ljava/lang/Runnable;->run()V
  :L6
    add-int/lit8 v1, v1, 1
    goto :L0
  :L7
  .line 115
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    return-void
.end method

.method public recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
  .registers 3
  .line 741
    iget-boolean v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mDisableRecycler:Z
    if-nez v0, :L0
    const/4 v0, 0
  .line 742
    iput-object v0, p1, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;->payload:Ljava/lang/Object;
  .line 743
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mUpdateOpPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0, p1 }, Landroidx/core/util/Pools$Pool;->release(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method recycleUpdateOpsAndClearList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 748
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 750
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOp(Landroidx/recyclerview/widget/AdapterHelper$UpdateOp;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 752
    invoke-interface { p1 }, Ljava/util/List;->clear()V
    return-void
.end method

.method reset()V
  .registers 2
  .line 87
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPendingUpdates:Ljava/util/ArrayList;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOpsAndClearList(Ljava/util/List;)V
  .line 88
    iget-object v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mPostponedList:Ljava/util/ArrayList;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/AdapterHelper;->recycleUpdateOpsAndClearList(Ljava/util/List;)V
    const/4 v0, 0
  .line 89
    iput v0, p0, Landroidx/recyclerview/widget/AdapterHelper;->mExistingUpdateTypes:I
    return-void
.end method
