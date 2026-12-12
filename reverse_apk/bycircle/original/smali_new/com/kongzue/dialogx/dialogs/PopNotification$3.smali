.class Lcom/kongzue/dialogx/dialogs/PopNotification$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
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
  .line 880
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$3;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 883
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$3;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$3;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->refreshView()V
  :L0
    return-void
.end method
