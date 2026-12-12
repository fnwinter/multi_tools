.class public Landroidx/recyclerview/widget/DiffUtil$DiffResult;
.super Ljava/lang/Object;
.source "DiffUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/DiffUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DiffResult"
.end annotation

.field private final static FLAG_CHANGED:I = 2

.field private final static FLAG_MASK:I = 15

.field private final static FLAG_MOVED:I = 12

.field private final static FLAG_MOVED_CHANGED:I = 4

.field private final static FLAG_MOVED_NOT_CHANGED:I = 8

.field private final static FLAG_NOT_CHANGED:I = 1

.field private final static FLAG_OFFSET:I = 4

.field public final static NO_POSITION:I = -1

.field private final mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;

.field private final mDetectMoves:Z

.field private final mDiagonals:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/DiffUtil$Diagonal;",
      ">;"
    }
  .end annotation
.end field

.field private final mNewItemStatuses:[I

.field private final mNewListSize:I

.field private final mOldItemStatuses:[I

.field private final mOldListSize:I

.method constructor <init>(Landroidx/recyclerview/widget/DiffUtil$Callback;Ljava/util/List;[I[IZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/DiffUtil$Callback;",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/DiffUtil$Diagonal;",
      ">;[I[IZ)V"
    }
  .end annotation
  .registers 6
  .line 664
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 665
    iput-object p2, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
  .line 666
    iput-object p3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
  .line 667
    iput-object p4, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewItemStatuses:[I
    const/4 p2, 0
  .line 668
    invoke-static { p3, p2 }, Ljava/util/Arrays;->fill([II)V
  .line 669
    invoke-static { p4, p2 }, Ljava/util/Arrays;->fill([II)V
  .line 670
    iput-object p1, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
  .line 671
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getOldListSize()I
    move-result p2
    iput p2, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldListSize:I
  .line 672
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getNewListSize()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewListSize:I
  .line 673
    iput-boolean p5, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDetectMoves:Z
  .line 674
    invoke-direct { p0 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->addEdgeDiagonals()V
  .line 675
    invoke-direct { p0 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->findMatchingItems()V
    return-void
.end method

.method private addEdgeDiagonals()V
  .registers 6
  .line 683
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
  :L1
    if-eqz v0, :L2
  .line 685
    iget v2, v0, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->x:I
    if-nez v2, :L2
    iget v0, v0, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->y:I
    if-eqz v0, :L3
  :L2
  .line 686
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    new-instance v2, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
    invoke-direct { v2, v1, v1, v1 }, Landroidx/recyclerview/widget/DiffUtil$Diagonal;-><init>(III)V
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L3
  .line 689
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    new-instance v2, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
    iget v3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldListSize:I
    iget v4, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewListSize:I
    invoke-direct { v2, v3, v4, v1 }, Landroidx/recyclerview/widget/DiffUtil$Diagonal;-><init>(III)V
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private findMatchingAddition(I)V
  .registers 7
  .line 739
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v1, v0, :L6
  .line 741
    iget-object v3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
  :L1
  .line 742
    iget v4, v3, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->y:I
    if-ge v2, v4, :L5
  .line 744
    iget-object v4, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewItemStatuses:[I
    aget v4, v4, v2
    if-nez v4, :L4
  .line 745
    iget-object v4, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
    invoke-virtual { v4, p1, v2 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->areItemsTheSame(II)Z
    move-result v4
    if-eqz v4, :L4
  .line 748
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
    invoke-virtual { v0, p1, v2 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->areContentsTheSame(II)Z
    move-result v0
    const/4 v1, 4
    if-eqz v0, :L2
    const/16 v0, 8
    goto :L3
  :L2
    move v0, v1
  :L3
  .line 752
    iget-object v3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
    shl-int/lit8 v4, v2, 4
    or-int/2addr v4, v0
    aput v4, v3, p1
  .line 753
    iget-object v3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewItemStatuses:[I
    shl-int/2addr p1, v1
    or-int/2addr p1, v0
    aput p1, v3, v2
    return-void
  :L4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L5
  .line 759
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->endY()I
    move-result v2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L6
    return-void
.end method

.method private findMatchingItems()V
  .registers 9
  .line 698
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
    const/4 v2, 0
  :L1
  .line 699
    iget v3, v1, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->size:I
    if-ge v2, v3, :L0
  .line 700
    iget v3, v1, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->x:I
    add-int/2addr v3, v2
  .line 701
    iget v4, v1, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->y:I
    add-int/2addr v4, v2
  .line 702
    iget-object v5, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
    invoke-virtual { v5, v3, v4 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->areContentsTheSame(II)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v5, 1
    goto :L3
  :L2
    const/4 v5, 2
  :L3
  .line 704
    iget-object v6, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
    shl-int/lit8 v7, v4, 4
    or-int/2addr v7, v5
    aput v7, v6, v3
  .line 705
    iget-object v6, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewItemStatuses:[I
    shl-int/lit8 v3, v3, 4
    or-int/2addr v3, v5
    aput v3, v6, v4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 709
    iget-boolean v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDetectMoves:Z
    if-eqz v0, :L5
  .line 712
    invoke-direct { p0 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->findMoveMatches()V
  :L5
    return-void
.end method

.method private findMoveMatches()V
  .registers 5
  .line 719
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
  :L1
  .line 720
    iget v3, v2, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->x:I
    if-ge v1, v3, :L3
  .line 721
    iget-object v3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
    aget v3, v3, v1
    if-nez v3, :L2
  .line 723
    invoke-direct { p0, v1 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->findMatchingAddition(I)V
  :L2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
  .line 728
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->endX()I
    move-result v1
    goto :L0
  :L4
    return-void
.end method

.method private static getPostponedUpdate(Ljava/util/Collection;IZ)Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;",
      ">;IZ)",
      "Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;"
    }
  .end annotation
  .registers 5
  .line 976
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
  .line 977
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
  .line 978
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
  .line 979
    iget v1, v0, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->posInOwnerList:I
    if-ne v1, p1, :L0
    iget-boolean v1, v0, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->removal:Z
    if-ne v1, p2, :L0
  .line 981
    invoke-interface { p0 }, Ljava/util/Iterator;->remove()V
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 985
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L4
  .line 987
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
    if-eqz p2, :L3
  .line 989
    iget v1, p1, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->currentPos:I
    add-int/lit8 v1, v1, -1
    iput v1, p1, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->currentPos:I
    goto :L2
  :L3
  .line 991
    iget v1, p1, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->currentPos:I
    add-int/lit8 v1, v1, 1
    iput v1, p1, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->currentPos:I
    goto :L2
  :L4
    return-object v0
.end method

.method public convertNewPositionToOld(I)I
  .registers 5
    if-ltz p1, :L1
  .line 795
    iget v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewListSize:I
    if-ge p1, v0, :L1
  .line 799
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewItemStatuses:[I
    aget p1, v0, p1
    and-int/lit8 v0, p1, 15
    if-nez v0, :L0
    const/4 p1, -1
    return p1
  :L0
    shr-int/lit8 p1, p1, 4
    return p1
  :L1
  .line 796
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Index out of bounds - passed position = "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ", new list size = "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget v1, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewListSize:I
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public convertOldPositionToNew(I)I
  .registers 5
    if-ltz p1, :L1
  .line 773
    iget v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldListSize:I
    if-ge p1, v0, :L1
  .line 777
    iget-object v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
    aget p1, v0, p1
    and-int/lit8 v0, p1, 15
    if-nez v0, :L0
    const/4 p1, -1
    return p1
  :L0
    shr-int/lit8 p1, p1, 4
    return p1
  :L1
  .line 774
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Index out of bounds - passed position = "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ", old list size = "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget v1, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldListSize:I
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public dispatchUpdatesTo(Landroidx/recyclerview/widget/ListUpdateCallback;)V
  .registers 14
  .line 855
    instance-of v0, p1, Landroidx/recyclerview/widget/BatchingListUpdateCallback;
    if-eqz v0, :L0
  .line 856
    check-cast p1, Landroidx/recyclerview/widget/BatchingListUpdateCallback;
    goto :L1
  :L0
  .line 858
    new-instance v0, Landroidx/recyclerview/widget/BatchingListUpdateCallback;
    invoke-direct { v0, p1 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;-><init>(Landroidx/recyclerview/widget/ListUpdateCallback;)V
    move-object p1, v0
  :L1
  .line 868
    iget v0, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldListSize:I
  .line 870
    new-instance v1, Ljava/util/ArrayDeque;
    invoke-direct { v1 }, Ljava/util/ArrayDeque;-><init>()V
  .line 872
    iget v2, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldListSize:I
  .line 873
    iget v3, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewListSize:I
  .line 877
    iget-object v4, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v4
    const/4 v5, 1
    sub-int/2addr v4, v5
  :L2
    if-ltz v4, :L13
  .line 878
    iget-object v6, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mDiagonals:Ljava/util/List;
    invoke-interface { v6, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Landroidx/recyclerview/widget/DiffUtil$Diagonal;
  .line 879
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->endX()I
    move-result v7
  .line 880
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->endY()I
    move-result v8
  :L3
    const/4 v9, 0
    if-le v2, v7, :L6
    add-int/lit8 v2, v2, -1
  .line 887
    iget-object v10, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
    aget v10, v10, v2
    and-int/lit8 v11, v10, 12
    if-eqz v11, :L5
    shr-int/lit8 v11, v10, 4
  .line 891
    invoke-static { v1, v11, v9 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->getPostponedUpdate(Ljava/util/Collection;IZ)Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
    move-result-object v9
    if-eqz v9, :L4
  .line 895
    iget v9, v9, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->currentPos:I
    sub-int v9, v0, v9
    sub-int/2addr v9, v5
  .line 896
    invoke-virtual { p1, v2, v9 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onMoved(II)V
    and-int/lit8 v10, v10, 4
    if-eqz v10, :L3
  .line 898
    iget-object v10, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
    invoke-virtual { v10, v2, v11 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getChangePayload(II)Ljava/lang/Object;
    move-result-object v10
  .line 899
    invoke-virtual { p1, v9, v5, v10 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onChanged(IILjava/lang/Object;)V
    goto :L3
  :L4
  .line 903
    new-instance v9, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
    sub-int v10, v0, v2
    sub-int/2addr v10, v5
    invoke-direct { v9, v2, v10, v5 }, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;-><init>(IIZ)V
    invoke-interface { v1, v9 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    goto :L3
  :L5
  .line 911
    invoke-virtual { p1, v2, v5 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onRemoved(II)V
    add-int/lit8 v0, v0, -1
    goto :L3
  :L6
    if-le v3, v8, :L9
    add-int/lit8 v3, v3, -1
  .line 918
    iget-object v7, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mNewItemStatuses:[I
    aget v7, v7, v3
    and-int/lit8 v10, v7, 12
    if-eqz v10, :L8
    shr-int/lit8 v10, v7, 4
  .line 924
    invoke-static { v1, v10, v5 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->getPostponedUpdate(Ljava/util/Collection;IZ)Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
    move-result-object v11
    if-nez v11, :L7
  .line 929
    new-instance v7, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;
    sub-int v10, v0, v2
    invoke-direct { v7, v3, v10, v9 }, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;-><init>(IIZ)V
    invoke-interface { v1, v7 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    goto :L6
  :L7
  .line 938
    iget v11, v11, Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;->currentPos:I
    sub-int v11, v0, v11
    sub-int/2addr v11, v5
  .line 939
    invoke-virtual { p1, v11, v2 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onMoved(II)V
    and-int/lit8 v7, v7, 4
    if-eqz v7, :L6
  .line 941
    iget-object v7, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
    invoke-virtual { v7, v10, v3 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getChangePayload(II)Ljava/lang/Object;
    move-result-object v7
  .line 942
    invoke-virtual { p1, v2, v5, v7 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onChanged(IILjava/lang/Object;)V
    goto :L6
  :L8
  .line 947
    invoke-virtual { p1, v2, v5 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onInserted(II)V
    add-int/lit8 v0, v0, 1
    goto :L6
  :L9
  .line 952
    iget v2, v6, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->x:I
  .line 953
    iget v3, v6, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->y:I
  :L10
  .line 954
    iget v7, v6, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->size:I
    if-ge v9, v7, :L12
  .line 956
    iget-object v7, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mOldItemStatuses:[I
    aget v7, v7, v2
    and-int/lit8 v7, v7, 15
    const/4 v8, 2
    if-ne v7, v8, :L11
  .line 957
    iget-object v7, p0, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->mCallback:Landroidx/recyclerview/widget/DiffUtil$Callback;
    invoke-virtual { v7, v2, v3 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getChangePayload(II)Ljava/lang/Object;
    move-result-object v7
  .line 958
    invoke-virtual { p1, v2, v5, v7 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->onChanged(IILjava/lang/Object;)V
  :L11
    add-int/lit8 v2, v2, 1
    add-int/lit8 v3, v3, 1
    add-int/lit8 v9, v9, 1
    goto :L10
  :L12
  .line 964
    iget v2, v6, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->x:I
  .line 965
    iget v3, v6, Landroidx/recyclerview/widget/DiffUtil$Diagonal;->y:I
    add-int/lit8 v4, v4, -1
    goto/16 :L2
  :L13
  .line 967
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/BatchingListUpdateCallback;->dispatchLastEvent()V
    return-void
.end method

.method public dispatchUpdatesTo(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .registers 3
  .line 840
    new-instance v0, Landroidx/recyclerview/widget/AdapterListUpdateCallback;
    invoke-direct { v0, p1 }, Landroidx/recyclerview/widget/AdapterListUpdateCallback;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->dispatchUpdatesTo(Landroidx/recyclerview/widget/ListUpdateCallback;)V
    return-void
.end method
