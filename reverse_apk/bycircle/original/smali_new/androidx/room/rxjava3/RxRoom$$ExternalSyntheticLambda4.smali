.class public final synthetic Landroidx/room/rxjava3/RxRoom$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/functions/Function;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lio/reactivex/rxjava3/core/Maybe;

.method public synthetic constructor <init>(Lio/reactivex/rxjava3/core/Maybe;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/room/rxjava3/RxRoom$$ExternalSyntheticLambda4;->f$0:Lio/reactivex/rxjava3/core/Maybe;
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-object v0, p0, Landroidx/room/rxjava3/RxRoom$$ExternalSyntheticLambda4;->f$0:Lio/reactivex/rxjava3/core/Maybe;
    invoke-static { v0, p1 }, Landroidx/room/rxjava3/RxRoom;->lambda$createObservable$5(Lio/reactivex/rxjava3/core/Maybe;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/MaybeSource;
    move-result-object p1
    return-object p1
.end method
