.class Lcom/baidu/trace/LBSTraceClient$ClientListener;
.super Lcom/baidu/trace/IListener$Stub;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/LBSTraceClient;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ClientListener"
.end annotation

.field private traceClient:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/baidu/trace/LBSTraceClient;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/baidu/trace/LBSTraceClient;)V
  .registers 3
    invoke-direct { p0 }, Lcom/baidu/trace/IListener$Stub;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method private sendMessage(I)V
  .registers 3
    new-instance v0, Landroid/os/Message;
    invoke-direct { v0 }, Landroid/os/Message;-><init>()V
    iput p1, v0, Landroid/os/Message;->what:I
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
    move-result-object p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
    move-result-object p1
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/LBSTraceClient$a;->sendMessage(Landroid/os/Message;)Z
  :L0
    return-void
.end method

.method public extendedOperationCallback(ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L2
  .registers 4
    const/16 v0, 172
    if-eqz p1, :L0
    invoke-direct { p0, v0 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;->sendMessage(I)V
    return-void
  :L0
    new-instance p1, Lorg/json/JSONObject;
    invoke-direct { p1, p2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string p2, "accessKey"
    invoke-virtual { p1, p2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    sput-object p2, Lcom/baidu/trace/h;->a:Ljava/lang/String;
    const-string p2, "secretKey"
    invoke-virtual { p1, p2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    sput-object p2, Lcom/baidu/trace/h;->c:Ljava/lang/String;
    const-string/jumbo p2, "token"
    invoke-virtual { p1, p2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    sput-object p2, Lcom/baidu/trace/h;->d:Ljava/lang/String;
    const-string p2, "expireTime"
    invoke-virtual { p1, p2 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide p1
    sput-wide p1, Lcom/baidu/trace/h;->b:J
    invoke-static { }, Lcom/baidu/trace/j;->a()V
  :L1
    const/16 v0, 171
  :L2
    invoke-direct { p0, v0 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;->sendMessage(I)V
    return-void
.end method

.method public gatherAttribute(J)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 6
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceClient;
    if-eqz v0, :L1
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeti(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnCustomAttributeListener;
    move-result-object v1
    if-eqz v1, :L1
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "LC-GPS locTime is: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeti(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnCustomAttributeListener;
    move-result-object v1
    invoke-interface { v1, p1, p2 }, Lcom/baidu/trace/model/OnCustomAttributeListener;->onTrackAttributeCallback(J)Ljava/util/Map;
    move-result-object p1
    if-nez p1, :L0
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeti(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnCustomAttributeListener;
    move-result-object p1
    invoke-interface { p1 }, Lcom/baidu/trace/model/OnCustomAttributeListener;->onTrackAttributeCallback()Ljava/util/Map;
    move-result-object p1
  :L0
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public pushCallback(BLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 4
    new-instance v0, Landroid/os/Message;
    invoke-direct { v0 }, Landroid/os/Message;-><init>()V
    iput p1, v0, Landroid/os/Message;->arg1:I
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    const/16 p1, 162
    iput p1, v0, Landroid/os/Message;->what:I
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
    move-result-object p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
    move-result-object p1
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/LBSTraceClient$a;->sendMessage(Landroid/os/Message;)Z
  :L0
    return-void
.end method

.method public startGatherCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;->sendMessage(I)V
    return-void
.end method

.method public startTraceCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;->sendMessage(I)V
    return-void
.end method

.method public stopGatherCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;->sendMessage(I)V
    return-void
.end method

.method public stopTraceCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;->sendMessage(I)V
    return-void
.end method

.method public uploadCallback(III)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 6
    new-instance v0, Landroid/os/Message;
    invoke-direct { v0 }, Landroid/os/Message;-><init>()V
    iput p1, v0, Landroid/os/Message;->what:I
    new-instance p1, Landroid/os/Bundle;
    invoke-direct { p1 }, Landroid/os/Bundle;-><init>()V
    const-string v1, "length"
    invoke-virtual { p1, v1, p2 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string/jumbo p2, "time"
    invoke-virtual { p1, p2, p3 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    invoke-virtual { v0, p1 }, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
    move-result-object p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient$ClientListener;->traceClient:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
    move-result-object p1
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/LBSTraceClient$a;->sendMessage(Landroid/os/Message;)Z
  :L0
    return-void
.end method
