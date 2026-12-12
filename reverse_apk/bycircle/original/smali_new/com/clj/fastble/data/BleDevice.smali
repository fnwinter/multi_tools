.class public Lcom/clj/fastble/data/BleDevice;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "BleDevice.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;"
    }
  .end annotation
.end field

.field private mDevice:Landroid/bluetooth/BluetoothDevice;

.field private mRssi:I

.field private mScanRecord:[B

.field private mTimestampNanos:J

.method static constructor <clinit>()V
  .registers 1
  .line 47
    new-instance v0, Lcom/clj/fastble/data/BleDevice$1;
    invoke-direct { v0 }, Lcom/clj/fastble/data/BleDevice$1;-><init>()V
    sput-object v0, Lcom/clj/fastble/data/BleDevice;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>(Landroid/bluetooth/BluetoothDevice;)V
  .registers 2
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    iput-object p1, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    return-void
.end method

.method public constructor <init>(Landroid/bluetooth/BluetoothDevice;I[BJ)V
  .registers 6
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 21
    iput-object p1, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
  .line 22
    iput-object p3, p0, Lcom/clj/fastble/data/BleDevice;->mScanRecord:[B
  .line 23
    iput p2, p0, Lcom/clj/fastble/data/BleDevice;->mRssi:I
  .line 24
    iput-wide p4, p0, Lcom/clj/fastble/data/BleDevice;->mTimestampNanos:J
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
  .registers 4
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    const-class v0, Landroid/bluetooth/BluetoothDevice;
    invoke-virtual { v0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Landroid/bluetooth/BluetoothDevice;
    iput-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
  .line 29
    invoke-virtual { p1 }, Landroid/os/Parcel;->createByteArray()[B
    move-result-object v0
    iput-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mScanRecord:[B
  .line 30
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/clj/fastble/data/BleDevice;->mRssi:I
  .line 31
    invoke-virtual { p1 }, Landroid/os/Parcel;->readLong()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/clj/fastble/data/BleDevice;->mTimestampNanos:J
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getDevice()Landroid/bluetooth/BluetoothDevice;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 3
  .line 74
    iget-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    if-eqz v0, :L0
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 77
    const-string v0, ""
    return-object v0
.end method

.method public getMac()Ljava/lang/String;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    if-eqz v0, :L0
  .line 68
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    if-eqz v0, :L0
  .line 61
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public getRssi()I
  .registers 2
  .line 97
    iget v0, p0, Lcom/clj/fastble/data/BleDevice;->mRssi:I
    return v0
.end method

.method public getScanRecord()[B
  .registers 2
  .line 89
    iget-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mScanRecord:[B
    return-object v0
.end method

.method public getTimestampNanos()J
  .registers 3
  .line 105
    iget-wide v0, p0, Lcom/clj/fastble/data/BleDevice;->mTimestampNanos:J
    return-wide v0
.end method

.method public setDevice(Landroid/bluetooth/BluetoothDevice;)V
  .registers 2
  .line 85
    iput-object p1, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    return-void
.end method

.method public setRssi(I)V
  .registers 2
  .line 101
    iput p1, p0, Lcom/clj/fastble/data/BleDevice;->mRssi:I
    return-void
.end method

.method public setScanRecord([B)V
  .registers 2
  .line 93
    iput-object p1, p0, Lcom/clj/fastble/data/BleDevice;->mScanRecord:[B
    return-void
.end method

.method public setTimestampNanos(J)V
  .registers 3
  .line 109
    iput-wide p1, p0, Lcom/clj/fastble/data/BleDevice;->mTimestampNanos:J
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 5
  .line 36
    iget-object v0, p0, Lcom/clj/fastble/data/BleDevice;->mDevice:Landroid/bluetooth/BluetoothDevice;
    invoke-virtual { p1, v0, p2 }, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V
  .line 37
    iget-object p2, p0, Lcom/clj/fastble/data/BleDevice;->mScanRecord:[B
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeByteArray([B)V
  .line 38
    iget p2, p0, Lcom/clj/fastble/data/BleDevice;->mRssi:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 39
    iget-wide v0, p0, Lcom/clj/fastble/data/BleDevice;->mTimestampNanos:J
    invoke-virtual { p1, v0, v1 }, Landroid/os/Parcel;->writeLong(J)V
    return-void
.end method
