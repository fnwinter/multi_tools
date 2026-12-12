.class public final Lcom/baidu/android/bbalbs/common/util/DeviceId;
.super Ljava/lang/Object;
.source ""

.field private final static h:Ljava/lang/String; = "DeviceId"

.field private final static i:Z = false

.field private static j:Lcom/baidu/bbalbscesium/h$a;

.field private static volatile k:Lcom/baidu/android/bbalbs/common/util/DeviceId;

.field private final static l:J = 3600000L

.field public static sDataCuidInfoShable:Z = true

.field private final a:Landroid/content/Context;

.field private b:Lcom/baidu/bbalbscesium/h;

.field private c:Lcom/baidu/bbalbscesium/g;

.field private d:Lcom/baidu/bbalbscesium/d;

.field private e:Lcom/baidu/bbalbscesium/h$a;

.field private f:Lcom/baidu/bbalbscesium/h$a;

.field private g:J

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a:Landroid/content/Context;
    new-instance v0, Lcom/baidu/bbalbscesium/d;
    invoke-direct { v0 }, Lcom/baidu/bbalbscesium/d;-><init>()V
    iput-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->d:Lcom/baidu/bbalbscesium/d;
    new-instance v0, Lcom/baidu/bbalbscesium/n/a;
    invoke-direct { v0, p1 }, Lcom/baidu/bbalbscesium/n/a;-><init>(Landroid/content/Context;)V
    new-instance v1, Lcom/baidu/bbalbscesium/h;
    iget-object v2, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->d:Lcom/baidu/bbalbscesium/d;
    invoke-direct { v1, p1, v0, v2 }, Lcom/baidu/bbalbscesium/h;-><init>(Landroid/content/Context;Lcom/baidu/bbalbscesium/n/a;Lcom/baidu/bbalbscesium/d;)V
    iput-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    new-instance v0, Lcom/baidu/bbalbscesium/g;
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->d:Lcom/baidu/bbalbscesium/d;
    invoke-direct { v0, p1, v1 }, Lcom/baidu/bbalbscesium/g;-><init>(Landroid/content/Context;Lcom/baidu/bbalbscesium/d;)V
    iput-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->c:Lcom/baidu/bbalbscesium/g;
    return-void
.end method

.method static a(Landroid/content/Context;)Lcom/baidu/android/bbalbs/common/util/DeviceId;
  .catchall { :L0 .. :L3 } :L2
  .registers 3
    const-class v0, Lcom/baidu/bbalbscesium/f;
    monitor-enter v0
  :L0
    sget-object v1, Lcom/baidu/android/bbalbs/common/util/DeviceId;->k:Lcom/baidu/android/bbalbs/common/util/DeviceId;
    if-nez v1, :L1
    new-instance v1, Lcom/baidu/android/bbalbs/common/util/DeviceId;
    invoke-direct { v1, p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;-><init>(Landroid/content/Context;)V
    sput-object v1, Lcom/baidu/android/bbalbs/common/util/DeviceId;->k:Lcom/baidu/android/bbalbs/common/util/DeviceId;
  :L1
    sget-object p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->k:Lcom/baidu/android/bbalbs/common/util/DeviceId;
    monitor-exit v0
    return-object p0
  :L2
    move-exception p0
    monitor-exit v0
  :L3
    throw p0
.end method

.method private a()Lcom/baidu/bbalbscesium/h$a;
  .registers 7
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->f:Lcom/baidu/bbalbscesium/h$a;
    if-eqz v0, :L0
    return-object v0
  :L0
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->g:J
    sub-long v2, v0, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->abs(J)J
    move-result-wide v2
    const-wide/32 v4, 3600000
    cmp-long v2, v2, v4
    if-lez v2, :L1
    invoke-direct { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->c()Lcom/baidu/bbalbscesium/h$a;
    move-result-object v2
    iput-object v2, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->f:Lcom/baidu/bbalbscesium/h$a;
    iput-wide v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->g:J
  :L1
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->f:Lcom/baidu/bbalbscesium/h$a;
    if-eqz v0, :L2
    return-object v0
  :L2
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->e:Lcom/baidu/bbalbscesium/h$a;
    if-nez v0, :L3
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->f:Lcom/baidu/bbalbscesium/h$a;
  :L3
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->f:Lcom/baidu/bbalbscesium/h$a;
    return-object v0
.end method

.method private a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
  .registers 3
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    invoke-virtual { v0, p1 }, Lcom/baidu/bbalbscesium/h;->c(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object p1
    return-object p1
.end method

.method static synthetic a(Lcom/baidu/android/bbalbs/common/util/DeviceId;)Lcom/baidu/bbalbscesium/h;
  .registers 1
    iget-object p0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    return-object p0
.end method

.method private a(Lcom/baidu/bbalbscesium/h$a;)Ljava/lang/Runnable;
  .registers 3
    new-instance v0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;
    invoke-direct { v0, p0, p1 }, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;-><init>(Lcom/baidu/android/bbalbs/common/util/DeviceId;Lcom/baidu/bbalbscesium/h$a;)V
    return-object v0
.end method

.method static synthetic a(Lcom/baidu/android/bbalbs/common/util/DeviceId;Lcom/baidu/bbalbscesium/h$a;)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b(Lcom/baidu/bbalbscesium/h$a;)V
    return-void
.end method

.method private b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
  .registers 3
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->c:Lcom/baidu/bbalbscesium/g;
    invoke-virtual { v0, p1 }, Lcom/baidu/bbalbscesium/g;->b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object p1
    if-eqz p1, :L0
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    invoke-virtual { v0, p1 }, Lcom/baidu/bbalbscesium/h;->a(Lcom/baidu/bbalbscesium/f;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method private b(Lcom/baidu/bbalbscesium/h$a;)V
  .registers 6
    if-eqz p1, :L0
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/h$a;->g()Lcom/baidu/bbalbscesium/f;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    const/4 v2, 1
    const/4 v3, 0
    invoke-virtual { v1, p1, v2, v3 }, Lcom/baidu/bbalbscesium/h;->a(Lcom/baidu/bbalbscesium/h$a;ZZ)Z
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->c:Lcom/baidu/bbalbscesium/g;
    invoke-virtual { v1, v0 }, Lcom/baidu/bbalbscesium/g;->a(Lcom/baidu/bbalbscesium/f;)V
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    invoke-virtual { v0, p1 }, Lcom/baidu/bbalbscesium/h;->a(Lcom/baidu/bbalbscesium/h$a;)V
    return-void
  :L0
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "cuidV270Info should not be null"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private c()Lcom/baidu/bbalbscesium/h$a;
  .registers 2
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->c(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    return-object v0
.end method

.method private c(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
  .registers 3
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/h;->d()Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    if-nez v0, :L0
    invoke-direct { p0, p1 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object p1
    return-object p1
  :L0
    return-object v0
.end method

.method private declared-synchronized c(Lcom/baidu/bbalbscesium/h$a;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
    new-instance v0, Ljava/lang/Thread;
    invoke-direct { p0, p1 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Lcom/baidu/bbalbscesium/h$a;)Ljava/lang/Runnable;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
  :L1
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method private d()Lcom/baidu/bbalbscesium/h$a;
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->f()Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->e()Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
  :L0
    return-object v0
.end method

.method private e()Lcom/baidu/bbalbscesium/h$a;
  .registers 4
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "libcuid.so"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/io/File;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    invoke-virtual { v1, v0 }, Lcom/baidu/bbalbscesium/h;->a(Lcom/baidu/bbalbscesium/f;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private f()Lcom/baidu/bbalbscesium/h$a;
  .registers 2
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/h;->b()Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    return-object v0
.end method

.method public static getCUID(Landroid/content/Context;)Ljava/lang/String;
  .catchall { :L0 .. :L2 } :L1
  .registers 2
    const-class v0, Lcom/baidu/android/bbalbs/common/util/DeviceId;
    monitor-enter v0
  :L0
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Landroid/content/Context;)Lcom/baidu/android/bbalbs/common/util/DeviceId;
    move-result-object p0
    invoke-direct { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a()Lcom/baidu/bbalbscesium/h$a;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->d()Ljava/lang/String;
    move-result-object p0
    monitor-exit v0
    return-object p0
  :L1
    move-exception p0
    monitor-exit v0
  :L2
    throw p0
.end method

.method public static getDeviceID(Landroid/content/Context;)Ljava/lang/String;
  .registers 1
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Landroid/content/Context;)Lcom/baidu/android/bbalbs/common/util/DeviceId;
    move-result-object p0
    invoke-direct { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a()Lcom/baidu/bbalbscesium/h$a;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->b()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isMySelfTrusted(Landroid/content/Context;)Z
  .registers 2
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Landroid/content/Context;)Lcom/baidu/android/bbalbs/common/util/DeviceId;
    move-result-object v0
    iget-object v0, v0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->d:Lcom/baidu/bbalbscesium/d;
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/baidu/bbalbscesium/d;->a(Landroid/content/Context;)Z
    move-result p0
    return p0
.end method

.method public static setAndroidId(Ljava/lang/String;)V
  .registers 1
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/h;->d(Ljava/lang/String;)V
    return-void
.end method

.method public static setCuidDataShable(Landroid/content/Context;Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    return-void
.end method

.method b()Lcom/baidu/bbalbscesium/h;
  .registers 2
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b:Lcom/baidu/bbalbscesium/h;
    return-object v0
.end method
