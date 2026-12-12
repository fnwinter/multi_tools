.class final Lcom/kongzue/dialogx/util/WindowUtil$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "WindowUtil.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/WindowUtil;->showNow(Landroid/app/Activity;Landroid/view/View;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$activity:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "val$activity"
    }
  .end annotation
  .registers 2
  .line 84
    iput-object p1, p0, Lcom/kongzue/dialogx/util/WindowUtil$2;->val$activity:Landroid/app/Activity;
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
  .line 87
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRunningDialogList()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    add-int/lit8 p1, p1, -1
  :L0
    if-ltz p1, :L3
  .line 88
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRunningDialogList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 89
    instance-of v1, v0, Lcom/kongzue/dialogx/interfaces/NoTouchInterface;
    if-nez v1, :L2
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/util/WindowUtil$2;->val$activity:Landroid/app/Activity;
    if-ne v1, v2, :L2
  .line 90
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object p1
    if-nez p1, :L1
    const/4 p1, 0
    return p1
  :L1
  .line 93
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L2
    add-int/lit8 p1, p1, -1
    goto :L0
  :L3
  .line 96
    iget-object p1, p0, Lcom/kongzue/dialogx/util/WindowUtil$2;->val$activity:Landroid/app/Activity;
    invoke-virtual { p1, p2 }, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method
