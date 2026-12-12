.class Landroidx/room/RoomTrackingLiveData$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RoomTrackingLiveData.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/RoomTrackingLiveData;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/RoomTrackingLiveData;

.method constructor <init>(Landroidx/room/RoomTrackingLiveData;)V
  .registers 2
  .line 116
    iput-object p1, p0, Landroidx/room/RoomTrackingLiveData$2;->this$0:Landroidx/room/RoomTrackingLiveData;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 120
    iget-object v0, p0, Landroidx/room/RoomTrackingLiveData$2;->this$0:Landroidx/room/RoomTrackingLiveData;
    invoke-virtual { v0 }, Landroidx/room/RoomTrackingLiveData;->hasActiveObservers()Z
    move-result v0
  .line 121
    iget-object v1, p0, Landroidx/room/RoomTrackingLiveData$2;->this$0:Landroidx/room/RoomTrackingLiveData;
    iget-object v1, v1, Landroidx/room/RoomTrackingLiveData;->mInvalid:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v2, 0
    const/4 v3, 1
    invoke-virtual { v1, v2, v3 }, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z
    move-result v1
    if-eqz v1, :L0
    if-eqz v0, :L0
  .line 123
    iget-object v0, p0, Landroidx/room/RoomTrackingLiveData$2;->this$0:Landroidx/room/RoomTrackingLiveData;
    invoke-virtual { v0 }, Landroidx/room/RoomTrackingLiveData;->getQueryExecutor()Ljava/util/concurrent/Executor;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/RoomTrackingLiveData$2;->this$0:Landroidx/room/RoomTrackingLiveData;
    iget-object v1, v1, Landroidx/room/RoomTrackingLiveData;->mRefreshRunnable:Ljava/lang/Runnable;
    invoke-interface { v0, v1 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
  :L0
    return-void
.end method
