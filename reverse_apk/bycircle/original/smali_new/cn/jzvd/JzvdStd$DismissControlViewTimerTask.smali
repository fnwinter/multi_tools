.class public Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;
.super Ljava/util/TimerTask;
.source "JzvdStd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcn/jzvd/JzvdStd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DismissControlViewTimerTask"
.end annotation

.field final synthetic this$0:Lcn/jzvd/JzvdStd;

.method public constructor <init>(Lcn/jzvd/JzvdStd;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 970
    iput-object p1, p0, Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;->this$0:Lcn/jzvd/JzvdStd;
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 974
    iget-object v0, p0, Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;->this$0:Lcn/jzvd/JzvdStd;
    invoke-virtual { v0 }, Lcn/jzvd/JzvdStd;->dissmissControlView()V
    return-void
.end method
