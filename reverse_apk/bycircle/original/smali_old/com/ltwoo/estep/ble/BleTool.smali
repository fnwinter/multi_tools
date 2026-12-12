.class public final Lcom/ltwoo/estep/ble/BleTool;
.super Ljava/lang/Object;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBleTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BleTool.kt\ncom/ltwoo/estep/ble/BleTool\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,266:1\n13402#2,2:267\n1863#3,2:269\n1863#3,2:271\n*S KotlinDebug\n*F\n+ 1 BleTool.kt\ncom/ltwoo/estep/ble/BleTool\n*L\n114#1:267,2\n125#1:269,2\n153#1:271,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010!\u001a\u00020\"J$\u0010'\u001a\u00020\"2\u0006\u0010(\u001a\u00020\u00192\u0008\u0008\u0002\u0010)\u001a\u00020$2\n\u0008\u0002\u0010*\u001a\u0004\u0018\u00010\u000bJ\u0018\u0010+\u001a\u00020\"2\u0006\u0010,\u001a\u00020\u00192\u0008\u0008\u0002\u0010)\u001a\u00020$J\u0016\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020.2\u0006\u00100\u001a\u00020.J\u0016\u00101\u001a\u00020.2\u0006\u0010/\u001a\u00020.2\u0006\u00102\u001a\u00020.J\u000e\u00103\u001a\u00020\u00192\u0006\u00104\u001a\u00020\u0019J\u000e\u00105\u001a\u00020\u00192\u0006\u0010(\u001a\u00020\u0019J \u00106\u001a\u00020\"2\u0006\u0010(\u001a\u0002072\u0006\u00108\u001a\u0002072\u0008\u0008\u0002\u0010)\u001a\u00020$J \u00109\u001a\u00020\"2\u0006\u0010(\u001a\u0002072\u0006\u00108\u001a\u0002072\u0008\u0008\u0002\u0010)\u001a\u00020$J\u0015\u0010:\u001a\u00020;2\u0006\u0010<\u001a\u000207\u00a2\u0006\u0004\u0008=\u0010>R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\r\"\u0004\u0008\u0012\u0010\u000fR\u001a\u0010\u0013\u001a\u00020\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017R\u001a\u0010\u0018\u001a\u00020\u0019X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001a\u0010\u001e\u001a\u00020\u0019X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010\u001b\"\u0004\u0008 \u0010\u001dR\u0011\u0010#\u001a\u00020$\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&\u00a8\u0006?"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/BleTool;",
    "",
    "<init>",
    "()V",
    "deviceType",
    "Lcom/ltwoo/estep/ble/DeviceType;",
    "getDeviceType",
    "()Lcom/ltwoo/estep/ble/DeviceType;",
    "setDeviceType",
    "(Lcom/ltwoo/estep/ble/DeviceType;)V",
    "mBleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "getMBleDevice",
    "()Lcom/clj/fastble/data/BleDevice;",
    "setMBleDevice",
    "(Lcom/clj/fastble/data/BleDevice;)V",
    "mShifterDevice",
    "getMShifterDevice",
    "setMShifterDevice",
    "isBind",
    "",
    "()Z",
    "setBind",
    "(Z)V",
    "password",
    "",
    "getPassword",
    "()Ljava/lang/String;",
    "setPassword",
    "(Ljava/lang/String;)V",
    "shifterType",
    "getShifterType",
    "setShifterType",
    "reset",
    "",
    "mBleWriteCallback",
    "Lcom/clj/fastble/callback/BleWriteCallback;",
    "getMBleWriteCallback",
    "()Lcom/clj/fastble/callback/BleWriteCallback;",
    "sendInstruct",
    "instruct",
    "callback",
    "mBle",
    "sendTxt",
    "txt",
    "changeHardwareGear2ShowGear",
    "",
    "gearNum",
    "hardwareGear",
    "getHardwareGearPosition",
    "i",
    "getRealData",
    "content",
    "getXOR",
    "sendByteInstruct",
    "",
    "address",
    "sendByteShifterInstruct",
    "calculateCRC16",
    "Lkotlin/UShort;",
    "data",
    "calculateCRC16-BwKQO78",
    "([B)S",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/BleTool;

.field private static deviceType:Lcom/ltwoo/estep/ble/DeviceType;

.field private static isBind:Z

.field private static mBleDevice:Lcom/clj/fastble/data/BleDevice;

.field private final static mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;

.field private static mShifterDevice:Lcom/clj/fastble/data/BleDevice;

.field private static password:Ljava/lang/String;

.field private static shifterType:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/BleTool;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/BleTool;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 22
    const-string v0, ""
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->password:Ljava/lang/String;
  .line 23
    const-string v0, "01"
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->shifterType:Ljava/lang/String;
  .line 34
    new-instance v0, Lcom/ltwoo/estep/ble/BleTool$mBleWriteCallback$1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/BleTool$mBleWriteCallback$1;-><init>()V
    check-cast v0, Lcom/clj/fastble/callback/BleWriteCallback;
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static synthetic sendByteInstruct$default(Lcom/ltwoo/estep/ble/BleTool;[B[BLcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .registers 6
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L0
  .line 121
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;
  :L0
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->sendByteInstruct([B[BLcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method public static synthetic sendByteShifterInstruct$default(Lcom/ltwoo/estep/ble/BleTool;[B[BLcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .registers 6
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L0
  .line 149
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;
  :L0
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->sendByteShifterInstruct([B[BLcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method public static synthetic sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .registers 6
    and-int/lit8 p5, p4, 2
    if-eqz p5, :L0
  .line 44
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;
  :L0
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L1
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
  :L1
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method public static synthetic sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
  .line 62
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;
  :L0
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method public final calculateCRC16\u002dBwKQO78([B)S
  .registers 8
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 180
    array-length v0, p1
    const v1, 41612
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L5
    aget-byte v4, p1, v3
    and-int/lit16 v4, v4, 255
    xor-int/2addr v1, v4
    move v4, v2
  :L1
    const/16 v5, 8
    if-ge v4, v5, :L4
    and-int/lit8 v5, v1, 1
    if-eqz v5, :L2
    shr-int/lit8 v1, v1, 1
    const v5, 33800
    xor-int/2addr v1, v5
    goto :L3
  :L2
    shr-int/lit8 v1, v1, 1
  :L3
    add-int/lit8 v4, v4, 1
    goto :L1
  :L4
    add-int/lit8 v3, v3, 1
    goto :L0
  :L5
    not-int p1, v1
    int-to-short p1, p1
  .line 191
    invoke-static { p1 }, Lkotlin/UShort;->constructor\u002dimpl(S)S
    move-result p1
    return p1
.end method

.method public final changeHardwareGear2ShowGear(II)I
  .registers 3
    sub-int/2addr p1, p2
    return p1
.end method

.method public final getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
  .registers 2
  .line 18
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-object v0
.end method

.method public final getHardwareGearPosition(II)I
  .registers 3
    add-int/lit8 p1, p1, -1
    sub-int/2addr p1, p2
    return p1
.end method

.method public final getMBleDevice()Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 19
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
    return-object v0
.end method

.method public final getMBleWriteCallback()Lcom/clj/fastble/callback/BleWriteCallback;
  .registers 2
  .line 34
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->mBleWriteCallback:Lcom/clj/fastble/callback/BleWriteCallback;
    return-object v0
.end method

.method public final getMShifterDevice()Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 20
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->mShifterDevice:Lcom/clj/fastble/data/BleDevice;
    return-object v0
.end method

.method public final getPassword()Ljava/lang/String;
  .registers 2
  .line 22
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->password:Ljava/lang/String;
    return-object v0
.end method

.method public final getRealData(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
    const-string v0, "content"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/16 v0, 16
  .line 100
    invoke-static { p1, v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public final getShifterType()Ljava/lang/String;
  .registers 2
  .line 23
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->shifterType:Ljava/lang/String;
    return-object v0
.end method

.method public final getXOR(Ljava/lang/String;)Ljava/lang/String;
  .registers 11
    const-string v0, "instruct"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 104
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    div-int/lit8 v0, v0, 2
    new-array v1, v0, [Ljava/lang/String;
  .line 106
    move-object v2, p1
    check-cast v2, Ljava/lang/CharSequence;
    invoke-interface { v2 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    const-string v3, ""
    const/4 v4, 0
    move-object v6, v3
    move v5, v4
  :L0
    if-ge v5, v2, :L2
  .line 107
    invoke-virtual { p1, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    add-int/lit8 v7, v5, 1
  .line 108
    rem-int/lit8 v8, v7, 2
    if-nez v8, :L1
  .line 109
    div-int/lit8 v5, v5, 2
    aput-object v6, v1, v5
    move-object v6, v3
  :L1
    move v5, v7
    goto :L0
  :L2
    move p1, v4
  :L3
    const/16 v2, 16
    if-ge v4, v0, :L4
  .line 267
    aget-object v3, v1, v4
  .line 115
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v2
    invoke-static { v3, v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v2
    xor-int/2addr p1, v2
    add-int/lit8 v4, v4, 1
    goto :L3
  :L4
  .line 117
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object p1
    const-string v0, "toString(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public final isBind()Z
  .registers 2
  .line 21
    sget-boolean v0, Lcom/ltwoo/estep/ble/BleTool;->isBind:Z
    return v0
.end method

.method public final reset()V
  .registers 2
    const/4 v0, 0
  .line 26
    sput-boolean v0, Lcom/ltwoo/estep/ble/BleTool;->isBind:Z
    const/4 v0, 0
  .line 27
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
  .line 28
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 29
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->mShifterDevice:Lcom/clj/fastble/data/BleDevice;
  .line 30
    const-string v0, ""
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->password:Ljava/lang/String;
  .line 31
    const-string v0, "01"
    sput-object v0, Lcom/ltwoo/estep/ble/BleTool;->shifterType:Ljava/lang/String;
    return-void
.end method

.method public final sendByteInstruct([B[BLcom/clj/fastble/callback/BleWriteCallback;)V
  .registers 18
    move-object v0, p1
    move-object/from16 v1, p2
    const-string v2, "instruct"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "address"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "callback"
    move-object/from16 v9, p3
    invoke-static { v9, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 122
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { v2, v3 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v2
    const/4 v3, 0
    if-eqz v2, :L2
  .line 125
    array-length v2, v0
    invoke-static { p1, v2 }, Ljava/util/Arrays;->copyOf([BI)[B
    move-result-object v2
    const-string v4, "copyOf(...)"
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v2 }, Lkotlin/UByteArray;->constructor\u002dimpl([B)[B
    move-result-object v2
    invoke-static { v2 }, Lkotlin/UByteArray;->box\u002dimpl([B)Lkotlin/UByteArray;
    move-result-object v2
    check-cast v2, Ljava/lang/Iterable;
  .line 269
    invoke-interface { v2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v4, v3
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lkotlin/UByte;
    invoke-virtual { v5 }, Lkotlin/UByte;->unbox\u002dimpl()B
    move-result v5
    and-int/lit16 v5, v5, 255
    xor-int/2addr v4, v5
    goto :L0
  :L1
    const/16 v2, 16
  .line 128
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v5
    const-string v6, "toString(...)"
    invoke-static { v5, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v7, 2
    const/16 v8, 48
    invoke-static { v5, v7, v8 }, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;
    move-result-object v5
    const-string/jumbo v10, "xorValue"
    invoke-static { v10, v5 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 129
    array-length v5, v0
    add-int/lit8 v5, v5, 4
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v10
    invoke-static { v5, v10 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v5, v2 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    int-to-byte v5, v5
  .line 133
    new-array v10, v7, [B
    const/16 v11, 35
    aput-byte v11, v10, v3
    const/4 v3, 1
    aput-byte v5, v10, v3
  .line 135
    invoke-static { v10, v1 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v1
  .line 137
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v3
  .line 138
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 139
    sget-object v10, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v10 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v10
  .line 140
    sget-object v11, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v11 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v11
  .line 141
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v12
    invoke-static { v12 }, Lcom/clj/fastble/utils/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B
    move-result-object v12
    const-string v13, "hexStringToBytes(...)"
    invoke-static { v12, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, p1 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v0
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v1
    invoke-static { v4, v1 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v7, v8 }, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/clj/fastble/utils/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B
    move-result-object v1
    invoke-static { v1, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v0
    invoke-static { v12, v0 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v7
    const/4 v8, 0
    move-object v4, v5
    move-object v5, v10
    move-object v6, v11
    move-object/from16 v9, p3
  .line 137
    invoke-virtual/range { v3 .. v9 }, Lcom/clj/fastble/BleManager;->write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZLcom/clj/fastble/callback/BleWriteCallback;)V
    goto :L3
  :L2
  .line 143
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->connect_bluetooth_device_first:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-array v1, v3, [Ljava/lang/Object;
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/String;[Ljava/lang/Object;)V
  :L3
    return-void
.end method

.method public final sendByteShifterInstruct([B[BLcom/clj/fastble/callback/BleWriteCallback;)V
  .registers 18
    move-object v0, p1
    move-object/from16 v1, p2
    const-string v2, "instruct"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "address"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "callback"
    move-object/from16 v9, p3
    invoke-static { v9, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 150
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { v2, v3 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v2
    const/4 v3, 0
    if-eqz v2, :L2
  .line 153
    array-length v2, v0
    invoke-static { p1, v2 }, Ljava/util/Arrays;->copyOf([BI)[B
    move-result-object v2
    const-string v4, "copyOf(...)"
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v2 }, Lkotlin/UByteArray;->constructor\u002dimpl([B)[B
    move-result-object v2
    invoke-static { v2 }, Lkotlin/UByteArray;->box\u002dimpl([B)Lkotlin/UByteArray;
    move-result-object v2
    check-cast v2, Ljava/lang/Iterable;
  .line 271
    invoke-interface { v2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v4, v3
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lkotlin/UByte;
    invoke-virtual { v5 }, Lkotlin/UByte;->unbox\u002dimpl()B
    move-result v5
    and-int/lit16 v5, v5, 255
    xor-int/2addr v4, v5
    goto :L0
  :L1
    const/16 v2, 16
  .line 156
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v5
    const-string v6, "toString(...)"
    invoke-static { v5, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v7, 2
    const/16 v8, 48
    invoke-static { v5, v7, v8 }, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;
    move-result-object v5
    const-string/jumbo v10, "xorValue"
    invoke-static { v10, v5 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 157
    array-length v5, v0
    add-int/lit8 v5, v5, 4
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v10
    invoke-static { v5, v10 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v5, v2 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    int-to-byte v5, v5
  .line 161
    new-array v10, v7, [B
    const/16 v11, 45
    aput-byte v11, v10, v3
    const/4 v3, 1
    aput-byte v5, v10, v3
  .line 163
    invoke-static { v10, v1 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v1
  .line 165
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v3
  .line 166
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 167
    sget-object v10, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v10 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v10
  .line 168
    sget-object v11, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v11 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v11
  .line 169
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v12
    invoke-static { v12 }, Lcom/clj/fastble/utils/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B
    move-result-object v12
    const-string v13, "hexStringToBytes(...)"
    invoke-static { v12, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, p1 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v0
    invoke-static { v2 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v1
    invoke-static { v4, v1 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v7, v8 }, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/clj/fastble/utils/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B
    move-result-object v1
    invoke-static { v1, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v0
    invoke-static { v12, v0 }, Lkotlin/collections/ArraysKt;->plus([B[B)[B
    move-result-object v7
    const/4 v8, 0
    move-object v4, v5
    move-object v5, v10
    move-object v6, v11
    move-object/from16 v9, p3
  .line 165
    invoke-virtual/range { v3 .. v9 }, Lcom/clj/fastble/BleManager;->write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZLcom/clj/fastble/callback/BleWriteCallback;)V
    goto :L3
  :L2
  .line 171
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->connect_bluetooth_device_first:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-array v1, v3, [Ljava/lang/Object;
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/String;[Ljava/lang/Object;)V
  :L3
    return-void
.end method

.method public final sendInstruct(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;)V
  .registers 10
    const-string v0, "instruct"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "callback"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 45
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0, p3 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L2
    if-eqz p3, :L2
  .line 46
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2601:Lcom/ltwoo/estep/ble/DeviceType;
    if-eq v0, v1, :L0
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getXOR(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
    const-string v0, ""
  :L1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 47
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 49
    sget-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v1 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 50
    sget-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v1 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 51
    invoke-static { p1 }, Lcom/clj/fastble/utils/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B
    move-result-object v4
    move-object v1, p3
    move-object v5, p2
  .line 47
    invoke-virtual/range { v0 .. v5 }, Lcom/clj/fastble/BleManager;->write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BLcom/clj/fastble/callback/BleWriteCallback;)V
    goto :L3
  :L2
  .line 54
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L3
  .line 55
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 56
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object p1
    sget p2, Lcom/ltwoo/estep/R$string;->connect_bluetooth_device_first:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    const/4 p2, 0
    new-array p2, p2, [Ljava/lang/Object;
    invoke-static { p1, p2 }, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/String;[Ljava/lang/Object;)V
  :L3
    return-void
.end method

.method public final sendTxt(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;)V
  .registers 11
    const-string v0, "txt"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "callback"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L0
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
    if-eqz v0, :L0
  .line 64
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
  .line 65
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 66
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v0 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 67
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v0 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v4
  .line 68
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v5
    const-string p1, "getBytes(...)"
    invoke-static { v5, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v6, 0
    move-object v7, p2
  .line 64
    invoke-virtual/range { v1 .. v7 }, Lcom/clj/fastble/BleManager;->write(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;[BZLcom/clj/fastble/callback/BleWriteCallback;)V
    goto :L1
  :L0
    const/4 p1, 0
  .line 70
    new-array p1, p1, [Ljava/lang/Object;
    const-string/jumbo p2, "\u8bf7\u5148\u8fde\u63a5\u84dd\u7259\u8bbe\u5907"
    invoke-static { p2, p1 }, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/String;[Ljava/lang/Object;)V
  :L1
    return-void
.end method

.method public final setBind(Z)V
  .registers 2
  .line 21
    sput-boolean p1, Lcom/ltwoo/estep/ble/BleTool;->isBind:Z
    return-void
.end method

.method public final setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
  .registers 2
  .line 18
    sput-object p1, Lcom/ltwoo/estep/ble/BleTool;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-void
.end method

.method public final setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 19
    sput-object p1, Lcom/ltwoo/estep/ble/BleTool;->mBleDevice:Lcom/clj/fastble/data/BleDevice;
    return-void
.end method

.method public final setMShifterDevice(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 20
    sput-object p1, Lcom/ltwoo/estep/ble/BleTool;->mShifterDevice:Lcom/clj/fastble/data/BleDevice;
    return-void
.end method

.method public final setPassword(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 22
    sput-object p1, Lcom/ltwoo/estep/ble/BleTool;->password:Ljava/lang/String;
    return-void
.end method

.method public final setShifterType(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 23
    sput-object p1, Lcom/ltwoo/estep/ble/BleTool;->shifterType:Ljava/lang/String;
    return-void
.end method
