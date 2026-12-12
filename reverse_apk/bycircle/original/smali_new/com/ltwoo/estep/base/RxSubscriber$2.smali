.class Lcom/ltwoo/estep/base/RxSubscriber$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RxSubscriber.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/base/RxSubscriber;->onStart()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/base/RxSubscriber;

.method constructor <init>(Lcom/ltwoo/estep/base/RxSubscriber;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 76
    iput-object p1, p0, Lcom/ltwoo/estep/base/RxSubscriber$2;->this$0:Lcom/ltwoo/estep/base/RxSubscriber;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 79
    iget-object v0, p0, Lcom/ltwoo/estep/base/RxSubscriber$2;->this$0:Lcom/ltwoo/estep/base/RxSubscriber;
    invoke-static { v0 }, Lcom/ltwoo/estep/base/RxSubscriber;->\u002d$$Nest$fgetmContext(Lcom/ltwoo/estep/base/RxSubscriber;)Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/ltwoo/estep/base/RxSubscriber$2;->this$0:Lcom/ltwoo/estep/base/RxSubscriber;
    invoke-static { v2 }, Lcom/ltwoo/estep/base/RxSubscriber;->\u002d$$Nest$fgetmsg(Lcom/ltwoo/estep/base/RxSubscriber;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 1
    invoke-static { v1, v2, v3 }, Lcom/ltwoo/estep/utils/DialogUtils;->showDialogForLoading(Landroid/content/Context;Ljava/lang/String;Z)Landroid/app/Dialog;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/base/RxSubscriber;->\u002d$$Nest$fputmLoadDialog(Lcom/ltwoo/estep/base/RxSubscriber;Landroid/app/Dialog;)V
    return-void
.end method
