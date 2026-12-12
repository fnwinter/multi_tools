.class public Lcn/jzvd/Jzvd$ProgressTimerTask;
.super Ljava/util/TimerTask;
.source "Jzvd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcn/jzvd/Jzvd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "ProgressTimerTask"
.end annotation

.field final synthetic this$0:Lcn/jzvd/Jzvd;

.method public constructor <init>(Lcn/jzvd/Jzvd;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 1121
    iput-object p1, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method synthetic lambda$run$0$cn\u002djzvd\u002dJzvd$ProgressTimerTask()V
  .registers 10
  .line 1127
    iget-object v0, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->getCurrentPositionWhenPlaying()J
    move-result-wide v3
  .line 1128
    iget-object v0, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->getDuration()J
    move-result-wide v5
    const-wide/16 v0, 100
    mul-long/2addr v0, v3
    const-wide/16 v7, 0
    cmp-long v2, v5, v7
    if-nez v2, :L0
    const-wide/16 v7, 1
    goto :L1
  :L0
    move-wide v7, v5
  :L1
  .line 1129
    div-long/2addr v0, v7
    long-to-int v2, v0
  .line 1130
    iget-object v1, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    invoke-virtual/range { v1 .. v6 }, Lcn/jzvd/Jzvd;->onProgress(IJJ)V
    return-void
.end method

.method public run()V
  .registers 3
  .line 1124
    iget-object v0, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    iget v0, v0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 5
    if-eq v0, v1, :L1
    iget-object v0, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    iget v0, v0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 6
    if-eq v0, v1, :L1
    iget-object v0, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    iget v0, v0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 3
    if-ne v0, v1, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 1126
    iget-object v0, p0, Lcn/jzvd/Jzvd$ProgressTimerTask;->this$0:Lcn/jzvd/Jzvd;
    new-instance v1, Lcn/jzvd/Jzvd$ProgressTimerTask$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcn/jzvd/Jzvd$ProgressTimerTask$$ExternalSyntheticLambda0;-><init>(Lcn/jzvd/Jzvd$ProgressTimerTask;)V
    invoke-virtual { v0, v1 }, Lcn/jzvd/Jzvd;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
