.class Landroidx/room/InvalidationTracker$ObservedTableTracker;
.super Ljava/lang/Object;
.source "InvalidationTracker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/InvalidationTracker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ObservedTableTracker"
.end annotation

.field final static ADD:I = 1

.field final static NO_OP:I = 0

.field final static REMOVE:I = 2

.field mNeedsSync:Z

.field final mTableObservers:[J

.field final mTriggerStateChanges:[I

.field final mTriggerStates:[Z

.method constructor <init>(I)V
  .registers 6
  .line 792
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 793
    new-array v0, p1, [J
    iput-object v0, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTableObservers:[J
  .line 794
    new-array v1, p1, [Z
    iput-object v1, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStates:[Z
  .line 795
    new-array p1, p1, [I
    iput-object p1, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStateChanges:[I
    const-wide/16 v2, 0
  .line 796
    invoke-static { v0, v2, v3 }, Ljava/util/Arrays;->fill([JJ)V
    const/4 p1, 0
  .line 797
    invoke-static { v1, p1 }, Ljava/util/Arrays;->fill([ZZ)V
    return-void
.end method

.method getTablesToSync()[I
  .catchall { :L0 .. :L11 } :L10
  .registers 9
  .line 855
    monitor-enter p0
  :L0
  .line 856
    iget-boolean v0, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mNeedsSync:Z
    if-nez v0, :L1
    const/4 v0, 0
  .line 857
    monitor-exit p0
    return-object v0
  :L1
  .line 859
    iget-object v0, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTableObservers:[J
    array-length v0, v0
    const/4 v1, 0
    move v2, v1
  :L2
    if-ge v2, v0, :L9
  .line 861
    iget-object v3, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTableObservers:[J
    aget-wide v4, v3, v2
    const-wide/16 v6, 0
    cmp-long v3, v4, v6
    const/4 v4, 1
    if-lez v3, :L3
    move v3, v4
    goto :L4
  :L3
    move v3, v1
  :L4
  .line 862
    iget-object v5, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStates:[Z
    aget-boolean v6, v5, v2
    if-eq v3, v6, :L7
  .line 863
    iget-object v6, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStateChanges:[I
    if-eqz v3, :L5
    goto :L6
  :L5
    const/4 v4, 2
  :L6
    aput v4, v6, v2
    goto :L8
  :L7
  .line 865
    iget-object v4, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStateChanges:[I
    aput v1, v4, v2
  :L8
  .line 867
    aput-boolean v3, v5, v2
    add-int/lit8 v2, v2, 1
    goto :L2
  :L9
  .line 869
    iput-boolean v1, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mNeedsSync:Z
  .line 870
    iget-object v0, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStateChanges:[I
    invoke-virtual { v0 }, [I->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [I
    monitor-exit p0
    return-object v0
  :L10
    move-exception v0
  .line 871
    monitor-exit p0
  :L11
    throw v0
.end method

.method varargs onAdded([I)Z
  .catchall { :L0 .. :L5 } :L4
  .registers 11
  .line 805
    monitor-enter p0
  :L0
  .line 806
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L1
    if-ge v1, v0, :L3
    aget v3, p1, v1
  .line 807
    iget-object v4, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTableObservers:[J
    aget-wide v5, v4, v3
    const-wide/16 v7, 1
    add-long/2addr v7, v5
  .line 808
    aput-wide v7, v4, v3
    const-wide/16 v3, 0
    cmp-long v3, v5, v3
    if-nez v3, :L2
    const/4 v2, 1
  .line 810
    iput-boolean v2, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mNeedsSync:Z
  :L2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
  .line 814
    monitor-exit p0
    return v2
  :L4
    move-exception p1
    monitor-exit p0
  :L5
    throw p1
.end method

.method varargs onRemoved([I)Z
  .catchall { :L0 .. :L5 } :L4
  .registers 13
  .line 823
    monitor-enter p0
  :L0
  .line 824
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L1
    if-ge v1, v0, :L3
    aget v3, p1, v1
  .line 825
    iget-object v4, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTableObservers:[J
    aget-wide v5, v4, v3
    const-wide/16 v7, 1
    sub-long v9, v5, v7
  .line 826
    aput-wide v9, v4, v3
    cmp-long v3, v5, v7
    if-nez v3, :L2
    const/4 v2, 1
  .line 828
    iput-boolean v2, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mNeedsSync:Z
  :L2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
  .line 832
    monitor-exit p0
    return v2
  :L4
    move-exception p1
    monitor-exit p0
  :L5
    throw p1
.end method

.method resetTriggerState()V
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 841
    monitor-enter p0
  :L0
  .line 842
    iget-object v0, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mTriggerStates:[Z
    const/4 v1, 0
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([ZZ)V
    const/4 v0, 1
  .line 843
    iput-boolean v0, p0, Landroidx/room/InvalidationTracker$ObservedTableTracker;->mNeedsSync:Z
  .line 844
    monitor-exit p0
    return-void
  :L1
    move-exception v0
    monitor-exit p0
  :L2
    throw v0
.end method
