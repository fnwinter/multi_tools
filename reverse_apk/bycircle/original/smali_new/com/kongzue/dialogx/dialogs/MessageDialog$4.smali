.class Lcom/kongzue/dialogx/dialogs/MessageDialog$4;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 834
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$4;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method
