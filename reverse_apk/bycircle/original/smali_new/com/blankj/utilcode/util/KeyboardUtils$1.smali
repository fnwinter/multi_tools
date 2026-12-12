.class Lcom/blankj/utilcode/util/KeyboardUtils$1;
.super Landroid/os/ResultReceiver;
.source "KeyboardUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/KeyboardUtils;->showSoftInput(Landroid/view/View;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>(Landroid/os/Handler;)V
  .registers 2
  .line 89
    invoke-direct { p0, p1 }, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method protected onReceiveResult(ILandroid/os/Bundle;)V
  .registers 3
    const/4 p2, 1
    if-eq p1, p2, :L1
    const/4 p2, 3
    if-ne p1, p2, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 94
    invoke-static { }, Lcom/blankj/utilcode/util/KeyboardUtils;->toggleSoftInput()V
    return-void
.end method
