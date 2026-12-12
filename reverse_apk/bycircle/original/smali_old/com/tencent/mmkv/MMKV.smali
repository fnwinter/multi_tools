.class public Lcom/tencent/mmkv/MMKV;
.super Ljava/lang/Object;
.implements Landroid/content/SharedPreferences;
.implements Landroid/content/SharedPreferences$Editor;
.source "MMKV.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/tencent/mmkv/MMKV$LibLoader;
  }
.end annotation

.field private final static ASHMEM_MODE:I = 8

.field private final static BACKUP_MODE:I = 16

.field private final static CONTEXT_MODE_MULTI_PROCESS:I = 4

.field public final static ExpireInDay:I = 86400

.field public final static ExpireInHour:I = 3600

.field public final static ExpireInMinute:I = 60

.field public final static ExpireInMonth:I = 2592000

.field public final static ExpireInYear:I = 946080000

.field public final static ExpireNever:I = 0

.field public final static MULTI_PROCESS_MODE:I = 2

.field public final static READ_ONLY_MODE:I = 32

.field public final static SINGLE_PROCESS_MODE:I = 1

.field private final static checkedHandleSet:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field private static gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;

.field private static gContentChangeNotify:Lcom/tencent/mmkv/MMKVContentChangeNotification;

.field private static gWantLogReDirecting:Z

.field private final static index2LogLevel:[Lcom/tencent/mmkv/MMKVLogLevel;

.field private static isNativeLibLoaded:Z

.field private static isProcessModeCheckerEnabled:Z

.field private final static logLevel2Index:Ljava/util/EnumMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/EnumMap<",
      "Lcom/tencent/mmkv/MMKVLogLevel;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static mCreators:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Landroid/os/Parcelable$Creator<",
      "*>;>;"
    }
  .end annotation
.end field

.field private final static recoverIndex:Ljava/util/EnumMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/EnumMap<",
      "Lcom/tencent/mmkv/MMKVRecoverStrategic;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private static rootDir:Ljava/lang/String;

.field private final nativeHandle:J

.method static constructor <clinit>()V
  .registers 8
  .line 61
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/tencent/mmkv/MMKVRecoverStrategic;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
    sput-object v0, Lcom/tencent/mmkv/MMKV;->recoverIndex:Ljava/util/EnumMap;
  .line 62
    sget-object v1, Lcom/tencent/mmkv/MMKVRecoverStrategic;->OnErrorDiscard:Lcom/tencent/mmkv/MMKVRecoverStrategic;
    const/4 v2, 0
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v0, v1, v3 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
  .line 63
    sget-object v1, Lcom/tencent/mmkv/MMKVRecoverStrategic;->OnErrorRecover:Lcom/tencent/mmkv/MMKVRecoverStrategic;
    const/4 v4, 1
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v0, v1, v5 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
  .line 65
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/tencent/mmkv/MMKVLogLevel;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
    sput-object v0, Lcom/tencent/mmkv/MMKV;->logLevel2Index:Ljava/util/EnumMap;
  .line 66
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelDebug:Lcom/tencent/mmkv/MMKVLogLevel;
    invoke-virtual { v0, v1, v3 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
  .line 67
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    invoke-virtual { v0, v1, v5 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
  .line 68
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelWarning:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v3, 2
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v0, v1, v5 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
  .line 69
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v5, 3
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-virtual { v0, v1, v6 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
  .line 70
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelNone:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v6, 4
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-virtual { v0, v1, v7 }, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v0, 5
  .line 72
    new-array v0, v0, [Lcom/tencent/mmkv/MMKVLogLevel;
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelDebug:Lcom/tencent/mmkv/MMKVLogLevel;
    aput-object v1, v0, v2
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    aput-object v1, v0, v4
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelWarning:Lcom/tencent/mmkv/MMKVLogLevel;
    aput-object v1, v0, v3
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    aput-object v1, v0, v5
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelNone:Lcom/tencent/mmkv/MMKVLogLevel;
    aput-object v1, v0, v6
    sput-object v0, Lcom/tencent/mmkv/MMKV;->index2LogLevel:[Lcom/tencent/mmkv/MMKVLogLevel;
  .line 75
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    sput-object v0, Lcom/tencent/mmkv/MMKV;->checkedHandleSet:Ljava/util/Set;
  .line 231
    sput-boolean v2, Lcom/tencent/mmkv/MMKV;->isNativeLibLoaded:Z
    const/4 v0, 0
  .line 313
    sput-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
  .line 674
    sput-boolean v4, Lcom/tencent/mmkv/MMKV;->isProcessModeCheckerEnabled:Z
  .line 954
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    sput-object v1, Lcom/tencent/mmkv/MMKV;->mCreators:Ljava/util/HashMap;
  .line 1626
    sput-object v0, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
  .line 1627
    sput-boolean v2, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
    return-void
.end method

.method private constructor <init>(J)V
  .registers 3
  .line 1756
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1757
    iput-wide p1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    return-void
.end method

.method private native actualSize(J)J
.end method

.method private native allKeys(JZ)[Ljava/lang/String;
.end method

.method public static backedUpMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 11
  .line 541
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    or-int/lit8 p1, p1, 16
    const-wide/16 v5, 0
    move-object v1, p0
    move v2, p1
    move-object v3, p2
    move-object v4, p3
  .line 546
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p2
  .line 547
    invoke-static { p2, p3, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 542
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static native backupAllToDirectory(Ljava/lang/String;)J
.end method

.method public static native backupOneToDirectory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public static checkExist(Ljava/lang/String;)Z
  .registers 2
    const/4 v0, 0
  .line 1218
    invoke-static { p0, v0 }, Lcom/tencent/mmkv/MMKV;->checkExist(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static native checkExist(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method static checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .catchall { :L1 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 8
    const-string v0, "Opening a multi-process MMKV instance ["
    const-string v1, "Opening an MMKV instance ["
    const-wide/16 v2, 0
    cmp-long v2, p0, v2
    if-eqz v2, :L10
  .line 652
    sget-boolean v2, Lcom/tencent/mmkv/MMKV;->isProcessModeCheckerEnabled:Z
    if-nez v2, :L0
  .line 653
    new-instance p2, Lcom/tencent/mmkv/MMKV;
    invoke-direct { p2, p0, p1 }, Lcom/tencent/mmkv/MMKV;-><init>(J)V
    return-object p2
  :L0
  .line 655
    sget-object v2, Lcom/tencent/mmkv/MMKV;->checkedHandleSet:Ljava/util/Set;
    monitor-enter v2
  :L1
  .line 656
    invoke-static { p0, p1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    invoke-interface { v2, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L5
  .line 657
    invoke-static { p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(J)Z
    move-result v3
    if-nez v3, :L4
    const/4 p0, 1
    if-ne p3, p0, :L2
  .line 660
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "] with SINGLE_PROCESS_MODE!"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L3
  :L2
  .line 662
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "] with MULTI_PROCESS_MODE, "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  .line 663
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "while it's already been opened with SINGLE_PROCESS_MODE by someone somewhere else!"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L3
  .line 665
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 667
    invoke-static { p0, p1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p2
    invoke-interface { v2, p2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L5
  .line 669
    monitor-exit v2
  :L6
  .line 670
    new-instance p2, Lcom/tencent/mmkv/MMKV;
    invoke-direct { p2, p0, p1 }, Lcom/tencent/mmkv/MMKV;-><init>(J)V
    return-object p2
  :L7
    move-exception p0
  :L8
  .line 669
    monitor-exit v2
  :L9
    throw p0
  :L10
  .line 650
    new-instance p0, Ljava/lang/RuntimeException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p3, "Fail to create an MMKV instance ["
    invoke-direct { p1, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "] in JNI"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static native checkProcessMode(J)Z
.end method

.method private native containsKey(JLjava/lang/String;)Z
.end method

.method private native count(JZ)J
.end method

.method private static native createNB(I)J
.end method

.method public static createNativeBuffer(I)Lcom/tencent/mmkv/NativeBuffer;
  .registers 5
  .line 1602
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKV;->createNB(I)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-nez v2, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 1606
    new-instance v2, Lcom/tencent/mmkv/NativeBuffer;
    invoke-direct { v2, v0, v1, p0 }, Lcom/tencent/mmkv/NativeBuffer;-><init>(JI)V
    return-object v2
.end method

.method private native decodeBool(JLjava/lang/String;Z)Z
.end method

.method private native decodeBytes(JLjava/lang/String;)[B
.end method

.method private native decodeDouble(JLjava/lang/String;D)D
.end method

.method private native decodeFloat(JLjava/lang/String;F)F
.end method

.method private native decodeInt(JLjava/lang/String;I)I
.end method

.method private native decodeLong(JLjava/lang/String;J)J
.end method

.method private native decodeString(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private native decodeStringSet(JLjava/lang/String;)[Ljava/lang/String;
.end method

.method public static defaultMMKV()Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 4
  .line 621
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v0, 0
    const/4 v1, 1
  .line 625
    invoke-static { v1, v0 }, Lcom/tencent/mmkv/MMKV;->getDefaultMMKV(ILjava/lang/String;)J
    move-result-wide v2
  .line 626
    const-string v0, "DefaultMMKV"
    invoke-static { v2, v3, v0, v1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    return-object v0
  :L0
  .line 622
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "You should Call MMKV.initialize() first."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static defaultMMKV(ILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 4
  .line 638
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
  .line 642
    invoke-static { p0, p1 }, Lcom/tencent/mmkv/MMKV;->getDefaultMMKV(ILjava/lang/String;)J
    move-result-wide v0
  .line 643
    const-string p1, "DefaultMMKV"
    invoke-static { v0, v1, p1, p0 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 639
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static defaultNameSpace()Lcom/tencent/mmkv/NameSpace;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 2
  .line 307
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
  .line 310
    new-instance v0, Lcom/tencent/mmkv/NameSpace;
    sget-object v1, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    invoke-direct { v0, v1 }, Lcom/tencent/mmkv/NameSpace;-><init>(Ljava/lang/String;)V
    return-object v0
  :L0
  .line 308
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "You should Call MMKV.initialize() first."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static native destroyNB(JI)V
.end method

.method public static destroyNativeBuffer(Lcom/tencent/mmkv/NativeBuffer;)V
  .registers 3
  .line 1613
    iget-wide v0, p0, Lcom/tencent/mmkv/NativeBuffer;->pointer:J
    iget p0, p0, Lcom/tencent/mmkv/NativeBuffer;->size:I
    invoke-static { v0, v1, p0 }, Lcom/tencent/mmkv/MMKV;->destroyNB(JI)V
    return-void
.end method

.method public static disableProcessModeChecker()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
  .line 695
    sget-object v0, Lcom/tencent/mmkv/MMKV;->checkedHandleSet:Ljava/util/Set;
    monitor-enter v0
    const/4 v1, 0
  :L0
  .line 696
    sput-boolean v1, Lcom/tencent/mmkv/MMKV;->isProcessModeCheckerEnabled:Z
  .line 697
    monitor-exit v0
  :L1
  .line 698
    invoke-static { v1 }, Lcom/tencent/mmkv/MMKV;->enableDisableProcessMode(Z)V
  .line 699
    const-string v0, "MMKV"
    const-string v1, "Disable checkProcessMode()"
    invoke-static { v0, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L2
    move-exception v1
  :L3
  .line 697
    monitor-exit v0
  :L4
    throw v1
.end method

.method private static doInitialize(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;ZZJ)Ljava/lang/String;
  .registers 15
  .line 225
    invoke-static { p2 }, Lcom/tencent/mmkv/MMKV;->tryLoadNativeLib(Lcom/tencent/mmkv/MMKV$LibLoader;)V
  .line 226
    invoke-static { p3 }, Lcom/tencent/mmkv/MMKV;->logLevel2Int(Lcom/tencent/mmkv/MMKVLogLevel;)I
    move-result v2
    move-object v0, p0
    move-object v1, p1
    move v3, p4
    move v4, p5
    move-wide v5, p6
    invoke-static/range { v0 .. v6 }, Lcom/tencent/mmkv/MMKV;->jniInitialize(Ljava/lang/String;Ljava/lang/String;IZZJ)V
  .line 227
    sput-object p0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    return-object p0
.end method

.method private static native enableDisableProcessMode(Z)V
.end method

.method public static enableProcessModeChecker()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
  .line 682
    sget-object v0, Lcom/tencent/mmkv/MMKV;->checkedHandleSet:Ljava/util/Set;
    monitor-enter v0
    const/4 v1, 1
  :L0
  .line 683
    sput-boolean v1, Lcom/tencent/mmkv/MMKV;->isProcessModeCheckerEnabled:Z
  .line 684
    monitor-exit v0
  :L1
  .line 685
    invoke-static { v1 }, Lcom/tencent/mmkv/MMKV;->enableDisableProcessMode(Z)V
  .line 686
    const-string v0, "MMKV"
    const-string v1, "Enable checkProcessMode()"
    invoke-static { v0, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L2
    move-exception v1
  :L3
  .line 684
    monitor-exit v0
  :L4
    throw v1
.end method

.method private native encodeBool(JLjava/lang/String;Z)Z
.end method

.method private native encodeBool_2(JLjava/lang/String;ZI)Z
.end method

.method private native encodeBytes(JLjava/lang/String;[B)Z
.end method

.method private native encodeBytes_2(JLjava/lang/String;[BI)Z
.end method

.method private native encodeDouble(JLjava/lang/String;D)Z
.end method

.method private native encodeDouble_2(JLjava/lang/String;DI)Z
.end method

.method private native encodeFloat(JLjava/lang/String;F)Z
.end method

.method private native encodeFloat_2(JLjava/lang/String;FI)Z
.end method

.method private native encodeInt(JLjava/lang/String;I)Z
.end method

.method private native encodeInt_2(JLjava/lang/String;II)Z
.end method

.method private native encodeLong(JLjava/lang/String;J)Z
.end method

.method private native encodeLong_2(JLjava/lang/String;JI)Z
.end method

.method private native encodeSet(JLjava/lang/String;[Ljava/lang/String;)Z
.end method

.method private native encodeSet_2(JLjava/lang/String;[Ljava/lang/String;I)Z
.end method

.method private native encodeString(JLjava/lang/String;Ljava/lang/String;)Z
.end method

.method private native encodeString_2(JLjava/lang/String;Ljava/lang/String;I)Z
.end method

.method private static native getDefaultMMKV(ILjava/lang/String;)J
.end method

.method private static native getMMKVWithAshmemFD(Ljava/lang/String;IILjava/lang/String;)J
.end method

.method static native getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
.end method

.method private static native getMMKVWithIDAndSize(Ljava/lang/String;IILjava/lang/String;)J
.end method

.method private static native getNameSpace(Ljava/lang/String;)Z
.end method

.method private getParcelableByte(Landroid/os/Parcelable;)[B
  .registers 4
  .line 957
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    const/4 v1, 0
  .line 958
    invoke-interface { p1, v0, v1 }, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V
  .line 959
    invoke-virtual { v0 }, Landroid/os/Parcel;->marshall()[B
    move-result-object p1
  .line 960
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-object p1
.end method

.method public static getRootDir()Ljava/lang/String;
  .registers 1
  .line 319
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    return-object v0
.end method

.method private native importFrom(JJ)J
.end method

.method public static initialize(Landroid/content/Context;)Ljava/lang/String;
  .registers 4
  .line 93
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/mmkv"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 94
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v2, 0
  .line 95
    invoke-static { p0, v0, v2, v1, v2 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Lcom/tencent/mmkv/MMKV$LibLoader;)Ljava/lang/String;
  .registers 5
  .line 120
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/mmkv"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 121
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v2, 0
  .line 122
    invoke-static { p0, v0, p1, v1, v2 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;
  .registers 5
  .line 135
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/mmkv"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
  .line 136
    invoke-static { p0, v0, p1, p2, v1 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;
  .registers 4
  .line 107
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/mmkv"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
  .line 108
    invoke-static { p0, v0, v1, p1, v1 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 148
    sget-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v1, 0
  .line 149
    invoke-static { p0, p1, v1, v0, v1 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;)Ljava/lang/String;
  .registers 5
  .line 175
    sget-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    const/4 v1, 0
  .line 176
    invoke-static { p0, p1, p2, v0, v1 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;
  .registers 5
    const/4 v0, 0
  .line 190
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
  .registers 14
  .line 194
    invoke-static { }, Landroid/os/Process;->is64Bit()Z
    move-result v0
    if-eqz v0, :L5
  .line 197
    invoke-virtual { p0 }, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
  .line 199
    sput-object p4, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
    const-wide/16 v0, 0
    if-eqz p4, :L1
  .line 204
    invoke-interface { p4 }, Lcom/tencent/mmkv/MMKVHandler;->wantLogRedirecting()Z
    move-result v3
    const/4 v4, 1
    if-eqz v3, :L0
  .line 205
    sput-boolean v4, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
  .line 206
    invoke-interface { p4 }, Lcom/tencent/mmkv/MMKVHandler;->getNativeLogHandler()J
    move-result-wide v0
  :L0
    move-wide v7, v0
    move v6, v4
    goto :L2
  :L1
    const/4 p4, 0
    move v6, p4
    move-wide v7, v0
  :L2
  .line 210
    sget-boolean v5, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
    move-object v1, p1
    move-object v3, p2
    move-object v4, p3
    invoke-static/range { v1 .. v8 }, Lcom/tencent/mmkv/MMKV;->doInitialize(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;ZZJ)Ljava/lang/String;
    move-result-object p1
  .line 215
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object p0
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    and-int/lit8 p0, p0, 2
    if-nez p0, :L3
  .line 216
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->disableProcessModeChecker()V
    goto :L4
  :L3
  .line 218
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->enableProcessModeChecker()V
  :L4
    return-object p1
  :L5
  .line 195
    new-instance p0, Lcom/tencent/mmkv/UnsupportedArchitectureException;
    const-string p1, "MMKV 2.0+ requires 64-bit App, use 1.3.x instead."
    invoke-direct { p0, p1 }, Lcom/tencent/mmkv/UnsupportedArchitectureException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;
  .registers 4
    const/4 v0, 0
  .line 162
    invoke-static { p0, p1, v0, p2, v0 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;Lcom/tencent/mmkv/MMKVHandler;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Ljava/lang/String;)Ljava/lang/String;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 9
  .line 257
    sget-object v3, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 258
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/.tmp"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v5, 0
    const-wide/16 v6, 0
    const/4 v2, 0
    const/4 v4, 0
    move-object v0, p0
    invoke-static/range { v0 .. v7 }, Lcom/tencent/mmkv/MMKV;->doInitialize(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;ZZJ)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;)Ljava/lang/String;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 10
  .line 276
    sget-object v3, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 277
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/.tmp"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v5, 0
    const-wide/16 v6, 0
    const/4 v4, 0
    move-object v0, p0
    move-object v2, p1
    invoke-static/range { v0 .. v7 }, Lcom/tencent/mmkv/MMKV;->doInitialize(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;ZZJ)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 12
  .line 286
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/.tmp"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v6, 0
    const-wide/16 v7, 0
    const/4 v5, 0
    move-object v1, p0
    move-object v3, p1
    move-object v4, p2
    invoke-static/range { v1 .. v8 }, Lcom/tencent/mmkv/MMKV;->doInitialize(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;ZZJ)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static initialize(Ljava/lang/String;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 11
  .line 267
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/.tmp"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v6, 0
    const-wide/16 v7, 0
    const/4 v3, 0
    const/4 v5, 0
    move-object v1, p0
    move-object v4, p1
    invoke-static/range { v1 .. v8 }, Lcom/tencent/mmkv/MMKV;->doInitialize(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;ZZJ)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private native isCompareBeforeSetEnabled()Z
.end method

.method private native isEncryptionEnabled()Z
  .annotation build Ldalvik/annotation/optimization/FastNative;
  .end annotation
.end method

.method private native isExpirationEnabled()Z
  .annotation build Ldalvik/annotation/optimization/FastNative;
  .end annotation
.end method

.method public static isFileValid(Ljava/lang/String;)Z
  .registers 2
    const/4 v0, 0
  .line 1183
    invoke-static { p0, v0 }, Lcom/tencent/mmkv/MMKV;->isFileValid(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static native isFileValid(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method private static native jniInitialize(Ljava/lang/String;Ljava/lang/String;IZZJ)V
.end method

.method private static logLevel2Int(Lcom/tencent/mmkv/MMKVLogLevel;)I
  .registers 3
  .line 325
    sget-object v0, Lcom/tencent/mmkv/MMKV$1;->$SwitchMap$com$tencent$mmkv$MMKVLogLevel:[I
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKVLogLevel;->ordinal()I
    move-result p0
    aget p0, v0, p0
    const/4 v0, 1
    if-eq p0, v0, :L1
    const/4 v1, 2
    if-eq p0, v1, :L0
    const/4 v1, 3
    if-eq p0, v1, :L0
    const/4 v1, 4
    if-eq p0, v1, :L0
    goto :L2
  :L0
    move v0, v1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method private static mmkvLogImp(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
  .registers 11
  .line 1675
    sget-object v0, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
    if-eqz v0, :L0
  .line 1676
    sget-boolean v1, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
    if-eqz v1, :L0
  .line 1677
    sget-object v1, Lcom/tencent/mmkv/MMKV;->index2LogLevel:[Lcom/tencent/mmkv/MMKVLogLevel;
    aget-object v1, v1, p0
    move-object v2, p1
    move v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-interface/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKVHandler;->mmkvLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    goto :L5
  :L0
  .line 1679
    sget-object p1, Lcom/tencent/mmkv/MMKV$1;->$SwitchMap$com$tencent$mmkv$MMKVLogLevel:[I
    sget-object p2, Lcom/tencent/mmkv/MMKV;->index2LogLevel:[Lcom/tencent/mmkv/MMKVLogLevel;
    aget-object p0, p2, p0
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKVLogLevel;->ordinal()I
    move-result p0
    aget p0, p1, p0
    const/4 p1, 1
    const-string p2, "MMKV"
    if-eq p0, p1, :L4
    const/4 p1, 2
    if-eq p0, p1, :L3
    const/4 p1, 3
    if-eq p0, p1, :L2
    const/4 p1, 5
    if-eq p0, p1, :L1
    goto :L5
  :L1
  .line 1684
    invoke-static { p2, p4 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    goto :L5
  :L2
  .line 1690
    invoke-static { p2, p4 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L5
  :L3
  .line 1687
    invoke-static { p2, p4 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L5
  :L4
  .line 1681
    invoke-static { p2, p4 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L5
    return-void
.end method

.method public static mmkvWithAshmemFD(Ljava/lang/String;IILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 6
  .line 1576
    invoke-static { p0, p1, p2, p3 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithAshmemFD(Ljava/lang/String;IILjava/lang/String;)J
    move-result-wide p1
    const-wide/16 v0, 0
    cmp-long p3, p1, v0
    if-eqz p3, :L0
  .line 1580
    new-instance p0, Lcom/tencent/mmkv/MMKV;
    invoke-direct { p0, p1, p2 }, Lcom/tencent/mmkv/MMKV;-><init>(J)V
    return-object p0
  :L0
  .line 1578
    new-instance p1, Ljava/lang/RuntimeException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Fail to create an ashmem MMKV instance ["
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p2, "] in JNI"
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public static mmkvWithAshmemID(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 9
  .line 564
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L5
  .line 568
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v0
    invoke-static { p0, v0 }, Lcom/tencent/mmkv/MMKVContentProvider;->getProcessNameByPID(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L4
  .line 569
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L4
  .line 574
    const-string v1, ":"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
  .line 575
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKVContentProvider;->contentUri(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L1
  .line 581
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "getting parcelable mmkv in process, Uri = "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  .line 583
    new-instance v1, Landroid/os/Bundle;
    invoke-direct { v1 }, Landroid/os/Bundle;-><init>()V
  .line 584
    const-string v2, "KEY_SIZE"
    invoke-virtual { v1, v2, p2 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  .line 585
    const-string v2, "KEY_MODE"
    invoke-virtual { v1, v2, p3 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    if-eqz p4, :L0
  .line 587
    const-string v2, "KEY_CRYPT"
    invoke-virtual { v1, v2, p4 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 589
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
  .line 590
    const-string v2, "mmkvFromAshmemID"
    invoke-virtual { p0, v0, v2, p1, v1 }, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object p0
    if-eqz p0, :L2
  .line 592
    const-class v0, Lcom/tencent/mmkv/ParcelableMMKV;
    invoke-virtual { v0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V
  .line 593
    const-string v0, "KEY"
    invoke-virtual { p0, v0 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object p0
    check-cast p0, Lcom/tencent/mmkv/ParcelableMMKV;
    if-eqz p0, :L2
  .line 595
    invoke-virtual { p0 }, Lcom/tencent/mmkv/ParcelableMMKV;->toMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    if-eqz p0, :L2
  .line 597
    sget-object p1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 598
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKV;->mmapID()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " fd = "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKV;->ashmemFD()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, ", meta fd = "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKV;->ashmemMetaFD()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  .line 597
    invoke-static { p1, p2 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
    return-object p0
  :L1
  .line 578
    sget-object p0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    const-string p1, "MMKVContentProvider has invalid authority"
    invoke-static { p0, p1 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  .line 579
    new-instance p0, Ljava/lang/IllegalStateException;
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
  .line 604
    sget-object p0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    const-string v0, "getting mmkv in main process"
    invoke-static { p0, v0 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
    or-int/lit8 p0, p3, 8
  .line 607
    invoke-static { p1, p2, p0, p4 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithIDAndSize(Ljava/lang/String;IILjava/lang/String;)J
    move-result-wide p2
    const-wide/16 v0, 0
    cmp-long p0, p2, v0
    if-eqz p0, :L3
  .line 609
    new-instance p0, Lcom/tencent/mmkv/MMKV;
    invoke-direct { p0, p2, p3 }, Lcom/tencent/mmkv/MMKV;-><init>(J)V
    return-object p0
  :L3
  .line 611
    new-instance p0, Ljava/lang/IllegalStateException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Fail to create an Ashmem MMKV instance ["
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "]"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
  :L4
  .line 571
    sget-object p0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    const-string p1, "process name detect fail, try again later"
    invoke-static { p0, p1 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  .line 572
    new-instance p0, Ljava/lang/IllegalStateException;
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
  :L5
  .line 565
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 8
  .line 392
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v4, 0
    const-wide/16 v5, 0
    const/4 v2, 1
    const/4 v3, 0
    move-object v1, p0
  .line 396
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
  .line 397
    invoke-static { v0, v1, p0, v2 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 393
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string v0, "You should Call MMKV.initialize() first."
    invoke-direct { p0, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;I)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 9
  .line 409
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v4, 0
    const-wide/16 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move v2, p1
  .line 413
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
  .line 414
    invoke-static { v0, v1, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 410
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;IJ)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 11
  .line 427
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v3, 0
    const/4 v4, 0
    move-object v1, p0
    move v2, p1
    move-wide v5, p2
  .line 431
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p2
  .line 432
    invoke-static { p2, p3, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 428
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;ILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 10
  .line 445
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v4, 0
    const-wide/16 v5, 0
    move-object v1, p0
    move v2, p1
    move-object v3, p2
  .line 449
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
  .line 450
    invoke-static { v0, v1, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 446
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 11
  .line 521
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const-wide/16 v5, 0
    move-object v1, p0
    move v2, p1
    move-object v3, p2
    move-object v4, p3
  .line 525
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p2
  .line 526
    invoke-static { p2, p3, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 522
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 7
  .line 501
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
  .line 505
    invoke-static/range { p0 .. p5 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p2
  .line 506
    invoke-static { p2, p3, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 502
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 9
  .line 462
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v3, 0
    const-wide/16 v5, 0
    const/4 v2, 1
    move-object v1, p0
    move-object v4, p1
  .line 466
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
    const/4 p1, 1
  .line 467
    invoke-static { v0, v1, p0, p1 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 463
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static mmkvWithID(Ljava/lang/String;Ljava/lang/String;J)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 11
  .line 480
    sget-object v0, Lcom/tencent/mmkv/MMKV;->rootDir:Ljava/lang/String;
    if-eqz v0, :L0
    const/4 v2, 1
    const/4 v3, 0
    move-object v1, p0
    move-object v4, p1
    move-wide v5, p2
  .line 484
    invoke-static/range { v1 .. v6 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p1
    const/4 p3, 1
  .line 485
    invoke-static { p1, p2, p0, p3 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p0
    return-object p0
  :L0
  .line 481
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "You should Call MMKV.initialize() first."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static nameSpace(Ljava/lang/String;)Lcom/tencent/mmkv/NameSpace;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 295
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->tryLoadNativeLib(Lcom/tencent/mmkv/MMKV$LibLoader;)V
  .line 296
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKV;->getNameSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 297
    new-instance v0, Lcom/tencent/mmkv/NameSpace;
    invoke-direct { v0, p0 }, Lcom/tencent/mmkv/NameSpace;-><init>(Ljava/lang/String;)V
    return-object v0
  :L0
  .line 299
    new-instance v0, Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Fail to get NameSpace["
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, "] in JNI."
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private native nativeEnableCompareBeforeSet()V
  .annotation build Ldalvik/annotation/optimization/FastNative;
  .end annotation
.end method

.method private static onContentChangedByOuterProcess(Ljava/lang/String;)V
  .registers 2
  .line 1731
    sget-object v0, Lcom/tencent/mmkv/MMKV;->gContentChangeNotify:Lcom/tencent/mmkv/MMKVContentChangeNotification;
    if-eqz v0, :L0
  .line 1732
    invoke-interface { v0, p0 }, Lcom/tencent/mmkv/MMKVContentChangeNotification;->onContentChangedByOuterProcess(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public static native onExit()V
.end method

.method private static onMMKVCRCCheckFail(Ljava/lang/String;)I
  .registers 5
  .line 1653
    sget-object v0, Lcom/tencent/mmkv/MMKVRecoverStrategic;->OnErrorDiscard:Lcom/tencent/mmkv/MMKVRecoverStrategic;
  .line 1654
    sget-object v1, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
    if-eqz v1, :L0
  .line 1656
    invoke-interface { v1, p0 }, Lcom/tencent/mmkv/MMKVHandler;->onMMKVCRCCheckFail(Ljava/lang/String;)Lcom/tencent/mmkv/MMKVRecoverStrategic;
    move-result-object v0
  :L0
  .line 1658
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Recover strategic for "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v2, " is "
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p0 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  .line 1659
    sget-object p0, Lcom/tencent/mmkv/MMKV;->recoverIndex:Ljava/util/EnumMap;
    invoke-virtual { p0, v0 }, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Integer;
    if-nez p0, :L1
    const/4 p0, 0
    goto :L2
  :L1
  .line 1660
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
  :L2
    return p0
.end method

.method private static onMMKVFileLengthError(Ljava/lang/String;)I
  .registers 5
  .line 1664
    sget-object v0, Lcom/tencent/mmkv/MMKVRecoverStrategic;->OnErrorDiscard:Lcom/tencent/mmkv/MMKVRecoverStrategic;
  .line 1665
    sget-object v1, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
    if-eqz v1, :L0
  .line 1667
    invoke-interface { v1, p0 }, Lcom/tencent/mmkv/MMKVHandler;->onMMKVFileLengthError(Ljava/lang/String;)Lcom/tencent/mmkv/MMKVRecoverStrategic;
    move-result-object v0
  :L0
  .line 1669
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Recover strategic for "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v2, " is "
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p0 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  .line 1670
    sget-object p0, Lcom/tencent/mmkv/MMKV;->recoverIndex:Ljava/util/EnumMap;
    invoke-virtual { p0, v0 }, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Integer;
    if-nez p0, :L1
    const/4 p0, 0
    goto :L2
  :L1
  .line 1671
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
  :L2
    return p0
.end method

.method public static native pageSize()I
.end method

.method public static registerContentChangeNotify(Lcom/tencent/mmkv/MMKVContentChangeNotification;)V
  .registers 1
  .line 1718
    sput-object p0, Lcom/tencent/mmkv/MMKV;->gContentChangeNotify:Lcom/tencent/mmkv/MMKVContentChangeNotification;
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
  .line 1719
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKV;->setWantsContentChangeNotify(Z)V
    return-void
.end method

.method public static registerHandler(Lcom/tencent/mmkv/MMKVHandler;)V
  .registers 4
  .line 1636
    sput-object p0, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
  .line 1637
    invoke-interface { p0 }, Lcom/tencent/mmkv/MMKVHandler;->wantLogRedirecting()Z
    move-result p0
    sput-boolean p0, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
  .line 1638
    sget-object p0, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
    invoke-interface { p0 }, Lcom/tencent/mmkv/MMKVHandler;->getNativeLogHandler()J
    move-result-wide v0
  .line 1639
    sget-boolean p0, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
    const/4 v2, 1
    invoke-static { p0, v2, v0, v1 }, Lcom/tencent/mmkv/MMKV;->setCallbackHandler(ZZJ)V
    return-void
.end method

.method public static removeStorage(Ljava/lang/String;)Z
  .registers 2
    const/4 v0, 0
  .line 1201
    invoke-static { p0, v0 }, Lcom/tencent/mmkv/MMKV;->removeStorage(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static native removeStorage(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method private native removeValueForKey(JLjava/lang/String;)V
.end method

.method public static native restoreAllFromDirectory(Ljava/lang/String;)J
.end method

.method public static native restoreOneMMKVFromDirectory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method private static native setCallbackHandler(ZZJ)V
.end method

.method private static native setLogLevel(I)V
.end method

.method public static setLogLevel(Lcom/tencent/mmkv/MMKVLogLevel;)V
  .registers 1
  .line 352
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKV;->logLevel2Int(Lcom/tencent/mmkv/MMKVLogLevel;)I
    move-result p0
  .line 353
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKV;->setLogLevel(I)V
    return-void
.end method

.method private static native setWantsContentChangeNotify(Z)V
.end method

.method private static simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  .registers 5
  .line 1699
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v0
  .line 1700
    array-length v1, v0
    add-int/lit8 v1, v1, -1
    aget-object v0, v0, v1
  .line 1701
    sget-object v1, Lcom/tencent/mmkv/MMKV;->logLevel2Index:Ljava/util/EnumMap;
    invoke-virtual { v1, p0 }, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Integer;
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 1702
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
  :L1
  .line 1703
    invoke-virtual { v0 }, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0 }, Ljava/lang/StackTraceElement;->getLineNumber()I
    move-result v2
    invoke-virtual { v0 }, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v1, v2, v0, p1 }, Lcom/tencent/mmkv/MMKV;->mmkvLogImp(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private native sync(Z)V
.end method

.method private native totalSize(J)J
.end method

.method private static tryLoadNativeLib(Lcom/tencent/mmkv/MMKV$LibLoader;)V
  .registers 5
  .line 234
    sget-boolean v0, Lcom/tencent/mmkv/MMKV;->isNativeLibLoaded:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 237
    const-string v0, "c++_shared"
    const-string v1, "mmkv"
    const-string v2, "SharedCpp"
    const-string v3, "StaticCpp"
    if-eqz p0, :L2
  .line 238
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 239
    invoke-interface { p0, v0 }, Lcom/tencent/mmkv/MMKV$LibLoader;->loadLibrary(Ljava/lang/String;)V
  :L1
  .line 241
    invoke-interface { p0, v1 }, Lcom/tencent/mmkv/MMKV$LibLoader;->loadLibrary(Ljava/lang/String;)V
    goto :L4
  :L2
  .line 243
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L3
  .line 244
    invoke-static { v0 }, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
  :L3
  .line 246
    invoke-static { v1 }, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
  :L4
    const/4 p0, 1
  .line 248
    sput-boolean p0, Lcom/tencent/mmkv/MMKV;->isNativeLibLoaded:Z
    return-void
.end method

.method public static unregisterContentChangeNotify()V
  .registers 1
    const/4 v0, 0
  .line 1726
    sput-object v0, Lcom/tencent/mmkv/MMKV;->gContentChangeNotify:Lcom/tencent/mmkv/MMKVContentChangeNotification;
    const/4 v0, 0
  .line 1727
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->setWantsContentChangeNotify(Z)V
    return-void
.end method

.method public static unregisterHandler()V
  .registers 3
    const/4 v0, 0
  .line 1646
    sput-object v0, Lcom/tencent/mmkv/MMKV;->gCallbackHandler:Lcom/tencent/mmkv/MMKVHandler;
    const-wide/16 v0, 0
    const/4 v2, 0
  .line 1648
    invoke-static { v2, v2, v0, v1 }, Lcom/tencent/mmkv/MMKV;->setCallbackHandler(ZZJ)V
  .line 1649
    sput-boolean v2, Lcom/tencent/mmkv/MMKV;->gWantLogReDirecting:Z
    return-void
.end method

.method private native valueSize(JLjava/lang/String;Z)I
.end method

.method public static native version()Ljava/lang/String;
.end method

.method private native writeValueToNB(JLjava/lang/String;JI)I
.end method

.method public actualSize()J
  .registers 3
  .line 1104
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1 }, Lcom/tencent/mmkv/MMKV;->actualSize(J)J
    move-result-wide v0
    return-wide v0
.end method

.method public allKeys()[Ljava/lang/String;
  .registers 4
  .line 1067
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->allKeys(JZ)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public allNonExpireKeys()[Ljava/lang/String;
  .registers 4
  .line 1075
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 1
    invoke-direct { p0, v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->allKeys(JZ)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public apply()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 1532
    invoke-direct { p0, v0 }, Lcom/tencent/mmkv/MMKV;->sync(Z)V
    return-void
.end method

.method public native ashmemFD()I
.end method

.method public native ashmemMetaFD()I
.end method

.method public async()V
  .registers 2
    const/4 v0, 0
  .line 1173
    invoke-direct { p0, v0 }, Lcom/tencent/mmkv/MMKV;->sync(Z)V
    return-void
.end method

.method public native checkContentChangedByOuterProcess()V
.end method

.method public native checkReSetCryptKey(Ljava/lang/String;)V
.end method

.method public clear()Landroid/content/SharedPreferences$Editor;
  .registers 1
  .line 1508
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKV;->clearAll()V
    return-object p0
.end method

.method public native clearAll()V
.end method

.method public native clearAllWithKeepingSpace()V
.end method

.method public native clearMemoryCache()V
.end method

.method public native close()V
.end method

.method public commit()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    const/4 v0, 1
  .line 1520
    invoke-direct { p0, v0 }, Lcom/tencent/mmkv/MMKV;->sync(Z)V
    return v0
.end method

.method public contains(Ljava/lang/String;)Z
  .registers 2
  .line 1537
    invoke-virtual { p0, p1 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public containsKey(Ljava/lang/String;)Z
  .registers 4
  .line 1059
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1 }, Lcom/tencent/mmkv/MMKV;->containsKey(JLjava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public count()J
  .registers 4
  .line 1082
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->count(JZ)J
    move-result-wide v0
    return-wide v0
.end method

.method public countNonExpiredKeys()J
  .registers 4
  .line 1089
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 1
    invoke-direct { p0, v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->count(JZ)J
    move-result-wide v0
    return-wide v0
.end method

.method public native cryptKey()Ljava/lang/String;
.end method

.method public decodeBool(Ljava/lang/String;)Z
  .registers 5
  .line 776
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeBool(JLjava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public decodeBool(Ljava/lang/String;Z)Z
  .registers 5
  .line 780
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeBool(JLjava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public decodeBytes(Ljava/lang/String;)[B
  .registers 3
    const/4 v0, 0
  .line 945
    invoke-virtual { p0, p1, v0 }, Lcom/tencent/mmkv/MMKV;->decodeBytes(Ljava/lang/String;[B)[B
    move-result-object p1
    return-object p1
.end method

.method public decodeBytes(Ljava/lang/String;[B)[B
  .registers 5
  .line 950
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1 }, Lcom/tencent/mmkv/MMKV;->decodeBytes(JLjava/lang/String;)[B
    move-result-object p1
    if-eqz p1, :L0
    move-object p2, p1
  :L0
    return-object p2
.end method

.method public decodeDouble(Ljava/lang/String;)D
  .registers 8
  .line 860
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const-wide/16 v4, 0
    move-object v0, p0
    move-object v3, p1
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->decodeDouble(JLjava/lang/String;D)D
    move-result-wide v0
    return-wide v0
.end method

.method public decodeDouble(Ljava/lang/String;D)D
  .registers 10
  .line 864
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->decodeDouble(JLjava/lang/String;D)D
    move-result-wide p1
    return-wide p1
.end method

.method public decodeFloat(Ljava/lang/String;)F
  .registers 5
  .line 839
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeFloat(JLjava/lang/String;F)F
    move-result p1
    return p1
.end method

.method public decodeFloat(Ljava/lang/String;F)F
  .registers 5
  .line 843
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeFloat(JLjava/lang/String;F)F
    move-result p1
    return p1
.end method

.method public decodeInt(Ljava/lang/String;)I
  .registers 5
  .line 797
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeInt(JLjava/lang/String;I)I
    move-result p1
    return p1
.end method

.method public decodeInt(Ljava/lang/String;I)I
  .registers 5
  .line 801
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeInt(JLjava/lang/String;I)I
    move-result p1
    return p1
.end method

.method public decodeLong(Ljava/lang/String;)J
  .registers 8
  .line 818
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const-wide/16 v4, 0
    move-object v0, p0
    move-object v3, p1
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->decodeLong(JLjava/lang/String;J)J
    move-result-wide v0
    return-wide v0
.end method

.method public decodeLong(Ljava/lang/String;J)J
  .registers 10
  .line 822
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->decodeLong(JLjava/lang/String;J)J
    move-result-wide p1
    return-wide p1
.end method

.method public decodeParcelable(Ljava/lang/String;Ljava/lang/Class;)Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroid/os/Parcelable;",
      ">(",
      "Ljava/lang/String;",
      "Ljava/lang/Class<",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 987
    invoke-virtual { p0, p1, p2, v0 }, Lcom/tencent/mmkv/MMKV;->decodeParcelable(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Parcelable;)Landroid/os/Parcelable;
    move-result-object p1
    return-object p1
.end method

.method public decodeParcelable(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Parcelable;)Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroid/os/Parcelable;",
      ">(",
      "Ljava/lang/String;",
      "Ljava/lang/Class<",
      "TT;>;TT;)TT;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L13
  .catchall { :L2 .. :L3 } :L12
  .catchall { :L3 .. :L5 } :L9
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L13
  .catchall { :L6 .. :L7 } :L12
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L13
  .catchall { :L8 .. :L9 } :L12
  .catchall { :L10 .. :L11 } :L9
  .catch Ljava/lang/Exception; { :L11 .. :L12 } :L13
  .catchall { :L11 .. :L12 } :L12
  .catchall { :L14 .. :L15 } :L12
  .registers 8
    const-string v0, "Parcelable protocol requires a non-null static Parcelable.Creator object called CREATOR on class "
    if-nez p2, :L0
    return-object p3
  :L0
  .line 997
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v1, v2, p1 }, Lcom/tencent/mmkv/MMKV;->decodeBytes(JLjava/lang/String;)[B
    move-result-object p1
    if-nez p1, :L1
    return-object p3
  :L1
  .line 1002
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  .line 1003
    array-length v2, p1
    const/4 v3, 0
    invoke-virtual { v1, p1, v3, v2 }, Landroid/os/Parcel;->unmarshall([BII)V
  .line 1004
    invoke-virtual { v1, v3 }, Landroid/os/Parcel;->setDataPosition(I)V
  :L2
  .line 1007
    invoke-virtual { p2 }, Ljava/lang/Class;->toString()Ljava/lang/String;
    move-result-object p1
  .line 1009
    sget-object v2, Lcom/tencent/mmkv/MMKV;->mCreators:Ljava/util/HashMap;
    monitor-enter v2
  :L3
  .line 1010
    invoke-virtual { v2, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/os/Parcelable$Creator;
    if-nez v3, :L4
  .line 1012
    const-string v3, "CREATOR"
    invoke-virtual { p2, v3 }, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object p2
    const/4 v3, 0
  .line 1013
    invoke-virtual { p2, v3 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    move-object v3, p2
    check-cast v3, Landroid/os/Parcelable$Creator;
    if-eqz v3, :L4
  .line 1015
    invoke-virtual { v2, p1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
  .line 1018
    monitor-exit v2
  :L5
    if-eqz v3, :L8
  :L6
  .line 1020
    invoke-interface { v3, v1 }, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/os/Parcelable;
  :L7
  .line 1029
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    return-object p1
  :L8
  .line 1022
    new-instance p2, Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw p2
  :L9
    move-exception p1
  :L10
  .line 1018
    monitor-exit v2
  :L11
    throw p1
  :L12
    move-exception p1
    goto :L16
  :L13
    move-exception p1
  :L14
  .line 1027
    sget-object p2, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    invoke-virtual { p1 }, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p2, p1 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
  :L15
  .line 1029
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    return-object p3
  :L16
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
  .line 1030
    throw p1
.end method

.method public decodeString(Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 882
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeString(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 887
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeString(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public decodeStringSet(Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 905
    invoke-virtual { p0, p1, v0 }, Lcom/tencent/mmkv/MMKV;->decodeStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public decodeStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 910
    const-class v0, Ljava/util/HashSet;
    invoke-virtual { p0, p1, p2, v0 }, Lcom/tencent/mmkv/MMKV;->decodeStringSet(Ljava/lang/String;Ljava/util/Set;Ljava/lang/Class;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public decodeStringSet(Ljava/lang/String;Ljava/util/Set;Ljava/lang/Class;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/Class<",
      "+",
      "Ljava/util/Set;",
      ">;)",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L2
  .registers 6
  .line 916
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1 }, Lcom/tencent/mmkv/MMKV;->decodeStringSet(JLjava/lang/String;)[Ljava/lang/String;
    move-result-object p1
    if-nez p1, :L0
    return-object p2
  :L0
  .line 922
    invoke-virtual { p3 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/util/Set;
  :L1
  .line 926
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-interface { p3, p1 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    return-object p3
  :L2
    return-object p2
.end method

.method public native disableAutoKeyExpire()Z
.end method

.method public native disableCompareBeforeSet()V
.end method

.method public edit()Landroid/content/SharedPreferences$Editor;
  .registers 1
    return-object p0
.end method

.method public native enableAutoKeyExpire(I)Z
.end method

.method public enableCompareBeforeSet()V
  .registers 3
  .line 1352
    invoke-direct { p0 }, Lcom/tencent/mmkv/MMKV;->isExpirationEnabled()Z
    move-result v0
    const-string v1, "MMKV"
    if-eqz v0, :L0
  .line 1353
    const-string v0, "enableCompareBeforeSet is invalid when Expiration is on"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 1358
    invoke-direct { p0 }, Lcom/tencent/mmkv/MMKV;->isEncryptionEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 1359
    const-string v0, "enableCompareBeforeSet is invalid when key encryption is on"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 1364
    invoke-direct { p0 }, Lcom/tencent/mmkv/MMKV;->nativeEnableCompareBeforeSet()V
    return-void
.end method

.method public encode(Ljava/lang/String;D)Z
  .registers 10
  .line 847
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeDouble(JLjava/lang/String;D)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;DI)Z
  .registers 12
  .line 856
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    move v6, p4
    invoke-direct/range { v0 .. v6 }, Lcom/tencent/mmkv/MMKV;->encodeDouble_2(JLjava/lang/String;DI)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;F)Z
  .registers 5
  .line 826
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeFloat(JLjava/lang/String;F)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;FI)Z
  .registers 10
  .line 835
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeFloat_2(JLjava/lang/String;FI)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;I)Z
  .registers 5
  .line 784
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeInt(JLjava/lang/String;I)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;II)Z
  .registers 10
  .line 793
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeInt_2(JLjava/lang/String;II)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;J)Z
  .registers 10
  .line 805
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeLong(JLjava/lang/String;J)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;JI)Z
  .registers 12
  .line 814
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    move v6, p4
    invoke-direct/range { v0 .. v6 }, Lcom/tencent/mmkv/MMKV;->encodeLong_2(JLjava/lang/String;JI)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Landroid/os/Parcelable;)Z
  .registers 5
    if-nez p2, :L0
  .line 966
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 p2, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeBytes(JLjava/lang/String;[B)Z
    move-result p1
    return p1
  :L0
  .line 968
    invoke-direct { p0, p2 }, Lcom/tencent/mmkv/MMKV;->getParcelableByte(Landroid/os/Parcelable;)[B
    move-result-object p2
  .line 969
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeBytes(JLjava/lang/String;[B)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Landroid/os/Parcelable;I)Z
  .registers 10
    if-nez p2, :L0
  .line 979
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v4, 0
    move-object v0, p0
    move-object v3, p1
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeBytes_2(JLjava/lang/String;[BI)Z
    move-result p1
    return p1
  :L0
  .line 981
    invoke-direct { p0, p2 }, Lcom/tencent/mmkv/MMKV;->getParcelableByte(Landroid/os/Parcelable;)[B
    move-result-object v4
  .line 982
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeBytes_2(JLjava/lang/String;[BI)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 5
  .line 868
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeString(JLjava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Ljava/lang/String;I)Z
  .registers 10
  .line 877
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-object v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeString_2(JLjava/lang/String;Ljava/lang/String;I)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Ljava/util/Set;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)Z"
    }
  .end annotation
  .registers 6
  .line 891
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/String;
    invoke-interface { p2, v2 }, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p2
    check-cast p2, [Ljava/lang/String;
  :L1
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeSet(JLjava/lang/String;[Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Ljava/util/Set;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;I)Z"
    }
  .end annotation
  .registers 10
  .line 900
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
    const/4 v0, 0
    new-array v0, v0, [Ljava/lang/String;
    invoke-interface { p2, v0 }, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p2
    check-cast p2, [Ljava/lang/String;
  :L1
    move-object v4, p2
    move-object v0, p0
    move-object v3, p1
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeSet_2(JLjava/lang/String;[Ljava/lang/String;I)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;Z)Z
  .registers 5
  .line 763
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeBool(JLjava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;ZI)Z
  .registers 10
  .line 772
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeBool_2(JLjava/lang/String;ZI)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;[B)Z
  .registers 5
  .line 931
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeBytes(JLjava/lang/String;[B)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/lang/String;[BI)Z
  .registers 10
  .line 940
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-object v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeBytes_2(JLjava/lang/String;[BI)Z
    move-result p1
    return p1
.end method

.method public getAll()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "*>;"
    }
  .end annotation
  .registers 3
  .line 1381
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "Intentionally Not Supported. Use allKeys() instead, getAll() not implement because type-erasure inside mmkv"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
  .registers 5
  .line 1483
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeBool(JLjava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public getBytes(Ljava/lang/String;[B)[B
  .registers 3
  .line 1430
    invoke-virtual { p0, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeBytes(Ljava/lang/String;[B)[B
    move-result-object p1
    return-object p1
.end method

.method public getFloat(Ljava/lang/String;F)F
  .registers 5
  .line 1467
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeFloat(JLjava/lang/String;F)F
    move-result p1
    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
  .registers 5
  .line 1435
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeInt(JLjava/lang/String;I)I
    move-result p1
    return p1
.end method

.method public getLong(Ljava/lang/String;J)J
  .registers 10
  .line 1451
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->decodeLong(JLjava/lang/String;J)J
    move-result-wide p1
    return-wide p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 1388
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeString(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 1405
    invoke-virtual { p0, p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public getValueActualSize(Ljava/lang/String;)I
  .registers 5
  .line 1050
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 1
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->valueSize(JLjava/lang/String;Z)I
    move-result p1
    return p1
.end method

.method public getValueSize(Ljava/lang/String;)I
  .registers 5
  .line 1041
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    const/4 v2, 0
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->valueSize(JLjava/lang/String;Z)I
    move-result p1
    return p1
.end method

.method public importFrom(Lcom/tencent/mmkv/MMKV;)J
  .registers 6
  .line 1143
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    iget-wide v2, p1, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->importFrom(JJ)J
    move-result-wide v0
    return-wide v0
.end method

.method public importFromSharedPreferences(Landroid/content/SharedPreferences;)I
  .registers 11
  .line 1236
    invoke-interface { p1 }, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object p1
    if-eqz p1, :L11
  .line 1237
    invoke-interface { p1 }, Ljava/util/Map;->size()I
    move-result v0
    if-gtz v0, :L0
    goto/16 :L11
  :L0
  .line 1241
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L10
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 1242
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Ljava/lang/String;
  .line 1243
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    if-eqz v6, :L1
    if-nez v1, :L2
    goto :L1
  :L2
  .line 1248
    instance-of v2, v1, Ljava/lang/Boolean;
    if-eqz v2, :L3
  .line 1249
    iget-wide v2, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    invoke-direct { p0, v2, v3, v6, v1 }, Lcom/tencent/mmkv/MMKV;->encodeBool(JLjava/lang/String;Z)Z
    goto :L1
  :L3
  .line 1250
    instance-of v2, v1, Ljava/lang/Integer;
    if-eqz v2, :L4
  .line 1251
    iget-wide v2, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-direct { p0, v2, v3, v6, v1 }, Lcom/tencent/mmkv/MMKV;->encodeInt(JLjava/lang/String;I)Z
    goto :L1
  :L4
  .line 1252
    instance-of v2, v1, Ljava/lang/Long;
    if-eqz v2, :L5
  .line 1253
    iget-wide v4, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    check-cast v1, Ljava/lang/Long;
    invoke-virtual { v1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v7
    move-object v3, p0
    invoke-direct/range { v3 .. v8 }, Lcom/tencent/mmkv/MMKV;->encodeLong(JLjava/lang/String;J)Z
    goto :L1
  :L5
  .line 1254
    instance-of v2, v1, Ljava/lang/Float;
    if-eqz v2, :L6
  .line 1255
    iget-wide v2, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-direct { p0, v2, v3, v6, v1 }, Lcom/tencent/mmkv/MMKV;->encodeFloat(JLjava/lang/String;F)Z
    goto :L1
  :L6
  .line 1256
    instance-of v2, v1, Ljava/lang/Double;
    if-eqz v2, :L7
  .line 1257
    iget-wide v4, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    check-cast v1, Ljava/lang/Double;
    invoke-virtual { v1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v7
    move-object v3, p0
    invoke-direct/range { v3 .. v8 }, Lcom/tencent/mmkv/MMKV;->encodeDouble(JLjava/lang/String;D)Z
    goto :L1
  :L7
  .line 1258
    instance-of v2, v1, Ljava/lang/String;
    if-eqz v2, :L8
  .line 1259
    iget-wide v2, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    check-cast v1, Ljava/lang/String;
    invoke-direct { p0, v2, v3, v6, v1 }, Lcom/tencent/mmkv/MMKV;->encodeString(JLjava/lang/String;Ljava/lang/String;)Z
    goto :L1
  :L8
  .line 1260
    instance-of v2, v1, Ljava/util/Set;
    if-eqz v2, :L9
  .line 1261
    check-cast v1, Ljava/util/Set;
    invoke-virtual { p0, v6, v1 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/util/Set;)Z
    goto/16 :L1
  :L9
  .line 1263
    sget-object v2, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "unknown type: "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v2, v1 }, Lcom/tencent/mmkv/MMKV;->simpleLog(Lcom/tencent/mmkv/MMKVLogLevel;Ljava/lang/String;)V
    goto/16 :L1
  :L10
  .line 1266
    invoke-interface { p1 }, Ljava/util/Map;->size()I
    move-result p1
    return p1
  :L11
    const/4 p1, 0
    return p1
.end method

.method public native isMultiProcess()Z
.end method

.method public native isReadOnly()Z
.end method

.method public native lock()V
.end method

.method public native mmapID()Ljava/lang/String;
.end method

.method public putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .registers 5
  .line 1488
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeBool(JLjava/lang/String;Z)Z
    return-object p0
.end method

.method public putBoolean(Ljava/lang/String;ZI)Landroid/content/SharedPreferences$Editor;
  .registers 10
  .line 1493
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeBool_2(JLjava/lang/String;ZI)Z
    return-object p0
.end method

.method public putBytes(Ljava/lang/String;[B)Landroid/content/SharedPreferences$Editor;
  .registers 3
  .line 1420
    invoke-virtual { p0, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;[B)Z
    return-object p0
.end method

.method public putBytes(Ljava/lang/String;[BI)Landroid/content/SharedPreferences$Editor;
  .registers 4
  .line 1425
    invoke-virtual { p0, p1, p2, p3 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;[BI)Z
    return-object p0
.end method

.method public putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
  .registers 5
  .line 1472
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeFloat(JLjava/lang/String;F)Z
    return-object p0
.end method

.method public putFloat(Ljava/lang/String;FI)Landroid/content/SharedPreferences$Editor;
  .registers 10
  .line 1477
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeFloat_2(JLjava/lang/String;FI)Z
    return-object p0
.end method

.method public putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  .registers 5
  .line 1440
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeInt(JLjava/lang/String;I)Z
    return-object p0
.end method

.method public putInt(Ljava/lang/String;II)Landroid/content/SharedPreferences$Editor;
  .registers 10
  .line 1445
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeInt_2(JLjava/lang/String;II)Z
    return-object p0
.end method

.method public putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
  .registers 10
  .line 1456
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeLong(JLjava/lang/String;J)Z
    return-object p0
.end method

.method public putLong(Ljava/lang/String;JI)Landroid/content/SharedPreferences$Editor;
  .registers 12
  .line 1461
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-wide v4, p2
    move v6, p4
    invoke-direct/range { v0 .. v6 }, Lcom/tencent/mmkv/MMKV;->encodeLong_2(JLjava/lang/String;JI)Z
    return-object p0
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .registers 5
  .line 1393
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encodeString(JLjava/lang/String;Ljava/lang/String;)Z
    return-object p0
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  .registers 10
  .line 1398
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    move-object v0, p0
    move-object v3, p1
    move-object v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->encodeString_2(JLjava/lang/String;Ljava/lang/String;I)Z
    return-object p0
.end method

.method public putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)",
      "Landroid/content/SharedPreferences$Editor;"
    }
  .end annotation
  .registers 3
  .line 1410
    invoke-virtual { p0, p1, p2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/util/Set;)Z
    return-object p0
.end method

.method public putStringSet(Ljava/lang/String;Ljava/util/Set;I)Landroid/content/SharedPreferences$Editor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;I)",
      "Landroid/content/SharedPreferences$Editor;"
    }
  .end annotation
  .registers 4
  .line 1415
    invoke-virtual { p0, p1, p2, p3 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/util/Set;I)Z
    return-object p0
.end method

.method public native reKey(Ljava/lang/String;)Z
.end method

.method public registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  .registers 3
  .line 1551
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Intentionally Not implement in MMKV"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .registers 2
  .line 1499
    invoke-virtual { p0, p1 }, Lcom/tencent/mmkv/MMKV;->removeValueForKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public removeValueForKey(Ljava/lang/String;)V
  .registers 4
  .line 1108
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1, p1 }, Lcom/tencent/mmkv/MMKV;->removeValueForKey(JLjava/lang/String;)V
    return-void
.end method

.method public native removeValuesForKeys([Ljava/lang/String;)V
.end method

.method public sync()V
  .registers 2
    const/4 v0, 1
  .line 1165
    invoke-direct { p0, v0 }, Lcom/tencent/mmkv/MMKV;->sync(Z)V
    return-void
.end method

.method public totalSize()J
  .registers 3
  .line 1096
    iget-wide v0, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    invoke-direct { p0, v0, v1 }, Lcom/tencent/mmkv/MMKV;->totalSize(J)J
    move-result-wide v0
    return-wide v0
.end method

.method public native trim()V
.end method

.method public native tryLock()Z
.end method

.method public native unlock()V
.end method

.method public unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  .registers 3
  .line 1559
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Intentionally Not implement in MMKV"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public writeValueToNativeBuffer(Ljava/lang/String;Lcom/tencent/mmkv/NativeBuffer;)I
  .registers 10
  .line 1622
    iget-wide v1, p0, Lcom/tencent/mmkv/MMKV;->nativeHandle:J
    iget-wide v4, p2, Lcom/tencent/mmkv/NativeBuffer;->pointer:J
    iget v6, p2, Lcom/tencent/mmkv/NativeBuffer;->size:I
    move-object v0, p0
    move-object v3, p1
    invoke-direct/range { v0 .. v6 }, Lcom/tencent/mmkv/MMKV;->writeValueToNB(JLjava/lang/String;JI)I
    move-result p1
    return p1
.end method
