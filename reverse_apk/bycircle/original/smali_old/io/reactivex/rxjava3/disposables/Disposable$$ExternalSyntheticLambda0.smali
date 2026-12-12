.class public final synthetic Lio/reactivex/rxjava3/disposables/Disposable$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/lang/AutoCloseable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lio/reactivex/rxjava3/disposables/Disposable;

.method public synthetic constructor <init>(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/reactivex/rxjava3/disposables/Disposable$$ExternalSyntheticLambda0;->f$0:Lio/reactivex/rxjava3/disposables/Disposable;
    return-void
.end method

.method public final close()V
  .registers 2
  .line 0
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/Disposable$$ExternalSyntheticLambda0;->f$0:Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-interface { v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
    return-void
.end method
