.class Lcom/clj/fastble/bluetooth/BleConnector$1;
.super Landroid/os/Handler;
.source "BleConnector.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/clj/fastble/bluetooth/BleConnector;-><init>(Lcom/clj/fastble/bluetooth/BleBluetooth;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/clj/fastble/bluetooth/BleConnector;

.method constructor <init>(Lcom/clj/fastble/bluetooth/BleConnector;Landroid/os/Looper;)V
  .registers 3
  .line 45
    iput-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-direct { p0, p2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 5
  .line 48
    invoke-super { p0, p1 }, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
  .line 49
    iget v0, p1, Landroid/os/Message;->what:I
    const/16 v1, 49
    if-eq v0, v1, :L19
    const/16 v1, 50
    if-eq v0, v1, :L17
    const/16 v1, 65
    if-eq v0, v1, :L16
    const/16 v1, 66
    if-eq v0, v1, :L14
    const/16 v1, 81
    if-eq v0, v1, :L13
    const/16 v1, 82
    if-eq v0, v1, :L11
    const/16 v1, 97
    if-eq v0, v1, :L10
    const/16 v1, 98
    if-eq v0, v1, :L8
    packed-switch v0, :L21
    packed-switch v0, :L22
    goto/16 :L20
  :L0
  .line 108
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleIndicateCallback;
  .line 109
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 110
    const-string v1, "indicate_value"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B
    move-result-object p1
    if-eqz v0, :L20
  .line 112
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onCharacteristicChanged([B)V
    goto/16 :L20
  :L1
  .line 92
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleConnector;->indicateMsgInit()V
  .line 94
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleIndicateCallback;
  .line 95
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 96
    const-string v1, "indicate_status"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result p1
    if-eqz v0, :L20
    if-nez p1, :L2
  .line 99
    invoke-virtual { v0 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateSuccess()V
    goto/16 :L20
  :L2
  .line 101
    new-instance v1, Lcom/clj/fastble/exception/GattException;
    invoke-direct { v1, p1 }, Lcom/clj/fastble/exception/GattException;-><init>(I)V
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L3
  .line 85
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/callback/BleIndicateCallback;
    if-eqz p1, :L20
  .line 87
    new-instance v0, Lcom/clj/fastble/exception/TimeoutException;
    invoke-direct { v0 }, Lcom/clj/fastble/exception/TimeoutException;-><init>()V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L4
  .line 75
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 76
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 77
    const-string v1, "notify_value"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B
    move-result-object p1
    if-eqz v0, :L20
  .line 79
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onCharacteristicChanged([B)V
    goto/16 :L20
  :L5
  .line 59
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleConnector;->notifyMsgInit()V
  .line 61
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 62
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 63
    const-string v1, "notify_status"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result p1
    if-eqz v0, :L20
    if-nez p1, :L6
  .line 66
    invoke-virtual { v0 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifySuccess()V
    goto/16 :L20
  :L6
  .line 68
    new-instance v1, Lcom/clj/fastble/exception/GattException;
    invoke-direct { v1, p1 }, Lcom/clj/fastble/exception/GattException;-><init>(I)V
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L7
  .line 52
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/callback/BleNotifyCallback;
    if-eqz p1, :L20
  .line 54
    new-instance v0, Lcom/clj/fastble/exception/TimeoutException;
    invoke-direct { v0 }, Lcom/clj/fastble/exception/TimeoutException;-><init>()V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L8
  .line 198
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleConnector;->mtuChangedMsgInit()V
  .line 200
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleMtuChangedCallback;
  .line 201
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 202
    const-string v1, "mtu_status"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
  .line 203
    const-string v2, "mtu_value"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result p1
    if-eqz v0, :L20
    if-nez v1, :L9
  .line 206
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onMtuChanged(I)V
    goto/16 :L20
  :L9
  .line 208
    new-instance p1, Lcom/clj/fastble/exception/GattException;
    invoke-direct { p1, v1 }, Lcom/clj/fastble/exception/GattException;-><init>(I)V
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L10
  .line 191
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/callback/BleMtuChangedCallback;
    if-eqz p1, :L20
  .line 193
    new-instance v0, Lcom/clj/fastble/exception/TimeoutException;
    invoke-direct { v0 }, Lcom/clj/fastble/exception/TimeoutException;-><init>()V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L11
  .line 174
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleConnector;->rssiMsgInit()V
  .line 176
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleRssiCallback;
  .line 177
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 178
    const-string v1, "rssi_status"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
  .line 179
    const-string v2, "rssi_value"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result p1
    if-eqz v0, :L20
    if-nez v1, :L12
  .line 182
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleRssiCallback;->onRssiSuccess(I)V
    goto/16 :L20
  :L12
  .line 184
    new-instance p1, Lcom/clj/fastble/exception/GattException;
    invoke-direct { p1, v1 }, Lcom/clj/fastble/exception/GattException;-><init>(I)V
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleRssiCallback;->onRssiFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L13
  .line 167
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/callback/BleRssiCallback;
    if-eqz p1, :L20
  .line 169
    new-instance v0, Lcom/clj/fastble/exception/TimeoutException;
    invoke-direct { v0 }, Lcom/clj/fastble/exception/TimeoutException;-><init>()V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleRssiCallback;->onRssiFailure(Lcom/clj/fastble/exception/BleException;)V
    goto/16 :L20
  :L14
  .line 150
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleConnector;->readMsgInit()V
  .line 152
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleReadCallback;
  .line 153
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 154
    const-string v1, "read_status"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
  .line 155
    const-string v2, "read_value"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B
    move-result-object p1
    if-eqz v0, :L20
    if-nez v1, :L15
  .line 158
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleReadCallback;->onReadSuccess([B)V
    goto :L20
  :L15
  .line 160
    new-instance p1, Lcom/clj/fastble/exception/GattException;
    invoke-direct { p1, v1 }, Lcom/clj/fastble/exception/GattException;-><init>(I)V
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleReadCallback;->onReadFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L20
  :L16
  .line 143
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/callback/BleReadCallback;
    if-eqz p1, :L20
  .line 145
    new-instance v0, Lcom/clj/fastble/exception/TimeoutException;
    invoke-direct { v0 }, Lcom/clj/fastble/exception/TimeoutException;-><init>()V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleReadCallback;->onReadFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L20
  :L17
  .line 126
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector$1;->this$0:Lcom/clj/fastble/bluetooth/BleConnector;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleConnector;->writeMsgInit()V
  .line 128
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/clj/fastble/callback/BleWriteCallback;
  .line 129
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 130
    const-string/jumbo v1, "write_status"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
  .line 131
    const-string/jumbo v2, "write_value"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B
    move-result-object p1
    if-eqz v0, :L20
    if-nez v1, :L18
    const/4 v1, 1
  .line 134
    invoke-virtual { v0, v1, v1, p1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteSuccess(II[B)V
    goto :L20
  :L18
  .line 136
    new-instance p1, Lcom/clj/fastble/exception/GattException;
    invoke-direct { p1, v1 }, Lcom/clj/fastble/exception/GattException;-><init>(I)V
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L20
  :L19
  .line 118
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/callback/BleWriteCallback;
    if-eqz p1, :L20
  .line 120
    new-instance v0, Lcom/clj/fastble/exception/TimeoutException;
    invoke-direct { v0 }, Lcom/clj/fastble/exception/TimeoutException;-><init>()V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  :L20
    return-void
  :L21
  .packed-switch 17
    :L7
    :L5
    :L4
  .end packed-switch
  :L22
  .packed-switch 33
    :L3
    :L1
    :L0
  .end packed-switch
.end method
