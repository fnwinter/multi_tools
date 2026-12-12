.class Lcom/lxj/xpopup/util/KeyboardUtils$SoftInputReceiver;
.super Landroid/os/ResultReceiver;
.source "KeyboardUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/util/KeyboardUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "SoftInputReceiver"
.end annotation

.field private context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 103
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    invoke-direct { p0, v0 }, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V
  .line 104
    iput-object p1, p0, Lcom/lxj/xpopup/util/KeyboardUtils$SoftInputReceiver;->context:Landroid/content/Context;
    return-void
.end method

.method protected onReceiveResult(ILandroid/os/Bundle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "resultCode",
      "resultData"
    }
  .end annotation
  .registers 3
  .line 109
    invoke-super { p0, p1, p2 }, Landroid/os/ResultReceiver;->onReceiveResult(ILandroid/os/Bundle;)V
    const/4 p2, 1
    if-eq p1, p2, :L0
    const/4 p2, 3
    if-ne p1, p2, :L1
  :L0
  .line 112
    iget-object p1, p0, Lcom/lxj/xpopup/util/KeyboardUtils$SoftInputReceiver;->context:Landroid/content/Context;
    invoke-static { p1 }, Lcom/lxj/xpopup/util/KeyboardUtils;->toggleSoftInput(Landroid/content/Context;)V
  :L1
    const/4 p1, 0
  .line 114
    iput-object p1, p0, Lcom/lxj/xpopup/util/KeyboardUtils$SoftInputReceiver;->context:Landroid/content/Context;
    return-void
.end method
