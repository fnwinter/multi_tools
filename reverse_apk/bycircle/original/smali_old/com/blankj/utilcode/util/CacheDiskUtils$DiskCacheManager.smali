.class final Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;
.super Ljava/lang/Object;
.source "CacheDiskUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/CacheDiskUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DiskCacheManager"
.end annotation

.field private final cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final cacheDir:Ljava/io/File;

.field private final cacheSize:Ljava/util/concurrent/atomic/AtomicLong;

.field private final countLimit:I

.field private final lastUsageDates:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/io/File;",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field private final mThread:Ljava/lang/Thread;

.field private final sizeLimit:J

.method private constructor <init>(Ljava/io/File;JI)V
  .registers 6
  .line 660
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 655
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 656
    invoke-static { v0 }, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    iput-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
  .line 661
    iput-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheDir:Ljava/io/File;
  .line 662
    iput-wide p2, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->sizeLimit:J
  .line 663
    iput p4, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->countLimit:I
  .line 664
    new-instance p2, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { p2 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    iput-object p2, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
  .line 665
    new-instance p2, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct { p2 }, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    iput-object p2, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
  .line 666
    new-instance p2, Ljava/lang/Thread;
    new-instance p3, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1;
    invoke-direct { p3, p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1;-><init>(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;Ljava/io/File;)V
    invoke-direct { p2, p3 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    iput-object p2, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->mThread:Ljava/lang/Thread;
  .line 688
    invoke-virtual { p2 }, Ljava/lang/Thread;->start()V
    return-void
.end method

.method synthetic constructor <init>(Ljava/io/File;JILcom/blankj/utilcode/util/CacheDiskUtils$1;)V
  .registers 6
  .line 650
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;-><init>(Ljava/io/File;JI)V
    return-void
.end method

.method static synthetic access$1000(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)I
  .registers 1
  .line 650
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getCacheCount()I
    move-result p0
    return p0
.end method

.method static synthetic access$1100(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)Z
  .registers 1
  .line 650
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->clear()Z
    move-result p0
    return p0
.end method

.method static synthetic access$1200(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)Ljava/util/Map;
  .registers 1
  .line 650
    iget-object p0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    return-object p0
.end method

.method static synthetic access$1300(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)Ljava/util/concurrent/atomic/AtomicLong;
  .registers 1
  .line 650
    iget-object p0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    return-object p0
.end method

.method static synthetic access$1400(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)Ljava/util/concurrent/atomic/AtomicInteger;
  .registers 1
  .line 650
    iget-object p0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    return-object p0
.end method

.method static synthetic access$200(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;Ljava/lang/String;)Ljava/io/File;
  .registers 2
  .line 650
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getFileBeforePut(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$300(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;Ljava/io/File;)V
  .registers 2
  .line 650
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->updateModify(Ljava/io/File;)V
    return-void
.end method

.method static synthetic access$400(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;Ljava/io/File;)V
  .registers 2
  .line 650
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->put(Ljava/io/File;)V
    return-void
.end method

.method static synthetic access$500(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;Ljava/lang/String;)Ljava/io/File;
  .registers 2
  .line 650
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getFileIfExists(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$700(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;Ljava/lang/String;)Z
  .registers 2
  .line 650
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->removeByKey(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$900(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)J
  .registers 3
  .line 650
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getCacheSize()J
    move-result-wide v0
    return-wide v0
.end method

.method private clear()Z
  .registers 10
  .line 755
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheDir:Ljava/io/File;
    new-instance v1, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$2;
    invoke-direct { v1, p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$2;-><init>(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;)V
    invoke-virtual { v0, v1 }, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;
    move-result-object v0
    const/4 v1, 1
    if-eqz v0, :L5
  .line 761
    array-length v2, v0
    if-gtz v2, :L0
    goto :L5
  :L0
  .line 763
    array-length v2, v0
    const/4 v3, 0
    move v4, v3
  :L1
    if-ge v4, v2, :L4
    aget-object v5, v0, v4
  .line 764
    invoke-virtual { v5 }, Ljava/io/File;->delete()Z
    move-result v6
    if-nez v6, :L2
    move v1, v3
    goto :L3
  :L2
  .line 768
    iget-object v6, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v5 }, Ljava/io/File;->length()J
    move-result-wide v7
    neg-long v7, v7
    invoke-virtual { v6, v7, v8 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 769
    iget-object v6, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v7, -1
    invoke-virtual { v6, v7 }, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I
  .line 770
    iget-object v6, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v6, v5 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    add-int/lit8 v4, v4, 1
    goto :L1
  :L4
    if-eqz v1, :L5
  .line 773
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  .line 774
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    const-wide/16 v4, 0
    invoke-virtual { v0, v4, v5 }, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
  .line 775
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0, v3 }, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V
  :L5
    return v1
.end method

.method private getCacheCount()I
  .registers 2
  .line 697
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->wait2InitOk()V
  .line 698
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v0
    return v0
.end method

.method private getCacheNameByKey(Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 726
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "cdu_"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/4 v1, 0
    const/4 v2, 3
    invoke-virtual { p1, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p1, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getCacheSize()J
  .registers 3
  .line 692
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->wait2InitOk()V
  .line 693
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v0
    return-wide v0
.end method

.method private getFileBeforePut(Ljava/lang/String;)Ljava/io/File;
  .registers 5
  .line 702
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->wait2InitOk()V
  .line 703
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheDir:Ljava/io/File;
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getCacheNameByKey(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, v1, p1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 704
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result p1
    if-eqz p1, :L0
  .line 705
    iget-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, -1
    invoke-virtual { p1, v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I
  .line 706
    iget-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0 }, Ljava/io/File;->length()J
    move-result-wide v1
    neg-long v1, v1
    invoke-virtual { p1, v1, v2 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  :L0
    return-object v0
.end method

.method private getFileIfExists(Ljava/lang/String;)Ljava/io/File;
  .registers 4
  .line 720
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheDir:Ljava/io/File;
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getCacheNameByKey(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, v1, p1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 721
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result p1
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
    return-object v0
.end method

.method private put(Ljava/io/File;)V
  .registers 6
  .line 730
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I
  .line 731
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1 }, Ljava/io/File;->length()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  :L0
  .line 732
    iget-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { p1 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result p1
    iget v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->countLimit:I
    if-gt p1, v0, :L2
    iget-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->sizeLimit:J
    cmp-long p1, v0, v2
    if-lez p1, :L1
    goto :L2
  :L1
    return-void
  :L2
  .line 733
    iget-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->removeOldest()J
    move-result-wide v0
    neg-long v0, v0
    invoke-virtual { p1, v0, v1 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 734
    iget-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v0, -1
    invoke-virtual { p1, v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I
    goto :L0
.end method

.method private removeByKey(Ljava/lang/String;)Z
  .registers 6
  .line 745
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->getFileIfExists(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    const/4 v0, 1
    if-nez p1, :L0
    return v0
  :L0
  .line 747
    invoke-virtual { p1 }, Ljava/io/File;->delete()Z
    move-result v1
    if-nez v1, :L1
    const/4 p1, 0
    return p1
  :L1
  .line 748
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheSize:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1 }, Ljava/io/File;->length()J
    move-result-wide v2
    neg-long v2, v2
    invoke-virtual { v1, v2, v3 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 749
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->cacheCount:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I
  .line 750
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return v0
.end method

.method private removeOldest()J
  .catchall { :L1 .. :L4 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 13
  .line 786
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->isEmpty()Z
    move-result v0
    const-wide/16 v1, 0
    if-eqz v0, :L0
    return-wide v1
  :L0
    const-wide v3, 9223372036854775807L
  .line 787
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
  .line 789
    iget-object v3, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v3 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v3
  .line 790
    iget-object v4, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    monitor-enter v4
  :L1
  .line 791
    invoke-interface { v3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
    const/4 v5, 0
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/util/Map$Entry;
  .line 792
    invoke-interface { v6 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/Long;
  .line 793
    invoke-virtual { v7 }, Ljava/lang/Long;->longValue()J
    move-result-wide v8
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v10
    cmp-long v8, v8, v10
    if-gez v8, :L2
  .line 795
    invoke-interface { v6 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/io/File;
    move-object v5, v0
    move-object v0, v7
    goto :L2
  :L3
  .line 798
    monitor-exit v4
  :L4
    if-nez v5, :L5
    return-wide v1
  :L5
  .line 800
    invoke-virtual { v5 }, Ljava/io/File;->length()J
    move-result-wide v3
  .line 801
    invoke-virtual { v5 }, Ljava/io/File;->delete()Z
    move-result v0
    if-eqz v0, :L6
  .line 802
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v0, v5 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return-wide v3
  :L6
    return-wide v1
  :L7
    move-exception v0
  :L8
  .line 798
    monitor-exit v4
  :L9
    throw v0
.end method

.method private updateModify(Ljava/io/File;)V
  .registers 5
  .line 739
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
  .line 740
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v1
    invoke-virtual { p1, v1, v2 }, Ljava/io/File;->setLastModified(J)Z
  .line 741
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->lastUsageDates:Ljava/util/Map;
    invoke-interface { v1, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method private wait2InitOk()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 713
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager;->mThread:Ljava/lang/Thread;
    invoke-virtual { v0 }, Ljava/lang/Thread;->join()V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/lang/InterruptedException;->printStackTrace()V
  :L3
    return-void
.end method
