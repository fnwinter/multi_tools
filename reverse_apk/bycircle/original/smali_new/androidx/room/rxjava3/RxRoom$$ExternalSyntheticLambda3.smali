.class public final synthetic Landroidx/room/rxjava3/RxRoom$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/core/SingleOnSubscribe;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Ljava/util/concurrent/Callable;

.method public synthetic constructor <init>(Ljava/util/concurrent/Callable;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/room/rxjava3/RxRoom$$ExternalSyntheticLambda3;->f$0:Ljava/util/concurrent/Callable;
    return-void
.end method

.method public final subscribe(Lio/reactivex/rxjava3/core/SingleEmitter;)V
  .registers 3
  .line 0
    iget-object v0, p0, Landroidx/room/rxjava3/RxRoom$$ExternalSyntheticLambda3;->f$0:Ljava/util/concurrent/Callable;
    invoke-static { v0, p1 }, Landroidx/room/rxjava3/RxRoom;->lambda$createSingle$6(Ljava/util/concurrent/Callable;Lio/reactivex/rxjava3/core/SingleEmitter;)V
    return-void
.end method
