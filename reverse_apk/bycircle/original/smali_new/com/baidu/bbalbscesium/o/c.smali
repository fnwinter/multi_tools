.class public final Lcom/baidu/bbalbscesium/o/c;
.super Ljava/lang/Object;
.source ""

.field private final static a:Z = false

.field private final static b:Ljava/lang/String; = "Util"

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a(Ljava/io/File;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L10
  .catchall { :L0 .. :L1 } :L9
  .catch Ljava/lang/Exception; { :L2 .. :L5 } :L8
  .catchall { :L2 .. :L5 } :L17
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L7
  .catchall { :L11 .. :L12 } :L17
  .catch Ljava/lang/Exception; { :L13 .. :L14 } :L15
  .catch Ljava/lang/Exception; { :L19 .. :L20 } :L21
  .registers 6
    const/4 v0, 0
  :L0
    new-instance v1, Ljava/io/FileReader;
    invoke-direct { v1, p0 }, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
  :L1
    const/16 p0, 8192
  :L2
    new-array p0, p0, [C
    new-instance v2, Ljava/io/CharArrayWriter;
    invoke-direct { v2 }, Ljava/io/CharArrayWriter;-><init>()V
  :L3
    invoke-virtual { v1, p0 }, Ljava/io/FileReader;->read([C)I
    move-result v3
    if-lez v3, :L4
    const/4 v4, 0
    invoke-virtual { v2, p0, v4, v3 }, Ljava/io/CharArrayWriter;->write([CII)V
    goto :L3
  :L4
    invoke-virtual { v2 }, Ljava/io/CharArrayWriter;->toString()Ljava/lang/String;
    move-result-object p0
  :L5
    invoke-virtual { v1 }, Ljava/io/FileReader;->close()V
  :L6
    return-object p0
  :L7
    move-exception v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
    return-object p0
  :L8
    move-exception p0
    goto :L11
  :L9
    move-exception p0
    goto :L18
  :L10
    move-exception p0
    move-object v1, v0
  :L11
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L12
    if-eqz v1, :L16
  :L13
    invoke-virtual { v1 }, Ljava/io/FileReader;->close()V
  :L14
    goto :L16
  :L15
    move-exception p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L16
    return-object v0
  :L17
    move-exception p0
    move-object v0, v1
  :L18
    if-eqz v0, :L22
  :L19
    invoke-virtual { v0 }, Ljava/io/FileReader;->close()V
  :L20
    goto :L22
  :L21
    move-exception v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L22
    throw p0
.end method

.method public static a([BLjava/lang/String;Z)Ljava/lang/String;
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/baidu/bbalbscesium/m/c;->a([BLjava/lang/String;Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static a([BZ)Ljava/lang/String;
  .registers 2
    invoke-static { p0, p1 }, Lcom/baidu/bbalbscesium/m/c;->a([BZ)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static a(Ljava/io/Closeable;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 1
    if-eqz p0, :L3
  :L0
    invoke-interface { p0 }, Ljava/io/Closeable;->close()V
  :L1
    return-void
  :L2
    move-exception p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L3
    return-void
.end method

.method public static a(Ljava/lang/Throwable;)V
  .registers 1
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
  .registers 5
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    const-string v0, "activity"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/app/ActivityManager;
    const/16 v0, 100
    invoke-virtual { p0, v0 }, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager$RunningServiceInfo;
    iget v1, v0, Landroid/app/ActivityManager$RunningServiceInfo;->pid:I
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v2
    if-ne v1, v2, :L0
    iget-object v0, v0, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;
    invoke-virtual { v0 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p0, 1
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method
