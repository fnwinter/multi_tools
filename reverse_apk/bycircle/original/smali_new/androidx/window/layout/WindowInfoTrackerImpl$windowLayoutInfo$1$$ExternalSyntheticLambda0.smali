.class public final synthetic Landroidx/window/layout/WindowInfoTrackerImpl$windowLayoutInfo$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroidx/core/util/Consumer;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lkotlinx/coroutines/channels/Channel;

.method public synthetic constructor <init>(Lkotlinx/coroutines/channels/Channel;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/window/layout/WindowInfoTrackerImpl$windowLayoutInfo$1$$ExternalSyntheticLambda0;->f$0:Lkotlinx/coroutines/channels/Channel;
    return-void
.end method

.method public final accept(Ljava/lang/Object;)V
  .registers 3
  .line 0
    iget-object v0, p0, Landroidx/window/layout/WindowInfoTrackerImpl$windowLayoutInfo$1$$ExternalSyntheticLambda0;->f$0:Lkotlinx/coroutines/channels/Channel;
    check-cast p1, Landroidx/window/layout/WindowLayoutInfo;
    invoke-static { v0, p1 }, Landroidx/window/layout/WindowInfoTrackerImpl$windowLayoutInfo$1;->$r8$lambda$hE\u002dbCPgu4I5_fFHbNPK3KEKXF90(Lkotlinx/coroutines/channels/Channel;Landroidx/window/layout/WindowLayoutInfo;)V
    return-void
.end method
