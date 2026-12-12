.class public final Lcom/blankj/utilcode/util/LogUtils;
.super Ljava/lang/Object;
.source "LogUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/LogUtils$LogFormatter;,
    Lcom/blankj/utilcode/util/LogUtils$TagHead;,
    Lcom/blankj/utilcode/util/LogUtils$OnFileOutputListener;,
    Lcom/blankj/utilcode/util/LogUtils$OnConsoleOutputListener;,
    Lcom/blankj/utilcode/util/LogUtils$IFileWriter;,
    Lcom/blankj/utilcode/util/LogUtils$IFormatter;,
    Lcom/blankj/utilcode/util/LogUtils$Config;,
    Lcom/blankj/utilcode/util/LogUtils$TYPE;
  }
.end annotation

.field public final static A:I = 7

.field private final static ARGS:Ljava/lang/String; = "args"

.field private final static BOTTOM_BORDER:Ljava/lang/String; = "\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"

.field private final static BOTTOM_CORNER:Ljava/lang/String; = "\u2514"

.field private final static CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;

.field public final static D:I = 3

.field public final static E:I = 6

.field private final static EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private final static FILE:I = 16

.field private final static FILE_SEP:Ljava/lang/String;

.field public final static I:I = 4

.field private final static I_FORMATTER_MAP:Landroidx/collection/SimpleArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/SimpleArrayMap<",
      "Ljava/lang/Class;",
      "Lcom/blankj/utilcode/util/LogUtils$IFormatter;",
      ">;"
    }
  .end annotation
.end field

.field private final static JSON:I = 32

.field private final static LEFT_BORDER:Ljava/lang/String; = "\u2502 "

.field private final static LINE_SEP:Ljava/lang/String;

.field private final static MAX_LEN:I = 1100

.field private final static MIDDLE_BORDER:Ljava/lang/String; = "\u251c\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"

.field private final static MIDDLE_CORNER:Ljava/lang/String; = "\u251c"

.field private final static MIDDLE_DIVIDER:Ljava/lang/String; = "\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"

.field private final static NOTHING:Ljava/lang/String; = "log nothing"

.field private final static NULL:Ljava/lang/String; = "null"

.field private final static PLACEHOLDER:Ljava/lang/String; = " "

.field private final static SIDE_DIVIDER:Ljava/lang/String; = "\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"

.field private final static T:[C

.field private final static TOP_BORDER:Ljava/lang/String; = "\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"

.field private final static TOP_CORNER:Ljava/lang/String; = "\u250c"

.field public final static V:I = 2

.field public final static W:I = 5

.field private final static XML:I = 48

.field private static simpleDateFormat:Ljava/text/SimpleDateFormat;

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 6
  .line 76
    new-array v0, v0, [C
    fill-array-data v0, :L0
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->T:[C
  .line 82
    const-string v0, "file.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->FILE_SEP:Ljava/lang/String;
  .line 83
    const-string v0, "line.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
  .line 100
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$Config;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;-><init>(Lcom/blankj/utilcode/util/LogUtils$1;)V
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
  .line 104
    invoke-static { }, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
  .line 106
    new-instance v0, Landroidx/collection/SimpleArrayMap;
    invoke-direct { v0 }, Landroidx/collection/SimpleArrayMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->I_FORMATTER_MAP:Landroidx/collection/SimpleArrayMap;
    return-void
  :L0
  .array-data 2
    86t 0t
    68t 0t
    73t 0t
    87t 0t
    69t 0t
    65t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 3
  .line 108
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 109
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static varargs a([Ljava/lang/Object;)V
  .registers 3
  .line 157
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 7
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs aTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 7
  .line 161
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method static synthetic access$1000()Ljava/lang/String;
  .registers 1
  .line 62
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->FILE_SEP:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$1100(Lcom/blankj/utilcode/util/LogUtils$IFormatter;)Ljava/lang/Class;
  .registers 1
  .line 62
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils;->getTypeClassFromParadigm(Lcom/blankj/utilcode/util/LogUtils$IFormatter;)Ljava/lang/Class;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1200()Landroidx/collection/SimpleArrayMap;
  .registers 1
  .line 62
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->I_FORMATTER_MAP:Landroidx/collection/SimpleArrayMap;
    return-object v0
.end method

.method static synthetic access$1300()[C
  .registers 1
  .line 62
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->T:[C
    return-object v0
.end method

.method static synthetic access$1400()Ljava/lang/String;
  .registers 1
  .line 62
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$1500(Ljava/lang/Object;)Ljava/lang/String;
  .registers 1
  .line 62
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils;->formatObject(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$300(ILjava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 62
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2File(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$400(Ljava/lang/String;)Z
  .registers 1
  .line 62
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils;->isMatchLogFileName(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method private static createOrExistsFile(Ljava/lang/String;Ljava/lang/String;)Z
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L3
  .registers 5
  .line 537
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 538
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Ljava/io/File;->isFile()Z
    move-result p0
    return p0
  :L0
  .line 539
    invoke-virtual { v0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->createOrExistsDir(Ljava/io/File;)Z
    move-result v1
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 541
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->deleteDueLogs(Ljava/lang/String;Ljava/lang/String;)V
  .line 542
    invoke-virtual { v0 }, Ljava/io/File;->createNewFile()Z
    move-result v0
    if-eqz v0, :L2
  .line 544
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->printDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V
  :L2
    return v0
  :L3
    move-exception p0
  .line 548
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return v2
.end method

.method public static varargs d([Ljava/lang/Object;)V
  .registers 3
  .line 125
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 3
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs dTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 3
  .line 129
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method private static deleteDueLogs(Ljava/lang/String;Ljava/lang/String;)V
  .catch Ljava/text/ParseException; { :L2 .. :L4 } :L5
  .registers 10
  .line 554
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getSaveDays()I
    move-result v1
    if-gtz v1, :L0
    goto :L6
  :L0
  .line 555
    new-instance v1, Ljava/io/File;
    invoke-direct { v1, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 556
    invoke-virtual { v1 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object p0
  .line 557
    new-instance v1, Lcom/blankj/utilcode/util/LogUtils$3;
    invoke-direct { v1 }, Lcom/blankj/utilcode/util/LogUtils$3;-><init>()V
    invoke-virtual { p0, v1 }, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L6
  .line 563
    array-length v1, p0
    if-gtz v1, :L1
    goto :L6
  :L1
  .line 564
    new-instance v1, Ljava/text/SimpleDateFormat;
    const-string/jumbo v2, "yyyy_MM_dd"
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    invoke-direct { v1, v2, v3 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
  :L2
  .line 566
    invoke-virtual { v1, p1 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/util/Date;->getTime()J
    move-result-wide v2
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getSaveDays()I
    move-result p1
    int-to-long v4, p1
    const-wide/32 v6, 86400000
    mul-long/2addr v4, v6
    sub-long/2addr v2, v4
  .line 567
    array-length p1, p0
    const/4 v0, 0
  :L3
    if-ge v0, p1, :L6
    aget-object v4, p0, v0
  .line 568
    invoke-virtual { v4 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v5
  .line 569
    invoke-virtual { v5 }, Ljava/lang/String;->length()I
  .line 570
    invoke-static { v5 }, Lcom/blankj/utilcode/util/LogUtils;->findDate(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
  .line 571
    invoke-virtual { v1, v5 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/util/Date;->getTime()J
    move-result-wide v5
    cmp-long v5, v5, v2
    if-gtz v5, :L4
  .line 572
    sget-object v5, Lcom/blankj/utilcode/util/LogUtils;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
    new-instance v6, Lcom/blankj/utilcode/util/LogUtils$4;
    invoke-direct { v6, v4 }, Lcom/blankj/utilcode/util/LogUtils$4;-><init>(Ljava/io/File;)V
    invoke-interface { v5, v6 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L4
    add-int/lit8 v0, v0, 1
    goto :L3
  :L5
    move-exception p0
  .line 584
    invoke-virtual { p0 }, Ljava/text/ParseException;->printStackTrace()V
  :L6
    return-void
.end method

.method public static varargs e([Ljava/lang/Object;)V
  .registers 3
  .line 149
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 6
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 6
  .line 153
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static file(ILjava/lang/Object;)V
  .registers 3
    or-int/lit8 p0, p0, 16
  .line 169
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static file(ILjava/lang/String;Ljava/lang/Object;)V
  .registers 3
    or-int/lit8 p0, p0, 16
  .line 177
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static file(Ljava/lang/Object;)V
  .registers 3
  .line 165
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/16 v1, 19
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static file(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 3
    const/16 v0, 19
  .line 173
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method private static findDate(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 593
    const-string v0, "[0-9]{4}_[0-9]{2}_[0-9]{2}"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
  .line 594
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 595
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v0
    if-eqz v0, :L0
  .line 596
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->group()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 598
    const-string p0, ""
    return-object p0
.end method

.method private static formatObject(ILjava/lang/Object;)Ljava/lang/String;
  .registers 3
    if-nez p1, :L0
  .line 354
    const-string p0, "null"
    return-object p0
  :L0
    const/16 v0, 32
    if-ne p0, v0, :L1
  .line 355
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->object2String(Ljava/lang/Object;I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
    const/16 v0, 48
    if-ne p0, v0, :L2
  .line 356
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->object2String(Ljava/lang/Object;I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 357
    invoke-static { p1 }, Lcom/blankj/utilcode/util/LogUtils;->formatObject(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static formatObject(Ljava/lang/Object;)Ljava/lang/String;
  .registers 3
    if-nez p0, :L0
  .line 361
    const-string p0, "null"
    return-object p0
  :L0
  .line 362
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->I_FORMATTER_MAP:Landroidx/collection/SimpleArrayMap;
    invoke-virtual { v0 }, Landroidx/collection/SimpleArrayMap;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  .line 363
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils;->getClassFromObject(Ljava/lang/Object;)Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/LogUtils$IFormatter;
    if-eqz v0, :L1
  .line 366
    invoke-virtual { v0, p0 }, Lcom/blankj/utilcode/util/LogUtils$IFormatter;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 369
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->object2String(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getClassFromObject(Ljava/lang/Object;)Ljava/lang/Class;
  .catch Ljava/lang/ClassNotFoundException; { :L8 .. :L9 } :L10
  .registers 4
  .line 1200
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
  .line 1201
    invoke-virtual { p0 }, Ljava/lang/Class;->isAnonymousClass()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Ljava/lang/Class;->isSynthetic()Z
    move-result v0
    if-eqz v0, :L11
  :L0
  .line 1202
    invoke-virtual { p0 }, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;
    move-result-object v0
  .line 1204
    array-length v1, v0
    const/4 v2, 1
    if-ne v1, v2, :L3
    const/4 v1, 0
  .line 1205
    aget-object v0, v0, v1
  :L1
  .line 1206
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;
    if-eqz v1, :L2
  .line 1207
    check-cast v0, Ljava/lang/reflect/ParameterizedType;
    invoke-interface { v0 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object v0
    goto :L1
  :L2
  .line 1209
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L3
  .line 1211
    invoke-virtual { p0 }, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;
    move-result-object v0
  :L4
  .line 1212
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;
    if-eqz v1, :L5
  .line 1213
    check-cast v0, Ljava/lang/reflect/ParameterizedType;
    invoke-interface { v0 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object v0
    goto :L4
  :L5
  .line 1215
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  :L6
  .line 1218
    const-string v1, "class "
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L7
    const/4 v1, 6
  .line 1219
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    goto :L8
  :L7
  .line 1220
    const-string v1, "interface "
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L8
    const/16 v1, 10
  .line 1221
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L8
  .line 1224
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
  :L9
    return-object p0
  :L10
    move-exception v0
  .line 1226
    invoke-virtual { v0 }, Ljava/lang/ClassNotFoundException;->printStackTrace()V
  :L11
    return-object p0
.end method

.method public static getConfig()Lcom/blankj/utilcode/util/LogUtils$Config;
  .registers 1
  .line 113
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    return-object v0
.end method

.method public static getCurrentLogFilePath()Ljava/lang/String;
  .registers 1
  .line 234
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils;->getCurrentLogFilePath(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static getCurrentLogFilePath(Ljava/util/Date;)Ljava/lang/String;
  .registers 4
  .line 521
    invoke-static { }, Lcom/blankj/utilcode/util/LogUtils;->getSdf()Ljava/text/SimpleDateFormat;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p0
    const/4 v0, 0
    const/16 v1, 10
  .line 522
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  .line 523
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v1, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getDir()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getFilePrefix()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "_"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
  .line 525
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getProcessName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getFileExtension()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getFileName(Ljava/lang/StackTraceElement;)Ljava/lang/String;
  .registers 3
  .line 314
    invoke-virtual { p0 }, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 318
    invoke-virtual { p0 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object p0
  .line 319
    const-string v0, "\\."
    invoke-virtual { p0, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  .line 320
    array-length v1, v0
    if-lez v1, :L1
  .line 321
    array-length p0, v0
    add-int/lit8 p0, p0, -1
    aget-object p0, v0, p0
  :L1
    const/16 v0, 36
  .line 323
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L2
    const/4 v1, 0
  .line 325
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  :L2
  .line 327
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, ".java"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getLogFiles()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 238
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getDir()Ljava/lang/String;
    move-result-object v0
  .line 239
    new-instance v1, Ljava/io/File;
    invoke-direct { v1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 240
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    return-object v0
  :L0
  .line 241
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$2;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/LogUtils$2;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;
    move-result-object v0
  .line 247
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 248
    invoke-static { v1, v0 }, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    return-object v1
.end method

.method private static getSdf()Ljava/text/SimpleDateFormat;
  .registers 3
  .line 530
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->simpleDateFormat:Ljava/text/SimpleDateFormat;
    if-nez v0, :L0
  .line 531
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy_MM_dd HH:mm:ss.SSS "
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    sput-object v0, Lcom/blankj/utilcode/util/LogUtils;->simpleDateFormat:Ljava/text/SimpleDateFormat;
  :L0
  .line 533
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->simpleDateFormat:Ljava/text/SimpleDateFormat;
    return-object v0
.end method

.method private static getTypeClassFromParadigm(Lcom/blankj/utilcode/util/LogUtils$IFormatter;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/LogUtils$IFormatter<",
      "TT;>;)",
      "Ljava/lang/Class;"
    }
  .end annotation
  .catch Ljava/lang/ClassNotFoundException; { :L5 .. :L6 } :L7
  .registers 5
  .line 1174
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;
    move-result-object v0
  .line 1176
    array-length v1, v0
    const/4 v2, 1
    const/4 v3, 0
    if-ne v1, v2, :L0
  .line 1177
    aget-object p0, v0, v3
    goto :L1
  :L0
  .line 1179
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;
    move-result-object p0
  :L1
  .line 1181
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    aget-object p0, p0, v3
  :L2
  .line 1182
    instance-of v0, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz v0, :L3
  .line 1183
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object p0
    goto :L2
  :L3
  .line 1185
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
  .line 1186
    const-string v0, "class "
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L4
    const/4 v0, 6
  .line 1187
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    goto :L5
  :L4
  .line 1188
    const-string v0, "interface "
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L5
    const/16 v0, 10
  .line 1189
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  :L5
  .line 1192
    invoke-static { p0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
  :L6
    return-object p0
  :L7
    move-exception p0
  .line 1194
    invoke-virtual { p0 }, Ljava/lang/ClassNotFoundException;->printStackTrace()V
    const/4 p0, 0
    return-object p0
.end method

.method public static varargs i([Ljava/lang/Object;)V
  .registers 3
  .line 133
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 4
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs iTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 4
  .line 137
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method private static input2File(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 607
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$800(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/LogUtils$IFileWriter;
    move-result-object v1
    if-nez v1, :L0
    const/4 v1, 1
  .line 608
    invoke-static { p0, p1, v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->writeFileFromString(Ljava/lang/String;Ljava/lang/String;Z)Z
    goto :L1
  :L0
  .line 610
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$800(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/LogUtils$IFileWriter;
    move-result-object v1
    invoke-interface { v1, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils$IFileWriter;->write(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 612
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$900(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/LogUtils$OnFileOutputListener;
    move-result-object v1
    if-eqz v1, :L2
  .line 613
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$900(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/LogUtils$OnFileOutputListener;
    move-result-object v0
    invoke-interface { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils$OnFileOutputListener;->onFileOutput(Ljava/lang/String;Ljava/lang/String;)V
  :L2
    return-void
.end method

.method private static isMatchLogFileName(Ljava/lang/String;)Z
  .registers 3
  .line 589
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "^"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v1, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getFilePrefix()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "_[0-9]{4}_[0-9]{2}_[0-9]{2}_.*$"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static json(ILjava/lang/Object;)V
  .registers 3
    or-int/lit8 p0, p0, 32
  .line 185
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static json(ILjava/lang/String;Ljava/lang/Object;)V
  .registers 3
    or-int/lit8 p0, p0, 32
  .line 193
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static json(Ljava/lang/Object;)V
  .registers 3
  .line 181
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/16 v1, 35
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static json(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 3
    const/16 v0, 35
  .line 189
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs log(ILjava/lang/String;[Ljava/lang/Object;)V
  .registers 8
  .line 213
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogSwitch()Z
    move-result v1
    if-nez v1, :L0
    goto :L5
  :L0
    and-int/lit8 v1, p0, 15
    and-int/lit16 p0, p0, 240
  .line 215
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLog2ConsoleSwitch()Z
    move-result v2
    const/16 v3, 16
    if-nez v2, :L1
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLog2FileSwitch()Z
    move-result v2
    if-nez v2, :L1
    if-ne p0, v3, :L5
  :L1
  .line 216
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$100(Lcom/blankj/utilcode/util/LogUtils$Config;)I
    move-result v2
    if-ge v1, v2, :L2
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$200(Lcom/blankj/utilcode/util/LogUtils$Config;)I
    move-result v2
    if-ge v1, v2, :L2
    goto :L5
  :L2
  .line 217
    invoke-static { p1 }, Lcom/blankj/utilcode/util/LogUtils;->processTagAndHead(Ljava/lang/String;)Lcom/blankj/utilcode/util/LogUtils$TagHead;
    move-result-object p1
  .line 218
    invoke-static { p0, p2 }, Lcom/blankj/utilcode/util/LogUtils;->processBody(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p2
  .line 219
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLog2ConsoleSwitch()Z
    move-result v2
    if-eqz v2, :L3
    if-eq p0, v3, :L3
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$100(Lcom/blankj/utilcode/util/LogUtils$Config;)I
    move-result v2
    if-lt v1, v2, :L3
  .line 220
    iget-object v2, p1, Lcom/blankj/utilcode/util/LogUtils$TagHead;->tag:Ljava/lang/String;
    iget-object v4, p1, Lcom/blankj/utilcode/util/LogUtils$TagHead;->consoleHead:[Ljava/lang/String;
    invoke-static { v1, v2, v4, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 222
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLog2FileSwitch()Z
    move-result v2
    if-nez v2, :L4
    if-ne p0, v3, :L5
  :L4
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$200(Lcom/blankj/utilcode/util/LogUtils$Config;)I
    move-result p0
    if-lt v1, p0, :L5
  .line 223
    sget-object p0, Lcom/blankj/utilcode/util/LogUtils;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$1;
    invoke-direct { v0, v1, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils$1;-><init>(ILcom/blankj/utilcode/util/LogUtils$TagHead;Ljava/lang/String;)V
    invoke-interface { p0, v0 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L5
    return-void
.end method

.method private static print2Console(ILjava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 495
    invoke-static { p0, p1, p2 }, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I
  .line 496
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$600(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/LogUtils$OnConsoleOutputListener;
    move-result-object v1
    if-eqz v1, :L0
  .line 497
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$600(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/LogUtils$OnConsoleOutputListener;
    move-result-object v0
    invoke-interface { v0, p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils$OnConsoleOutputListener;->onConsoleOutput(ILjava/lang/String;Ljava/lang/String;)V
  :L0
    return-void
.end method

.method private static print2Console(ILjava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 376
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isSingleTagSwitch()Z
    move-result v0
    if-eqz v0, :L0
  .line 377
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/LogUtils;->processSingleTagMsg(ILjava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->printSingleTagMsg(ILjava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
    const/4 v0, 1
  .line 379
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->printBorder(ILjava/lang/String;Z)V
  .line 380
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->printHead(ILjava/lang/String;[Ljava/lang/String;)V
  .line 381
    invoke-static { p0, p1, p3 }, Lcom/blankj/utilcode/util/LogUtils;->printMsg(ILjava/lang/String;Ljava/lang/String;)V
    const/4 p2, 0
  .line 382
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->printBorder(ILjava/lang/String;Z)V
    return-void
.end method

.method private static print2File(ILjava/lang/String;Ljava/lang/String;)V
  .registers 7
  .line 502
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
  .line 503
    invoke-static { }, Lcom/blankj/utilcode/util/LogUtils;->getSdf()Ljava/text/SimpleDateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    const/16 v3, 10
  .line 504
    invoke-virtual { v1, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
  .line 505
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils;->getCurrentLogFilePath(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  .line 506
    invoke-static { v0, v2 }, Lcom/blankj/utilcode/util/LogUtils;->createOrExistsFile(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L0
  .line 507
    new-instance p0, Ljava/lang/StringBuilder;
    const-string p1, "create "
    invoke-direct { p0, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, " failed!"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string p1, "LogUtils"
    invoke-static { p1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
    const/16 v2, 11
  .line 510
    invoke-virtual { v1, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
  .line 511
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v2, Lcom/blankj/utilcode/util/LogUtils;->T:[C
    add-int/lit8 p0, p0, -2
    aget-char p0, v2, p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, "/"
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sget-object p1, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  .line 517
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->input2File(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static printBorder(ILjava/lang/String;Z)V
  .registers 4
  .line 387
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result v0
    if-eqz v0, :L2
    if-eqz p2, :L0
  .line 388
    const-string/jumbo p2, "\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    goto :L1
  :L0
    const-string/jumbo p2, "\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
  :L1
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
  :L2
    return-void
.end method

.method private static printDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 602
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$700(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/UtilsBridge$FileHead;
    move-result-object v1
    const-string v2, "Date of Log"
    invoke-virtual { v1, v2, p1 }, Lcom/blankj/utilcode/util/UtilsBridge$FileHead;->addFirst(Ljava/lang/String;Ljava/lang/String;)V
  .line 603
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$700(Lcom/blankj/utilcode/util/LogUtils$Config;)Lcom/blankj/utilcode/util/UtilsBridge$FileHead;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsBridge$FileHead;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->input2File(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static printHead(ILjava/lang/String;[Ljava/lang/String;)V
  .registers 8
    if-eqz p2, :L3
  .line 394
    array-length v0, p2
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
    aget-object v2, p2, v1
  .line 395
    sget-object v3, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v3 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result v3
    if-eqz v3, :L1
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "\u2502 "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  :L1
    invoke-static { p0, p1, v2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 397
    sget-object p2, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { p2 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result p2
    if-eqz p2, :L3
    const-string/jumbo p2, "\u251c\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method private static printMsg(ILjava/lang/String;Ljava/lang/String;)V
  .registers 8
  .line 402
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v0
  .line 403
    div-int/lit16 v1, v0, 1100
    if-lez v1, :L3
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v2, v1, :L1
    add-int/lit16 v4, v3, 1100
  .line 407
    invoke-virtual { p2, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { p0, p1, v3 }, Lcom/blankj/utilcode/util/LogUtils;->printSubMsg(ILjava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v2, v2, 1
    move v3, v4
    goto :L0
  :L1
    if-eq v3, v0, :L2
  .line 411
    invoke-virtual { p2, v3, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->printSubMsg(ILjava/lang/String;Ljava/lang/String;)V
  :L2
    return-void
  :L3
  .line 414
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->printSubMsg(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static printSingleTagMsg(ILjava/lang/String;Ljava/lang/String;)V
  .registers 13
  .line 461
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v0
  .line 462
    sget-object v1, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result v2
    const-string/jumbo v3, "\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    const/16 v4, 1100
    if-eqz v2, :L0
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v2
    sub-int v2, v0, v2
    div-int/2addr v2, v4
    goto :L1
  :L0
    div-int/lit16 v2, v0, 1100
  :L1
    if-lez v2, :L8
  .line 464
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result v1
    const/4 v5, 0
    const-string v6, " "
    const/4 v7, 1
    if-eqz v1, :L4
  .line 465
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, v5, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v5, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, p1, v1 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
  :L2
  .line 467
    const-string/jumbo v1, "\u2502 "
    const-string/jumbo v5, "\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    if-ge v7, v2, :L3
  .line 468
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v9, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    add-int/lit16 v5, v4, 1100
  .line 469
    invoke-virtual { p2, v4, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 468
    invoke-static { p0, p1, v1 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v7, v7, 1
    move v4, v5
    goto :L2
  :L3
  .line 473
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v2
    sub-int v2, v0, v2
    if-eq v4, v2, :L7
  .line 474
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 475
    invoke-virtual { p2, v4, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  .line 474
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    return-void
  :L4
  .line 478
    invoke-virtual { p2, v5, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, p1, v1 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
  :L5
    if-ge v7, v2, :L6
  .line 481
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    add-int/lit16 v3, v4, 1100
  .line 482
    invoke-virtual { p2, v4, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 481
    invoke-static { p0, p1, v1 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v7, v7, 1
    move v4, v3
    goto :L5
  :L6
    if-eq v4, v0, :L7
  .line 486
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v2, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p2, v4, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
  :L7
    return-void
  :L8
  .line 490
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static printSubMsg(ILjava/lang/String;Ljava/lang/String;)V
  .registers 8
  .line 419
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result v0
    if-nez v0, :L0
  .line 420
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
  .line 424
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p2, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p2
  .line 425
    array-length v0, p2
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
    aget-object v2, p2, v1
  .line 426
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "\u2502 "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { p0, p1, v2 }, Lcom/blankj/utilcode/util/LogUtils;->print2Console(ILjava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    return-void
.end method

.method private static varargs processBody(I[Ljava/lang/Object;)Ljava/lang/String;
  .registers 7
    if-eqz p1, :L3
  .line 333
    array-length v0, p1
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L0
  .line 334
    aget-object p1, p1, v1
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->formatObject(ILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    goto :L4
  :L0
  .line 336
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 337
    array-length v0, p1
  :L1
    if-ge v1, v0, :L2
  .line 338
    aget-object v2, p1, v1
  .line 339
    const-string v3, "args["
    invoke-virtual { p0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 341
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "] = "
  .line 342
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 344
    invoke-static { v2 }, Lcom/blankj/utilcode/util/LogUtils;->formatObject(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    sget-object v3, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
  .line 345
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 347
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L4
  :L3
  .line 332
    const-string p0, "null"
  :L4
  .line 350
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p1
    if-nez p1, :L5
    const-string p0, "log nothing"
  :L5
    return-object p0
.end method

.method private static processSingleTagMsg(ILjava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 9
  .line 434
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 435
    sget-object p1, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogBorderSwitch()Z
    move-result p1
    const-string v0, " "
    const/4 v1, 0
    if-eqz p1, :L5
  .line 436
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 437
    const-string/jumbo p1, "\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 438
    const-string/jumbo p1, "\u2502 "
    if-eqz p2, :L2
  .line 439
    array-length v0, p2
    move v2, v1
  :L0
    if-ge v2, v0, :L1
    aget-object v3, p2, v2
  .line 440
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    sget-object v4, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 442
    const-string/jumbo p2, "\u251c\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
  .line 444
    sget-object p2, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p3, p2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p2
    array-length p3, p2
  :L3
    if-ge v1, p3, :L4
    aget-object v0, p2, v1
  .line 445
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v2, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
  .line 447
    const-string/jumbo p1, "\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L8
  :L5
    if-eqz p2, :L7
  .line 450
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 451
    array-length p1, p2
  :L6
    if-ge v1, p1, :L7
    aget-object v0, p2, v1
  .line 452
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v2, Lcom/blankj/utilcode/util/LogUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 1
    goto :L6
  :L7
  .line 455
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L8
  .line 457
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static processTagAndHead(Ljava/lang/String;)Lcom/blankj/utilcode/util/LogUtils$TagHead;
  .registers 13
  .line 253
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$500(Lcom/blankj/utilcode/util/LogUtils$Config;)Z
    move-result v1
    const-string v2, ": "
    const/4 v3, 0
    if-nez v1, :L0
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogHeadSwitch()Z
    move-result v1
    if-nez v1, :L0
  .line 254
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object p0
    goto/16 :L9
  :L0
  .line 256
    new-instance v1, Ljava/lang/Throwable;
    invoke-direct { v1 }, Ljava/lang/Throwable;-><init>()V
    invoke-virtual { v1 }, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v1
  .line 257
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getStackOffset()I
    move-result v4
    const/4 v5, 3
    add-int/2addr v4, v5
  .line 258
    array-length v6, v1
    const/4 v7, -1
    const/16 v8, 46
    const/4 v9, 0
    if-lt v4, v6, :L3
  .line 259
    aget-object v1, v1, v5
  .line 260
    invoke-static { v1 }, Lcom/blankj/utilcode/util/LogUtils;->getFileName(Ljava/lang/StackTraceElement;)Ljava/lang/String;
    move-result-object v1
  .line 261
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$500(Lcom/blankj/utilcode/util/LogUtils$Config;)Z
    move-result v0
    if-eqz v0, :L2
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
  .line 262
    invoke-virtual { v1, v8 }, Ljava/lang/String;->indexOf(I)I
    move-result p0
    if-ne p0, v7, :L1
    move-object p0, v1
    goto :L2
  :L1
  .line 263
    invoke-virtual { v1, v9, p0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  :L2
  .line 265
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$TagHead;
    invoke-direct { v0, p0, v3, v2 }, Lcom/blankj/utilcode/util/LogUtils$TagHead;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L3
  .line 267
    aget-object v5, v1, v4
  .line 268
    invoke-static { v5 }, Lcom/blankj/utilcode/util/LogUtils;->getFileName(Ljava/lang/StackTraceElement;)Ljava/lang/String;
    move-result-object v6
  .line 269
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->access$500(Lcom/blankj/utilcode/util/LogUtils$Config;)Z
    move-result v10
    if-eqz v10, :L5
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L5
  .line 270
    invoke-virtual { v6, v8 }, Ljava/lang/String;->indexOf(I)I
    move-result p0
    if-ne p0, v7, :L4
    move-object p0, v6
    goto :L5
  :L4
  .line 271
    invoke-virtual { v6, v9, p0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  :L5
  .line 273
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->isLogHeadSwitch()Z
    move-result v7
    if-eqz v7, :L9
  .line 274
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v2
  .line 275
    new-instance v3, Ljava/util/Formatter;
    invoke-direct { v3 }, Ljava/util/Formatter;-><init>()V
  .line 278
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object v7
  .line 279
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;
    move-result-object v8
  .line 281
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getLineNumber()I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v2, v7, v8, v6, v5 }, [Ljava/lang/Object;
    move-result-object v5
  .line 276
    const-string v6, "%s, %s.%s(%s:%d)"
    invoke-virtual { v3, v6, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move-result-object v3
  .line 282
    invoke-virtual { v3 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object v3
  .line 283
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, " ["
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "]: "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
  .line 284
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getStackDeep()I
    move-result v6
    const/4 v7, 1
    if-gt v6, v7, :L6
  .line 285
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$TagHead;
    new-array v1, v7, [Ljava/lang/String;
    aput-object v3, v1, v9
    invoke-direct { v0, p0, v1, v5 }, Lcom/blankj/utilcode/util/LogUtils$TagHead;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L6
  .line 289
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getStackDeep()I
    move-result v0
    array-length v6, v1
    sub-int/2addr v6, v4
  .line 288
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(II)I
    move-result v0
    new-array v6, v0, [Ljava/lang/String;
  .line 292
    aput-object v3, v6, v9
  .line 293
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, 2
  .line 294
    new-instance v3, Ljava/util/Formatter;
    invoke-direct { v3 }, Ljava/util/Formatter;-><init>()V
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "%"
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v8, "s"
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v8, ""
    filled-new-array { v8 }, [Ljava/lang/Object;
    move-result-object v8
    invoke-virtual { v3, v2, v8 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object v2
  :L7
    if-ge v7, v0, :L8
    add-int v3, v7, v4
  .line 296
    aget-object v3, v1, v3
  .line 297
    new-instance v8, Ljava/util/Formatter;
    invoke-direct { v8 }, Ljava/util/Formatter;-><init>()V
  .line 300
    invoke-virtual { v3 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object v9
  .line 301
    invoke-virtual { v3 }, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;
    move-result-object v10
  .line 302
    invoke-static { v3 }, Lcom/blankj/utilcode/util/LogUtils;->getFileName(Ljava/lang/StackTraceElement;)Ljava/lang/String;
    move-result-object v11
  .line 303
    invoke-virtual { v3 }, Ljava/lang/StackTraceElement;->getLineNumber()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v2, v9, v10, v11, v3 }, [Ljava/lang/Object;
    move-result-object v3
  .line 298
    const-string v9, "%s%s.%s(%s:%d)"
    invoke-virtual { v8, v9, v3 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move-result-object v3
  .line 304
    invoke-virtual { v3 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object v3
    aput-object v3, v6, v7
    add-int/lit8 v7, v7, 1
    goto :L7
  :L8
  .line 306
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$TagHead;
    invoke-direct { v0, p0, v6, v5 }, Lcom/blankj/utilcode/util/LogUtils$TagHead;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L9
  .line 310
    new-instance v0, Lcom/blankj/utilcode/util/LogUtils$TagHead;
    invoke-direct { v0, p0, v3, v2 }, Lcom/blankj/utilcode/util/LogUtils$TagHead;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method

.method public static varargs v([Ljava/lang/Object;)V
  .registers 3
  .line 117
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 2
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs vTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 2
  .line 121
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs w([Ljava/lang/Object;)V
  .registers 3
  .line 141
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 5
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs wTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 5
  .line 145
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static xml(ILjava/lang/String;)V
  .registers 3
    or-int/lit8 p0, p0, 48
  .line 201
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static xml(ILjava/lang/String;Ljava/lang/String;)V
  .registers 3
    or-int/lit8 p0, p0, 48
  .line 209
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static xml(Ljava/lang/String;)V
  .registers 3
  .line 197
    sget-object v0, Lcom/blankj/utilcode/util/LogUtils;->CONFIG:Lcom/blankj/utilcode/util/LogUtils$Config;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/LogUtils$Config;->getGlobalTag()Ljava/lang/String;
    move-result-object v0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/16 v1, 51
    invoke-static { v1, v0, p0 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static xml(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
    const/16 v0, 51
  .line 205
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/LogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method
