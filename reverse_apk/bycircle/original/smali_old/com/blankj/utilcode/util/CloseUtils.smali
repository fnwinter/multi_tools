.class public final Lcom/blankj/utilcode/util/CloseUtils;
.super Ljava/lang/Object;
.source "CloseUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static varargs closeIO([Ljava/io/Closeable;)V
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .registers 4
    if-nez p0, :L0
    return-void
  :L0
  .line 27
    array-length v0, p0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L6
    aget-object v2, p0, v1
    if-eqz v2, :L5
  :L2
  .line 30
    invoke-interface { v2 }, Ljava/io/Closeable;->close()V
  :L3
    goto :L5
  :L4
    move-exception v2
  .line 32
    invoke-virtual { v2 }, Ljava/io/IOException;->printStackTrace()V
  :L5
    add-int/lit8 v1, v1, 1
    goto :L1
  :L6
    return-void
.end method

.method public static varargs closeIOQuietly([Ljava/io/Closeable;)V
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L3
  .registers 4
    if-nez p0, :L0
    return-void
  :L0
  .line 45
    array-length v0, p0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
    aget-object v2, p0, v1
    if-eqz v2, :L3
  :L2
  .line 48
    invoke-interface { v2 }, Ljava/io/Closeable;->close()V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    return-void
.end method
