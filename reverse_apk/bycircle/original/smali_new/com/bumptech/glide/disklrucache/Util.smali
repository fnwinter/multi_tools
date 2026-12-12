.class final Lcom/bumptech/glide/disklrucache/Util;
.super Ljava/lang/Object;
.source "Util.java"

.field final static US_ASCII:Ljava/nio/charset/Charset;

.field final static UTF_8:Ljava/nio/charset/Charset;

.method static constructor <clinit>()V
  .registers 1
  .line 28
    const-string v0, "US-ASCII"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/disklrucache/Util;->US_ASCII:Ljava/nio/charset/Charset;
  .line 29
    const-string v0, "UTF-8"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/disklrucache/Util;->UTF_8:Ljava/nio/charset/Charset;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static closeQuietly(Ljava/io/Closeable;)V
  .catch Ljava/lang/RuntimeException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 1
    if-eqz p0, :L3
  :L0
  .line 70
    invoke-interface { p0 }, Ljava/io/Closeable;->close()V
  :L1
    return-void
  :L2
    move-exception p0
  .line 72
    throw p0
  :L3
    return-void
.end method

.method static deleteContents(Ljava/io/File;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 53
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L4
  .line 57
    array-length p0, v0
    const/4 v1, 0
  :L0
    if-ge v1, p0, :L3
    aget-object v2, v0, v1
  .line 58
    invoke-virtual { v2 }, Ljava/io/File;->isDirectory()Z
    move-result v3
    if-eqz v3, :L1
  .line 59
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/Util;->deleteContents(Ljava/io/File;)V
  :L1
  .line 61
    invoke-virtual { v2 }, Ljava/io/File;->delete()Z
    move-result v3
    if-eqz v3, :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 62
    new-instance p0, Ljava/io/IOException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "failed to delete file: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
    return-void
  :L4
  .line 55
    new-instance v0, Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "not a readable directory: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method static readFully(Ljava/io/Reader;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L4
  .registers 5
  :L0
  .line 36
    new-instance v0, Ljava/io/StringWriter;
    invoke-direct { v0 }, Ljava/io/StringWriter;-><init>()V
    const/16 v1, 1024
  .line 37
    new-array v1, v1, [C
  :L1
  .line 39
    invoke-virtual { p0, v1 }, Ljava/io/Reader;->read([C)I
    move-result v2
    const/4 v3, -1
    if-eq v2, v3, :L2
    const/4 v3, 0
  .line 40
    invoke-virtual { v0, v1, v3, v2 }, Ljava/io/StringWriter;->write([CII)V
    goto :L1
  :L2
  .line 42
    invoke-virtual { v0 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v0
  :L3
  .line 44
    invoke-virtual { p0 }, Ljava/io/Reader;->close()V
    return-object v0
  :L4
    move-exception v0
    invoke-virtual { p0 }, Ljava/io/Reader;->close()V
  .line 45
    throw v0
.end method
