.class final Lcom/king/logx/logger/FileLogger$LogWriter;
.super Ljava/lang/Object;
.source "FileLogger.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/logger/FileLogger;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "LogWriter"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u0011R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
  }
  d2 = {
    "Lcom/king/logx/logger/FileLogger$LogWriter;",
    "",
    "file",
    "Ljava/io/File;",
    "size",
    "Ljava/util/concurrent/atomic/AtomicLong;",
    "(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicLong;)V",
    "getFile",
    "()Ljava/io/File;",
    "getSize",
    "()Ljava/util/concurrent/atomic/AtomicLong;",
    "writer",
    "Ljava/io/BufferedWriter;",
    "close",
    "",
    "write",
    "message",
    "",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field private final file:Ljava/io/File;

.field private final size:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile writer:Ljava/io/BufferedWriter;

.method public constructor <init>(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicLong;)V
  .registers 4
    const-string v0, "file"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "size"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->file:Ljava/io/File;
    iput-object p2, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->size:Ljava/util/concurrent/atomic/AtomicLong;
    return-void
.end method

.method public final declared-synchronized close()V
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L1 .. :L3 } :L7
  .catchall { :L5 .. :L8 } :L7
  .registers 4
    monitor-enter p0
    const/4 v0, 0
  :L0
  .line 84
    iget-object v1, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/io/BufferedWriter;->flush()V
  :L1
  .line 86
    iget-object v1, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
    if-eqz v1, :L2
    invoke-virtual { v1 }, Ljava/io/BufferedWriter;->close()V
  :L2
  .line 87
    iput-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
  :L3
  .line 89
    monitor-exit p0
    return-void
  :L4
    move-exception v1
  :L5
  .line 86
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
    if-eqz v2, :L6
    invoke-virtual { v2 }, Ljava/io/BufferedWriter;->close()V
  :L6
  .line 87
    iput-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
    throw v1
  :L7
    move-exception v0
    monitor-exit p0
  :L8
    throw v0
.end method

.method public final getFile()Ljava/io/File;
  .registers 2
  .line 64
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->file:Ljava/io/File;
    return-object v0
.end method

.method public final getSize()Ljava/util/concurrent/atomic/AtomicLong;
  .registers 2
  .line 64
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->size:Ljava/util/concurrent/atomic/AtomicLong;
    return-object v0
.end method

.method public final write(Ljava/lang/String;)V
  .registers 7
    const-string v0, "message"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 70
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
    if-nez v0, :L0
  .line 71
    new-instance v0, Ljava/io/BufferedWriter;
  .line 72
    new-instance v1, Ljava/io/OutputStreamWriter;
  .line 73
    new-instance v2, Ljava/io/FileOutputStream;
    iget-object v3, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->file:Ljava/io/File;
    const/4 v4, 1
    invoke-direct { v2, v3, v4 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    check-cast v2, Ljava/io/OutputStream;
  .line 74
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
  .line 72
    invoke-direct { v1, v2, v3 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    check-cast v1, Ljava/io/Writer;
  .line 71
    invoke-direct { v0, v1 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    iput-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
  :L0
  .line 78
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger$LogWriter;->writer:Ljava/io/BufferedWriter;
    if-eqz v0, :L1
    invoke-virtual { v0, p1 }, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
  :L1
    return-void
.end method
