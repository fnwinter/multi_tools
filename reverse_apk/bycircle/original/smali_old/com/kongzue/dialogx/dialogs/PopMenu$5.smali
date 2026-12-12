.class Lcom/kongzue/dialogx/dialogs/PopMenu$5;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/PopMenu;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 813
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$5;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method
