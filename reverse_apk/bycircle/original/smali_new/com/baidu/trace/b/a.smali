.class public final Lcom/baidu/trace/b/a;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/b/a$a;,
    Lcom/baidu/trace/b/a$c;,
    Lcom/baidu/trace/b/a$b;,
    Lcom/baidu/trace/b/a$d;
  }
.end annotation

.field public static a:Ljava/util/concurrent/ExecutorService;

.field public static b:Lcom/baidu/trace/model/ProtocolType;

.field private final static c:Ljava/util/regex/Pattern;

.field private static d:Lcom/baidu/trace/b/a$a;

.field private static e:Lcom/baidu/trace/b/a$b;

.field private static f:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/content/Context;",
      ">;"
    }
  .end annotation
.end field

.field private static g:Z

.field private static h:I

.field private static i:I

.field private static j:J

.method static bridge synthetic \u002d$$Nest$sfgetd()Lcom/baidu/trace/b/a$a;
  .registers 1
    sget-object v0, Lcom/baidu/trace/b/a;->d:Lcom/baidu/trace/b/a$a;
    return-object v0
.end method

.method static bridge synthetic \u002d$$Nest$sfgete()Lcom/baidu/trace/b/a$b;
  .registers 1
    sget-object v0, Lcom/baidu/trace/b/a;->e:Lcom/baidu/trace/b/a$b;
    return-object v0
.end method

.method static bridge synthetic \u002d$$Nest$sfgetf()Ljava/lang/ref/WeakReference;
  .registers 1
    sget-object v0, Lcom/baidu/trace/b/a;->f:Ljava/lang/ref/WeakReference;
    return-object v0
.end method

.method static bridge synthetic \u002d$$Nest$sma(Ljava/io/InputStream;)Ljava/lang/String;
  .registers 1
    invoke-static { p0 }, Lcom/baidu/trace/b/a;->a(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$smb(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
    invoke-static { p0 }, Lcom/baidu/trace/b/a;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static constructor <clinit>()V
  .registers 2
    const-string v0, "[0-9A-Fa-f]{4}"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/b/a;->c:Ljava/util/regex/Pattern;
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/b/a;->d:Lcom/baidu/trace/b/a$a;
    sput-object v0, Lcom/baidu/trace/b/a;->e:Lcom/baidu/trace/b/a$b;
    sput-object v0, Lcom/baidu/trace/b/a;->f:Ljava/lang/ref/WeakReference;
    const/4 v1, 0
    sput-boolean v1, Lcom/baidu/trace/b/a;->g:Z
    sput-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    sget-object v0, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
    sput-object v0, Lcom/baidu/trace/b/a;->b:Lcom/baidu/trace/model/ProtocolType;
    const/4 v0, 5
    sput v0, Lcom/baidu/trace/b/a;->h:I
    const v0, 2147483647
    sput v0, Lcom/baidu/trace/b/a;->i:I
    const-wide/16 v0, 60
    sput-wide v0, Lcom/baidu/trace/b/a;->j:J
    return-void
.end method

.method private static a(Ljava/io/InputStream;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L11
  .catchall { :L1 .. :L2 } :L6
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L14
  .catchall { :L3 .. :L4 } :L5
  .catch Ljava/io/IOException; { :L7 .. :L8 } :L10
  .catchall { :L7 .. :L8 } :L9
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L14
  .catchall { :L11 .. :L12 } :L13
  .registers 3
    if-nez p0, :L0
    const-string p0, ""
    return-object p0
  :L0
    new-instance v0, Ljava/io/BufferedReader;
    new-instance v1, Ljava/io/InputStreamReader;
    invoke-direct { v1, p0 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { v0, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    new-instance p0, Ljava/lang/StringBuffer;
    invoke-direct { p0 }, Ljava/lang/StringBuffer;-><init>()V
  :L1
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L3
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L2
    goto :L1
  :L3
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L4
    goto :L14
  :L5
    move-exception p0
    throw p0
  :L6
    move-exception p0
  :L7
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L8
    goto :L10
  :L9
    move-exception p0
    throw p0
  :L10
    throw p0
  :L11
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L12
    goto :L14
  :L13
    move-exception p0
    throw p0
  :L14
    invoke-virtual { p0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/trace/b/a;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
    const-string v0, "data"
  :L0
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L2
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/b/f;->c(Ljava/lang/String;)[B
    move-result-object v0
    new-instance v1, Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidu/trace/TraceJniInterface;->getClearData([B)[B
    move-result-object v0
    const-string v2, "UTF-8"
    invoke-direct { v1, v0, v2 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L1
    return-object v1
  :L2
    return-object p0
.end method

.method public static declared-synchronized a()V
  .catchall { :L0 .. :L2 } :L7
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L4
  .catchall { :L3 .. :L4 } :L7
  .catchall { :L4 .. :L5 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 3
    const-class v0, Lcom/baidu/trace/b/a;
    monitor-enter v0
  :L0
    sget-object v1, Lcom/baidu/trace/b/a;->f:Ljava/lang/ref/WeakReference;
    const/4 v2, 0
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->clear()V
    sput-object v2, Lcom/baidu/trace/b/a;->f:Ljava/lang/ref/WeakReference;
  :L1
    sget-boolean v1, Lcom/baidu/trace/b/a;->g:Z
    if-eqz v1, :L6
    sget-object v1, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
  :L2
    if-nez v1, :L3
    goto :L6
  :L3
    invoke-interface { v1 }, Ljava/util/concurrent/ExecutorService;->isShutdown()Z
    move-result v1
    if-nez v1, :L4
    sget-object v1, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v1 }, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
  :L4
    sput-object v2, Lcom/baidu/trace/b/a;->d:Lcom/baidu/trace/b/a$a;
    sput-object v2, Lcom/baidu/trace/b/a;->e:Lcom/baidu/trace/b/a$b;
    sput-object v2, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    const/4 v1, 0
    sput-boolean v1, Lcom/baidu/trace/b/a;->g:Z
  :L5
    monitor-exit v0
    return-void
  :L6
    monitor-exit v0
    return-void
  :L7
    move-exception v1
  :L8
    monitor-exit v0
  :L9
    throw v1
.end method

.method public static declared-synchronized a(Landroid/content/Context;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L7
  .catchall { :L3 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 11
    const-class v1, Lcom/baidu/trace/b/a;
    monitor-enter v1
  :L0
    sget-object v0, Lcom/baidu/trace/b/a;->f:Ljava/lang/ref/WeakReference;
    if-nez v0, :L1
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/baidu/trace/b/a;->f:Ljava/lang/ref/WeakReference;
  :L1
    sget-boolean p0, Lcom/baidu/trace/b/a;->g:Z
    if-eqz p0, :L3
    sget-object p0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
  :L2
    if-eqz p0, :L3
    monitor-exit v1
    return-void
  :L3
    new-instance p0, Lcom/baidu/trace/b/a$a;
    invoke-direct { p0 }, Lcom/baidu/trace/b/a$a;-><init>()V
    sput-object p0, Lcom/baidu/trace/b/a;->d:Lcom/baidu/trace/b/a$a;
    new-instance p0, Lcom/baidu/trace/b/a$b;
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/baidu/trace/b/a$b;-><init>(Lcom/baidu/trace/b/a-IA;)V
    sput-object p0, Lcom/baidu/trace/b/a;->e:Lcom/baidu/trace/b/a$b;
    const-class p0, Lcom/baidu/trace/LBSTraceService;
    const-string p0, "LBSTraceService"
    invoke-virtual { p1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L4
    invoke-static { }, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    goto :L5
  :L4
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;
    sget v3, Lcom/baidu/trace/b/a;->h:I
    sget v4, Lcom/baidu/trace/b/a;->i:I
    sget-wide v5, Lcom/baidu/trace/b/a;->j:J
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;
    invoke-direct { v8 }, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V
    invoke-direct/range { v2 .. v8 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V
    sput-object v2, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
  :L5
    const/4 p0, 1
    sput-boolean p0, Lcom/baidu/trace/b/a;->g:Z
  :L6
    monitor-exit v1
    return-void
  :L7
    move-exception v0
    move-object p0, v0
  :L8
    monitor-exit v1
  :L9
    throw p0
.end method

.method public static a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
  .registers 8
    new-instance v0, Lcom/baidu/trace/b/a$d;
    invoke-direct { v0 }, Lcom/baidu/trace/b/a$d;-><init>()V
    iput p1, v0, Lcom/baidu/trace/b/a$d;->a:I
    iput p4, v0, Lcom/baidu/trace/b/a$d;->b:I
    iput-object p2, v0, Lcom/baidu/trace/b/a$d;->c:Ljava/lang/String;
    iput-object p3, v0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    iput-object p5, v0, Lcom/baidu/trace/b/a$d;->e:Ljava/lang/String;
    iput-object p0, v0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    iput-object p6, v0, Lcom/baidu/trace/b/a$d;->g:Ljava/lang/Object;
    sget-object p0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-eqz p0, :L0
    invoke-interface { p0 }, Ljava/util/concurrent/ExecutorService;->isShutdown()Z
    move-result p0
    if-nez p0, :L0
    sget-object p0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    invoke-interface { p0, v0 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L0
    return-void
.end method

.method public static declared-synchronized a(IIJ)Z
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 7
    const-class v0, Lcom/baidu/trace/b/a;
    monitor-enter v0
    if-ltz p0, :L6
    if-lez p1, :L6
    if-lt p1, p0, :L6
    const-wide/16 v1, 0
    cmp-long v1, p2, v1
    if-gez v1, :L0
    goto :L6
  :L0
    sget-object v1, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    instance-of v2, v1, Ljava/util/concurrent/ThreadPoolExecutor;
    if-eqz v2, :L1
    check-cast v1, Ljava/util/concurrent/ThreadPoolExecutor;
    invoke-virtual { v1, p0 }, Ljava/util/concurrent/ThreadPoolExecutor;->setCorePoolSize(I)V
    invoke-virtual { v1, p1 }, Ljava/util/concurrent/ThreadPoolExecutor;->setMaximumPoolSize(I)V
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v1, p2, p3, p0 }, Ljava/util/concurrent/ThreadPoolExecutor;->setKeepAliveTime(JLjava/util/concurrent/TimeUnit;)V
    goto :L2
  :L1
    sput p0, Lcom/baidu/trace/b/a;->h:I
    sput p1, Lcom/baidu/trace/b/a;->i:I
    sput-wide p2, Lcom/baidu/trace/b/a;->j:J
  :L2
    monitor-exit v0
    const/4 p0, 1
    return p0
  :L3
    move-exception p0
  :L4
    monitor-exit v0
  :L5
    throw p0
  :L6
    monitor-exit v0
    const/4 p0, 0
    return p0
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
  .registers 9
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L5
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v4, 92
    if-ne v3, v4, :L3
    add-int/lit8 v4, v1, -1
    if-ge v2, v4, :L3
    add-int/lit8 v4, v2, 1
    invoke-virtual { p0, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    const/16 v6, 117
    if-ne v5, v6, :L2
    add-int/lit8 v6, v1, -5
    if-gt v4, v6, :L2
    add-int/lit8 v6, v2, 2
    add-int/lit8 v7, v2, 6
    invoke-virtual { p0, v6, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    sget-object v7, Lcom/baidu/trace/b/a;->c:Ljava/util/regex/Pattern;
    invoke-virtual { v7, v6 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/util/regex/Matcher;->find()Z
    move-result v7
    if-eqz v7, :L2
    const/16 v3, 16
    invoke-static { v6, v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v3
    int-to-char v3, v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 5
    goto :L4
  :L2
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move v2, v4
    goto :L4
  :L3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L5
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
