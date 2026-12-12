.class public Landroidx/room/util/FileUtil;
.super Ljava/lang/Object;
.source "FileUtil.java"

.method private constructor <init>()V
  .registers 1
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static copy(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/channels/FileChannel;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 9
    const-wide/16 v3, 0
    const-wide v5, 9223372036854775807L
    move-object v2, p0
    move-object v1, p1
  :L0
  .line 52
    invoke-virtual/range { v1 .. v6 }, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    const/4 p0, 0
  .line 62
    invoke-virtual { v1, p0 }, Ljava/nio/channels/FileChannel;->force(Z)V
  :L1
  .line 64
    invoke-interface { v2 }, Ljava/nio/channels/ReadableByteChannel;->close()V
  .line 65
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
    return-void
  :L2
    move-exception v0
    move-object p0, v0
  .line 64
    invoke-interface { v2 }, Ljava/nio/channels/ReadableByteChannel;->close()V
  .line 65
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  .line 66
    throw p0
.end method
