.class Lcn/jzvd/JzvdStd$1;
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
  .line 59
    iput-object p1, p0, Lcn/jzvd/JzvdStd$1;->this$0:Lcn/jzvd/JzvdStd;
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
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  .line 61
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object p1
  .line 62
    const-string v0, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L3
  .line 63
    const-string p1, "level"
    const/4 v0, 0
    invoke-virtual { p2, p1, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p1
  .line 64
    const-string v0, "scale"
    const/16 v1, 100
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p2
    mul-int/2addr p1, v1
  .line 65
    div-int/2addr p1, p2
  .line 66
    sput p1, Lcn/jzvd/JzvdStd;->LAST_GET_BATTERYLEVEL_PERCENT:I
  .line 67
    iget-object p1, p0, Lcn/jzvd/JzvdStd$1;->this$0:Lcn/jzvd/JzvdStd;
    invoke-virtual { p1 }, Lcn/jzvd/JzvdStd;->setBatteryLevel()V
  :L0
  .line 69
    iget-object p1, p0, Lcn/jzvd/JzvdStd$1;->this$0:Lcn/jzvd/JzvdStd;
    iget-object p1, p1, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    iget-object p2, p0, Lcn/jzvd/JzvdStd$1;->this$0:Lcn/jzvd/JzvdStd;
    iget-object p2, p2, Lcn/jzvd/JzvdStd;->battertReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { p1, p2 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 71
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method
