.class Lcom/kongzue/dialogx/dialogs/PopNotification$1;
.super Ljava/util/TimerTask;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 451
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$1;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 454
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$1;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
    return-void
.end method
