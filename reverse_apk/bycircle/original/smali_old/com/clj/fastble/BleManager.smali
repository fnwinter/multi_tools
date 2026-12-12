.class public Lcom/clj/fastble/BleManager;
.super Ljava/lang/Object;
.source "BleManager.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/clj/fastble/BleManager$BleManagerHolder;
  }
.end annotation

.field private final static DEFAULT_CONNECT_OVER_TIME:I = 10000

.field private final static DEFAULT_CONNECT_RETRY_COUNT:I = 0

.field private final static DEFAULT_CONNECT_RETRY_INTERVAL:I = 5000

.field private final static DEFAULT_MAX_MTU:I = 512

.field private final static DEFAULT_MAX_MULTIPLE_DEVICE:I = 7

.field private final static DEFAULT_MTU:I = 23

.field private final static DEFAULT_OPERATE_TIME:I = 5000

.field public final static DEFAULT_SCAN_TIME:I = 10000

.field private final static DEFAULT_WRITE_DATA_SPLIT_COUNT:I = 20

.field private bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;

.field private bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private bluetoothManager:Landroid/bluetooth/BluetoothManager;

.field private connectOverTime:J

.field private context:Landroid/app/Application;

.field private maxConnectCount:I

.field private multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;

.field private operateTimeout:I

.field private reConnectCount:I

.field private reConnectInterval:J

.field private splitWriteNum:I

.method public constructor <init>()V
  .registers 3
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 7
  .line 60
    iput v0, p0, Lcom/clj/fastble/BleManager;->maxConnectCount:I
    const/16 v0, 5000
  .line 61
    iput v0, p0, Lcom/clj/fastble/BleManager;->operateTimeout:I
    const/4 v0, 0
  .line 62
    iput v0, p0, Lcom/clj/fastble/BleManager;->reConnectCount:I
    const-wide/16 v0, 5000
  .line 63
    iput-wide v0, p0, Lcom/clj/fastble/BleManager;->reConnectInterval:J
    const/16 v0, 20
  .line 64
    iput v0, p0, Lcom/clj/fastble/BleManager;->splitWriteNum:I
    const-wide/16 v0, 10000
  .line 65
    iput-wide v0, p0, Lcom/clj/fastble/BleManager;->connectOverTime:J
    return-void
.end method

.method public static getInstance()Lcom/clj/fastble/BleManager;
  .registers 1
  .line 68
    invoke-static { }, Lcom/clj/fastble/BleManager$BleManagerHolder;->access$000()Lcom/clj/fastble/BleManager;
    move-result-object v0
    return-object v0
.end method

.method public cancelScan()V
  .registers 2
  .line 385
    invoke-static { }, Lcom/clj/fastble/scan/BleScanner;->getInstance()Lcom/clj/fastble/scan/BleScanner;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanner;->stopLeScan()V
    return-void
.end method

.method public clearCharacterCallback(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 870
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 872
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->clearCharacterCallback()V
  :L0
    return-void
.end method

.method public connect(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/callback/BleGattCallback;)Landroid/bluetooth/BluetoothGatt;
  .registers 6
    if-eqz p2, :L5
  .line 346
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->isBlueEnable()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
  .line 347
    const-string v0, "Bluetooth not enable!"
    invoke-static { v0 }, Lcom/clj/fastble/utils/BleLog;->e(Ljava/lang/String;)V
  .line 348
    new-instance v2, Lcom/clj/fastble/exception/OtherException;
    invoke-direct { v2, v0 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1, v2 }, Lcom/clj/fastble/callback/BleGattCallback;->onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
    return-object v1
  :L0
  .line 352
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    if-eqz v0, :L1
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    if-eq v0, v2, :L2
  :L1
  .line 353
    const-string v0, "Be careful: currentThread is not MainThread!"
    invoke-static { v0 }, Lcom/clj/fastble/utils/BleLog;->w(Ljava/lang/String;)V
  :L2
    if-eqz p1, :L4
  .line 356
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getDevice()Landroid/bluetooth/BluetoothDevice;
    move-result-object v0
    if-nez v0, :L3
    goto :L4
  :L3
  .line 359
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->buildConnectingBle(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object v0
  .line 360
    iget-object v1, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v1 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->isAutoConnect()Z
    move-result v1
  .line 361
    invoke-virtual { v0, p1, v1, p2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->connect(Lcom/clj/fastble/data/BleDevice;ZLcom/clj/fastble/callback/BleGattCallback;)Landroid/bluetooth/BluetoothGatt;
    move-result-object p1
    return-object p1
  :L4
  .line 357
    new-instance v0, Lcom/clj/fastble/exception/OtherException;
    const-string v2, "Not Found Device Exception Occurred!"
    invoke-direct { v0, v2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1, v0 }, Lcom/clj/fastble/callback/BleGattCallback;->onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
    return-object v1
  :L5
  .line 343
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "BleGattCallback can not be Null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public connect(Ljava/lang/String;Lcom/clj/fastble/callback/BleGattCallback;)Landroid/bluetooth/BluetoothGatt;
  .registers 10
  .line 375
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
    move-result-object v2
  .line 376
    new-instance p1, Lcom/clj/fastble/data/BleDevice;
    const/4 v4, 0
    const-wide/16 v5, 0
    const/4 v3, 0
    move-object v1, p1
    invoke-direct/range { v1 .. v6 }, Lcom/clj/fastble/data/BleDevice;-><init>(Landroid/bluetooth/BluetoothDevice;I[BJ)V
  .line 377
    invoke-virtual { p0, p1, p2 }, Lcom/clj/fastble/BleManager;->connect(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/callback/BleGattCallback;)Landroid/bluetooth/BluetoothGatt;
    move-result-object p1
    return-object p1
.end method

.method public convertBleDevice(Landroid/bluetooth/BluetoothDevice;)Lcom/clj/fastble/data/BleDevice;
  .registers 3
  .line 783
    new-instance v0, Lcom/clj/fastble/data/BleDevice;
    invoke-direct { v0, p1 }, Lcom/clj/fastble/data/BleDevice;-><init>(Landroid/bluetooth/BluetoothDevice;)V
    return-object v0
.end method

.method public convertBleDevice(Landroid/bluetooth/le/ScanResult;)Lcom/clj/fastble/data/BleDevice;
  .registers 8
    if-eqz p1, :L2
  .line 791
    invoke-virtual { p1 }, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;
    move-result-object v1
  .line 792
    invoke-virtual { p1 }, Landroid/bluetooth/le/ScanResult;->getRssi()I
    move-result v2
  .line 793
    invoke-virtual { p1 }, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;
    move-result-object v0
    if-eqz v0, :L0
  .line 796
    invoke-virtual { v0 }, Landroid/bluetooth/le/ScanRecord;->getBytes()[B
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    move-object v3, v0
  .line 797
    invoke-virtual { p1 }, Landroid/bluetooth/le/ScanResult;->getTimestampNanos()J
    move-result-wide v4
  .line 798
    new-instance p1, Lcom/clj/fastble/data/BleDevice;
    move-object v0, p1
    invoke-direct/range { v0 .. v5 }, Lcom/clj/fastble/data/BleDevice;-><init>(Landroid/bluetooth/BluetoothDevice;I[BJ)V
    return-object p1
  :L2
  .line 789
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "scanResult can not be Null!"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public destroy()V
  .registers 2
  .line 930
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    if-eqz v0, :L0
  .line 931
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->destroy()V
  :L0
    return-void
.end method

.method public disableBluetooth()V
  .registers 2
  .line 766
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    if-eqz v0, :L0
  .line 767
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 768
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->disable()Z
  :L0
    return-void
.end method

.method public disconnect(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
  .line 918
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    if-eqz v0, :L0
  .line 919
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L0
    return-void
.end method

.method public disconnectAllDevice()V
  .registers 2
  .line 924
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    if-eqz v0, :L0
  .line 925
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->disconnectAllDevice()V
  :L0
    return-void
.end method

.method public enableBluetooth()V
  .registers 2
  .line 757
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    if-eqz v0, :L0
  .line 758
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->enable()Z
  :L0
    return-void
.end method

.method public enableLog(Z)Lcom/clj/fastble/BleManager;
  .registers 2
  .line 280
    sput-boolean p1, Lcom/clj/fastble/utils/BleLog;->isPrint:Z
    return-object p0
.end method

.method public getAllConnectedDevice()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 880
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 882
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getDeviceList()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
  .registers 3
  .line 802
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    if-eqz v0, :L0
  .line 803
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;
  .registers 2
  .line 111
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    return-object v0
.end method

.method public getBluetoothGatt(Lcom/clj/fastble/data/BleDevice;)Landroid/bluetooth/BluetoothGatt;
  .registers 2
  .line 809
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 811
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getBluetoothGatt()Landroid/bluetooth/BluetoothGatt;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public getBluetoothGattCharacteristics(Landroid/bluetooth/BluetoothGattService;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/bluetooth/BluetoothGattService;",
      ")",
      "Ljava/util/List<",
      "Landroid/bluetooth/BluetoothGattCharacteristic;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 824
    invoke-virtual { p1 }, Landroid/bluetooth/BluetoothGattService;->getCharacteristics()Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public getBluetoothGattServices(Lcom/clj/fastble/data/BleDevice;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/clj/fastble/data/BleDevice;",
      ")",
      "Ljava/util/List<",
      "Landroid/bluetooth/BluetoothGattService;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 816
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBluetoothGatt(Lcom/clj/fastble/data/BleDevice;)Landroid/bluetooth/BluetoothGatt;
    move-result-object p1
    if-eqz p1, :L0
  .line 818
    invoke-virtual { p1 }, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public getBluetoothManager()Landroid/bluetooth/BluetoothManager;
  .registers 2
  .line 102
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothManager:Landroid/bluetooth/BluetoothManager;
    return-object v0
.end method

.method public getConnectOverTime()J
  .registers 3
  .line 256
    iget-wide v0, p0, Lcom/clj/fastble/BleManager;->connectOverTime:J
    return-wide v0
.end method

.method public getConnectState(Lcom/clj/fastble/data/BleDevice;)I
  .registers 4
    if-eqz p1, :L0
  .line 895
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothManager:Landroid/bluetooth/BluetoothManager;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getDevice()Landroid/bluetooth/BluetoothDevice;
    move-result-object p1
    const/4 v1, 7
    invoke-virtual { v0, p1, v1 }, Landroid/bluetooth/BluetoothManager;->getConnectionState(Landroid/bluetooth/BluetoothDevice;I)I
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public getContext()Landroid/content/Context;
  .registers 2
  .line 93
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->context:Landroid/app/Application;
    return-object v0
.end method

.method public getMaxConnectCount()I
  .registers 2
  .line 147
    iget v0, p0, Lcom/clj/fastble/BleManager;->maxConnectCount:I
    return v0
.end method

.method public getMultipleBluetoothController()Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
  .registers 2
  .line 129
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    return-object v0
.end method

.method public getOperateTimeout()I
  .registers 2
  .line 169
    iget v0, p0, Lcom/clj/fastble/BleManager;->operateTimeout:I
    return v0
.end method

.method public getReConnectCount()I
  .registers 2
  .line 189
    iget v0, p0, Lcom/clj/fastble/BleManager;->reConnectCount:I
    return v0
.end method

.method public getReConnectInterval()J
  .registers 3
  .line 198
    iget-wide v0, p0, Lcom/clj/fastble/BleManager;->reConnectInterval:J
    return-wide v0
.end method

.method public getScanRuleConfig()Lcom/clj/fastble/scan/BleScanRuleConfig;
  .registers 2
  .line 120
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    return-object v0
.end method

.method public getScanSate()Lcom/clj/fastble/data/BleScanState;
  .registers 2
  .line 876
    invoke-static { }, Lcom/clj/fastble/scan/BleScanner;->getInstance()Lcom/clj/fastble/scan/BleScanner;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanner;->getScanState()Lcom/clj/fastble/data/BleScanState;
    move-result-object v0
    return-object v0
.end method

.method public getSplitWriteNum()I
  .registers 2
  .line 234
    iget v0, p0, Lcom/clj/fastble/BleManager;->splitWriteNum:I
    return v0
.end method

.method public indicate(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleIndicateCallback;)V
  .registers 11
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v5, p4
  .line 443
    invoke-virtual/range { v0 .. v5 }, Lcom/clj/fastble/BleManager;->indicate(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;ZLcom/clj/fastble/callback/BleIndicateCallback;)V
    return-void
.end method

.method public indicate(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;ZLcom/clj/fastble/callback/BleIndicateCallback;)V
  .registers 7
    if-eqz p5, :L2
  .line 464
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
  .line 466
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "This device not connect!"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleIndicateCallback;->onIndicateFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L1
  :L0
  .line 468
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
  .line 469
    invoke-virtual { p1, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
  .line 470
    invoke-virtual { p1, p5, p3, p4 }, Lcom/clj/fastble/bluetooth/BleConnector;->enableCharacteristicIndicate(Lcom/clj/fastble/callback/BleIndicateCallback;Ljava/lang/String;Z)V
  :L1
    return-void
  :L2
  .line 461
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "BleIndicateCallback can not be Null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public init(Landroid/app/Application;)V
  .registers 3
  .line 76
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->context:Landroid/app/Application;
    if-nez v0, :L1
    if-eqz p1, :L1
  .line 77
    iput-object p1, p0, Lcom/clj/fastble/BleManager;->context:Landroid/app/Application;
  .line 78
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->isSupportBle()Z
    move-result p1
    if-eqz p1, :L0
  .line 79
    iget-object p1, p0, Lcom/clj/fastble/BleManager;->context:Landroid/app/Application;
    const-string v0, "bluetooth"
    invoke-virtual { p1, v0 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/bluetooth/BluetoothManager;
    iput-object p1, p0, Lcom/clj/fastble/BleManager;->bluetoothManager:Landroid/bluetooth/BluetoothManager;
  :L0
  .line 81
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object p1
    iput-object p1, p0, Lcom/clj/fastble/BleManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
  .line 82
    new-instance p1, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-direct { p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;-><init>()V
    iput-object p1, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
  .line 83
    new-instance p1, Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-direct { p1 }, Lcom/clj/fastble/scan/BleScanRuleConfig;-><init>()V
    iput-object p1, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
  :L1
    return-void
.end method

.method public initScanRule(Lcom/clj/fastble/scan/BleScanRuleConfig;)V
  .registers 2
  .line 138
    iput-object p1, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    return-void
.end method

.method public isBlueEnable()Z
  .registers 2
  .line 778
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isConnected(Lcom/clj/fastble/data/BleDevice;)Z
  .registers 3
  .line 902
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getConnectState(Lcom/clj/fastble/data/BleDevice;)I
    move-result p1
    const/4 v0, 2
    if-ne p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public isConnected(Ljava/lang/String;)Z
  .registers 4
  .line 906
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->getAllConnectedDevice()Ljava/util/List;
    move-result-object v0
  .line 907
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/clj/fastble/data/BleDevice;
    if-eqz v1, :L0
  .line 909
    invoke-virtual { v1 }, Lcom/clj/fastble/data/BleDevice;->getMac()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public isSupportBle()Z
  .registers 3
  .line 749
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->context:Landroid/app/Application;
  .line 750
    invoke-virtual { v0 }, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const-string v1, "android.hardware.bluetooth_le"
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
  .registers 11
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v5, p4
  .line 400
    invoke-virtual/range { v0 .. v5 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;ZLcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method public notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;ZLcom/clj/fastble/callback/BleNotifyCallback;)V
  .registers 7
    if-eqz p5, :L2
  .line 421
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
  .line 423
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "This device not connect!"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p5, p1 }, Lcom/clj/fastble/callback/BleNotifyCallback;->onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L1
  :L0
  .line 425
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
  .line 426
    invoke-virtual { p1, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
  .line 427
    invoke-virtual { p1, p5, p3, p4 }, Lcom/clj/fastble/bluetooth/BleConnector;->enableCharacteristicNotify(Lcom/clj/fastble/callback/BleNotifyCallback;Ljava/lang/String;Z)V
  :L1
    return-void
  :L2
  .line 418
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "BleNotifyCallback can not be Null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public read(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleReadCallback;)V
  .registers 6
    if-eqz p4, :L2
  .line 657
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
  .line 659
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "This device is not connected!"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p4, p1 }, Lcom/clj/fastble/callback/BleReadCallback;->onReadFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L1
  :L0
  .line 661
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
  .line 662
    invoke-virtual { p1, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
  .line 663
    invoke-virtual { p1, p4, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->readCharacteristic(Lcom/clj/fastble/callback/BleReadCallback;Ljava/lang/String;)V
  :L1
    return-void
  :L2
  .line 654
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "BleReadCallback can not be Null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public readRssi(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/callback/BleRssiCallback;)V
  .registers 4
    if-eqz p2, :L2
  .line 679
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
  .line 681
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string v0, "This device is not connected!"
    invoke-direct { p1, v0 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/callback/BleRssiCallback;->onRssiFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L1
  :L0
  .line 683
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->readRemoteRssi(Lcom/clj/fastble/callback/BleRssiCallback;)V
  :L1
    return-void
  :L2
  .line 676
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "BleRssiCallback can not be Null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public removeConnectGattCallback(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 828
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 830
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeConnectGattCallback()V
  :L0
    return-void
.end method

.method public removeIndicateCallback(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 3
  .line 852
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 854
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeIndicateCallback(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public removeMtuChangedCallback(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 840
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 842
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeMtuChangedCallback()V
  :L0
    return-void
.end method

.method public removeNotifyCallback(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 3
  .line 846
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 848
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeNotifyCallback(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public removeReadCallback(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 3
  .line 864
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 866
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeReadCallback(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public removeRssiCallback(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 834
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 836
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeRssiCallback()V
  :L0
    return-void
.end method

.method public removeWriteCallback(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 3
  .line 858
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/BleManager;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-eqz p1, :L0
  .line 860
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeWriteCallback(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public requestConnectionPriority(Lcom/clj/fastble/data/BleDevice;I)Z
  .registers 4
  .line 733
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 737
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/clj/fastble/bluetooth/BleConnector;->requestConnectionPriority(I)Z
    move-result p1
    return p1
.end method

.method public scan(Lcom/clj/fastble/callback/BleScanCallback;)V
  .registers 11
    if-eqz p1, :L1
  .line 294
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->isBlueEnable()Z
    move-result v0
    if-nez v0, :L0
  .line 295
    const-string v0, "Bluetooth not enable!"
    invoke-static { v0 }, Lcom/clj/fastble/utils/BleLog;->e(Ljava/lang/String;)V
    const/4 v0, 0
  .line 296
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleScanCallback;->onScanStarted(Z)V
    return-void
  :L0
  .line 300
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getServiceUuids()[Ljava/util/UUID;
    move-result-object v2
  .line 301
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getDeviceNames()[Ljava/lang/String;
    move-result-object v3
  .line 302
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getDeviceMac()Ljava/lang/String;
    move-result-object v4
  .line 303
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->isFuzzy()Z
    move-result v5
  .line 304
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getScanTimeOut()J
    move-result-wide v6
  .line 306
    invoke-static { }, Lcom/clj/fastble/scan/BleScanner;->getInstance()Lcom/clj/fastble/scan/BleScanner;
    move-result-object v1
    move-object v8, p1
    invoke-virtual/range { v1 .. v8 }, Lcom/clj/fastble/scan/BleScanner;->scan([Ljava/util/UUID;[Ljava/lang/String;Ljava/lang/String;ZJLcom/clj/fastble/callback/BleScanCallback;)V
    return-void
  :L1
  .line 291
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "BleScanCallback can not be Null!"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public scanAndConnect(Lcom/clj/fastble/callback/BleScanAndConnectCallback;)V
  .registers 11
    if-eqz p1, :L1
  .line 319
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->isBlueEnable()Z
    move-result v0
    if-nez v0, :L0
  .line 320
    const-string v0, "Bluetooth not enable!"
    invoke-static { v0 }, Lcom/clj/fastble/utils/BleLog;->e(Ljava/lang/String;)V
    const/4 v0, 0
  .line 321
    invoke-virtual { p1, v0 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;->onScanStarted(Z)V
    return-void
  :L0
  .line 325
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getServiceUuids()[Ljava/util/UUID;
    move-result-object v2
  .line 326
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getDeviceNames()[Ljava/lang/String;
    move-result-object v3
  .line 327
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getDeviceMac()Ljava/lang/String;
    move-result-object v4
  .line 328
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->isFuzzy()Z
    move-result v5
  .line 329
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->bleScanRuleConfig:Lcom/clj/fastble/scan/BleScanRuleConfig;
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig;->getScanTimeOut()J
    move-result-wide v6
  .line 331
    invoke-static { }, Lcom/clj/fastble/scan/BleScanner;->getInstance()Lcom/clj/fastble/scan/BleScanner;
    move-result-object v1
    move-object v8, p1
    invoke-virtual/range { v1 .. v8 }, Lcom/clj/fastble/scan/BleScanner;->scanAndConnect([Ljava/util/UUID;[Ljava/lang/String;Ljava/lang/String;ZJLcom/clj/fastble/callback/BleScanAndConnectCallback;)V
    return-void
  :L1
  .line 316
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "BleScanAndConnectCallback can not be Null!"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setConnectOverTime(J)Lcom/clj/fastble/BleManager;
  .registers 5
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-gtz v0, :L0
    const-wide/16 p1, 100
  :L0
  .line 269
    iput-wide p1, p0, Lcom/clj/fastble/BleManager;->connectOverTime:J
    return-object p0
.end method

.method public setMaxConnectCount(I)Lcom/clj/fastble/BleManager;
  .registers 3
    const/4 v0, 7
    if-le p1, v0, :L0
    move p1, v0
  :L0
  .line 159
    iput p1, p0, Lcom/clj/fastble/BleManager;->maxConnectCount:I
    return-object p0
.end method

.method public setMtu(Lcom/clj/fastble/data/BleDevice;ILcom/clj/fastble/callback/BleMtuChangedCallback;)V
  .registers 5
    if-eqz p3, :L4
    const/16 v0, 512
    if-le p2, v0, :L0
  .line 702
    const-string p1, "requiredMtu should lower than 512 !"
    invoke-static { p1 }, Lcom/clj/fastble/utils/BleLog;->e(Ljava/lang/String;)V
  .line 703
    new-instance p2, Lcom/clj/fastble/exception/OtherException;
    invoke-direct { p2, p1 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p2 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L0
    const/16 v0, 23
    if-ge p2, v0, :L1
  .line 708
    const-string p1, "requiredMtu should higher than 23 !"
    invoke-static { p1 }, Lcom/clj/fastble/utils/BleLog;->e(Ljava/lang/String;)V
  .line 709
    new-instance p2, Lcom/clj/fastble/exception/OtherException;
    invoke-direct { p2, p1 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p2 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L1
  .line 713
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L2
  .line 715
    new-instance p1, Lcom/clj/fastble/exception/OtherException;
    const-string p2, "This device is not connected!"
    invoke-direct { p1, p2 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;->onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L3
  :L2
  .line 717
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p1
    invoke-virtual { p1, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->setMtu(ILcom/clj/fastble/callback/BleMtuChangedCallback;)V
  :L3
    return-void
  :L4
  .line 698
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "BleMtuChangedCallback can not be Null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOperateTimeout(I)Lcom/clj/fastble/BleManager;
  .registers 2
  .line 179
    iput p1, p0, Lcom/clj/fastble/BleManager;->operateTimeout:I
    return-object p0
.end method

.method public setReConnectCount(I)Lcom/clj/fastble/BleManager;
  .registers 4
    const-wide/16 v0, 5000
  .line 208
    invoke-virtual { p0, p1, v0, v1 }, Lcom/clj/fastble/BleManager;->setReConnectCount(IJ)Lcom/clj/fastble/BleManager;
    move-result-object p1
    return-object p1
.end method

.method public setReConnectCount(IJ)Lcom/clj/fastble/BleManager;
  .registers 7
    const/16 v0, 10
    if-le p1, v0, :L0
    move p1, v0
  :L0
    const-wide/16 v0, 0
    cmp-long v2, p2, v0
    if-gez v2, :L1
    move-wide p2, v0
  :L1
  .line 222
    iput p1, p0, Lcom/clj/fastble/BleManager;->reConnectCount:I
  .line 223
    iput-wide p2, p0, Lcom/clj/fastble/BleManager;->reConnectInterval:J
    return-object p0
.end method

.method public setSplitWriteNum(I)Lcom/clj/fastble/BleManager;
  .registers 2
    if-lez p1, :L0
  .line 245
    iput p1, p0, Lcom/clj/fastble/BleManager;->splitWriteNum:I
  :L0
    return-object p0
.end method

.method public stopIndicate(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;)Z
  .registers 5
    const/4 v0, 0
  .line 525
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/clj/fastble/BleManager;->stopIndicate(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public stopIndicate(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Z)Z
  .registers 6
  .line 541
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 545
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object v0
  .line 546
    invoke-virtual { v0, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p2
  .line 547
    invoke-virtual { p2, p4 }, Lcom/clj/fastble/bluetooth/BleConnector;->disableCharacteristicIndicate(Z)Z
    move-result p2
    if-eqz p2, :L1
  .line 549
    invoke-virtual { p1, p3 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeIndicateCallback(Ljava/lang/String;)V
  :L1
    return p2
.end method

.method public stopNotify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;)Z
  .registers 5
    const/4 v0, 0
  .line 485
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/clj/fastble/BleManager;->stopNotify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public stopNotify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Z)Z
  .registers 6
  .line 501
    iget-object v0, p0, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 505
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object v0
  .line 506
    invoke-virtual { v0, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object p2
  .line 507
    invoke-virtual { p2, p4 }, Lcom/clj/fastble/bluetooth/BleConnector;->disableCharacteristicNotify(Z)Z
    move-result p2
    if-eqz p2, :L1
  .line 509
    invoke-virtual { p1, p3 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->removeNotifyCallback(Ljava/lang/String;)V
  :L1
    return p2
.end method

.method public write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BLcom/clj/fastble/callback/BleWriteCallback;)V
  .registers 13
    const/4 v5, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move-object v6, p5
  .line 568
    invoke-virtual/range { v0 .. v6 }, Lcom/clj/fastble/BleManager;->write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZLcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method public write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZLcom/clj/fastble/callback/BleWriteCallback;)V
  .registers 17
    const/4 v6, 1
    const-wide/16 v7, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move v5, p5
    move-object/from16 v9, p6
  .line 588
    invoke-virtual/range { v0 .. v9 }, Lcom/clj/fastble/BleManager;->write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZZJLcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method public write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZZJLcom/clj/fastble/callback/BleWriteCallback;)V
  .registers 20
    move-object v3, p3
    move-object v4, p4
    move-object/from16 v8, p9
    if-eqz v8, :L5
    if-nez v4, :L0
  .line 617
    const-string v0, "data is Null!"
    invoke-static { v0 }, Lcom/clj/fastble/utils/BleLog;->e(Ljava/lang/String;)V
  .line 618
    new-instance v1, Lcom/clj/fastble/exception/OtherException;
    invoke-direct { v1, v0 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v1 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
    return-void
  :L0
  .line 622
    array-length v0, v4
    const/16 v1, 20
    if-le v0, v1, :L1
    if-nez p5, :L1
  .line 623
    const-string v0, "Be careful: data's length beyond 20! Ensure MTU higher than 23, or use spilt write!"
    invoke-static { v0 }, Lcom/clj/fastble/utils/BleLog;->w(Ljava/lang/String;)V
  :L1
    move-object v9, p0
  .line 626
    iget-object v0, v9, Lcom/clj/fastble/BleManager;->multipleBluetoothController:Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    move-object v1, p1
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object v1
    if-nez v1, :L2
  .line 628
    new-instance v0, Lcom/clj/fastble/exception/OtherException;
    const-string v1, "This device not connect!"
    invoke-direct { v0, v1 }, Lcom/clj/fastble/exception/OtherException;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v0 }, Lcom/clj/fastble/callback/BleWriteCallback;->onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
    goto :L4
  :L2
    if-eqz p5, :L3
  .line 630
    array-length v0, v4
    invoke-virtual { p0 }, Lcom/clj/fastble/BleManager;->getSplitWriteNum()I
    move-result v2
    if-le v0, v2, :L3
  .line 631
    new-instance v0, Lcom/clj/fastble/bluetooth/SplitWriter;
    invoke-direct { v0 }, Lcom/clj/fastble/bluetooth/SplitWriter;-><init>()V
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move/from16 v5, p6
    move-wide/from16 v6, p7
    move-object/from16 v8, p9
    invoke-virtual/range { v0 .. v8 }, Lcom/clj/fastble/bluetooth/SplitWriter;->splitWrite(Lcom/clj/fastble/bluetooth/BleBluetooth;Ljava/lang/String;Ljava/lang/String;[BZJLcom/clj/fastble/callback/BleWriteCallback;)V
    goto :L4
  :L3
  .line 634
    invoke-virtual { v1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->newBleConnector()Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object v0
    move-object v1, p2
  .line 635
    invoke-virtual { v0, p2, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->withUUIDString(Ljava/lang/String;Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleConnector;
    move-result-object v0
  .line 636
    invoke-virtual { v0, p4, v8, p3 }, Lcom/clj/fastble/bluetooth/BleConnector;->writeCharacteristic([BLcom/clj/fastble/callback/BleWriteCallback;Ljava/lang/String;)V
  :L4
    return-void
  :L5
    move-object v9, p0
  .line 613
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "BleWriteCallback can not be Null!"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
