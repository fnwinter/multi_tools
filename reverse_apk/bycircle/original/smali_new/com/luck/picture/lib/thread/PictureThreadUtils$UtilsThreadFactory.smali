.class final Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
.super Ljava/util/concurrent/atomic/AtomicLong;
.implements Ljava/util/concurrent/ThreadFactory;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "UtilsThreadFactory"
.end annotation

.field private final static POOL_NUMBER:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final static serialVersionUID:J = -9209200509960368598L

.field private final isDaemon:Z

.field private final namePrefix:Ljava/lang/String;

.field private final priority:I

.method static constructor <clinit>()V
  .registers 2
  .line 1108
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V
    sput-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->POOL_NUMBER:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void
.end method

.method constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 1115
    invoke-direct { p0, p1, p2, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;IZ)V
    return-void
.end method

.method constructor <init>(Ljava/lang/String;IZ)V
  .registers 5
  .line 1118
    invoke-direct { p0 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
  .line 1119
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "-pool-"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->POOL_NUMBER:Ljava/util/concurrent/atomic/AtomicInteger;
  .line 1120
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "-thread-"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->namePrefix:Ljava/lang/String;
  .line 1122
    iput p2, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->priority:I
  .line 1123
    iput-boolean p3, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->isDaemon:Z
    return-void
.end method

.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
  .registers 6
  .line 1128
    new-instance v0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory$1;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->namePrefix:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->getAndIncrement()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, p0, p1, v1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory$1;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;Ljava/lang/Runnable;Ljava/lang/String;)V
  .line 1138
    iget-boolean p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->isDaemon:Z
    invoke-virtual { v0, p1 }, Ljava/lang/Thread;->setDaemon(Z)V
  .line 1139
    new-instance p1, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory$2;
    invoke-direct { p1, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory$2;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;)V
    invoke-virtual { v0, p1 }, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
  .line 1145
    iget p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->priority:I
    invoke-virtual { v0, p1 }, Ljava/lang/Thread;->setPriority(I)V
    return-object v0
.end method
