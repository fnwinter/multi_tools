.class Lcn/jzvd/JzvdStd$2;
.super Landroid/content/BroadcastReceiver;
.source "JzvdStd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcn/jzvd/JzvdStd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcn/jzvd/JzvdStd;

.method constructor <init>(Lcn/jzvd/JzvdStd;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 90
    iput-object p1, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "intent"
    }
  .end annotation
  .registers 4
  .line 93
    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L1
  .line 94
    invoke-static { p1 }, Lcn/jzvd/JZUtils;->isWifiConnected(Landroid/content/Context;)Z
    move-result p1
  .line 95
    iget-object p2, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    iget-boolean p2, p2, Lcn/jzvd/JzvdStd;->mIsWifi:Z
    if-ne p2, p1, :L0
    return-void
  :L0
  .line 96
    iget-object p2, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    iput-boolean p1, p2, Lcn/jzvd/JzvdStd;->mIsWifi:Z
  .line 97
    iget-object p1, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    iget-boolean p1, p1, Lcn/jzvd/JzvdStd;->mIsWifi:Z
    if-nez p1, :L1
    sget-boolean p1, Lcn/jzvd/Jzvd;->WIFI_TIP_DIALOG_SHOWED:Z
    if-nez p1, :L1
    iget-object p1, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    iget p1, p1, Lcn/jzvd/JzvdStd;->state:I
    const/4 p2, 5
    if-ne p1, p2, :L1
  .line 98
    iget-object p1, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    iget-object p1, p1, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->performClick()Z
  .line 99
    iget-object p1, p0, Lcn/jzvd/JzvdStd$2;->this$0:Lcn/jzvd/JzvdStd;
    invoke-virtual { p1 }, Lcn/jzvd/JzvdStd;->showWifiDialog()V
  :L1
    return-void
.end method
