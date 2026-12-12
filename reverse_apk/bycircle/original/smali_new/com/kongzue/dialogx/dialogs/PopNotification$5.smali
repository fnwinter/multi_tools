.class Lcom/kongzue/dialogx/dialogs/PopNotification$5;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/PopNotification;",
    ">;"
  }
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
  .line 899
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$5;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method
