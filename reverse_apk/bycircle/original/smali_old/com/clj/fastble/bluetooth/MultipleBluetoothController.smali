.class public Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
.super Ljava/lang/Object;
.source "MultipleBluetoothController.java"

.field private final bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/clj/fastble/utils/BleLruHashMap<",
      "Ljava/lang/String;",
      "Lcom/clj/fastble/bluetooth/BleBluetooth;",
      ">;"
    }
  .end annotation
.end field

.field private final bleTempHashMap:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Lcom/clj/fastble/bluetooth/BleBluetooth;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 3
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    new-instance v0, Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/clj/fastble/BleManager;->getMaxConnectCount()I
    move-result v1
    invoke-direct { v0, v1 }, Lcom/clj/fastble/utils/BleLruHashMap;-><init>(I)V
    iput-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
  .line 25
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    return-void
.end method

.method public declared-synchronized addBleBluetooth(Lcom/clj/fastble/bluetooth/BleBluetooth;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
    if-nez p1, :L0
  .line 47
    monitor-exit p0
    return-void
  :L0
  .line 49
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/utils/BleLruHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 50
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1, p1 }, Lcom/clj/fastble/utils/BleLruHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 52
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized buildConnectingBle(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 29
    new-instance v0, Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-direct { v0, p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;-><init>(Lcom/clj/fastble/data/BleDevice;)V
  .line 30
    iget-object p1, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
  .line 31
    iget-object p1, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    invoke-virtual { v0 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 33
    monitor-exit p0
    return-object v0
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized destroy()V
  .catchall { :L0 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 3
    monitor-enter p0
  :L0
  .line 94
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { v0 }, Lcom/clj/fastble/utils/BleLruHashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 95
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->destroy()V
    goto :L1
  :L2
  .line 97
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { v0 }, Lcom/clj/fastble/utils/BleLruHashMap;->clear()V
  .line 98
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 99
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->destroy()V
    goto :L3
  :L4
  .line 101
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  :L5
  .line 102
    monitor-exit p0
    return-void
  :L6
    move-exception v0
  :L7
    monitor-exit p0
  :L8
    throw v0
.end method

.method public declared-synchronized disconnect(Lcom/clj/fastble/data/BleDevice;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 81
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->isContainDevice(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L1
  .line 82
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->disconnect()V
  :L1
  .line 84
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized disconnectAllDevice()V
  .catchall { :L0 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
    monitor-enter p0
  :L0
  .line 87
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { v0 }, Lcom/clj/fastble/utils/BleLruHashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 88
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { v1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->disconnect()V
    goto :L1
  :L2
  .line 90
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { v0 }, Lcom/clj/fastble/utils/BleLruHashMap;->clear()V
  :L3
  .line 91
    monitor-exit p0
    return-void
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public declared-synchronized getBleBluetooth(Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
    if-eqz p1, :L5
  :L0
  .line 73
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/utils/BleLruHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 74
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/utils/BleLruHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/clj/fastble/bluetooth/BleBluetooth;
  :L1
    monitor-exit p0
    return-object p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
  :L5
  .line 77
    monitor-exit p0
    const/4 p1, 0
    return-object p1
.end method

.method public declared-synchronized getBleBluetoothList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/clj/fastble/bluetooth/BleBluetooth;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 105
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { v1 }, Lcom/clj/fastble/utils/BleLruHashMap;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 106
    new-instance v1, Lcom/clj/fastble/bluetooth/MultipleBluetoothController$1;
    invoke-direct { v1, p0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController$1;-><init>(Lcom/clj/fastble/bluetooth/MultipleBluetoothController;)V
    invoke-static { v0, v1 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  :L1
  .line 112
    monitor-exit p0
    return-object v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized getDeviceList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 4
    monitor-enter p0
  :L0
  .line 116
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->refreshConnectedDevice()V
  .line 117
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 118
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetoothList()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/clj/fastble/bluetooth/BleBluetooth;
    if-eqz v2, :L1
  .line 120
    invoke-virtual { v2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
  .line 123
    monitor-exit p0
    return-object v0
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public declared-synchronized isContainDevice(Landroid/bluetooth/BluetoothDevice;)Z
  .catchall { :L0 .. :L2 } :L1
  .registers 5
    monitor-enter p0
    if-eqz p1, :L3
  :L0
  .line 68
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/utils/BleLruHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L3
    const/4 p1, 1
    goto :L4
  :L1
    move-exception p1
    monitor-exit p0
  :L2
    throw p1
  :L3
    const/4 p1, 0
  :L4
    monitor-exit p0
    return p1
.end method

.method public declared-synchronized isContainDevice(Lcom/clj/fastble/data/BleDevice;)Z
  .catchall { :L0 .. :L2 } :L1
  .registers 3
    monitor-enter p0
    if-eqz p1, :L3
  :L0
  .line 64
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/utils/BleLruHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L3
    const/4 p1, 1
    goto :L4
  :L1
    move-exception p1
    monitor-exit p0
  :L2
    throw p1
  :L3
    const/4 p1, 0
  :L4
    monitor-exit p0
    return p1
.end method

.method public refreshConnectedDevice()V
  .registers 6
  .line 128
    invoke-virtual { p0 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->getBleBluetoothList()Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
  :L0
    if-eqz v0, :L2
  .line 129
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v1, v2, :L2
  .line 130
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/clj/fastble/bluetooth/BleBluetooth;
  .line 131
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v3
    invoke-virtual { v2 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v4
    invoke-virtual { v3, v4 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v3
    if-nez v3, :L1
  .line 132
    invoke-virtual { p0, v2 }, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->removeBleBluetooth(Lcom/clj/fastble/bluetooth/BleBluetooth;)V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-void
.end method

.method public declared-synchronized removeBleBluetooth(Lcom/clj/fastble/bluetooth/BleBluetooth;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
    if-nez p1, :L0
  .line 56
    monitor-exit p0
    return-void
  :L0
  .line 58
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/utils/BleLruHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 59
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleLruHashMap:Lcom/clj/fastble/utils/BleLruHashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/utils/BleLruHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 61
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized removeConnectingBle(Lcom/clj/fastble/bluetooth/BleBluetooth;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
    if-nez p1, :L0
  .line 38
    monitor-exit p0
    return-void
  :L0
  .line 40
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 41
    iget-object v0, p0, Lcom/clj/fastble/bluetooth/MultipleBluetoothController;->bleTempHashMap:Ljava/util/HashMap;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->getDeviceKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 43
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
