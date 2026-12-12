.class public final Lcom/bumptech/glide/disklrucache/DiskLruCache;
.super Ljava/lang/Object;
.implements Ljava/io/Closeable;
.source "DiskLruCache.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/disklrucache/DiskLruCache$DiskLruCacheThreadFactory;,
    Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;,
    Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;,
    Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;
  }
.end annotation

.field final static ANY_SEQUENCE_NUMBER:J = -1L

.field private final static CLEAN:Ljava/lang/String; = "CLEAN"

.field private final static DIRTY:Ljava/lang/String; = "DIRTY"

.field final static JOURNAL_FILE:Ljava/lang/String; = "journal"

.field final static JOURNAL_FILE_BACKUP:Ljava/lang/String; = "journal.bkp"

.field final static JOURNAL_FILE_TEMP:Ljava/lang/String; = "journal.tmp"

.field final static MAGIC:Ljava/lang/String; = "libcore.io.DiskLruCache"

.field private final static READ:Ljava/lang/String; = "READ"

.field private final static REMOVE:Ljava/lang/String; = "REMOVE"

.field final static VERSION_1:Ljava/lang/String; = "1"

.field private final appVersion:I

.field private final cleanupCallable:Ljava/util/concurrent/Callable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/Callable<",
      "Ljava/lang/Void;",
      ">;"
    }
  .end annotation
.end field

.field private final directory:Ljava/io/File;

.field final executorService:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final journalFile:Ljava/io/File;

.field private final journalFileBackup:Ljava/io/File;

.field private final journalFileTmp:Ljava/io/File;

.field private journalWriter:Ljava/io/Writer;

.field private final lruEntries:Ljava/util/LinkedHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashMap<",
      "Ljava/lang/String;",
      "Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;",
      ">;"
    }
  .end annotation
.end field

.field private maxSize:J

.field private nextSequenceNumber:J

.field private redundantOpCount:I

.field private size:J

.field private final valueCount:I

.method private constructor <init>(Ljava/io/File;IIJ)V
  .registers 22
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 182
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v2, 0
  .line 149
    iput-wide v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
  .line 151
    new-instance v4, Ljava/util/LinkedHashMap;
    const/high16 v5, 16192
    const/4 v6, 1
    const/4 v7, 0
    invoke-direct { v4, v7, v5, v6 }, Ljava/util/LinkedHashMap;-><init>(IFZ)V
    iput-object v4, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
  .line 160
    iput-wide v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->nextSequenceNumber:J
  .line 163
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-object v13, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v14, Ljava/util/concurrent/LinkedBlockingQueue;
    invoke-direct { v14 }, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V
    new-instance v15, Lcom/bumptech/glide/disklrucache/DiskLruCache$DiskLruCacheThreadFactory;
    const/4 v2, 0
    invoke-direct { v15, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$DiskLruCacheThreadFactory;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
    const/4 v9, 0
    const/4 v10, 1
    const-wide/16 v11, 60
    invoke-direct/range { v8 .. v15 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    iput-object v8, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->executorService:Ljava/util/concurrent/ThreadPoolExecutor;
  .line 166
    new-instance v2, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;
    invoke-direct { v2, v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;)V
    iput-object v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;
  .line 183
    iput-object v1, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->directory:Ljava/io/File;
    move/from16 v2, p2
  .line 184
    iput v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->appVersion:I
  .line 185
    new-instance v2, Ljava/io/File;
    const-string v3, "journal"
    invoke-direct { v2, v1, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    iput-object v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
  .line 186
    new-instance v2, Ljava/io/File;
    const-string v3, "journal.tmp"
    invoke-direct { v2, v1, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    iput-object v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileTmp:Ljava/io/File;
  .line 187
    new-instance v2, Ljava/io/File;
    const-string v3, "journal.bkp"
    invoke-direct { v2, v1, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    iput-object v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileBackup:Ljava/io/File;
    move/from16 v1, p3
  .line 188
    iput v1, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    move-wide/from16 v1, p4
  .line 189
    iput-wide v1, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->maxSize:J
    return-void
.end method

.method static synthetic access$100(Lcom/bumptech/glide/disklrucache/DiskLruCache;)Ljava/io/Writer;
  .registers 1
  .line 90
    iget-object p0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    return-object p0
.end method

.method static synthetic access$1700(Lcom/bumptech/glide/disklrucache/DiskLruCache;Ljava/lang/String;J)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 90
    invoke-direct { p0, p1, p2, p3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->edit(Ljava/lang/String;J)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1800(Ljava/io/InputStream;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 1
  .line 90
    invoke-static { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->inputStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1900(Lcom/bumptech/glide/disklrucache/DiskLruCache;)I
  .registers 1
  .line 90
    iget p0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    return p0
.end method

.method static synthetic access$200(Lcom/bumptech/glide/disklrucache/DiskLruCache;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 1
  .line 90
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->trimToSize()V
    return-void
.end method

.method static synthetic access$2000(Lcom/bumptech/glide/disklrucache/DiskLruCache;)Ljava/io/File;
  .registers 1
  .line 90
    iget-object p0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->directory:Ljava/io/File;
    return-object p0
.end method

.method static synthetic access$2100(Lcom/bumptech/glide/disklrucache/DiskLruCache;Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;Z)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 90
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->completeEdit(Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;Z)V
    return-void
.end method

.method static synthetic access$300(Lcom/bumptech/glide/disklrucache/DiskLruCache;)Z
  .registers 1
  .line 90
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalRebuildRequired()Z
    move-result p0
    return p0
.end method

.method static synthetic access$400(Lcom/bumptech/glide/disklrucache/DiskLruCache;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 1
  .line 90
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->rebuildJournal()V
    return-void
.end method

.method static synthetic access$502(Lcom/bumptech/glide/disklrucache/DiskLruCache;I)I
  .registers 2
  .line 90
    iput p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
    return p1
.end method

.method private checkNotClosed()V
  .registers 3
  .line 623
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    if-eqz v0, :L0
    return-void
  :L0
  .line 624
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "cache is closed"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static closeWriter(Ljava/io/Writer;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 684
    invoke-static { }, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;
    move-result-object v0
  .line 685
    new-instance v1, Landroid/os/StrictMode$ThreadPolicy$Builder;
    invoke-direct { v1, v0 }, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>(Landroid/os/StrictMode$ThreadPolicy;)V
  .line 686
    invoke-virtual { v1 }, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitUnbufferedIo()Landroid/os/StrictMode$ThreadPolicy$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;
    move-result-object v1
  .line 687
    invoke-static { v1 }, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
  :L0
  .line 689
    invoke-virtual { p0 }, Ljava/io/Writer;->close()V
  :L1
  .line 691
    invoke-static { v0 }, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
    return-void
  :L2
    move-exception p0
    invoke-static { v0 }, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
  .line 692
    throw p0
.end method

.method private declared-synchronized completeEdit(Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;Z)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L14
  .catchall { :L4 .. :L12 } :L14
  .catchall { :L13 .. :L15 } :L14
  .registers 12
    monitor-enter p0
  :L0
  .line 508
    invoke-static { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->access$1500(Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
    move-result-object v0
  .line 509
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object v1
    if-ne v1, p1, :L13
    const/4 v1, 0
    if-eqz p2, :L5
  .line 514
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$700(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Z
    move-result v2
    if-nez v2, :L5
    move v2, v1
  :L1
  .line 515
    iget v3, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    if-ge v2, v3, :L5
  .line 516
    invoke-static { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->access$1600(Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)[Z
    move-result-object v3
    aget-boolean v3, v3, v2
    if-eqz v3, :L4
  .line 520
    invoke-virtual { v0, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/io/File;->exists()Z
    move-result v3
    if-nez v3, :L3
  .line 521
    invoke-virtual { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->abort()V
  :L2
  .line 522
    monitor-exit p0
    return-void
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 517
    invoke-virtual { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->abort()V
  .line 518
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v0, "Newly created entry didn't create value for index "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 527
    iget p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    if-ge v1, p1, :L8
  .line 528
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;
    move-result-object p1
    if-eqz p2, :L6
  .line 530
    invoke-virtual { p1 }, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :L7
  .line 531
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;
    move-result-object v2
  .line 532
    invoke-virtual { p1, v2 }, Ljava/io/File;->renameTo(Ljava/io/File;)Z
  .line 533
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1100(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)[J
    move-result-object p1
    aget-wide v3, p1, v1
  .line 534
    invoke-virtual { v2 }, Ljava/io/File;->length()J
    move-result-wide v5
  .line 535
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1100(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)[J
    move-result-object p1
    aput-wide v5, p1, v1
  .line 536
    iget-wide v7, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    sub-long/2addr v7, v3
    add-long/2addr v7, v5
    iput-wide v7, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    goto :L7
  :L6
  .line 539
    invoke-static { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->deleteIfExists(Ljava/io/File;)V
  :L7
    add-int/lit8 v1, v1, 1
    goto :L5
  :L8
  .line 543
    iget p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
    const/4 v1, 1
    add-int/2addr p1, v1
    iput p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
    const/4 p1, 0
  .line 544
    invoke-static { v0, p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$802(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  .line 545
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$700(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Z
    move-result p1
    or-int/2addr p1, p2
    const/16 v2, 10
    const/16 v3, 32
    if-eqz p1, :L9
  .line 546
    invoke-static { v0, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$702(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Z)Z
  .line 547
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const-string v1, "CLEAN"
    invoke-virtual { p1, v1 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 548
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { p1, v3 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 549
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1200(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 550
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getLengths()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 551
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { p1, v2 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
    if-eqz p2, :L10
  .line 554
    iget-wide p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->nextSequenceNumber:J
    const-wide/16 v1, 1
    add-long/2addr v1, p1
    iput-wide v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->nextSequenceNumber:J
    invoke-static { v0, p1, p2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1302(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;J)J
    goto :L10
  :L9
  .line 557
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1200(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 558
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const-string p2, "REMOVE"
    invoke-virtual { p1, p2 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 559
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { p1, v3 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 560
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1200(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 561
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { p1, v2 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  :L10
  .line 563
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-static { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->flushWriter(Ljava/io/Writer;)V
  .line 565
    iget-wide p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    iget-wide v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->maxSize:J
    cmp-long p1, p1, v0
    if-gtz p1, :L11
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalRebuildRequired()Z
    move-result p1
    if-eqz p1, :L12
  :L11
  .line 566
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->executorService:Ljava/util/concurrent/ThreadPoolExecutor;
    iget-object p2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;
    invoke-virtual { p1, p2 }, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
  :L12
  .line 568
    monitor-exit p0
    return-void
  :L13
  .line 510
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1 }, Ljava/lang/IllegalStateException;-><init>()V
    throw p1
  :L14
    move-exception p1
    monitor-exit p0
  :L15
    throw p1
.end method

.method private static deleteIfExists(Ljava/io/File;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 393
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Ljava/io/File;->delete()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
  .line 394
    new-instance p0, Ljava/io/IOException;
    invoke-direct { p0 }, Ljava/io/IOException;-><init>()V
    throw p0
  :L1
    return-void
.end method

.method private declared-synchronized edit(Ljava/lang/String;J)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L9
  .catchall { :L4 .. :L6 } :L9
  .catchall { :L7 .. :L8 } :L9
  .catchall { :L10 .. :L11 } :L9
  .registers 9
    monitor-enter p0
  :L0
  .line 451
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->checkNotClosed()V
  .line 452
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
    const-wide/16 v1, -1
    cmp-long v1, p2, v1
    const/4 v2, 0
    if-eqz v1, :L3
    if-eqz v0, :L2
  .line 454
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1300(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)J
    move-result-wide v3
  :L1
    cmp-long p2, v3, p2
    if-eqz p2, :L3
  :L2
  .line 455
    monitor-exit p0
    return-object v2
  :L3
    if-nez v0, :L5
  :L4
  .line 458
    new-instance v0, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
    invoke-direct { v0, p0, p1, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;Ljava/lang/String;Lcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
  .line 459
    iget-object p2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { p2, p1, v0 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L7
  :L5
  .line 460
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object p2
  :L6
    if-eqz p2, :L7
  .line 461
    monitor-exit p0
    return-object v2
  :L7
  .line 464
    new-instance p2, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    invoke-direct { p2, p0, v0, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
  .line 465
    invoke-static { v0, p2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$802(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  .line 468
    iget-object p3, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const-string v0, "DIRTY"
    invoke-virtual { p3, v0 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 469
    iget-object p3, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const/16 v0, 32
    invoke-virtual { p3, v0 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 470
    iget-object p3, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { p3, p1 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 471
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const/16 p3, 10
    invoke-virtual { p1, p3 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 472
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-static { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->flushWriter(Ljava/io/Writer;)V
  :L8
  .line 473
    monitor-exit p0
    return-object p2
  :L9
    move-exception p1
  :L10
    monitor-exit p0
  :L11
    throw p1
.end method

.method private static flushWriter(Ljava/io/Writer;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 708
    invoke-static { }, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;
    move-result-object v0
  .line 709
    new-instance v1, Landroid/os/StrictMode$ThreadPolicy$Builder;
    invoke-direct { v1, v0 }, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>(Landroid/os/StrictMode$ThreadPolicy;)V
  .line 710
    invoke-virtual { v1 }, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitUnbufferedIo()Landroid/os/StrictMode$ThreadPolicy$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;
    move-result-object v1
  .line 711
    invoke-static { v1 }, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
  :L0
  .line 713
    invoke-virtual { p0 }, Ljava/io/Writer;->flush()V
  :L1
  .line 715
    invoke-static { v0 }, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
    return-void
  :L2
    move-exception p0
    invoke-static { v0 }, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
  .line 716
    throw p0
.end method

.method private static inputStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 668
    new-instance v0, Ljava/io/InputStreamReader;
    sget-object v1, Lcom/bumptech/glide/disklrucache/Util;->UTF_8:Ljava/nio/charset/Charset;
    invoke-direct { v0, p0, v1 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/Util;->readFully(Ljava/io/Reader;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private journalRebuildRequired()Z
  .registers 3
  .line 576
    iget v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
    const/16 v1, 2000
    if-lt v0, v1, :L0
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
  .line 577
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->size()I
    move-result v1
    if-lt v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public static open(Ljava/io/File;IIJ)Lcom/bumptech/glide/disklrucache/DiskLruCache;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .registers 15
    const-wide/16 v0, 0
    cmp-long v0, p3, v0
    if-lez v0, :L7
    if-lez p2, :L6
  .line 211
    new-instance v0, Ljava/io/File;
    const-string v1, "journal.bkp"
    invoke-direct { v0, p0, v1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 212
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L1
  .line 213
    new-instance v1, Ljava/io/File;
    const-string v2, "journal"
    invoke-direct { v1, p0, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 215
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :L0
  .line 216
    invoke-virtual { v0 }, Ljava/io/File;->delete()Z
    goto :L1
  :L0
    const/4 v2, 0
  .line 218
    invoke-static { v0, v1, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->renameTo(Ljava/io/File;Ljava/io/File;Z)V
  :L1
  .line 223
    new-instance v3, Lcom/bumptech/glide/disklrucache/DiskLruCache;
    move-object v4, p0
    move v5, p1
    move v6, p2
    move-wide v7, p3
    invoke-direct/range { v3 .. v8 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;-><init>(Ljava/io/File;IIJ)V
  .line 224
    iget-object p0, v3, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result p0
    if-eqz p0, :L5
  :L2
  .line 226
    invoke-direct { v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->readJournal()V
  .line 227
    invoke-direct { v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->processJournal()V
  :L3
    return-object v3
  :L4
    move-exception v0
    move-object p0, v0
  .line 230
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "DiskLruCache "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " is corrupt: "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 234
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p2, ", removing"
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  .line 231
    invoke-virtual { p1, p0 }, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
  .line 236
    invoke-virtual { v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->delete()V
  :L5
  .line 241
    invoke-virtual { v4 }, Ljava/io/File;->mkdirs()Z
    move-wide v8, v7
    move v7, v6
    move v6, v5
    move-object v5, v4
  .line 242
    new-instance v4, Lcom/bumptech/glide/disklrucache/DiskLruCache;
    invoke-direct/range { v4 .. v9 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;-><init>(Ljava/io/File;IIJ)V
  .line 243
    invoke-direct { v4 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->rebuildJournal()V
    return-object v4
  :L6
  .line 207
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string/jumbo p1, "valueCount <= 0"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L7
  .line 204
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "maxSize <= 0"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private processJournal()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 9
  .line 331
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileTmp:Ljava/io/File;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->deleteIfExists(Ljava/io/File;)V
  .line 332
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
  .line 333
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
  .line 334
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object v2
    const/4 v3, 0
    if-nez v2, :L2
  :L1
  .line 335
    iget v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    if-ge v3, v2, :L0
  .line 336
    iget-wide v4, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1100(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)[J
    move-result-object v2
    aget-wide v6, v2, v3
    add-long/2addr v4, v6
    iput-wide v4, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
    const/4 v2, 0
  .line 339
    invoke-static { v1, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$802(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  :L3
  .line 340
    iget v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    if-ge v3, v2, :L4
  .line 341
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;
    move-result-object v2
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->deleteIfExists(Ljava/io/File;)V
  .line 342
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;
    move-result-object v2
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->deleteIfExists(Ljava/io/File;)V
    add-int/lit8 v3, v3, 1
    goto :L3
  :L4
  .line 344
    invoke-interface { v0 }, Ljava/util/Iterator;->remove()V
    goto :L0
  :L5
    return-void
.end method

.method private readJournal()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L8
  .catch Ljava/io/EOFException; { :L2 .. :L3 } :L4
  .catchall { :L2 .. :L3 } :L8
  .catchall { :L4 .. :L6 } :L8
  .catchall { :L7 .. :L8 } :L8
  .registers 10
  .line 248
    const-string v0, ", "
  .line 0
    const-string/jumbo v1, "unexpected journal header: ["
  .line 248
    new-instance v2, Lcom/bumptech/glide/disklrucache/StrictLineReader;
    new-instance v3, Ljava/io/FileInputStream;
    iget-object v4, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    invoke-direct { v3, v4 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    sget-object v4, Lcom/bumptech/glide/disklrucache/Util;->US_ASCII:Ljava/nio/charset/Charset;
    invoke-direct { v2, v3, v4 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
  :L0
  .line 250
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->readLine()Ljava/lang/String;
    move-result-object v3
  .line 251
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->readLine()Ljava/lang/String;
    move-result-object v4
  .line 252
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->readLine()Ljava/lang/String;
    move-result-object v5
  .line 253
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->readLine()Ljava/lang/String;
    move-result-object v6
  .line 254
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->readLine()Ljava/lang/String;
    move-result-object v7
  .line 255
    const-string v8, "libcore.io.DiskLruCache"
    invoke-virtual { v8, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L7
    const-string v8, "1"
  .line 256
    invoke-virtual { v8, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L7
    iget v8, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->appVersion:I
  .line 257
    invoke-static { v8 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v8, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L7
    iget v5, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
  .line 258
    invoke-static { v5 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L7
    const-string v5, ""
  .line 259
    invoke-virtual { v5, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
  :L1
    if-eqz v5, :L7
    const/4 v0, 0
  :L2
  .line 267
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->readLine()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->readJournalLine(Ljava/lang/String;)V
  :L3
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 273
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->size()I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
  .line 276
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/StrictLineReader;->hasUnterminatedLine()Z
    move-result v0
    if-eqz v0, :L5
  .line 277
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->rebuildJournal()V
    goto :L6
  :L5
  .line 279
    new-instance v0, Ljava/io/BufferedWriter;
    new-instance v1, Ljava/io/OutputStreamWriter;
    new-instance v3, Ljava/io/FileOutputStream;
    iget-object v4, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    const/4 v5, 1
    invoke-direct { v3, v4, v5 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    sget-object v4, Lcom/bumptech/glide/disklrucache/Util;->US_ASCII:Ljava/nio/charset/Charset;
    invoke-direct { v1, v3, v4 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    invoke-direct { v0, v1 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    iput-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
  :L6
  .line 283
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/Util;->closeQuietly(Ljava/io/Closeable;)V
    return-void
  :L7
  .line 260
    new-instance v5, Ljava/io/IOException;
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v5, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v5
  :L8
    move-exception v0
  .line 283
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/Util;->closeQuietly(Ljava/io/Closeable;)V
  .line 284
    throw v0
.end method

.method private readJournalLine(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
    const/16 v0, 32
  .line 288
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v1
  .line 289
    const-string/jumbo v2, "unexpected journal line: "
    const/4 v3, -1
    if-eq v1, v3, :L6
    add-int/lit8 v4, v1, 1
  .line 294
    invoke-virtual { p1, v0, v4 }, Ljava/lang/String;->indexOf(II)I
    move-result v0
    if-ne v0, v3, :L0
  .line 297
    invoke-virtual { p1, v4 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
  .line 298
    const-string v5, "REMOVE"
    invoke-virtual { v5 }, Ljava/lang/String;->length()I
    move-result v6
    if-ne v1, v6, :L1
    invoke-virtual { p1, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L1
  .line 299
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { p1, v4 }, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L0
  .line 303
    invoke-virtual { p1, v4, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
  :L1
  .line 306
    iget-object v5, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v5, v4 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
    const/4 v6, 0
    if-nez v5, :L2
  .line 308
    new-instance v5, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
    invoke-direct { v5, p0, v4, v6 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;Ljava/lang/String;Lcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
  .line 309
    iget-object v7, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v7, v4, v5 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    if-eq v0, v3, :L3
  .line 312
    const-string v4, "CLEAN"
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v7
    if-ne v1, v7, :L3
    invoke-virtual { p1, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L3
    const/4 v1, 1
    add-int/2addr v0, v1
  .line 313
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, " "
    invoke-virtual { p1, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 314
    invoke-static { v5, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$702(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Z)Z
  .line 315
    invoke-static { v5, v6 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$802(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  .line 316
    invoke-static { v5, p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$900(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;[Ljava/lang/String;)V
    return-void
  :L3
    if-ne v0, v3, :L4
  .line 317
    const-string v4, "DIRTY"
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v7
    if-ne v1, v7, :L4
    invoke-virtual { p1, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L4
  .line 318
    new-instance p1, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    invoke-direct { p1, p0, v5, v6 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
    invoke-static { v5, p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$802(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    return-void
  :L4
    if-ne v0, v3, :L5
  .line 319
    const-string v0, "READ"
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    if-ne v1, v3, :L5
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L5
    return-void
  :L5
  .line 322
    new-instance v0, Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
  .line 290
    new-instance v0, Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private declared-synchronized rebuildJournal()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L11
  .catchall { :L2 .. :L5 } :L9
  .catchall { :L6 .. :L8 } :L11
  .catchall { :L10 .. :L12 } :L11
  .registers 7
    monitor-enter p0
  :L0
  .line 354
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    if-eqz v0, :L1
  .line 355
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->closeWriter(Ljava/io/Writer;)V
  :L1
  .line 358
    new-instance v0, Ljava/io/BufferedWriter;
    new-instance v1, Ljava/io/OutputStreamWriter;
    new-instance v2, Ljava/io/FileOutputStream;
    iget-object v3, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileTmp:Ljava/io/File;
    invoke-direct { v2, v3 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    sget-object v3, Lcom/bumptech/glide/disklrucache/Util;->US_ASCII:Ljava/nio/charset/Charset;
    invoke-direct { v1, v2, v3 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    invoke-direct { v0, v1 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
  :L2
  .line 361
    const-string v1, "libcore.io.DiskLruCache"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 362
    const-string v1, "\n"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 363
    const-string v1, "1"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 364
    const-string v1, "\n"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 365
    iget v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->appVersion:I
    invoke-static { v1 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 366
    const-string v1, "\n"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 367
    iget v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    invoke-static { v1 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 368
    const-string v1, "\n"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 369
    const-string v1, "\n"
    invoke-virtual { v0, v1 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  .line 371
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
  .line 372
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object v3
    const/16 v4, 10
    if-eqz v3, :L4
  .line 373
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "DIRTY "
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1200(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
    goto :L3
  :L4
  .line 375
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "CLEAN "
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static { v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1200(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getLengths()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/io/Writer;->write(Ljava/lang/String;)V
  :L5
    goto :L3
  :L6
  .line 379
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->closeWriter(Ljava/io/Writer;)V
  .line 382
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L7
  .line 383
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    iget-object v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileBackup:Ljava/io/File;
    invoke-static { v0, v2, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->renameTo(Ljava/io/File;Ljava/io/File;Z)V
  :L7
  .line 385
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileTmp:Ljava/io/File;
    iget-object v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    const/4 v3, 0
    invoke-static { v0, v2, v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->renameTo(Ljava/io/File;Ljava/io/File;Z)V
  .line 386
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFileBackup:Ljava/io/File;
    invoke-virtual { v0 }, Ljava/io/File;->delete()Z
  .line 388
    new-instance v0, Ljava/io/BufferedWriter;
    new-instance v2, Ljava/io/OutputStreamWriter;
    new-instance v3, Ljava/io/FileOutputStream;
    iget-object v4, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalFile:Ljava/io/File;
    invoke-direct { v3, v4, v1 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    sget-object v1, Lcom/bumptech/glide/disklrucache/Util;->US_ASCII:Ljava/nio/charset/Charset;
    invoke-direct { v2, v3, v1 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    invoke-direct { v0, v2 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    iput-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
  :L8
  .line 390
    monitor-exit p0
    return-void
  :L9
    move-exception v1
  :L10
  .line 379
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->closeWriter(Ljava/io/Writer;)V
  .line 380
    throw v1
  :L11
    move-exception v0
    monitor-exit p0
  :L12
    throw v0
.end method

.method private static renameTo(Ljava/io/File;Ljava/io/File;Z)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 400
    invoke-static { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->deleteIfExists(Ljava/io/File;)V
  :L0
  .line 402
    invoke-virtual { p0, p1 }, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result p0
    if-eqz p0, :L1
    return-void
  :L1
  .line 403
    new-instance p0, Ljava/io/IOException;
    invoke-direct { p0 }, Ljava/io/IOException;-><init>()V
    throw p0
.end method

.method private trimToSize()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  :L0
  .line 651
    iget-wide v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    iget-wide v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->maxSize:J
    cmp-long v0, v0, v2
    if-lez v0, :L1
  .line 652
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 653
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->remove(Ljava/lang/String;)Z
    goto :L0
  :L1
    return-void
.end method

.method public declared-synchronized close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L2 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 4
    monitor-enter p0
  :L0
  .line 637
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
  :L1
    if-nez v0, :L2
  .line 638
    monitor-exit p0
    return-void
  :L2
  .line 640
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
  .line 641
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object v2
    if-eqz v2, :L3
  .line 642
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->abort()V
    goto :L3
  :L4
  .line 645
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->trimToSize()V
  .line 646
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->closeWriter(Ljava/io/Writer;)V
    const/4 v0, 0
  .line 647
    iput-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
  :L5
  .line 648
    monitor-exit p0
    return-void
  :L6
    move-exception v0
  :L7
    monitor-exit p0
  :L8
    throw v0
.end method

.method public delete()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 663
    invoke-virtual { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->close()V
  .line 664
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->directory:Ljava/io/File;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/Util;->deleteContents(Ljava/io/File;)V
    return-void
.end method

.method public edit(Ljava/lang/String;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
    const-wide/16 v0, -1
  .line 447
    invoke-direct { p0, p1, v0, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->edit(Ljava/lang/String;J)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object p1
    return-object p1
.end method

.method public declared-synchronized flush()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 630
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->checkNotClosed()V
  .line 631
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->trimToSize()V
  .line 632
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->flushWriter(Ljava/io/Writer;)V
  :L1
  .line 633
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized get(Ljava/lang/String;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L19
  .catchall { :L2 .. :L3 } :L19
  .catchall { :L4 .. :L5 } :L19
  .catchall { :L7 .. :L8 } :L10
  .catchall { :L11 .. :L12 } :L19
  .catchall { :L13 .. :L14 } :L10
  .catchall { :L15 .. :L16 } :L19
  .catchall { :L17 .. :L18 } :L23
  .catchall { :L21 .. :L22 } :L23
  .registers 10
    monitor-enter p0
  :L0
  .line 413
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->checkNotClosed()V
  .line 414
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
  :L1
    const/4 v1, 0
    if-nez v0, :L2
  .line 416
    monitor-exit p0
    return-object v1
  :L2
  .line 419
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$700(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Z
    move-result v2
  :L3
    if-nez v2, :L4
  .line 420
    monitor-exit p0
    return-object v1
  :L4
  .line 423
    iget-object v2, v0, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->cleanFiles:[Ljava/io/File;
    array-length v3, v2
  :L5
    const/4 v4, 0
  :L6
    if-ge v4, v3, :L11
  :L7
    aget-object v5, v2, v4
  .line 425
    invoke-virtual { v5 }, Ljava/io/File;->exists()Z
    move-result v5
  :L8
    if-nez v5, :L9
  .line 426
    monitor-exit p0
    return-object v1
  :L9
    add-int/lit8 v4, v4, 1
    goto :L6
  :L10
    move-exception v0
    move-object p1, v0
    move-object v1, p0
    goto :L21
  :L11
  .line 430
    iget v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
    add-int/lit8 v1, v1, 1
    iput v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
  .line 431
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const-string v2, "READ"
    invoke-virtual { v1, v2 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 432
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const/16 v2, 32
    invoke-virtual { v1, v2 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 433
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { v1, p1 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 434
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const/16 v2, 10
    invoke-virtual { v1, v2 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 435
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalRebuildRequired()Z
    move-result v1
  :L12
    if-eqz v1, :L14
  :L13
  .line 436
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->executorService:Ljava/util/concurrent/ThreadPoolExecutor;
    iget-object v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;
    invoke-virtual { v1, v2 }, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
  :L14
    move-object v1, v0
  :L15
  .line 439
    new-instance v0, Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1300(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)J
    move-result-wide v3
    iget-object v5, v1, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->cleanFiles:[Ljava/io/File;
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1100(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)[J
    move-result-object v6
  :L16
    const/4 v7, 0
    move-object v1, p0
    move-object v2, p1
  :L17
    invoke-direct/range { v0 .. v7 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;-><init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;Ljava/lang/String;J[Ljava/io/File;[JLcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
  :L18
    monitor-exit p0
    return-object v0
  :L19
    move-exception v0
    move-object v1, p0
  :L20
    move-object p1, v0
  :L21
    monitor-exit p0
  :L22
    throw p1
  :L23
    move-exception v0
    goto :L20
.end method

.method public getDirectory()Ljava/io/File;
  .registers 2
  .line 478
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->directory:Ljava/io/File;
    return-object v0
.end method

.method public declared-synchronized getMaxSize()J
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 486
    iget-wide v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->maxSize:J
  :L1
    monitor-exit p0
    return-wide v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized isClosed()Z
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 2
    monitor-enter p0
  :L0
  .line 619
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
  :L1
    if-nez v0, :L2
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    monitor-exit p0
    return v0
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public declared-synchronized remove(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L5 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 9
    monitor-enter p0
  :L0
  .line 587
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->checkNotClosed()V
  .line 588
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;
    const/4 v1, 0
    if-eqz v0, :L6
  .line 589
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$800(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object v2
    if-eqz v2, :L1
    goto/16 :L6
  :L1
  .line 593
    iget v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->valueCount:I
    if-ge v1, v2, :L4
  .line 594
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;
    move-result-object v2
  .line 595
    invoke-virtual { v2 }, Ljava/io/File;->exists()Z
    move-result v3
    if-eqz v3, :L3
    invoke-virtual { v2 }, Ljava/io/File;->delete()Z
    move-result v3
    if-eqz v3, :L2
    goto :L3
  :L2
  .line 596
    new-instance p1, Ljava/io/IOException;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "failed to delete "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 598
    iget-wide v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1100(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)[J
    move-result-object v4
    aget-wide v5, v4, v1
    sub-long/2addr v2, v5
    iput-wide v2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
  .line 599
    invoke-static { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;->access$1100(Lcom/bumptech/glide/disklrucache/DiskLruCache$Entry;)[J
    move-result-object v2
    const-wide/16 v3, 0
    aput-wide v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 602
    iget v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
    const/4 v1, 1
    add-int/2addr v0, v1
    iput v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->redundantOpCount:I
  .line 603
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const-string v2, "REMOVE"
    invoke-virtual { v0, v2 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 604
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const/16 v2, 32
    invoke-virtual { v0, v2 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 605
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    invoke-virtual { v0, p1 }, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
  .line 606
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalWriter:Ljava/io/Writer;
    const/16 v2, 10
    invoke-virtual { v0, v2 }, Ljava/io/Writer;->append(C)Ljava/io/Writer;
  .line 608
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 610
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->journalRebuildRequired()Z
    move-result p1
    if-eqz p1, :L5
  .line 611
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->executorService:Ljava/util/concurrent/ThreadPoolExecutor;
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;
    invoke-virtual { p1, v0 }, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
  :L5
  .line 614
    monitor-exit p0
    return v1
  :L6
  .line 590
    monitor-exit p0
    return v1
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method public declared-synchronized setMaxSize(J)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 494
    iput-wide p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->maxSize:J
  .line 495
    iget-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->executorService:Ljava/util/concurrent/ThreadPoolExecutor;
    iget-object p2, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;
    invoke-virtual { p1, p2 }, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
  :L1
  .line 496
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized size()J
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 504
    iget-wide v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache;->size:J
  :L1
    monitor-exit p0
    return-wide v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method
