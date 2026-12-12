.class public Lcom/baidu/trace/bd;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/bd$a;
  }
.end annotation

.field private static a:Landroid/content/Context;

.field private final static b:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final static c:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private static d:Lcom/baidu/trace/bd;

.field private static e:Lcom/baidu/trace/bd$a;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    sput-object v0, Lcom/baidu/trace/bd;->b:Ljava/util/Set;
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    sput-object v0, Lcom/baidu/trace/bd;->c:Ljava/util/Set;
    sget-object v0, Lcom/baidu/trace/bd$a;->a:Lcom/baidu/trace/bd$a;
    sput-object v0, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static declared-synchronized a()Lcom/baidu/trace/bd;
  .catchall { :L0 .. :L9 } :L10
  .catchall { :L11 .. :L12 } :L10
  .registers 3
    const-class v0, Lcom/baidu/trace/bd;
    monitor-enter v0
  :L0
    sget-object v1, Lcom/baidu/trace/bd;->d:Lcom/baidu/trace/bd;
    if-nez v1, :L8
    new-instance v1, Lcom/baidu/trace/bd;
    invoke-direct { v1 }, Lcom/baidu/trace/bd;-><init>()V
    sput-object v1, Lcom/baidu/trace/bd;->d:Lcom/baidu/trace/bd;
    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;
    const/4 v2, 0
    aget-object v1, v1, v2
    if-nez v1, :L1
    sget-object v1, Lcom/baidu/trace/bd$a;->a:Lcom/baidu/trace/bd$a;
    goto :L7
  :L1
    const-string v2, "arm"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L2
    const-string v2, "v7"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L2
    sget-object v2, Lcom/baidu/trace/bd$a;->b:Lcom/baidu/trace/bd$a;
    sput-object v2, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
  :L2
    const-string v2, "arm"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L3
    const-string v2, "64"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L3
    sget-object v2, Lcom/baidu/trace/bd$a;->c:Lcom/baidu/trace/bd$a;
    sput-object v2, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
  :L3
    const-string/jumbo v2, "x86"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L6
    const-string v2, "64"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L5
    sget-object v1, Lcom/baidu/trace/bd$a;->e:Lcom/baidu/trace/bd$a;
  :L4
    sput-object v1, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
    goto :L6
  :L5
    sget-object v1, Lcom/baidu/trace/bd$a;->d:Lcom/baidu/trace/bd$a;
    goto :L4
  :L6
    sget-object v1, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
  :L7
    sput-object v1, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
  :L8
    sget-object v1, Lcom/baidu/trace/bd;->d:Lcom/baidu/trace/bd;
  :L9
    monitor-exit v0
    return-object v1
  :L10
    move-exception v1
  :L11
    monitor-exit v0
  :L12
    throw v1
.end method

.method public static a(Landroid/content/Context;)V
  .registers 2
    sget-object v0, Lcom/baidu/trace/bd;->a:Landroid/content/Context;
    if-nez v0, :L0
    sput-object p0, Lcom/baidu/trace/bd;->a:Landroid/content/Context;
  :L0
    return-void
.end method

.method private static a(Ljava/io/InputStream;Ljava/io/FileOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L5
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L4
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L9
  .catch Ljava/io/IOException; { :L7 .. :L8 } :L9
  .registers 5
    const/16 v0, 4096
    new-array v0, v0, [B
  :L0
    invoke-virtual { p0, v0 }, Ljava/io/InputStream;->read([B)I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L1
    const/4 v2, 0
    invoke-virtual { p1, v0, v2, v1 }, Ljava/io/FileOutputStream;->write([BII)V
    goto :L0
  :L1
    invoke-virtual { p1 }, Ljava/io/FileOutputStream;->flush()V
  :L2
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L3
    invoke-virtual { p1 }, Ljava/io/FileOutputStream;->close()V
  :L4
    return-void
  :L5
    move-exception v0
  :L6
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L7
    invoke-virtual { p1 }, Ljava/io/FileOutputStream;->close()V
  :L8
    throw v0
  :L9
    return-void
.end method

.method private static a(Ljava/lang/Throwable;)V
  .registers 4
    const-string v0, "loadException"
    const-string v1, "bd"
    invoke-static { v1, v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    sget-object p0, Lcom/baidu/trace/bd;->c:Ljava/util/Set;
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " Failed to load."
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
  :L1
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L12
  .catchall { :L0 .. :L1 } :L11
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L10
  .catchall { :L1 .. :L2 } :L9
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L4
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L10
  .catchall { :L5 .. :L6 } :L9
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L8
  .catchall { :L13 .. :L14 } :L11
  .catch Ljava/io/IOException; { :L15 .. :L16 } :L17
  .catch Ljava/io/IOException; { :L19 .. :L20 } :L21
  .registers 7
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "lib/"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2 }, Lcom/baidu/trace/bd$a;->b()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, "/"
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    const/4 v0, 0
    const/4 v1, 0
  :L0
    new-instance v2, Ljava/util/zip/ZipFile;
    sget-object v3, Lcom/baidu/trace/bd;->a:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v3 }, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
  :L1
    new-instance v1, Ljava/io/File;
    invoke-static { }, Lcom/baidu/trace/bd;->b()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v1, v3, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v2, p2 }, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;
    move-result-object p1
  :L2
    if-nez p1, :L5
  :L3
    invoke-virtual { v2 }, Ljava/util/zip/ZipFile;->close()V
  :L4
    return v0
  :L5
    invoke-virtual { v2, p1 }, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;
    move-result-object p1
    new-instance p2, Ljava/io/FileOutputStream;
    invoke-direct { p2, v1 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-static { p1, p2 }, Lcom/baidu/trace/bd;->a(Ljava/io/InputStream;Ljava/io/FileOutputStream;)V
  :L6
    invoke-virtual { v2 }, Ljava/util/zip/ZipFile;->close()V
  :L7
    const/4 p1, 1
    return p1
  :L8
    return v0
  :L9
    move-exception p1
    move-object v1, v2
    goto :L18
  :L10
    move-exception p1
    move-object v1, v2
    goto :L13
  :L11
    move-exception p1
    goto :L18
  :L12
    move-exception p1
  :L13
    const-string p2, "bd"
    const-string v2, "copyError"
    invoke-static { p2, v2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L14
    if-eqz v1, :L17
  :L15
    invoke-virtual { v1 }, Ljava/util/zip/ZipFile;->close()V
  :L16
    nop
  :L17
    return v0
  :L18
    if-eqz v1, :L22
  :L19
    invoke-virtual { v1 }, Ljava/util/zip/ZipFile;->close()V
  :L20
    goto :L22
  :L21
    return v0
  :L22
    throw p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 4
    sget-object v0, Lcom/baidu/trace/bd$a;->b:Lcom/baidu/trace/bd$a;
    invoke-direct { p0, p2, v0 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    move-result v0
    if-nez v0, :L0
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/bd;->b(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
  :L0
    invoke-direct { p0, p2, p1 }, Lcom/baidu/trace/bd;->d(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method private static b()Ljava/lang/String;
  .registers 3
    new-instance v0, Ljava/io/File;
    sget-object v1, Lcom/baidu/trace/bd;->a:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "libs"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 4
    sget-object v0, Lcom/baidu/trace/bd$a;->a:Lcom/baidu/trace/bd$a;
    invoke-direct { p0, p2, v0 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0, p2, p1 }, Lcom/baidu/trace/bd;->d(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method private c(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 4
    sget-object v0, Lcom/baidu/trace/bd$a;->d:Lcom/baidu/trace/bd$a;
    invoke-direct { p0, p2, v0 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    move-result v0
    if-nez v0, :L0
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
  :L0
    invoke-direct { p0, p2, p1 }, Lcom/baidu/trace/bd;->d(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method private d(Ljava/lang/String;Ljava/lang/String;)Z
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L1 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L5
  .catchall { :L6 .. :L7 } :L8
  .registers 5
  :L0
    new-instance v0, Ljava/io/File;
    invoke-static { }, Lcom/baidu/trace/bd;->b()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/System;->load(Ljava/lang/String;)V
    sget-object p1, Lcom/baidu/trace/bd;->b:Ljava/util/Set;
    monitor-enter p1
  :L1
    invoke-interface { p1, p2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    monitor-exit p1
  :L2
    const/4 p1, 1
    return p1
  :L3
    move-exception v0
  :L4
    monitor-exit p1
    throw v0
  :L5
    move-exception p1
    sget-object v0, Lcom/baidu/trace/bd;->c:Ljava/util/Set;
    monitor-enter v0
  :L6
    invoke-interface { v0, p2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    monitor-exit v0
  :L7
    invoke-static { p1 }, Lcom/baidu/trace/bd;->a(Ljava/lang/Throwable;)V
    const/4 p1, 0
    return p1
  :L8
    move-exception p1
    monitor-exit v0
    throw p1
.end method

.method public final declared-synchronized a(Ljava/lang/String;)Z
  .catchall { :L0 .. :L1 } :L9
  .catchall { :L1 .. :L2 } :L8
  .catchall { :L3 .. :L4 } :L9
  .catchall { :L4 .. :L5 } :L6
  .catchall { :L7 .. :L9 } :L9
  .catchall { :L9 .. :L16 } :L18
  .catchall { :L19 .. :L20 } :L18
  .registers 6
    monitor-enter p0
    const/4 v0, 1
  :L0
    sget-object v1, Lcom/baidu/trace/bd;->b:Ljava/util/Set;
    monitor-enter v1
  :L1
    invoke-interface { v1, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
    monitor-exit v1
  :L2
    monitor-exit p0
    return v0
  :L3
    monitor-exit v1
    invoke-static { p1 }, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    monitor-enter v1
  :L4
    invoke-interface { v1, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    monitor-exit v1
  :L5
    monitor-exit p0
    return v0
  :L6
    move-exception v2
  :L7
    monitor-exit v1
    throw v2
  :L8
    move-exception v2
    monitor-exit v1
    throw v2
  :L9
    invoke-static { p1 }, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/baidu/trace/be;->a:[I
    sget-object v3, Lcom/baidu/trace/bd;->e:Lcom/baidu/trace/bd$a;
    invoke-virtual { v3 }, Lcom/baidu/trace/bd$a;->ordinal()I
    move-result v3
    aget v2, v2, v3
    if-eq v2, v0, :L15
    const/4 v0, 2
    if-eq v2, v0, :L14
    const/4 v0, 3
    if-eq v2, v0, :L13
    const/4 v0, 4
    if-eq v2, v0, :L11
    const/4 v0, 5
    if-eq v2, v0, :L10
    const/4 p1, 0
    goto :L17
  :L10
    invoke-direct { p0, p1, v1 }, Lcom/baidu/trace/bd;->c(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    goto :L17
  :L11
    sget-object v0, Lcom/baidu/trace/bd$a;->e:Lcom/baidu/trace/bd$a;
    invoke-direct { p0, v1, v0 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    move-result v0
    if-nez v0, :L12
    goto :L10
  :L12
    invoke-direct { p0, v1, p1 }, Lcom/baidu/trace/bd;->d(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    goto :L17
  :L13
    invoke-direct { p0, p1, v1 }, Lcom/baidu/trace/bd;->b(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    goto :L17
  :L14
    invoke-direct { p0, p1, v1 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    goto :L17
  :L15
    sget-object v0, Lcom/baidu/trace/bd$a;->c:Lcom/baidu/trace/bd$a;
    invoke-direct { p0, v1, v0 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    move-result v0
  :L16
    if-nez v0, :L12
    goto :L14
  :L17
    monitor-exit p0
    return p1
  :L18
    move-exception p1
  :L19
    monitor-exit p0
  :L20
    throw p1
.end method
