.class public Landroidx/recyclerview/widget/SortedList;
.super Ljava/lang/Object;
.source "SortedList.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/SortedList$BatchedCallback;,
    Landroidx/recyclerview/widget/SortedList$Callback;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private final static CAPACITY_GROWTH:I = 10

.field private final static DELETION:I = 2

.field private final static INSERTION:I = 1

.field public final static INVALID_POSITION:I = -1

.field private final static LOOKUP:I = 4

.field private final static MIN_CAPACITY:I = 10

.field private mBatchedCallback:Landroidx/recyclerview/widget/SortedList$BatchedCallback;

.field private mCallback:Landroidx/recyclerview/widget/SortedList$Callback;

.field mData:[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "[TT;"
    }
  .end annotation
.end field

.field private mNewDataStart:I

.field private mOldData:[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "[TT;"
    }
  .end annotation
.end field

.field private mOldDataSize:I

.field private mOldDataStart:I

.field private mSize:I

.field private final mTClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TT;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/lang/Class;Landroidx/recyclerview/widget/SortedList$Callback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "TT;>;",
      "Landroidx/recyclerview/widget/SortedList$Callback<",
      "TT;>;)V"
    }
  .end annotation
  .registers 4
    const/16 v0, 10
  .line 93
    invoke-direct { p0, p1, p2, v0 }, Landroidx/recyclerview/widget/SortedList;-><init>(Ljava/lang/Class;Landroidx/recyclerview/widget/SortedList$Callback;I)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Landroidx/recyclerview/widget/SortedList$Callback;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "TT;>;",
      "Landroidx/recyclerview/widget/SortedList$Callback<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 4
  .line 103
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 104
    iput-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
  .line 105
    invoke-static { p1, p3 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/Object;
    iput-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
  .line 106
    iput-object p2, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    const/4 p1, 0
  .line 107
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    return-void
.end method

.method private add(Ljava/lang/Object;Z)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;Z)I"
    }
  .end annotation
  .registers 9
  .line 544
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    const/4 v5, 1
    const/4 v3, 0
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/SortedList;->findIndexOf(Ljava/lang/Object;[Ljava/lang/Object;III)I
    move-result p1
    const/4 v2, -1
    const/4 v3, 1
    if-ne p1, v2, :L0
    const/4 p1, 0
    goto :L2
  :L0
  .line 547
    iget v2, v0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    if-ge p1, v2, :L2
  .line 548
    iget-object v2, v0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aget-object v2, v2, p1
  .line 549
    iget-object v4, v0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v2, v1 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
  .line 550
    iget-object p2, v0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p2, v2, v1 }, Landroidx/recyclerview/widget/SortedList$Callback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L1
  .line 552
    iget-object p2, v0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aput-object v1, p2, p1
    return p1
  :L1
  .line 555
    iget-object p2, v0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aput-object v1, p2, p1
  .line 556
    iget-object p2, v0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p2, v2, v1 }, Landroidx/recyclerview/widget/SortedList$Callback;->getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { p2, p1, v3, v1 }, Landroidx/recyclerview/widget/SortedList$Callback;->onChanged(IILjava/lang/Object;)V
    return p1
  :L2
  .line 561
    invoke-direct { p0, p1, v1 }, Landroidx/recyclerview/widget/SortedList;->addToData(ILjava/lang/Object;)V
    if-eqz p2, :L3
  .line 563
    iget-object p2, v0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p2, p1, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->onInserted(II)V
  :L3
    return p1
.end method

.method private addAllInternal([Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)V"
    }
  .end annotation
  .registers 4
  .line 254
    array-length v0, p1
    const/4 v1, 1
    if-ge v0, v1, :L0
    return-void
  :L0
  .line 258
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->sortAndDedup([Ljava/lang/Object;)I
    move-result v0
  .line 260
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    if-nez v1, :L1
  .line 261
    iput-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
  .line 262
    iput v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 263
    iget-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    const/4 v1, 0
    invoke-virtual { p1, v1, v0 }, Landroidx/recyclerview/widget/SortedList$Callback;->onInserted(II)V
    return-void
  :L1
  .line 265
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->merge([Ljava/lang/Object;I)V
    return-void
.end method

.method private addToData(ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;)V"
    }
  .end annotation
  .registers 6
  .line 795
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    if-gt p1, v0, :L2
  .line 799
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    array-length v2, v1
    if-ne v0, v2, :L0
  .line 801
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
    array-length v1, v1
    add-int/lit8 v1, v1, 10
    invoke-static { v0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/Object;
  .line 802
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    const/4 v2, 0
    invoke-static { v1, v2, v0, v2, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 803
    aput-object p2, v0, p1
  .line 804
    iget-object p2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    add-int/lit8 v1, p1, 1
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    sub-int/2addr v2, p1
    invoke-static { p2, p1, v0, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 805
    iput-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    goto :L1
  :L0
    add-int/lit8 v2, p1, 1
    sub-int/2addr v0, p1
  .line 808
    invoke-static { v1, p1, v1, v2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 809
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aput-object p2, v0, p1
  :L1
  .line 811
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    add-int/lit8 p1, p1, 1
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    return-void
  :L2
  .line 796
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "cannot add item to "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " because size is "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method private copyArray([Ljava/lang/Object;)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)[TT;"
    }
  .end annotation
  .registers 5
  .line 815
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
    array-length v1, p1
    invoke-static { v0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/Object;
    const/4 v1, 0
  .line 816
    array-length v2, p1
    invoke-static { p1, v1, v0, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v0
.end method

.method private findIndexOf(Ljava/lang/Object;[Ljava/lang/Object;III)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;[TT;III)I"
    }
  .end annotation
  .registers 11
  :L0
    const/4 v0, -1
    const/4 v1, 1
    if-ge p3, p4, :L6
    add-int v2, p3, p4
  .line 746
    div-int/lit8 v2, v2, 2
  .line 747
    aget-object v3, p2, v2
  .line 748
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v3, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v4
    if-gez v4, :L1
    add-int/lit8 v2, v2, 1
    move p3, v2
    goto :L0
  :L1
    if-nez v4, :L5
  .line 752
    iget-object p2, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p2, v3, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L2
    goto :L3
  :L2
  .line 755
    invoke-direct { p0, p1, v2, p3, p4 }, Landroidx/recyclerview/widget/SortedList;->linearEqualitySearch(Ljava/lang/Object;III)I
    move-result p1
    if-ne p5, v1, :L4
    if-ne p1, v0, :L4
  :L3
    return v2
  :L4
    return p1
  :L5
    move p4, v2
    goto :L0
  :L6
    if-ne p5, v1, :L7
    return p3
  :L7
    return v0
.end method

.method private findSameItem(Ljava/lang/Object;[Ljava/lang/Object;II)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;[TT;II)I"
    }
  .end annotation
  .registers 7
  :L0
    if-ge p3, p4, :L2
  .line 399
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    aget-object v1, p2, p3
    invoke-virtual { v0, v1, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    return p3
  :L1
    add-int/lit8 p3, p3, 1
    goto :L0
  :L2
    const/4 p1, -1
    return p1
.end method

.method private linearEqualitySearch(Ljava/lang/Object;III)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;III)I"
    }
  .end annotation
  .registers 8
    add-int/lit8 v0, p2, -1
  :L0
    if-lt v0, p3, :L3
  .line 772
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aget-object v1, v1, v0
  .line 773
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v2, v1, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v2
    if-eqz v2, :L1
    goto :L3
  :L1
  .line 777
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v2, v1, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    return v0
  :L2
    add-int/lit8 v0, v0, -1
    goto :L0
  :L3
    add-int/lit8 p2, p2, 1
    if-ge p2, p4, :L5
  .line 782
    iget-object p3, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aget-object p3, p3, p2
  .line 783
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v0, p3, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v0
    if-eqz v0, :L4
    goto :L5
  :L4
  .line 787
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v0, p3, p1 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p3
    if-eqz p3, :L3
    return p2
  :L5
    const/4 p1, -1
    return p1
.end method

.method private merge([Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;I)V"
    }
  .end annotation
  .registers 11
  .line 410
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    instance-of v0, v0, Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    if-nez v0, :L0
  .line 412
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/SortedList;->beginBatchedUpdates()V
  :L0
  .line 415
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iput-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    const/4 v1, 0
  .line 416
    iput v1, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
  .line 417
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    iput v2, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataSize:I
    add-int/2addr v2, p2
    add-int/lit8 v2, v2, 10
  .line 420
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
    invoke-static { v3, v2 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/Object;
    iput-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
  .line 421
    iput v1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  :L1
  .line 424
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    iget v3, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataSize:I
    if-lt v2, v3, :L2
    if-ge v1, p2, :L4
  :L2
    if-ne v2, v3, :L3
    sub-int/2addr p2, v1
  .line 428
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v3, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    invoke-static { p1, v1, v2, v3, p2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 429
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/2addr p1, p2
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  .line 430
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    add-int/2addr v1, p2
    iput v1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 431
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    sub-int/2addr p1, p2
    invoke-virtual { v1, p1, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->onInserted(II)V
    goto :L4
  :L3
    if-ne v1, p2, :L6
    sub-int/2addr v3, v2
  .line 438
    iget-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    iget-object p2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    invoke-static { p1, v2, p2, v1, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 439
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/2addr p1, v3
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  :L4
    const/4 p1, 0
  .line 469
    iput-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    if-nez v0, :L5
  .line 472
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/SortedList;->endBatchedUpdates()V
  :L5
    return-void
  :L6
  .line 443
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    aget-object v2, v3, v2
  .line 444
    aget-object v3, p1, v1
  .line 445
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v2, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v4
    const/4 v5, 1
    if-lez v4, :L7
  .line 448
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/lit8 v6, v4, 1
    iput v6, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    aput-object v3, v2, v4
  .line 449
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    add-int/2addr v2, v5
    iput v2, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    add-int/lit8 v1, v1, 1
  .line 451
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v2, v4, v5 }, Landroidx/recyclerview/widget/SortedList$Callback;->onInserted(II)V
    goto :L1
  :L7
    if-nez v4, :L8
  .line 452
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v2, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L8
  .line 454
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v6, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/lit8 v7, v6, 1
    iput v7, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    aput-object v3, v4, v6
    add-int/lit8 v1, v1, 1
  .line 456
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    add-int/2addr v4, v5
    iput v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
  .line 457
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v2, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L1
  .line 458
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    iget v6, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    sub-int/2addr v6, v5
  .line 459
    invoke-virtual { v4, v2, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
  .line 458
    invoke-virtual { v4, v6, v5, v2 }, Landroidx/recyclerview/widget/SortedList$Callback;->onChanged(IILjava/lang/Object;)V
    goto/16 :L1
  :L8
  .line 464
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/lit8 v6, v4, 1
    iput v6, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    aput-object v2, v3, v4
  .line 465
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    add-int/2addr v2, v5
    iput v2, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    goto/16 :L1
.end method

.method private remove(Ljava/lang/Object;Z)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;Z)Z"
    }
  .end annotation
  .registers 9
  .line 595
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    const/4 v5, 2
    const/4 v3, 0
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/SortedList;->findIndexOf(Ljava/lang/Object;[Ljava/lang/Object;III)I
    move-result p1
    const/4 v1, -1
    if-ne p1, v1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 599
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/SortedList;->removeItemAtIndex(IZ)V
    const/4 p1, 1
    return p1
.end method

.method private removeItemAtIndex(IZ)V
  .registers 7
  .line 604
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    add-int/lit8 v1, p1, 1
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    sub-int/2addr v2, p1
    const/4 v3, 1
    sub-int/2addr v2, v3
    invoke-static { v0, v1, v0, p1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 605
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    sub-int/2addr v0, v3
    iput v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 606
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    const/4 v2, 0
    aput-object v2, v1, v0
    if-eqz p2, :L0
  .line 608
    iget-object p2, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p2, p1, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->onRemoved(II)V
  :L0
    return-void
.end method

.method private replaceAllInsert(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 4
  .line 336
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    aput-object p1, v0, v1
    add-int/lit8 p1, v1, 1
  .line 337
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  .line 338
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    const/4 v0, 1
    add-int/2addr p1, v0
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 339
    iget-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p1, v1, v0 }, Landroidx/recyclerview/widget/SortedList$Callback;->onInserted(II)V
    return-void
.end method

.method private replaceAllInternal([Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)V"
    }
  .end annotation
  .registers 9
  .line 270
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    instance-of v0, v0, Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    if-nez v0, :L0
  .line 272
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/SortedList;->beginBatchedUpdates()V
  :L0
    const/4 v1, 0
  .line 275
    iput v1, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
  .line 276
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    iput v2, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataSize:I
  .line 277
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iput-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
  .line 279
    iput v1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  .line 280
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->sortAndDedup([Ljava/lang/Object;)I
    move-result v1
  .line 281
    iget-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
    invoke-static { v2, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/Object;
    iput-object v2, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
  :L1
  .line 283
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    if-lt v2, v1, :L2
    iget v3, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataSize:I
    if-ge v3, v4, :L4
  :L2
  .line 284
    iget v3, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataSize:I
    if-lt v3, v4, :L3
    sub-int/2addr v1, v2
  .line 287
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    invoke-static { p1, v2, v3, v2, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 288
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/2addr p1, v1
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  .line 289
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    add-int/2addr p1, v1
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 290
    iget-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p1, v2, v1 }, Landroidx/recyclerview/widget/SortedList$Callback;->onInserted(II)V
    goto :L4
  :L3
    if-lt v2, v1, :L6
    sub-int/2addr v4, v3
  .line 295
    iget p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    sub-int/2addr p1, v4
    iput p1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 296
    iget-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { p1, v2, v4 }, Landroidx/recyclerview/widget/SortedList$Callback;->onRemoved(II)V
  :L4
    const/4 p1, 0
  .line 328
    iput-object p1, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    if-nez v0, :L5
  .line 331
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/SortedList;->endBatchedUpdates()V
  :L5
    return-void
  :L6
  .line 300
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    aget-object v3, v4, v3
  .line 301
    aget-object v2, p1, v2
  .line 303
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v3, v2 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v4
    if-gez v4, :L7
  .line 305
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->replaceAllRemove()V
    goto :L1
  :L7
    if-lez v4, :L8
  .line 307
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/SortedList;->replaceAllInsert(Ljava/lang/Object;)V
    goto :L1
  :L8
  .line 309
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v3, v2 }, Landroidx/recyclerview/widget/SortedList$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L9
  .line 312
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->replaceAllRemove()V
  .line 313
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/SortedList;->replaceAllInsert(Ljava/lang/Object;)V
    goto :L1
  :L9
  .line 315
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v5, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    aput-object v2, v4, v5
  .line 316
    iget v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    const/4 v6, 1
    add-int/2addr v4, v6
    iput v4, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    add-int/2addr v5, v6
  .line 317
    iput v5, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
  .line 318
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v3, v2 }, Landroidx/recyclerview/widget/SortedList$Callback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L1
  .line 321
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    iget v5, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    sub-int/2addr v5, v6
  .line 322
    invoke-virtual { v4, v3, v2 }, Landroidx/recyclerview/widget/SortedList$Callback;->getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
  .line 321
    invoke-virtual { v4, v5, v6, v2 }, Landroidx/recyclerview/widget/SortedList$Callback;->onChanged(IILjava/lang/Object;)V
    goto/16 :L1
.end method

.method private replaceAllRemove()V
  .registers 4
  .line 343
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    const/4 v1, 1
    sub-int/2addr v0, v1
    iput v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 344
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    add-int/2addr v0, v1
    iput v0, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
  .line 345
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    iget v2, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    invoke-virtual { v0, v2, v1 }, Landroidx/recyclerview/widget/SortedList$Callback;->onRemoved(II)V
    return-void
.end method

.method private sortAndDedup([Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)I"
    }
  .end annotation
  .registers 9
  .line 355
    array-length v0, p1
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 360
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-static { p1, v0 }, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V
    const/4 v0, 1
    move v2, v1
    move v1, v0
  :L1
  .line 367
    array-length v3, p1
    if-ge v0, v3, :L7
  .line 368
    aget-object v3, p1, v0
  .line 370
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    aget-object v5, p1, v2
    invoke-virtual { v4, v5, v3 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v4
    if-nez v4, :L4
  .line 374
    invoke-direct { p0, v3, p1, v2, v1 }, Landroidx/recyclerview/widget/SortedList;->findSameItem(Ljava/lang/Object;[Ljava/lang/Object;II)I
    move-result v4
    const/4 v5, -1
    if-eq v4, v5, :L2
  .line 377
    aput-object v3, p1, v4
    goto :L6
  :L2
    if-eq v1, v0, :L3
  .line 381
    aput-object v3, p1, v1
  :L3
    add-int/lit8 v1, v1, 1
    goto :L6
  :L4
    if-eq v1, v0, :L5
  .line 388
    aput-object v3, p1, v1
  :L5
    add-int/lit8 v2, v1, 1
    move v6, v2
    move v2, v1
    move v1, v6
  :L6
    add-int/lit8 v0, v0, 1
    goto :L1
  :L7
    return v1
.end method

.method private throwIfInMutationOperation()V
  .registers 3
  .line 481
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    if-nez v0, :L0
    return-void
  :L0
  .line 482
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Data cannot be mutated in the middle of a batch update operation such as addAll or replaceAll."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public add(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)I"
    }
  .end annotation
  .registers 3
  .line 145
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
    const/4 v0, 1
  .line 146
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->add(Ljava/lang/Object;Z)I
    move-result p1
    return p1
.end method

.method public addAll(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "TT;>;)V"
    }
  .end annotation
  .registers 4
  .line 195
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/Object;
  .line 196
    invoke-interface { p1, v0 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    const/4 v0, 1
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->addAll([Ljava/lang/Object;Z)V
    return-void
.end method

.method public varargs addAll([Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 184
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->addAll([Ljava/lang/Object;Z)V
    return-void
.end method

.method public addAll([Ljava/lang/Object;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;Z)V"
    }
  .end annotation
  .registers 4
  .line 164
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 165
    array-length v0, p1
    if-nez v0, :L0
    return-void
  :L0
    if-eqz p2, :L1
  .line 170
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->addAllInternal([Ljava/lang/Object;)V
    return-void
  :L1
  .line 172
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->copyArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->addAllInternal([Ljava/lang/Object;)V
    return-void
.end method

.method public beginBatchedUpdates()V
  .registers 3
  .line 520
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 521
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    instance-of v0, v0, Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    if-eqz v0, :L0
    return-void
  :L0
  .line 524
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mBatchedCallback:Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    if-nez v0, :L1
  .line 525
    new-instance v0, Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/SortedList$BatchedCallback;-><init>(Landroidx/recyclerview/widget/SortedList$Callback;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mBatchedCallback:Landroidx/recyclerview/widget/SortedList$BatchedCallback;
  :L1
  .line 527
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mBatchedCallback:Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    iput-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    return-void
.end method

.method public clear()V
  .registers 5
  .line 824
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 825
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    if-nez v0, :L0
    return-void
  :L0
  .line 829
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v1, v3, v0, v2 }, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V
  .line 830
    iput v3, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
  .line 831
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v1, v3, v0 }, Landroidx/recyclerview/widget/SortedList$Callback;->onRemoved(II)V
    return-void
.end method

.method public endBatchedUpdates()V
  .registers 3
  .line 534
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 535
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    instance-of v1, v0, Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    if-eqz v1, :L0
  .line 536
    check-cast v0, Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/SortedList$BatchedCallback;->dispatchLastEvent()V
  :L0
  .line 538
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mBatchedCallback:Landroidx/recyclerview/widget/SortedList$BatchedCallback;
    if-ne v0, v1, :L1
  .line 539
    iget-object v0, v1, Landroidx/recyclerview/widget/SortedList$BatchedCallback;->mWrappedCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    iput-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
  :L1
    return-void
.end method

.method public get(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IndexOutOfBoundsException;
    }
  .end annotation
  .registers 5
  .line 707
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    if-ge p1, v0, :L1
    if-ltz p1, :L1
  .line 711
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    if-eqz v0, :L0
  .line 714
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    if-lt p1, v1, :L0
    sub-int/2addr p1, v1
  .line 715
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    add-int/2addr p1, v1
    aget-object p1, v0, p1
    return-object p1
  :L0
  .line 718
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aget-object p1, v0, p1
    return-object p1
  :L1
  .line 708
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Asked to get item at "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " but size is "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget v1, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public indexOf(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)I"
    }
  .end annotation
  .registers 9
  .line 730
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    if-eqz v0, :L2
  .line 731
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v5, p0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    const/4 v6, 4
    const/4 v4, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v1 .. v6 }, Landroidx/recyclerview/widget/SortedList;->findIndexOf(Ljava/lang/Object;[Ljava/lang/Object;III)I
    move-result p1
    move-object v0, v1
    move-object v1, v2
    const/4 v6, -1
    if-eq p1, v6, :L0
    return p1
  :L0
  .line 735
    iget-object v2, v0, Landroidx/recyclerview/widget/SortedList;->mOldData:[Ljava/lang/Object;
    iget v3, v0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    iget v4, v0, Landroidx/recyclerview/widget/SortedList;->mOldDataSize:I
    const/4 v5, 4
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/SortedList;->findIndexOf(Ljava/lang/Object;[Ljava/lang/Object;III)I
    move-result p1
    if-eq p1, v6, :L1
  .line 737
    iget v1, v0, Landroidx/recyclerview/widget/SortedList;->mOldDataStart:I
    sub-int/2addr p1, v1
    iget v1, v0, Landroidx/recyclerview/widget/SortedList;->mNewDataStart:I
    add-int/2addr p1, v1
    return p1
  :L1
    return v6
  :L2
    move-object v0, p0
    move-object v1, p1
  .line 741
    iget-object v2, v0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    iget v4, v0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    const/4 v5, 4
    const/4 v3, 0
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/SortedList;->findIndexOf(Ljava/lang/Object;[Ljava/lang/Object;III)I
    move-result p1
    return p1
.end method

.method public recalculatePositionOfItemAt(I)V
  .registers 4
  .line 687
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 689
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->get(I)Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 0
  .line 690
    invoke-direct { p0, p1, v1 }, Landroidx/recyclerview/widget/SortedList;->removeItemAtIndex(IZ)V
  .line 691
    invoke-direct { p0, v0, v1 }, Landroidx/recyclerview/widget/SortedList;->add(Ljava/lang/Object;Z)I
    move-result v0
    if-eq p1, v0, :L0
  .line 693
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v1, p1, v0 }, Landroidx/recyclerview/widget/SortedList$Callback;->onMoved(II)V
  :L0
    return-void
.end method

.method public remove(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .registers 3
  .line 576
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
    const/4 v0, 1
  .line 577
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->remove(Ljava/lang/Object;Z)Z
    move-result p1
    return p1
.end method

.method public removeItemAt(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 4
  .line 588
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 589
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->get(I)Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 1
  .line 590
    invoke-direct { p0, p1, v1 }, Landroidx/recyclerview/widget/SortedList;->removeItemAtIndex(IZ)V
    return-object v0
.end method

.method public replaceAll(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "TT;>;)V"
    }
  .end annotation
  .registers 4
  .line 249
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mTClass:Ljava/lang/Class;
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/Object;
  .line 250
    invoke-interface { p1, v0 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    const/4 v0, 1
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->replaceAll([Ljava/lang/Object;Z)V
    return-void
.end method

.method public varargs replaceAll([Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 237
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/SortedList;->replaceAll([Ljava/lang/Object;Z)V
    return-void
.end method

.method public replaceAll([Ljava/lang/Object;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;Z)V"
    }
  .end annotation
  .registers 3
  .line 219
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
    if-eqz p2, :L0
  .line 222
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->replaceAllInternal([Ljava/lang/Object;)V
    return-void
  :L0
  .line 224
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->copyArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->replaceAllInternal([Ljava/lang/Object;)V
    return-void
.end method

.method public size()I
  .registers 2
  .line 116
    iget v0, p0, Landroidx/recyclerview/widget/SortedList;->mSize:I
    return v0
.end method

.method public updateItemAt(ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;)V"
    }
  .end annotation
  .registers 8
  .line 633
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SortedList;->throwIfInMutationOperation()V
  .line 634
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/SortedList;->get(I)Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 1
    if-eq v0, p2, :L1
  .line 636
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v3, v0, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
    goto :L1
  :L0
    move v3, v1
    goto :L2
  :L1
    move v3, v2
  :L2
    if-eq v0, p2, :L3
  .line 639
    iget-object v4, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v4, v0, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result v4
    if-nez v4, :L3
  .line 641
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mData:[Ljava/lang/Object;
    aput-object p2, v1, p1
    if-eqz v3, :L5
  .line 643
    iget-object v1, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v1, v0, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v1, p1, v2, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->onChanged(IILjava/lang/Object;)V
    return-void
  :L3
    if-eqz v3, :L4
  .line 649
    iget-object v3, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v3, v0, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v3, p1, v2, v0 }, Landroidx/recyclerview/widget/SortedList$Callback;->onChanged(IILjava/lang/Object;)V
  :L4
  .line 652
    invoke-direct { p0, p1, v1 }, Landroidx/recyclerview/widget/SortedList;->removeItemAtIndex(IZ)V
  .line 653
    invoke-direct { p0, p2, v1 }, Landroidx/recyclerview/widget/SortedList;->add(Ljava/lang/Object;Z)I
    move-result p2
    if-eq p1, p2, :L5
  .line 655
    iget-object v0, p0, Landroidx/recyclerview/widget/SortedList;->mCallback:Landroidx/recyclerview/widget/SortedList$Callback;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->onMoved(II)V
  :L5
    return-void
.end method
