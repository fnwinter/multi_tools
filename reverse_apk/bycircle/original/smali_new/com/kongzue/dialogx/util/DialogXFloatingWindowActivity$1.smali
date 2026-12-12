.class Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "DialogXFloatingWindowActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;

.method constructor <init>(Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 55
    iput-object p1, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity$1;->this$0:Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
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
  .registers 4
  .line 58
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 v0, 3
    if-eq p1, v0, :L0
  .line 59
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-eqz p1, :L0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    instance-of p1, p1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    if-nez p1, :L0
  .line 60
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
