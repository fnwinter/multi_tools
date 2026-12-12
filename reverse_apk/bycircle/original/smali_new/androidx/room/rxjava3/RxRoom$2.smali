.class Landroidx/room/rxjava3/RxRoom$2;
.super Landroidx/room/InvalidationTracker$Observer;
.source "RxRoom.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/room/rxjava3/RxRoom;->lambda$createObservable$4([Ljava/lang/String;Landroidx/room/RoomDatabase;Lio/reactivex/rxjava3/core/ObservableEmitter;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$emitter:Lio/reactivex/rxjava3/core/ObservableEmitter;

.method constructor <init>([Ljava/lang/String;Lio/reactivex/rxjava3/core/ObservableEmitter;)V
  .registers 3
  .line 130
    iput-object p2, p0, Landroidx/room/rxjava3/RxRoom$2;->val$emitter:Lio/reactivex/rxjava3/core/ObservableEmitter;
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
  .line 133
    iget-object p1, p0, Landroidx/room/rxjava3/RxRoom$2;->val$emitter:Lio/reactivex/rxjava3/core/ObservableEmitter;
    sget-object v0, Landroidx/room/rxjava3/RxRoom;->NOTHING:Ljava/lang/Object;
    invoke-interface { p1, v0 }, Lio/reactivex/rxjava3/core/ObservableEmitter;->onNext(Ljava/lang/Object;)V
    return-void
.end method
