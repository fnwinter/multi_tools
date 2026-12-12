.class final Lcom/google/android/material/color/ColorResourcesLoaderCreator;
.super Ljava/lang/Object;
.source "ColorResourcesLoaderCreator.java"

.field private final static TAG:Ljava/lang/String; = "ColorResLoaderCreator"

.method private constructor <init>()V
  .registers 1
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static create(Landroid/content/Context;Ljava/util/Map;)Landroid/content/res/loader/ResourcesLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)",
      "Landroid/content/res/loader/ResourcesLoader;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L34
  .catchall { :L2 .. :L3 } :L30
  .catchall { :L4 .. :L5 } :L29
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L34
  .catchall { :L8 .. :L9 } :L29
  .catchall { :L9 .. :L10 } :L23
  .catchall { :L10 .. :L11 } :L17
  .catchall { :L12 .. :L13 } :L23
  .catchall { :L13 .. :L14 } :L29
  .catch Ljava/lang/Exception; { :L15 .. :L16 } :L34
  .catchall { :L18 .. :L19 } :L20
  .catchall { :L21 .. :L23 } :L23
  .catchall { :L24 .. :L25 } :L26
  .catchall { :L27 .. :L29 } :L29
  .catch Ljava/lang/Exception; { :L32 .. :L34 } :L34
  .registers 7
  .line 46
    const-string v0, "ColorResLoaderCreator"
  .line 0
    const-string v1, "Table created, length: "
    const/4 v2, 0
  :L0
  .line 46
    invoke-static { p0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->create(Landroid/content/Context;Ljava/util/Map;)[B
    move-result-object p0
  .line 47
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length v1, p0
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 48
    array-length p1, p0
  :L1
    if-nez p1, :L2
    return-object v2
  :L2
  .line 53
    const-string p1, "temp.arsc"
    const/4 v1, 0
    invoke-static { p1, v1 }, Landroid/system/Os;->memfd_create(Ljava/lang/String;I)Ljava/io/FileDescriptor;
    move-result-object p1
  :L3
    if-nez p1, :L8
  :L4
  .line 56
    const-string p0, "Cannot create memory file descriptor."
    invoke-static { v0, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L5
    if-eqz p1, :L7
  :L6
  .line 72
    invoke-static { p1 }, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
  :L7
    return-object v2
  :L8
  .line 60
    new-instance v1, Ljava/io/FileOutputStream;
    invoke-direct { v1, p1 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
  :L9
  .line 61
    invoke-virtual { v1, p0 }, Ljava/io/OutputStream;->write([B)V
  .line 63
    invoke-static { p1 }, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;
    move-result-object p0
  :L10
  .line 64
    new-instance v3, Landroid/content/res/loader/ResourcesLoader;
    invoke-direct { v3 }, Landroid/content/res/loader/ResourcesLoader;-><init>()V
  .line 66
    invoke-static { p0, v2 }, Landroid/content/res/loader/ResourcesProvider;->loadFromTable(Landroid/os/ParcelFileDescriptor;Landroid/content/res/loader/AssetsProvider;)Landroid/content/res/loader/ResourcesProvider;
    move-result-object v4
  .line 65
    invoke-virtual { v3, v4 }, Landroid/content/res/loader/ResourcesLoader;->addProvider(Landroid/content/res/loader/ResourcesProvider;)V
  :L11
    if-eqz p0, :L13
  :L12
  .line 68
    invoke-virtual { p0 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L13
  .line 69
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L14
    if-eqz p1, :L16
  :L15
  .line 72
    invoke-static { p1 }, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
  :L16
    return-object v3
  :L17
    move-exception v3
    if-eqz p0, :L22
  :L18
  .line 63
    invoke-virtual { p0 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L19
    goto :L22
  :L20
    move-exception p0
  :L21
    invoke-virtual { v3, p0 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L22
    throw v3
  :L23
    move-exception p0
  :L24
  .line 60
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L25
    goto :L28
  :L26
    move-exception v1
  :L27
    invoke-virtual { p0, v1 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L28
    throw p0
  :L29
    move-exception p0
    goto :L31
  :L30
    move-exception p0
    move-object p1, v2
  :L31
    if-eqz p1, :L33
  :L32
  .line 72
    invoke-static { p1 }, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
  :L33
  .line 74
    throw p0
  :L34
    move-exception p0
  .line 76
    const-string p1, "Failed to create the ColorResourcesTableCreator."
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-object v2
.end method
