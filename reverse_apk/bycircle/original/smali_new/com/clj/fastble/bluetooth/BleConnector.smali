.class public Lcom/clj/fastble/bluetooth/BleConnector;
.super Ljava/lang/Object;
.source "BleConnector.java"

.field private final static UUID_CLIENT_CHARACTERISTIC_CONFIG_DESCRIPTOR:Ljava/lang/String; = "00002902-0000-1000-8000-00805f9b34fb"

.field private mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;

.field private mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

.field private mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mGattService:Landroid/bluetooth/BluetoothGattService;

.field private mHandler:Landroid/os/Handler;

.method constructor <init>(Lcom/clj/fastble/bluetooth/BleBluetooth;)V
  .registers 3
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
  .line 44
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getBluetoothGatt()Landroid/bluetooth/BluetoothGatt;
    move-result-object p1
    iput-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
  .line 45
    new-instance p1, Lcom/clj/fastble/bluetooth/BleConnector$1;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p1, p0, v0 }, Lcom/clj/fastble/bluetooth/BleConnector$1;-><init>(Lcom/clj/fastble/bluetooth/BleConnector;Landroid/os/Looper;)V
    iput-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    return-void
.end method

.method private formUUID(Ljava/lang/String;)Ljava/util/UUID;
  .registers 2
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 234
    invoke-static { p1 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object p1
    return-object p1
.end method

.method private handleCharacteristicIndicateCallback(Lcom/clj/fastble/callback/BleIndicateCallback;Ljava/lang/String;)V
  .registers 5
    if-eqz p1, :L0
  .line 514
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->indicateMsgInit()V
  .line 515
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/callback/BleIndicateCallback;->setKey(Ljava/lang/String;)V
  .line 516
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleIndicateCallback;->setHandler(Landroid/os/Handler;)V
  .line 517
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v0, p2, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->addIndicateCallback(Ljava/lang/String;Lcom/clj/fastble/callback/BleIndicateCallback;)V
  .line 518
    iget-object p2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v0, 33
  .line 519
    invoke-virtual { p2, v0, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
  .line 520
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->getOperateTimeout()I
    move-result v0
    int-to-long v0, v0
  .line 518
    invoke-virtual { p2, p1, v0, v1 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  :L0
    return-void
.end method

.method private handleCharacteristicNotifyCallback(Lcom/clj/fastble/callback/BleNotifyCallback;Ljava/lang/String;)V
  .registers 5
    if-eqz p1, :L0
  .line 498
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->notifyMsgInit()V
  .line 499
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/callback/BleNotifyCallback;->setKey(Ljava/lang/String;)V
  .line 500
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleNotifyCallback;->setHandler(Landroid/os/Handler;)V
  .line 501
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v0, p2, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->addNotifyCallback(Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
  .line 502
    iget-object p2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v0, 17
  .line 503
    invoke-virtual { p2, v0, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
  .line 504
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->getOperateTimeout()I
    move-result v0
    int-to-long v0, v0
  .line 502
    invoke-virtual { p2, p1, v0, v1 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  :L0
    return-void
.end method

.method private handleCharacteristicReadCallback(Lcom/clj/fastble/callback/BleReadCallback;Ljava/lang/String;)V
  .registers 5
    if-eqz p1, :L0
  .line 546
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->readMsgInit()V
  .line 547
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/callback/BleReadCallback;->setKey(Ljava/lang/String;)V
  .line 548
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleReadCallback;->setHandler(Landroid/os/Handler;)V
  .line 549
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v0, p2, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->addReadCallback(Ljava/lang/String;Lcom/clj/fastble/callback/BleReadCallback;)V
  .line 550
    iget-object p2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v0, 65
  .line 551
    invoke-virtual { p2, v0, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
  .line 552
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->getOperateTimeout()I
    move-result v0
    int-to-long v0, v0
  .line 550
    invoke-virtual { p2, p1, v0, v1 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  :L0
    return-void
.end method

.method private handleCharacteristicWriteCallback(Lcom/clj/fastble/callback/BleWriteCallback;Ljava/lang/String;)V
  .registers 5
    if-eqz p1, :L0
  .line 530
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->writeMsgInit()V
  .line 531
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/callback/BleWriteCallback;->setKey(Ljava/lang/String;)V
  .line 532
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleWriteCallback;->setHandler(Landroid/os/Handler;)V
  .line 533
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v0, p2, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->addWriteCallback(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;)V
  .line 534
    iget-object p2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v0, 49
  .line 535
    invoke-virtual { p2, v0, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
  .line 536
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->getOperateTimeout()I
    move-result v0
    int-to-long v0, v0
  .line 534
    invoke-virtual { p2, p1, v0, v1 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  :L0
    return-void
.end method

.method private handleRSSIReadCallback(Lcom/clj/fastble/callback/BleRssiCallback;)V
  .registers 5
    if-eqz p1, :L0
  .line 561
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->rssiMsgInit()V
  .line 562
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleRssiCallback;->setHandler(Landroid/os/Handler;)V
  .line 563
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->addRssiCallback(Lcom/clj/fastble/callback/BleRssiCallback;)V
  .line 564
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 81
  .line 565
    invoke-virtual { v0, v1, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
  .line 566
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/clj/fastble/BleManager;->getOperateTimeout()I
    move-result v1
    int-to-long v1, v1
  .line 564
    invoke-virtual { v0, p1, v1, v2 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  :L0
    return-void
.end method

.method private handleSetMtuCallback(Lcom/clj/fastble/callback/BleMtuChangedCallback;)V
  .registers 5
    if-eqz p1, :L0
  .line 575
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->mtuChangedMsgInit()V
  .line 576
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->setHandler(Landroid/os/Handler;)V
  .line 577
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBleBluetooth:Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->addMtuChangedCallback(Lcom/clj/fastble/callback/BleMtuChangedCallback;)V
  .line 578
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 97
  .line 579
    invoke-virtual { v0, v1, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
  .line 580
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/clj/fastble/BleManager;->getOperateTimeout()I
    move-result v1
    int-to-long v1, v1
  .line 578
    invoke-virtual { v0, p1, v1, v2 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  :L0
    return-void
.end method

.method private setCharacteristicIndication(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;ZZLcom/clj/fastble/callback/BleIndicateCallback;)Z
  .registers 8
    const/4 v0, 0
    if-eqz p1, :L10
    if-nez p2, :L0
    goto :L10
  :L0
  .line 362
    invoke-virtual { p1, p2, p4 }, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z
    move-result v1
    if-nez v1, :L2
  .line 364
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->indicateMsgInit()V
    if-eqz p5, :L1
  .line 366
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "gatt setCharacteristicNotification fail"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
  :L1
    return v0
  :L2
    if-eqz p3, :L3
  .line 372
    invoke-virtual { p2 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;
    move-result-object p3
    invoke-virtual { p2, p3 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;
    move-result-object p2
    goto :L4
  :L3
  .line 374
    const-string p3, "00002902-0000-1000-8000-00805f9b34fb"
    invoke-direct { p0, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->formUUID(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object p3
    invoke-virtual { p2, p3 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;
    move-result-object p2
  :L4
    if-nez p2, :L6
  .line 377
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->indicateMsgInit()V
    if-eqz p5, :L5
  .line 379
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "descriptor equals null"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
  :L5
    return v0
  :L6
    if-eqz p4, :L7
  .line 382
    sget-object p3, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B
    goto :L8
  :L7
    sget-object p3, Landroid/bluetooth/BluetoothGattDescriptor;->DISABLE_NOTIFICATION_VALUE:[B
  :L8
    invoke-virtual { p2, p3 }, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z
  .line 384
    invoke-virtual { p1, p2 }, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z
    move-result p1
    if-nez p1, :L9
  .line 386
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->indicateMsgInit()V
    if-eqz p5, :L9
  .line 388
    new-instance p2, Lcom/clj/fastble/exception/OtherException;
    const-string p3, "gatt writeDescriptor fail"
    invoke-direct { p2, p3 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p2 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
  :L9
    return p1
  :L10
  .line 356
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->indicateMsgInit()V
    if-eqz p5, :L11
  .line 358
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "gatt or characteristic equal null"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
  :L11
    return v0
.end method

.method private setCharacteristicNotification(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;ZZLcom/clj/fastble/callback/BleNotifyCallback;)Z
  .registers 8
    const/4 v0, 0
    if-eqz p1, :L10
    if-nez p2, :L0
    goto :L10
  :L0
  .line 285
    invoke-virtual { p1, p2, p4 }, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z
    move-result v1
    if-nez v1, :L2
  .line 287
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->notifyMsgInit()V
    if-eqz p5, :L1
  .line 289
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "gatt setCharacteristicNotification fail"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  :L1
    return v0
  :L2
    if-eqz p3, :L3
  .line 295
    invoke-virtual { p2 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;
    move-result-object p3
    invoke-virtual { p2, p3 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;
    move-result-object p2
    goto :L4
  :L3
  .line 297
    const-string p3, "00002902-0000-1000-8000-00805f9b34fb"
    invoke-direct { p0, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->formUUID(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object p3
    invoke-virtual { p2, p3 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;
    move-result-object p2
  :L4
    if-nez p2, :L6
  .line 300
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->notifyMsgInit()V
    if-eqz p5, :L5
  .line 302
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "descriptor equals null"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  :L5
    return v0
  :L6
    if-eqz p4, :L7
  .line 305
    sget-object p3, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B
    goto :L8
  :L7
    sget-object p3, Landroid/bluetooth/BluetoothGattDescriptor;->DISABLE_NOTIFICATION_VALUE:[B
  :L8
    invoke-virtual { p2, p3 }, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z
  .line 307
    invoke-virtual { p1, p2 }, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z
    move-result p1
    if-nez p1, :L9
  .line 309
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->notifyMsgInit()V
    if-eqz p5, :L9
  .line 311
    new-instance p2, Lcom/clj/fastble/exception/OtherException;
    const-string p3, "gatt writeDescriptor fail"
    invoke-direct { p2, p3 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p2 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  :L9
    return p1
  :L10
  .line 279
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->notifyMsgInit()V
    if-eqz p5, :L11
  .line 281
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "gatt or characteristic equal null"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  :L11
    return v0
.end method

.method private withUUID(Ljava/util/UUID;Ljava/util/UUID;)Lcom/clj/fastble/bluetooth/BleConnector;
  .registers 4
    if-eqz p1, :L0
  .line 220
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    if-eqz v0, :L0
  .line 221
    invoke-virtual { v0, p1 }, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;
    move-result-object p1
    iput-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mGattService:Landroid/bluetooth/BluetoothGattService;
  :L0
  .line 223
    iget-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mGattService:Landroid/bluetooth/BluetoothGattService;
    if-eqz p1, :L1
    if-eqz p2, :L1
  .line 224
    invoke-virtual { p1, p2 }, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;
    move-result-object p1
    iput-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
  :L1
    return-object p0
.end method

.method public disableCharacteristicIndicate(Z)Z
  .registers 9
  .line 338
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    if-eqz v0, :L0
  .line 339
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I
    move-result v0
    or-int/lit8 v0, v0, 16
    if-lez v0, :L0
  .line 340
    iget-object v2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    iget-object v3, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    const/4 v5, 0
    const/4 v6, 0
    move-object v1, p0
    move v4, p1
    invoke-direct/range { v1 .. v6 }, Lcom/clj/fastble/bluetooth/BleConnector;->setCharacteristicIndication(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;ZZLcom/clj/fastble/callback/BleIndicateCallback;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public disableCharacteristicNotify(Z)Z
  .registers 9
  .line 261
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    if-eqz v0, :L0
  .line 262
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I
    move-result v0
    or-int/lit8 v0, v0, 16
    if-lez v0, :L0
  .line 263
    iget-object v2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    iget-object v3, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    const/4 v5, 0
    const/4 v6, 0
    move-object v1, p0
    move v4, p1
    invoke-direct/range { v1 .. v6 }, Lcom/clj/fastble/bluetooth/BleConnector;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;ZZLcom/clj/fastble/callback/BleNotifyCallback;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public enableCharacteristicIndicate(Lcom/clj/fastble/callback/BleIndicateCallback;Ljava/lang/String;Z)V
  .registers 11
  .line 322
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    if-eqz v0, :L0
  .line 323
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I
    move-result v0
    or-int/lit8 v0, v0, 16
    if-lez v0, :L0
  .line 324
    invoke-direct { p0, p1, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->handleCharacteristicIndicateCallback(Lcom/clj/fastble/callback/BleIndicateCallback;Ljava/lang/String;)V
  .line 325
    iget-object v2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    iget-object v3, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    const/4 v5, 1
    move-object v1, p0
    move-object v6, p1
    move v4, p3
    invoke-direct/range { v1 .. v6 }, Lcom/clj/fastble/bluetooth/BleConnector;->setCharacteristicIndication(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;ZZLcom/clj/fastble/callback/BleIndicateCallback;)Z
    return-void
  :L0
    move-object v6, p1
    if-eqz v6, :L1
  .line 329
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string/jumbo p2, "this characteristic not support indicate!"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, p1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
  :L1
    return-void
.end method

.method public enableCharacteristicNotify(Lcom/clj/fastble/callback/BleNotifyCallback;Ljava/lang/String;Z)V
  .registers 11
  .line 246
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    if-eqz v0, :L0
  .line 247
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I
    move-result v0
    or-int/lit8 v0, v0, 16
    if-lez v0, :L0
  .line 249
    invoke-direct { p0, p1, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->handleCharacteristicNotifyCallback(Lcom/clj/fastble/callback/BleNotifyCallback;Ljava/lang/String;)V
  .line 250
    iget-object v2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    iget-object v3, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    const/4 v5, 1
    move-object v1, p0
    move-object v6, p1
    move v4, p3
    invoke-direct/range { v1 .. v6 }, Lcom/clj/fastble/bluetooth/BleConnector;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;ZZLcom/clj/fastble/callback/BleNotifyCallback;)Z
    return-void
  :L0
    move-object v6, p1
    if-eqz v6, :L1
  .line 253
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string/jumbo p2, "this characteristic not support notify!"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, p1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  :L1
    return-void
.end method

.method public indicateMsgInit()V
  .registers 3
  .line 589
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 33
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
    return-void
.end method

.method public mtuChangedMsgInit()V
  .registers 3
  .line 605
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 97
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
    return-void
.end method

.method public notifyMsgInit()V
  .registers 3
  .line 585
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
    return-void
.end method

.method public readCharacteristic(Lcom/clj/fastble/callback/BleReadCallback;Ljava/lang/String;)V
  .registers 4
  .line 428
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    if-eqz v0, :L0
  .line 429
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I
    move-result v0
    and-int/lit8 v0, v0, 2
    if-lez v0, :L0
  .line 431
    invoke-direct { p0, p1, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->handleCharacteristicReadCallback(Lcom/clj/fastble/callback/BleReadCallback;Ljava/lang/String;)V
  .line 432
    iget-object p2, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    invoke-virtual { p2, v0 }, Landroid/bluetooth/BluetoothGatt;->readCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    move-result p2
    if-nez p2, :L1
  .line 433
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->readMsgInit()V
    if-eqz p1, :L1
  .line 435
    new-instance p2, Lcom/clj/fastble/exception/OtherException;
    const-string v0, "gatt readCharacteristic fail"
    invoke-direct { p2, v0 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/callback/BleReadCallback;->onReadFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L0
    if-eqz p1, :L1
  .line 439
    new-instance p2, Lcom/clj/fastble/exception/OtherException;
    const-string/jumbo v0, "this characteristic not support read!"
    invoke-direct { p2, v0 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/callback/BleReadCallback;->onReadFailure(Lcom/clj/fastble/exception/BleException;)V
  :L1
    return-void
.end method

.method public readMsgInit()V
  .registers 3
  .line 597
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 65
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
    return-void
.end method

.method public readRemoteRssi(Lcom/clj/fastble/callback/BleRssiCallback;)V
  .registers 4
  .line 447
    invoke-direct { p0, p1 }, Lcom/clj/fastble/bluetooth/BleConnector;->handleRSSIReadCallback(Lcom/clj/fastble/callback/BleRssiCallback;)V
  .line 448
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGatt;->readRemoteRssi()Z
    move-result v0
    if-nez v0, :L0
  .line 449
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->rssiMsgInit()V
    if-eqz p1, :L0
  .line 451
    new-instance v0, Lcom/clj/fastble/exception/OtherException;
    const-string v1, "gatt readRemoteRssi fail"
    invoke-direct { v0, v1 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleRssiCallback;->onRssiFailure(Lcom/clj/fastble/exception/BleException;)V
  :L0
    return-void
.end method

.method public requestConnectionPriority(I)Z
  .registers 3
  .line 484
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    invoke-virtual { v0, p1 }, Landroid/bluetooth/BluetoothGatt;->requestConnectionPriority(I)Z
    move-result p1
    return p1
.end method

.method public rssiMsgInit()V
  .registers 3
  .line 601
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 81
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
    return-void
.end method

.method public setMtu(ILcom/clj/fastble/callback/BleMtuChangedCallback;)V
  .registers 4
  .line 460
    invoke-direct { p0, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->handleSetMtuCallback(Lcom/clj/fastble/callback/BleMtuChangedCallback;)V
  .line 461
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    invoke-virtual { v0, p1 }, Landroid/bluetooth/BluetoothGatt;->requestMtu(I)Z
    move-result p1
    if-nez p1, :L0
  .line 462
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->mtuChangedMsgInit()V
    if-eqz p2, :L0
  .line 464
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string v0, "gatt requestMtu fail"
    invoke-direct { p1, v0 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
  :L0
    return-void
.end method

.method public withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
  .registers 3
  .line 230
    invoke-direct { p0, p1 }, Lcom/clj/fastble/bluetooth/BleConnector;->formUUID(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object p1
    invoke-direct { p0, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->formUUID(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUID(Ljava/util/UUID;Ljava/util/UUID;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
    return-object p1
.end method

.method public writeCharacteristic([BLcom/clj/fastble/callback/BleWriteCallback;Ljava/lang/String;)V
  .registers 5
    if-eqz p1, :L4
  .line 398
    array-length v0, p1
    if-gtz v0, :L0
    goto :L4
  :L0
  .line 404
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    if-eqz v0, :L3
  .line 405
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I
    move-result v0
    and-int/lit8 v0, v0, 12
    if-nez v0, :L1
    goto :L3
  :L1
  .line 411
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    invoke-virtual { v0, p1 }, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z
    move-result p1
    if-eqz p1, :L2
  .line 412
    invoke-direct { p0, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->handleCharacteristicWriteCallback(Lcom/clj/fastble/callback/BleWriteCallback;Ljava/lang/String;)V
  .line 413
    iget-object p1, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;
    iget-object p3, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;
    invoke-virtual { p1, p3 }, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    move-result p1
    if-nez p1, :L5
  .line 414
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/BleConnector;->writeMsgInit()V
    if-eqz p2, :L5
  .line 416
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p3, "gatt writeCharacteristic fail"
    invoke-direct { p1, p3 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L2
    if-eqz p2, :L5
  .line 420
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p3, "Updates the locally stored value of this characteristic fail"
    invoke-direct { p1, p3 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L3
    if-eqz p2, :L5
  .line 407
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string/jumbo p3, "this characteristic not support write!"
    invoke-direct { p1, p3 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L4
    if-eqz p2, :L5
  .line 400
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string/jumbo p3, "the data to be written is empty"
    invoke-direct { p1, p3 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  :L5
    return-void
.end method

.method public writeMsgInit()V
  .registers 3
  .line 593
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/BleConnector;->mHandler:Landroid/os/Handler;
    const/16 v1, 49
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
    return-void
.end method
