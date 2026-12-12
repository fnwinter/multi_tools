.class Lcom/kongzue/dialogx/dialogs/BottomDialog$4;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 744
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$4;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method
