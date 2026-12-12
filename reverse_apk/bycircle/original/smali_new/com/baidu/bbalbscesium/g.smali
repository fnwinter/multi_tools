.class public Lcom/baidu/bbalbscesium/g;
.super Ljava/lang/Object;
.source ""

.field private final static c:Z = false

.field private final static d:Ljava/lang/String; = "CuidV266Manager"

.field private final static e:Ljava/lang/String; = "com.baidu.deviceid"

.field private final static f:Ljava/lang/String; = "com.baidu.deviceid.v2"

.field private final static g:Ljava/lang/String; = "backups/.SystemConfig"

.field private final static h:Ljava/lang/String; = ".cuid2"

.field private final static i:Ljava/lang/String; = "bd_setting_i"

.field private final static j:Ljava/lang/String; = ""

.field private final static k:Ljava/lang/String; = ".cuid"

.field private final static l:Ljava/lang/String; = "baidu"

.field private final static m:Z = false

.field private a:Landroid/content/Context;

.field private b:Lcom/baidu/bbalbscesium/d;

.method public constructor <init>(Landroid/content/Context;Lcom/baidu/bbalbscesium/d;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/bbalbscesium/g;->a:Landroid/content/Context;
    iput-object p2, p0, Lcom/baidu/bbalbscesium/g;->b:Lcom/baidu/bbalbscesium/d;
    return-void
.end method

.method private a()Lcom/baidu/bbalbscesium/f;
  .registers 3
    const-string v0, "com.baidu.deviceid"
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/g;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "bd_setting_i"
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/g;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object v0
    return-object v0
.end method

.method private a(Landroid/content/Context;)Lcom/baidu/bbalbscesium/f;
  .registers 7
    iget-object v0, p0, Lcom/baidu/bbalbscesium/g;->b:Lcom/baidu/bbalbscesium/d;
    invoke-virtual { v0, p1 }, Lcom/baidu/bbalbscesium/d;->b(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-virtual { p1 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "files"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "fetal error:: app files dir name is unexpectedly :: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "CuidV266Manager"
    invoke-static { v3, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual { p1 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v3
  :L0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/bbalbscesium/c;
    iget-boolean v2, v0, Lcom/baidu/bbalbscesium/c;->d:Z
    if-eqz v2, :L2
    goto :L1
  :L2
    new-instance v2, Ljava/io/File;
    new-instance v4, Ljava/io/File;
    iget-object v0, v0, Lcom/baidu/bbalbscesium/c;->a:Landroid/content/pm/ApplicationInfo;
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;
    invoke-direct { v4, v0, v3 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "libcuid.so"
    invoke-direct { v2, v4, v0 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v2 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L1
    invoke-static { v2 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/io/File;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object v1
    if-eqz v1, :L1
  :L3
    return-object v1
.end method

.method private a(Ljava/lang/String;)Z
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/g;->a:Landroid/content/Context;
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v1
    invoke-static { }, Landroid/os/Process;->myUid()I
    move-result v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I
    move-result p1
    if-nez p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method private b()Lcom/baidu/bbalbscesium/f;
  .registers 4
    new-instance v0, Ljava/io/File;
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v1
    const-string v2, "backups/.SystemConfig/.cuid2"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/io/File;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private c(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    const-string p1, "0"
    return-object p1
.end method

.method private d(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
  .catch Ljava/io/FileNotFoundException; { :L1 .. :L4 } :L7
  .catch Ljava/io/IOException; { :L1 .. :L4 } :L7
  .catch Ljava/lang/Exception; { :L1 .. :L4 } :L7
  .catch Ljava/io/FileNotFoundException; { :L5 .. :L6 } :L8
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L8
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L8
  .registers 5
    const-string p1, ""
    new-instance v0, Ljava/io/File;
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v1
    const-string v2, "baidu/.cuid"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L0
    goto :L1
  :L0
    new-instance v0, Ljava/io/File;
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v1
    const-string v2, "backups/.SystemConfig/.cuid"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  :L1
    new-instance v1, Ljava/io/FileReader;
    invoke-direct { v1, v0 }, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    new-instance v0, Ljava/io/BufferedReader;
    invoke-direct { v0, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  :L2
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L3
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "\r\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L2
  :L3
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
    invoke-static { }, Lcom/baidu/bbalbscesium/k/a/g;->a()[B
    move-result-object v0
    new-instance v2, Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->getBytes()[B
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/m/b;->a([B)[B
    move-result-object v1
    invoke-static { v0, v0, v1 }, Lcom/baidu/bbalbscesium/k/a/c;->a([B[B[B)[B
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/String;-><init>([B)V
    const-string v0, "="
    invoke-virtual { v2, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L7
    array-length v1, v0
    const/4 v2, 2
    if-ne v1, v2, :L7
    const/4 v1, 0
    aget-object v1, v0, v1
  :L4
    const/4 v2, 1
  :L5
    aget-object p1, v0, v2
  :L6
    goto :L8
  :L7
    move-object v1, p1
  :L8
    invoke-static { p1, v1 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object p1
    return-object p1
.end method

.method private e(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/g;->a:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
    const/4 p1, 0
    return-object p1
.end method

.method private f(Ljava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L7
  .catchall { :L0 .. :L1 } :L6
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .catchall { :L8 .. :L9 } :L6
  .catch Ljava/lang/Exception; { :L10 .. :L11 } :L12
  .catch Ljava/lang/Exception; { :L15 .. :L16 } :L17
  .registers 6
    const/4 v0, 0
    const/4 v1, 0
  :L0
    iget-object v2, p0, Lcom/baidu/bbalbscesium/g;->a:Landroid/content/Context;
    const-string v3, "libcuid.so"
    invoke-virtual { v2, v3, v1 }, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;
    move-result-object v0
    invoke-virtual { p1 }, Ljava/lang/String;->getBytes()[B
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual { v0 }, Ljava/io/FileOutputStream;->flush()V
  :L1
    if-eqz v0, :L5
  :L2
    invoke-virtual { v0 }, Ljava/io/FileOutputStream;->close()V
  :L3
    goto :L5
  :L4
    move-exception p1
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L5
    const/4 p1, 1
    return p1
  :L6
    move-exception p1
    goto :L14
  :L7
    move-exception p1
  :L8
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L9
    if-eqz v0, :L13
  :L10
    invoke-virtual { v0 }, Ljava/io/FileOutputStream;->close()V
  :L11
    goto :L13
  :L12
    move-exception p1
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L13
    return v1
  :L14
    if-eqz v0, :L18
  :L15
    invoke-virtual { v0 }, Ljava/io/FileOutputStream;->close()V
  :L16
    goto :L18
  :L17
    move-exception v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L18
    throw p1
.end method

.method public a(Lcom/baidu/bbalbscesium/f;)V
  .registers 5
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/g;->a:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "libcuid.so"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/f;->e()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :L0
    goto :L2
  :L0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/io/File;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/f;->a()Z
    move-result p1
    if-eqz p1, :L3
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/f;->e()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/g;->f(Ljava/lang/String;)Z
    return-void
  :L1
    if-nez v0, :L3
  :L2
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/g;->f(Ljava/lang/String;)Z
  :L3
    return-void
.end method

.method public b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
  .registers 4
    iget-object p1, p0, Lcom/baidu/bbalbscesium/g;->a:Landroid/content/Context;
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/g;->a(Landroid/content/Context;)Lcom/baidu/bbalbscesium/f;
    move-result-object p1
    if-nez p1, :L0
    const-string p1, "com.baidu.deviceid.v2"
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/g;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/f;->a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object p1
  :L0
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/g;->a(Ljava/lang/String;)Z
    move-result v0
    if-nez p1, :L1
    if-eqz v0, :L1
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/g;->b()Lcom/baidu/bbalbscesium/f;
    move-result-object p1
  :L1
    if-nez p1, :L2
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/g;->a()Lcom/baidu/bbalbscesium/f;
    move-result-object p1
  :L2
    const-string v1, ""
    if-nez p1, :L3
    if-eqz v0, :L3
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/g;->c(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/g;->d(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object p1
    const/4 v0, 1
    goto :L4
  :L3
    const/4 v0, 0
  :L4
    if-nez v0, :L5
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/g;->c(Ljava/lang/String;)Ljava/lang/String;
  :L5
    if-eqz p1, :L6
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/f;->a()Z
  :L6
    return-object p1
.end method
