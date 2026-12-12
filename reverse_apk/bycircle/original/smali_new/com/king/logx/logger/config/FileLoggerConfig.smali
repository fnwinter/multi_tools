.class public Lcom/king/logx/logger/config/FileLoggerConfig;
.super Lcom/king/logx/logger/config/DefaultLoggerConfig;
.source "FileLoggerConfig.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/logger/config/FileLoggerConfig$Builder;,
    Lcom/king/logx/logger/config/FileLoggerConfig$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0014\u0008\u0016\u0018\u0000 #2\u00020\u0001:\u0002\"#Bo\u0008\u0004\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t\u0012\u0006\u0010\u000b\u001a\u00020\t\u0012\u0006\u0010\u000c\u001a\u00020\t\u0012\u0006\u0010\r\u001a\u00020\t\u0012\u0006\u0010\u000e\u001a\u00020\u0005\u0012\u0006\u0010\u000f\u001a\u00020\u0010\u0012\u0006\u0010\u0011\u001a\u00020\u0003\u0012\u0006\u0010\u0012\u001a\u00020\u0007\u0012\u0006\u0010\u0013\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0014R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0016R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0016R\u0011\u0010\u000c\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0016R\u0011\u0010\r\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R\u0011\u0010\u000e\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010 \u00a8\u0006$"
  }
  d2 = {
    "Lcom/king/logx/logger/config/FileLoggerConfig;",
    "Lcom/king/logx/logger/config/DefaultLoggerConfig;",
    "logToLogcat",
    "",
    "maxFileSize",
    "",
    "maxFileCount",
    "",
    "filePrefix",
    "",
    "fileExtension",
    "fileNameFormatPattern",
    "logDateFormatPattern",
    "logDir",
    "reuseThresholdMillis",
    "logFormat",
    "Lcom/king/logx/logger/LogFormat;",
    "showThreadInfo",
    "methodCount",
    "methodOffset",
    "(ZJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/king/logx/logger/LogFormat;ZII)V",
    "getFileExtension",
    "()Ljava/lang/String;",
    "getFileNameFormatPattern",
    "getFilePrefix",
    "getLogDateFormatPattern",
    "getLogDir",
    "getLogToLogcat",
    "()Z",
    "getMaxFileCount",
    "()I",
    "getMaxFileSize",
    "()J",
    "getReuseThresholdMillis",
    "Builder",
    "Companion",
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

.field public final static Companion:Lcom/king/logx/logger/config/FileLoggerConfig$Companion;

.field private final static LOG_DATE_FORMAT_PATTERN:Ljava/lang/String; = "yyyy-MM-dd HH:mm:ss.SSS"

.field private final static LOG_FILENAME_FORMAT_PATTERN:Ljava/lang/String; = "yyyyMMdd_HHmmss"

.field private final fileExtension:Ljava/lang/String;

.field private final fileNameFormatPattern:Ljava/lang/String;

.field private final filePrefix:Ljava/lang/String;

.field private final logDateFormatPattern:Ljava/lang/String;

.field private final logDir:Ljava/lang/String;

.field private final logToLogcat:Z

.field private final maxFileCount:I

.field private final maxFileSize:J

.field private final reuseThresholdMillis:J

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/king/logx/logger/config/FileLoggerConfig$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/logx/logger/config/FileLoggerConfig$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/logx/logger/config/FileLoggerConfig;->Companion:Lcom/king/logx/logger/config/FileLoggerConfig$Companion;
    return-void
.end method

.method protected constructor <init>(ZJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/king/logx/logger/LogFormat;ZII)V
  .registers 21
    move-object v0, p9
    move-object/from16 v1, p12
    const-string v2, "filePrefix"
    invoke-static { p5, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "fileExtension"
    invoke-static { p6, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "fileNameFormatPattern"
    invoke-static { p7, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "logDateFormatPattern"
    invoke-static { p8, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "logDir"
    invoke-static { p9, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "logFormat"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    move/from16 v2, p13
    move/from16 v3, p14
    move/from16 v4, p15
  .line 44
    invoke-direct { p0, v1, v2, v3, v4 }, Lcom/king/logx/logger/config/DefaultLoggerConfig;-><init>(Lcom/king/logx/logger/LogFormat;ZII)V
  .line 31
    iput-boolean p1, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->logToLogcat:Z
  .line 32
    iput-wide p2, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->maxFileSize:J
  .line 33
    iput p4, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->maxFileCount:I
  .line 34
    iput-object p5, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->filePrefix:Ljava/lang/String;
  .line 35
    iput-object p6, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->fileExtension:Ljava/lang/String;
  .line 36
    iput-object p7, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->fileNameFormatPattern:Ljava/lang/String;
  .line 37
    iput-object p8, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->logDateFormatPattern:Ljava/lang/String;
  .line 38
    iput-object v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->logDir:Ljava/lang/String;
    move-wide p1, p10
  .line 39
    iput-wide p1, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->reuseThresholdMillis:J
    return-void
.end method

.method public final getFileExtension()Ljava/lang/String;
  .registers 2
  .line 35
    iget-object v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->fileExtension:Ljava/lang/String;
    return-object v0
.end method

.method public final getFileNameFormatPattern()Ljava/lang/String;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->fileNameFormatPattern:Ljava/lang/String;
    return-object v0
.end method

.method public final getFilePrefix()Ljava/lang/String;
  .registers 2
  .line 34
    iget-object v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->filePrefix:Ljava/lang/String;
    return-object v0
.end method

.method public final getLogDateFormatPattern()Ljava/lang/String;
  .registers 2
  .line 37
    iget-object v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->logDateFormatPattern:Ljava/lang/String;
    return-object v0
.end method

.method public final getLogDir()Ljava/lang/String;
  .registers 2
  .line 38
    iget-object v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->logDir:Ljava/lang/String;
    return-object v0
.end method

.method public final getLogToLogcat()Z
  .registers 2
  .line 31
    iget-boolean v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->logToLogcat:Z
    return v0
.end method

.method public final getMaxFileCount()I
  .registers 2
  .line 33
    iget v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->maxFileCount:I
    return v0
.end method

.method public final getMaxFileSize()J
  .registers 3
  .line 32
    iget-wide v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->maxFileSize:J
    return-wide v0
.end method

.method public final getReuseThresholdMillis()J
  .registers 3
  .line 39
    iget-wide v0, p0, Lcom/king/logx/logger/config/FileLoggerConfig;->reuseThresholdMillis:J
    return-wide v0
.end method
