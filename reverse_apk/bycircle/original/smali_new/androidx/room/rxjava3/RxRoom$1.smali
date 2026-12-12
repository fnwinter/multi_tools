.class Landroidx/room/rxjava3/RxRoom$1;
.super Landroidx/room/InvalidationTracker$Observer;
.source "RxRoom.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/room/rxjava3/RxRoom;->lambda$createFlowable$1([Ljava/lang/String;Landroidx/room/RoomDatabase;Lio/reactivex/rxjava3/core/FlowableEmitter;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$emitter:Lio/reactivex/rxjava3/core/FlowableEmitter;

.method constructor <init>([Ljava/lang/String;Lio/reactivex/rxjava3/core/FlowableEmitter;)V
  .registers 3
  .line 69
    iput-object p2, p0, Landroidx/room/rxjava3/RxRoom$1;->val$emitter:Lio/reactivex/rxjava3/core/FlowableEmitter;
    invoke-direct { p0, p1 }, Landroidx/room/InvalidationTracker$Observer;-><init>([Ljava/lang/String;)V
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
  .line 72
    iget-object p1, p0, Landroidx/room/rxjava3/RxRoom$1;->val$emitter:Lio/reactivex/rxjava3/core/FlowableEmitter;
    invoke-interface { p1 }, Lio/reactivex/rxjava3/core/FlowableEmitter;->isCancelled()Z
    move-result p1
    if-nez p1, :L0
  .line 73
    iget-object p1, p0, Landroidx/room/rxjava3/RxRoom$1;->val$emitter:Lio/reactivex/rxjava3/core/FlowableEmitter;
    sget-object v0, Landroidx/room/rxjava3/RxRoom;->NOTHING:Ljava/lang/Object;
    invoke-interface { p1, v0 }, Lio/reactivex/rxjava3/core/FlowableEmitter;->onNext(Ljava/lang/Object;)V
  :L0
    return-void
.end method
