.class Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;
.super Landroid/os/Handler;
.source "DiskLogStrategy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/orhanobut/logger/DiskLogStrategy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "WriteHandler"
.end annotation

.field private final folder:Ljava/lang/String;

.field private final maxFileSize:I

.method constructor <init>(Landroid/os/Looper;Ljava/lang/String;I)V
  .registers 4
  .line 34
    invoke-direct { p0, p1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 35
    iput-object p2, p0, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;->folder:Ljava/lang/String;
  .line 36
    iput p3, p0, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;->maxFileSize:I
    return-void
.end method

.method private getLogFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
  .registers 9
  .line 76
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 77
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result p1
    if-nez p1, :L0
  .line 79
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
  :L0
  .line 86
    new-instance p1, Ljava/io/File;
    const/4 v1, 0
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { p2, v2 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "%s_%s.csv"
    invoke-static { v3, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-direct { p1, v0, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const/4 v2, 0
  :L1
  .line 87
    invoke-virtual { p1 }, Ljava/io/File;->exists()Z
    move-result v4
    if-eqz v4, :L2
    add-int/lit8 v1, v1, 1
  .line 90
    new-instance v2, Ljava/io/File;
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { p2, v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { v3, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-direct { v2, v0, v4 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    move-object v5, v2
    move-object v2, p1
    move-object p1, v5
    goto :L1
  :L2
    if-eqz v2, :L4
  .line 94
    invoke-virtual { v2 }, Ljava/io/File;->length()J
    move-result-wide v0
    iget p2, p0, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;->maxFileSize:I
    int-to-long v3, p2
    cmp-long p2, v0, v3
    if-ltz p2, :L3
    return-object p1
  :L3
    return-object v2
  :L4
    return-object p1
.end method

.method private writeLog(Ljava/io/FileWriter;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 71
    invoke-virtual { p1, p2 }, Ljava/io/FileWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L4
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L3
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L6
  .registers 6
  .line 41
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Ljava/lang/String;
  .line 44
    iget-object v0, p0, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;->folder:Ljava/lang/String;
    const-string v1, "logs"
    invoke-direct { p0, v0, v1 }, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;->getLogFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    const/4 v1, 0
  :L0
  .line 47
    new-instance v2, Ljava/io/FileWriter;
    const/4 v3, 1
    invoke-direct { v2, v0, v3 }, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
  :L1
  .line 49
    invoke-direct { p0, v2, p1 }, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;->writeLog(Ljava/io/FileWriter;Ljava/lang/String;)V
  .line 51
    invoke-virtual { v2 }, Ljava/io/FileWriter;->flush()V
  .line 52
    invoke-virtual { v2 }, Ljava/io/FileWriter;->close()V
  :L2
    goto :L6
  :L3
    move-object v1, v2
  :L4
    if-eqz v1, :L6
  :L5
  .line 56
    invoke-virtual { v1 }, Ljava/io/FileWriter;->flush()V
  .line 57
    invoke-virtual { v1 }, Ljava/io/FileWriter;->close()V
  :L6
    return-void
.end method
