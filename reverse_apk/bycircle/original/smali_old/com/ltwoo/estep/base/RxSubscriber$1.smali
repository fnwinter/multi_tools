.class Lcom/ltwoo/estep/base/RxSubscriber$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RxSubscriber.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/base/RxSubscriber;->onComplete()V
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
  .line 65
    iput-object p1, p0, Lcom/ltwoo/estep/base/RxSubscriber$1;->this$0:Lcom/ltwoo/estep/base/RxSubscriber;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 68
    iget-object v0, p0, Lcom/ltwoo/estep/base/RxSubscriber$1;->this$0:Lcom/ltwoo/estep/base/RxSubscriber;
    invoke-static { v0 }, Lcom/ltwoo/estep/base/RxSubscriber;->\u002d$$Nest$fgetmLoadDialog(Lcom/ltwoo/estep/base/RxSubscriber;)Landroid/app/Dialog;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/base/RxSubscriber$1;->this$0:Lcom/ltwoo/estep/base/RxSubscriber;
    invoke-static { v1 }, Lcom/ltwoo/estep/base/RxSubscriber;->\u002d$$Nest$fgetmContext(Lcom/ltwoo/estep/base/RxSubscriber;)Landroid/content/Context;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/DialogUtils;->cancelDialogForLoading(Landroid/app/Dialog;Landroid/content/Context;)V
    return-void
.end method
