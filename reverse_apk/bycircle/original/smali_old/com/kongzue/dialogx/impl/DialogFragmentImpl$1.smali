.class Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "DialogFragmentImpl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->onStart()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/impl/DialogFragmentImpl;

.field final synthetic val$activity:Landroid/app/Activity;

.method constructor <init>(Lcom/kongzue/dialogx/impl/DialogFragmentImpl;Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$activity"
    }
  .end annotation
  .registers 3
  .line 78
    iput-object p1, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;->this$0:Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
    iput-object p2, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;->val$activity:Landroid/app/Activity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 6
  .line 81
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRunningDialogList()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 82
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;->val$activity:Landroid/app/Activity;
    if-ne v1, v2, :L0
    iget-object v1, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;->this$0:Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
    invoke-static { v1 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->access$000(Lcom/kongzue/dialogx/impl/DialogFragmentImpl;)Lcom/kongzue/dialogx/interfaces/BaseDialog;
    move-result-object v1
    if-eq v0, v1, :L0
  .line 83
    instance-of v1, v0, Lcom/kongzue/dialogx/interfaces/NoTouchInterface;
    if-nez v1, :L0
  .line 84
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v1, "onTouch: "
    invoke-direct { p1, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v1, ">>>"
    invoke-static { v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 85
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    const/4 p1, 1
    return p1
  :L1
  .line 90
    iget-object p1, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;->val$activity:Landroid/app/Activity;
    invoke-virtual { p1, p2 }, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method
