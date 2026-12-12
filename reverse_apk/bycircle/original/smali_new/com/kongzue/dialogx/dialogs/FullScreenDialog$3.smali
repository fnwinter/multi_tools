.class Lcom/kongzue/dialogx/dialogs/FullScreenDialog$3;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 462
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method
