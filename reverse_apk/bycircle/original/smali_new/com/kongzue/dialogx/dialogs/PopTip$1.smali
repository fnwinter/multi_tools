.class Lcom/kongzue/dialogx/dialogs/PopTip$1;
.super Ljava/util/TimerTask;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopTip;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopTip;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 405
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$1;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 408
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$1;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss()V
    return-void
.end method
