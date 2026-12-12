.class public Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/cache/DiskCache;
.source "DiskLruCacheWrapper.java"

.field private final static APP_VERSION:I = 1

.field private final static TAG:Ljava/lang/String; = "DiskLruCacheWrapper"

.field private final static VALUE_COUNT:I = 1

.field private static wrapper:Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;

.field private final directory:Ljava/io/File;

.field private diskLruCache:Lcom/bumptech/glide/disklrucache/DiskLruCache;

.field private final maxSize:J

.field private final safeKeyGenerator:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;

.field private final writeLocker:Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;

.method protected constructor <init>(Ljava/io/File;J)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->writeLocker:Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
  .line 71
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->directory:Ljava/io/File;
  .line 72
    iput-wide p2, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->maxSize:J
  .line 73
    new-instance p1, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
    invoke-direct { p1 }, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;-><init>()V
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->safeKeyGenerator:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
    return-void
.end method

.method public static create(Ljava/io/File;J)Lcom/bumptech/glide/load/engine/cache/DiskCache;
  .registers 4
  .line 63
    new-instance v0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
    invoke-direct { v0, p0, p1, p2 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;-><init>(Ljava/io/File;J)V
    return-object v0
.end method

.method public static declared-synchronized get(Ljava/io/File;J)Lcom/bumptech/glide/load/engine/cache/DiskCache;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
    const-class v0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
    monitor-enter v0
  :L0
  .line 48
    sget-object v1, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->wrapper:Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
    if-nez v1, :L1
  .line 49
    new-instance v1, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
    invoke-direct { v1, p0, p1, p2 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;-><init>(Ljava/io/File;J)V
    sput-object v1, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->wrapper:Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
  :L1
  .line 51
    sget-object p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->wrapper:Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;
  :L2
    monitor-exit v0
    return-object p0
  :L3
    move-exception p0
  :L4
    monitor-exit v0
  :L5
    throw p0
.end method

.method private declared-synchronized getDiskCache()Lcom/bumptech/glide/disklrucache/DiskLruCache;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
    monitor-enter p0
  :L0
  .line 77
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->diskLruCache:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    if-nez v0, :L1
  .line 78
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->directory:Ljava/io/File;
    iget-wide v1, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->maxSize:J
    const/4 v3, 1
    invoke-static { v0, v3, v3, v1, v2 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->open(Ljava/io/File;IIJ)Lcom/bumptech/glide/disklrucache/DiskLruCache;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->diskLruCache:Lcom/bumptech/glide/disklrucache/DiskLruCache;
  :L1
  .line 80
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->diskLruCache:Lcom/bumptech/glide/disklrucache/DiskLruCache;
  :L2
    monitor-exit p0
    return-object v0
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method private declared-synchronized resetDiskCache()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
    const/4 v0, 0
  :L0
  .line 176
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->diskLruCache:Lcom/bumptech/glide/disklrucache/DiskLruCache;
  :L1
  .line 177
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized clear()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L4
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L1 .. :L2 } :L9
  .catchall { :L5 .. :L6 } :L3
  .catchall { :L8 .. :L10 } :L9
  .registers 4
    monitor-enter p0
  :L0
  .line 162
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->getDiskCache()Lcom/bumptech/glide/disklrucache/DiskLruCache;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->delete()V
  :L1
  .line 171
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->resetDiskCache()V
  :L2
    goto :L7
  :L3
    move-exception v0
    goto :L8
  :L4
    move-exception v0
  :L5
  .line 164
    const-string v1, "DiskLruCacheWrapper"
    const/4 v2, 5
    invoke-static { v1, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L1
  .line 165
    const-string v1, "DiskLruCacheWrapper"
    const-string v2, "Unable to clear disk cache or disk cache cleared externally"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L6
    goto :L1
  :L7
  .line 173
    monitor-exit p0
    return-void
  :L8
  .line 171
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->resetDiskCache()V
    throw v0
  :L9
    move-exception v0
    monitor-exit p0
  :L10
    throw v0
.end method

.method public delete(Lcom/bumptech/glide/load/Key;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  .line 149
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->safeKeyGenerator:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;->getSafeKey(Lcom/bumptech/glide/load/Key;)Ljava/lang/String;
    move-result-object p1
  :L0
  .line 151
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->getDiskCache()Lcom/bumptech/glide/disklrucache/DiskLruCache;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->remove(Ljava/lang/String;)Z
  :L1
    return-void
  :L2
    move-exception p1
    const/4 v0, 5
  .line 153
    const-string v1, "DiskLruCacheWrapper"
    invoke-static { v1, v0 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L3
  .line 154
    const-string v0, "Unable to delete from disk cache"
    invoke-static { v1, v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    return-void
.end method

.method public get(Lcom/bumptech/glide/load/Key;)Ljava/io/File;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 6
  .line 85
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->safeKeyGenerator:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;->getSafeKey(Lcom/bumptech/glide/load/Key;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 2
  .line 86
    const-string v2, "DiskLruCacheWrapper"
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L0
  .line 87
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "Get: Obtained: "
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " for for Key: "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 94
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->getDiskCache()Lcom/bumptech/glide/disklrucache/DiskLruCache;
    move-result-object p1
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->get(Ljava/lang/String;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;
    move-result-object p1
    if-eqz p1, :L3
    const/4 v0, 0
  .line 96
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;->getFile(I)Ljava/io/File;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
    const/4 v0, 5
  .line 99
    invoke-static { v2, v0 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L3
  .line 100
    const-string v0, "Unable to get from disk cache"
    invoke-static { v2, v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    const/4 p1, 0
    return-object p1
.end method

.method public put(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/cache/DiskCache$Writer;)V
  .catchall { :L0 .. :L1 } :L12
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L9
  .catchall { :L1 .. :L2 } :L12
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L9
  .catchall { :L3 .. :L4 } :L12
  .catchall { :L5 .. :L6 } :L7
  .catch Ljava/io/IOException; { :L6 .. :L9 } :L9
  .catchall { :L6 .. :L9 } :L12
  .catchall { :L10 .. :L11 } :L12
  .registers 8
  .line 110
    const-string v0, "DiskLruCacheWrapper"
  .line 0
    const-string v1, "Had two simultaneous puts for: "
    const-string v2, "Put: Obtained: "
  .line 110
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->safeKeyGenerator:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
    invoke-virtual { v3, p1 }, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;->getSafeKey(Lcom/bumptech/glide/load/Key;)Ljava/lang/String;
    move-result-object v3
  .line 111
    iget-object v4, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->writeLocker:Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
    invoke-virtual { v4, v3 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;->acquire(Ljava/lang/String;)V
    const/4 v4, 2
  :L0
  .line 113
    invoke-static { v0, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v4
    if-eqz v4, :L1
  .line 114
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, " for for Key: "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 119
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->getDiskCache()Lcom/bumptech/glide/disklrucache/DiskLruCache;
    move-result-object p1
  .line 120
    invoke-virtual { p1, v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->get(Ljava/lang/String;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Value;
    move-result-object v2
  :L2
    if-eqz v2, :L3
  .line 143
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->writeLocker:Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
    invoke-virtual { p1, v3 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;->release(Ljava/lang/String;)V
    return-void
  :L3
  .line 125
    invoke-virtual { p1, v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->edit(Ljava/lang/String;)Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;
    move-result-object p1
  :L4
    if-eqz p1, :L8
    const/4 v1, 0
  :L5
  .line 130
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->getFile(I)Ljava/io/File;
    move-result-object v1
  .line 131
    invoke-interface { p2, v1 }, Lcom/bumptech/glide/load/engine/cache/DiskCache$Writer;->write(Ljava/io/File;)Z
    move-result p2
    if-eqz p2, :L6
  .line 132
    invoke-virtual { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->commit()V
  :L6
  .line 135
    invoke-virtual { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->abortUnlessCommitted()V
    goto :L11
  :L7
    move-exception p2
    invoke-virtual { p1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$Editor;->abortUnlessCommitted()V
    throw p2
  :L8
  .line 127
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L9
    move-exception p1
    const/4 p2, 5
  :L10
  .line 138
    invoke-static { v0, p2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p2
    if-eqz p2, :L11
  .line 139
    const-string p2, "Unable to put to disk cache"
    invoke-static { v0, p2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L11
  .line 143
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->writeLocker:Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
    invoke-virtual { p1, v3 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;->release(Ljava/lang/String;)V
    return-void
  :L12
    move-exception p1
    iget-object p2, p0, Lcom/bumptech/glide/load/engine/cache/DiskLruCacheWrapper;->writeLocker:Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
    invoke-virtual { p2, v3 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;->release(Ljava/lang/String;)V
    throw p1
.end method
