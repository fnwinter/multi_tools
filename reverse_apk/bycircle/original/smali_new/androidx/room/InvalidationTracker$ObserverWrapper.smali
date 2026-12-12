.class Landroidx/room/InvalidationTracker$ObserverWrapper;
.super Ljava/lang/Object;
.source "InvalidationTracker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/InvalidationTracker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ObserverWrapper"
.end annotation

.field final mObserver:Landroidx/room/InvalidationTracker$Observer;

.field private final mSingleTableSet:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field final mTableIds:[I

.field private final mTableNames:[Ljava/lang/String;

.method constructor <init>(Landroidx/room/InvalidationTracker$Observer;[I[Ljava/lang/String;)V
  .registers 4
  .line 652
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 653
    iput-object p1, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mObserver:Landroidx/room/InvalidationTracker$Observer;
  .line 654
    iput-object p2, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableIds:[I
  .line 655
    iput-object p3, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableNames:[Ljava/lang/String;
  .line 656
    array-length p1, p2
    const/4 p2, 1
    if-ne p1, p2, :L0
  .line 657
    new-instance p1, Ljava/util/HashSet;
    invoke-direct { p1 }, Ljava/util/HashSet;-><init>()V
    const/4 p2, 0
  .line 658
    aget-object p2, p3, p2
    invoke-virtual { p1, p2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 659
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    iput-object p1, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mSingleTableSet:Ljava/util/Set;
    return-void
  :L0
    const/4 p1, 0
  .line 661
    iput-object p1, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mSingleTableSet:Ljava/util/Set;
    return-void
.end method

.method notifyByTableInvalidStatus(Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 673
    iget-object v0, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableIds:[I
    array-length v0, v0
    const/4 v1, 0
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L4
  .line 675
    iget-object v3, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableIds:[I
    aget v3, v3, v2
  .line 676
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { p1, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
    const/4 v3, 1
    if-ne v0, v3, :L1
  .line 679
    iget-object v1, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mSingleTableSet:Ljava/util/Set;
    goto :L3
  :L1
    if-nez v1, :L2
  .line 682
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1, v0 }, Ljava/util/HashSet;-><init>(I)V
  :L2
  .line 684
    iget-object v3, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableNames:[Ljava/lang/String;
    aget-object v3, v3, v2
    invoke-interface { v1, v3 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L4
    if-eqz v1, :L5
  .line 689
    iget-object p1, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mObserver:Landroidx/room/InvalidationTracker$Observer;
    invoke-virtual { p1, v1 }, Landroidx/room/InvalidationTracker$Observer;->onInvalidated(Ljava/util/Set;)V
  :L5
    return-void
.end method

.method notifyByTableNames([Ljava/lang/String;)V
  .registers 13
  .line 701
    iget-object v0, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableNames:[Ljava/lang/String;
    array-length v0, v0
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 0
    if-ne v0, v1, :L2
  .line 702
    array-length v0, p1
    move v1, v2
  :L0
    if-ge v1, v0, :L8
    aget-object v4, p1, v1
  .line 703
    iget-object v5, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableNames:[Ljava/lang/String;
    aget-object v5, v5, v2
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L1
  .line 705
    iget-object v3, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mSingleTableSet:Ljava/util/Set;
    goto :L8
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 710
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
  .line 711
    array-length v1, p1
    move v4, v2
  :L3
    if-ge v4, v1, :L7
    aget-object v5, p1, v4
  .line 712
    iget-object v6, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableNames:[Ljava/lang/String;
    array-length v7, v6
    move v8, v2
  :L4
    if-ge v8, v7, :L6
    aget-object v9, v6, v8
  .line 713
    invoke-virtual { v9, v5 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L5
  .line 714
    invoke-virtual { v0, v9 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :L6
  :L5
    add-int/lit8 v8, v8, 1
    goto :L4
  :L6
    add-int/lit8 v4, v4, 1
    goto :L3
  :L7
  .line 719
    invoke-virtual { v0 }, Ljava/util/HashSet;->size()I
    move-result p1
    if-lez p1, :L8
    move-object v3, v0
  :L8
    if-eqz v3, :L9
  .line 724
    iget-object p1, p0, Landroidx/room/InvalidationTracker$ObserverWrapper;->mObserver:Landroidx/room/InvalidationTracker$Observer;
    invoke-virtual { p1, v3 }, Landroidx/room/InvalidationTracker$Observer;->onInvalidated(Ljava/util/Set;)V
  :L9
    return-void
.end method
