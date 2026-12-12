.class Landroidx/room/InvalidationTracker$WeakObserver;
.super Landroidx/room/InvalidationTracker$Observer;
.source "InvalidationTracker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/InvalidationTracker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "WeakObserver"
.end annotation

.field final mDelegateRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroidx/room/InvalidationTracker$Observer;",
      ">;"
    }
  .end annotation
.end field

.field final mTracker:Landroidx/room/InvalidationTracker;

.method constructor <init>(Landroidx/room/InvalidationTracker;Landroidx/room/InvalidationTracker$Observer;)V
  .registers 4
  .line 885
    iget-object v0, p2, Landroidx/room/InvalidationTracker$Observer;->mTables:[Ljava/lang/String;
    invoke-direct { p0, v0 }, Landroidx/room/InvalidationTracker$Observer;-><init>([Ljava/lang/String;)V
  .line 886
    iput-object p1, p0, Landroidx/room/InvalidationTracker$WeakObserver;->mTracker:Landroidx/room/InvalidationTracker;
  .line 887
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-direct { p1, p2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Landroidx/room/InvalidationTracker$WeakObserver;->mDelegateRef:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public onInvalidated(Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 892
    iget-object v0, p0, Landroidx/room/InvalidationTracker$WeakObserver;->mDelegateRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/room/InvalidationTracker$Observer;
    if-nez v0, :L0
  .line 894
    iget-object p1, p0, Landroidx/room/InvalidationTracker$WeakObserver;->mTracker:Landroidx/room/InvalidationTracker;
    invoke-virtual { p1, p0 }, Landroidx/room/InvalidationTracker;->removeObserver(Landroidx/room/InvalidationTracker$Observer;)V
    return-void
  :L0
  .line 896
    invoke-virtual { v0, p1 }, Landroidx/room/InvalidationTracker$Observer;->onInvalidated(Ljava/util/Set;)V
    return-void
.end method
