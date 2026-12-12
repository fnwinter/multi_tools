.class public final Lcom/orhanobut/logger/CsvFormatStrategy$Builder;
.super Ljava/lang/Object;
.source "CsvFormatStrategy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/orhanobut/logger/CsvFormatStrategy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation

.field private final static MAX_BYTES:I = 512000

.field date:Ljava/util/Date;

.field dateFormat:Ljava/text/SimpleDateFormat;

.field logStrategy:Lcom/orhanobut/logger/LogStrategy;

.field tag:Ljava/lang/String;

.method private constructor <init>()V
  .registers 2
  .line 90
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 88
    const-string v0, "PRETTY_LOGGER"
    iput-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->tag:Ljava/lang/String;
    return-void
.end method

.method synthetic constructor <init>(Lcom/orhanobut/logger/CsvFormatStrategy$1;)V
  .registers 2
  .line 82
    invoke-direct { p0 }, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;-><init>()V
    return-void
.end method

.method public build()Lcom/orhanobut/logger/CsvFormatStrategy;
  .registers 5
  .line 114
    iget-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->date:Ljava/util/Date;
    if-nez v0, :L0
  .line 115
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    iput-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->date:Ljava/util/Date;
  :L0
  .line 117
    iget-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->dateFormat:Ljava/text/SimpleDateFormat;
    if-nez v0, :L1
  .line 118
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy.MM.dd HH:mm:ss.SSS"
    sget-object v2, Ljava/util/Locale;->UK:Ljava/util/Locale;
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    iput-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->dateFormat:Ljava/text/SimpleDateFormat;
  :L1
  .line 120
    iget-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->logStrategy:Lcom/orhanobut/logger/LogStrategy;
    if-nez v0, :L2
  .line 121
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
  .line 122
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-char v1, Ljava/io/File;->separatorChar:C
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "logger"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 124
    new-instance v1, Landroid/os/HandlerThread;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "AndroidFileLogger."
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V
  .line 125
    invoke-virtual { v1 }, Landroid/os/HandlerThread;->start()V
  .line 126
    new-instance v2, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;
    invoke-virtual { v1 }, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;
    move-result-object v1
    const v3, 512000
    invoke-direct { v2, v1, v0, v3 }, Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;-><init>(Landroid/os/Looper;Ljava/lang/String;I)V
  .line 127
    new-instance v0, Lcom/orhanobut/logger/DiskLogStrategy;
    invoke-direct { v0, v2 }, Lcom/orhanobut/logger/DiskLogStrategy;-><init>(Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->logStrategy:Lcom/orhanobut/logger/LogStrategy;
  :L2
  .line 129
    new-instance v0, Lcom/orhanobut/logger/CsvFormatStrategy;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/orhanobut/logger/CsvFormatStrategy;-><init>(Lcom/orhanobut/logger/CsvFormatStrategy$Builder;Lcom/orhanobut/logger/CsvFormatStrategy$1;)V
    return-object v0
.end method

.method public date(Ljava/util/Date;)Lcom/orhanobut/logger/CsvFormatStrategy$Builder;
  .registers 2
  .line 94
    iput-object p1, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->date:Ljava/util/Date;
    return-object p0
.end method

.method public dateFormat(Ljava/text/SimpleDateFormat;)Lcom/orhanobut/logger/CsvFormatStrategy$Builder;
  .registers 2
  .line 99
    iput-object p1, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->dateFormat:Ljava/text/SimpleDateFormat;
    return-object p0
.end method

.method public logStrategy(Lcom/orhanobut/logger/LogStrategy;)Lcom/orhanobut/logger/CsvFormatStrategy$Builder;
  .registers 2
  .line 104
    iput-object p1, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->logStrategy:Lcom/orhanobut/logger/LogStrategy;
    return-object p0
.end method

.method public tag(Ljava/lang/String;)Lcom/orhanobut/logger/CsvFormatStrategy$Builder;
  .registers 2
  .line 109
    iput-object p1, p0, Lcom/orhanobut/logger/CsvFormatStrategy$Builder;->tag:Ljava/lang/String;
    return-object p0
.end method
