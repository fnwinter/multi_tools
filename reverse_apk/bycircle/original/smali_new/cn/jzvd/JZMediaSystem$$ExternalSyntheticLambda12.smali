.class public final synthetic Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcn/jzvd/JZMediaSystem;

.method public synthetic constructor <init>(Lcn/jzvd/JZMediaSystem;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda12;->f$0:Lcn/jzvd/JZMediaSystem;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda12;->f$0:Lcn/jzvd/JZMediaSystem;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaSystem;->lambda$onSeekComplete$9$cn\u002djzvd\u002dJZMediaSystem()V
    return-void
.end method
