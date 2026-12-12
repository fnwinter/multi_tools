.class public final Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
.super Ljava/lang/Object;
.source "HardwareConfigState.java"

.field public final static BLOCK_HARDWARE_BITMAPS_WHEN_GL_CONTEXT_MIGHT_NOT_BE_INITIALIZED:Z = false

.field private final static FD_SIZE_LIST:Ljava/io/File;

.field public final static HARDWARE_BITMAPS_SUPPORTED:Z = false

.field private final static MAXIMUM_FDS_FOR_HARDWARE_CONFIGS_O:I = 700

.field private final static MAXIMUM_FDS_FOR_HARDWARE_CONFIGS_P:I = 20000

.field private final static MINIMUM_DECODES_BETWEEN_FD_CHECKS:I = 50

.field final static MIN_HARDWARE_DIMENSION_O:I = 128

.field private final static MIN_HARDWARE_DIMENSION_P:I = 0

.field public final static NO_MAX_FD_COUNT:I = -1

.field private final static TAG:Ljava/lang/String; = "HardwareConfig"

.field private static volatile instance:Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;

.field private static volatile manualOverrideMaxFdCount:I

.field private decodesSinceLastFdCheck:I

.field private isFdSizeBelowHardwareLimit:Z

.field private final isHardwareConfigAllowedByAppState:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final isHardwareConfigAllowedByDeviceModel:Z

.field private final minHardwareDimension:I

.field private final sdkBasedMaxFdCount:I

.method static constructor <clinit>()V
  .registers 3
  .line 28
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    const/4 v2, 1
    if-ge v0, v1, :L0
    move v0, v2
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    sput-boolean v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->BLOCK_HARDWARE_BITMAPS_WHEN_GL_CONTEXT_MIGHT_NOT_BE_INITIALIZED:Z
  .line 32
    sput-boolean v2, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->HARDWARE_BITMAPS_SUPPORTED:Z
  .line 61
    new-instance v0, Ljava/io/File;
    const-string v1, "/proc/self/fd"
    invoke-direct { v0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->FD_SIZE_LIST:Ljava/io/File;
    const/4 v0, -1
  .line 86
    sput v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->manualOverrideMaxFdCount:I
    return-void
.end method

.method constructor <init>()V
  .registers 4
  .line 118
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
  .line 95
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isFdSizeBelowHardwareLimit:Z
  .line 104
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByAppState:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 119
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByDeviceModel()Z
    move-result v0
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByDeviceModel:Z
  .line 120
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 28
    if-lt v0, v2, :L0
    const/16 v0, 20000
  .line 121
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->sdkBasedMaxFdCount:I
  .line 122
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->minHardwareDimension:I
    goto :L1
  :L0
    const/16 v0, 700
  .line 124
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->sdkBasedMaxFdCount:I
    const/16 v0, 128
  .line 125
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->minHardwareDimension:I
  :L1
    return-void
.end method

.method private areHardwareBitmapsBlockedByAppState()Z
  .registers 2
  .line 203
    sget-boolean v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->BLOCK_HARDWARE_BITMAPS_WHEN_GL_CONTEXT_MIGHT_NOT_BE_INITIALIZED:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByAppState:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 204
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static getInstance()Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
  .catchall { :L0 .. :L3 } :L2
  .registers 2
  .line 107
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->instance:Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
    if-nez v0, :L4
  .line 108
    const-class v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
    monitor-enter v0
  :L0
  .line 109
    sget-object v1, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->instance:Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
    if-nez v1, :L1
  .line 110
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;-><init>()V
    sput-object v1, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->instance:Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
  :L1
  .line 112
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
  .line 114
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->instance:Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;
    return-object v0
.end method

.method private getMaxFdCount()I
  .registers 3
  .line 294
    sget v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->manualOverrideMaxFdCount:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 295
    sget v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->manualOverrideMaxFdCount:I
    goto :L1
  :L0
  .line 296
    iget v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->sdkBasedMaxFdCount:I
  :L1
    return v0
.end method

.method private declared-synchronized isFdSizeBelowHardwareLimit()Z
  .catchall { :L0 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 9
    const-string v0, "Excluding HARDWARE bitmap config because we're over the file descriptor limit, file descriptors "
    monitor-enter p0
  :L0
  .line 300
    iget v1, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->decodesSinceLastFdCheck:I
    const/4 v2, 1
    add-int/2addr v1, v2
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->decodesSinceLastFdCheck:I
    const/16 v3, 50
    if-lt v1, v3, :L3
    const/4 v1, 0
  .line 301
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->decodesSinceLastFdCheck:I
  .line 302
    sget-object v3, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->FD_SIZE_LIST:Ljava/io/File;
    invoke-virtual { v3 }, Ljava/io/File;->list()[Ljava/lang/String;
    move-result-object v3
    array-length v3, v3
  .line 303
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->getMaxFdCount()I
    move-result v4
    int-to-long v4, v4
    int-to-long v6, v3
    cmp-long v6, v6, v4
    if-gez v6, :L1
    goto :L2
  :L1
    move v2, v1
  :L2
  .line 304
    iput-boolean v2, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isFdSizeBelowHardwareLimit:Z
    if-nez v2, :L3
  .line 306
    const-string v1, "Downsampler"
    const/4 v2, 5
    invoke-static { v1, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L3
  .line 307
    const-string v1, "Downsampler"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", limit "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 317
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isFdSizeBelowHardwareLimit:Z
  :L4
    monitor-exit p0
    return v0
  :L5
    move-exception v0
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method private static isHardwareConfigAllowedByDeviceModel()Z
  .registers 1
  .line 225
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigDisallowedByB112551574()Z
    move-result v0
    if-nez v0, :L0
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigDisallowedByB147430447()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private static isHardwareConfigDisallowedByB112551574()Z
  .registers 5
  .line 259
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 26
    const/4 v2, 0
    if-eq v0, v1, :L0
    return v2
  :L0
    const/16 v0, 17
  .line 266
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "SC-04J"
    aput-object v1, v0, v2
    const-string v1, "SM-N935"
    const/4 v3, 1
    aput-object v1, v0, v3
    const/4 v1, 2
    const-string v4, "SM-J720"
    aput-object v4, v0, v1
    const/4 v1, 3
    const-string v4, "SM-G570F"
    aput-object v4, v0, v1
    const/4 v1, 4
    const-string v4, "SM-G570M"
    aput-object v4, v0, v1
    const/4 v1, 5
    const-string v4, "SM-G960"
    aput-object v4, v0, v1
    const/4 v1, 6
    const-string v4, "SM-G965"
    aput-object v4, v0, v1
    const/4 v1, 7
    const-string v4, "SM-G935"
    aput-object v4, v0, v1
    const/16 v1, 8
    const-string v4, "SM-G930"
    aput-object v4, v0, v1
    const/16 v1, 9
    const-string v4, "SM-A520"
    aput-object v4, v0, v1
    const/16 v1, 10
    const-string v4, "SM-A720F"
    aput-object v4, v0, v1
    const/16 v1, 11
    const-string v4, "moto e5"
    aput-object v4, v0, v1
    const/16 v1, 12
    const-string v4, "moto e5 play"
    aput-object v4, v0, v1
    const/16 v1, 13
    const-string v4, "moto e5 plus"
    aput-object v4, v0, v1
    const/16 v1, 14
    const-string v4, "moto e5 cruise"
    aput-object v4, v0, v1
    const/16 v1, 15
    const-string v4, "moto g(6) forge"
    aput-object v4, v0, v1
    const/16 v1, 16
    const-string v4, "moto g(6) play"
    aput-object v4, v0, v1
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 286
    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;
    invoke-virtual { v4, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    return v3
  :L2
    return v2
.end method

.method private static isHardwareConfigDisallowedByB147430447()Z
  .registers 3
  .line 229
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 27
    const/4 v2, 0
    if-eq v0, v1, :L0
    return v2
  :L0
    const/16 v0, 21
  .line 233
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "LG-M250"
    aput-object v1, v0, v2
    const/4 v1, 1
    const-string v2, "LG-M320"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "LG-Q710AL"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "LG-Q710PL"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "LGM-K121K"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "LGM-K121L"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "LGM-K121S"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "LGM-X320K"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "LGM-X320L"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "LGM-X320S"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "LGM-X401L"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "LGM-X401S"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "LM-Q610.FG"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "LM-Q610.FGN"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "LM-Q617.FG"
    aput-object v2, v0, v1
    const/16 v1, 15
    const-string v2, "LM-Q617.FGN"
    aput-object v2, v0, v1
    const/16 v1, 16
    const-string v2, "LM-Q710.FG"
    aput-object v2, v0, v1
    const/16 v1, 17
    const-string v2, "LM-Q710.FGN"
    aput-object v2, v0, v1
    const/16 v1, 18
    const-string v2, "LM-X220PM"
    aput-object v2, v0, v1
    const/16 v1, 19
    const-string v2, "LM-X220QMA"
    aput-object v2, v0, v1
    const/16 v1, 20
    const-string v2, "LM-X410PM"
    aput-object v2, v0, v1
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;
  .line 255
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public areHardwareBitmapsBlocked()Z
  .registers 2
  .line 130
    invoke-static { }, Lcom/bumptech/glide/util/Util;->assertMainThread()V
  .line 131
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByAppState:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    return v0
.end method

.method public blockHardwareBitmaps()V
  .registers 3
  .line 135
    invoke-static { }, Lcom/bumptech/glide/util/Util;->assertMainThread()V
  .line 136
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByAppState:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    return-void
.end method

.method public isHardwareConfigAllowed(IIZZ)Z
  .registers 8
    const/4 v0, 0
    const/4 v1, 2
  .line 149
    const-string v2, "HardwareConfig"
    if-nez p3, :L1
  .line 150
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L0
  .line 151
    const-string p1, "Hardware config disallowed by caller"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return v0
  :L1
  .line 155
    iget-boolean p3, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByDeviceModel:Z
    if-nez p3, :L3
  .line 156
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L2
  .line 157
    const-string p1, "Hardware config disallowed by device model"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return v0
  :L3
  .line 161
    sget-boolean p3, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->HARDWARE_BITMAPS_SUPPORTED:Z
    if-nez p3, :L5
  .line 162
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L4
  .line 163
    const-string p1, "Hardware config disallowed by sdk"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    return v0
  :L5
  .line 167
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->areHardwareBitmapsBlockedByAppState()Z
    move-result p3
    if-eqz p3, :L7
  .line 168
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L6
  .line 169
    const-string p1, "Hardware config disallowed by app state"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    return v0
  :L7
    if-eqz p4, :L9
  .line 174
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L8
  .line 175
    const-string p1, "Hardware config disallowed because exif orientation is required"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L8
    return v0
  :L9
  .line 179
    iget p3, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->minHardwareDimension:I
    if-ge p1, p3, :L11
  .line 180
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L10
  .line 181
    const-string p1, "Hardware config disallowed because width is too small"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L10
    return v0
  :L11
    if-ge p2, p3, :L13
  .line 186
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L12
  .line 187
    const-string p1, "Hardware config disallowed because height is too small"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L12
    return v0
  :L13
  .line 192
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isFdSizeBelowHardwareLimit()Z
    move-result p1
    if-nez p1, :L15
  .line 193
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L14
  .line 194
    const-string p1, "Hardware config disallowed because there are insufficient FDs"
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L14
    return v0
  :L15
    const/4 p1, 1
    return p1
.end method

.method setHardwareConfigIfAllowed(IILandroid/graphics/BitmapFactory$Options;ZZ)Z
  .registers 6
  .line 215
    invoke-virtual { p0, p1, p2, p4, p5 }, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowed(IIZZ)Z
    move-result p1
    if-eqz p1, :L0
  .line 218
    sget-object p2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;
    iput-object p2, p3, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
    const/4 p2, 0
  .line 219
    iput-boolean p2, p3, Landroid/graphics/BitmapFactory$Options;->inMutable:Z
  :L0
    return p1
.end method

.method public unblockHardwareBitmaps()V
  .registers 3
  .line 140
    invoke-static { }, Lcom/bumptech/glide/util/Util;->assertMainThread()V
  .line 141
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->isHardwareConfigAllowedByAppState:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    return-void
.end method
