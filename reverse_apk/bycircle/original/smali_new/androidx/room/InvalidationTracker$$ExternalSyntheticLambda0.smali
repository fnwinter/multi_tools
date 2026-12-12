.class public final synthetic Landroidx/room/InvalidationTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/room/InvalidationTracker;

.method public synthetic constructor <init>(Landroidx/room/InvalidationTracker;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/room/InvalidationTracker$$ExternalSyntheticLambda0;->f$0:Landroidx/room/InvalidationTracker;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Landroidx/room/InvalidationTracker$$ExternalSyntheticLambda0;->f$0:Landroidx/room/InvalidationTracker;
    invoke-virtual { v0 }, Landroidx/room/InvalidationTracker;->onAutoCloseCallback()V
    return-void
.end method
