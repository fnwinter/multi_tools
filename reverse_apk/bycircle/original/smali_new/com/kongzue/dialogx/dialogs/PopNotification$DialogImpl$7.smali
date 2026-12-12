.class Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->refreshView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 720
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 4
  .line 723
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onPopNotificationClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    if-eqz v0, :L1
  .line 724
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onPopNotificationClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-interface { v0, v1, p1 }, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
    move-result p1
    if-nez p1, :L0
  .line 725
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
  :L0
    return-void
  :L1
  .line 728
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
    return-void
.end method
