.class Lcom/kongzue/dialogx/interfaces/BaseDialog$7;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/LifecycleEventObserver;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/interfaces/BaseDialog;

.method constructor <init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 618
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$7;->this$0:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "source",
      "event"
    }
  .end annotation
  .registers 3
  .line 621
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;
    if-ne p2, p1, :L0
  .line 622
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->recycleDialog(Landroid/app/Activity;)V
  :L0
    return-void
.end method
