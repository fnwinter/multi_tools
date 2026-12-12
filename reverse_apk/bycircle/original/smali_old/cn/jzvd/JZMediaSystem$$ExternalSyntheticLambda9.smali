.class public final synthetic Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroid/media/MediaPlayer;

.field public final synthetic f$1:Landroid/os/HandlerThread;

.method public synthetic constructor <init>(Landroid/media/MediaPlayer;Landroid/os/HandlerThread;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;->f$0:Landroid/media/MediaPlayer;
    iput-object p2, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;->f$1:Landroid/os/HandlerThread;
    return-void
.end method

.method public final run()V
  .registers 3
  .line 0
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;->f$0:Landroid/media/MediaPlayer;
    iget-object v1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;->f$1:Landroid/os/HandlerThread;
    invoke-static { v0, v1 }, Lcn/jzvd/JZMediaSystem;->lambda$release$4(Landroid/media/MediaPlayer;Landroid/os/HandlerThread;)V
    return-void
.end method
