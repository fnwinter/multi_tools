.class public final synthetic Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcn/jzvd/JZMediaSystem;

.field public final synthetic f$1:J

.method public synthetic constructor <init>(Lcn/jzvd/JZMediaSystem;J)V
  .registers 4
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;->f$0:Lcn/jzvd/JZMediaSystem;
    iput-wide p2, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;->f$1:J
    return-void
.end method

.method public final run()V
  .registers 4
  .line 0
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;->f$0:Lcn/jzvd/JZMediaSystem;
    iget-wide v1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;->f$1:J
    invoke-virtual { v0, v1, v2 }, Lcn/jzvd/JZMediaSystem;->lambda$seekTo$3$cn\u002djzvd\u002dJZMediaSystem(J)V
    return-void
.end method
