.class public final synthetic Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcn/jzvd/JZMediaSystem;

.field public final synthetic f$1:I

.method public synthetic constructor <init>(Lcn/jzvd/JZMediaSystem;I)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;->f$0:Lcn/jzvd/JZMediaSystem;
    iput p2, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;->f$1:I
    return-void
.end method

.method public final run()V
  .registers 3
  .line 0
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;->f$0:Lcn/jzvd/JZMediaSystem;
    iget v1, p0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;->f$1:I
    invoke-virtual { v0, v1 }, Lcn/jzvd/JZMediaSystem;->lambda$onBufferingUpdate$8$cn\u002djzvd\u002dJZMediaSystem(I)V
    return-void
.end method
