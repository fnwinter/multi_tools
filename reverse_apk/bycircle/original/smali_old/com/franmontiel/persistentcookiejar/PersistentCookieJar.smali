.class public Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;
.super Ljava/lang/Object;
.implements Lcom/franmontiel/persistentcookiejar/ClearableCookieJar;
.source "PersistentCookieJar.java"

.field private cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;

.field private persistor:Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;

.method public constructor <init>(Lcom/franmontiel/persistentcookiejar/cache/CookieCache;Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;)V
  .registers 3
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
  .line 36
    iput-object p2, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->persistor:Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
  .line 38
    invoke-interface { p2 }, Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;->loadAll()Ljava/util/List;
    move-result-object p2
    invoke-interface { p1, p2 }, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;->addAll(Ljava/util/Collection;)V
    return-void
.end method

.method private static filterPersistentCookies(Ljava/util/List;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lokhttp3/Cookie;",
      ">;)",
      "Ljava/util/List<",
      "Lokhttp3/Cookie;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 48
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 50
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lokhttp3/Cookie;
  .line 51
    invoke-virtual { v1 }, Lokhttp3/Cookie;->persistent()Z
    move-result v2
    if-eqz v2, :L0
  .line 52
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-object v0
.end method

.method private static isCookieExpired(Lokhttp3/Cookie;)Z
  .registers 5
  .line 81
    invoke-virtual { p0 }, Lokhttp3/Cookie;->expiresAt()J
    move-result-wide v0
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    cmp-long p0, v0, v2
    if-gez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public declared-synchronized clear()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 92
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    invoke-interface { v0 }, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;->clear()V
  .line 93
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->persistor:Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    invoke-interface { v0 }, Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;->clear()V
  :L1
  .line 94
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized clearSession()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 86
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    invoke-interface { v0 }, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;->clear()V
  .line 87
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    iget-object v1, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->persistor:Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    invoke-interface { v1 }, Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;->loadAll()Ljava/util/List;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;->addAll(Ljava/util/Collection;)V
  :L1
  .line 88
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized loadForRequest(Lokhttp3/HttpUrl;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lokhttp3/HttpUrl;",
      ")",
      "Ljava/util/List<",
      "Lokhttp3/Cookie;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 7
    monitor-enter p0
  :L0
  .line 60
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 61
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 63
    iget-object v2, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    invoke-interface { v2 }, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
  .line 64
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lokhttp3/Cookie;
  .line 66
    invoke-static { v3 }, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->isCookieExpired(Lokhttp3/Cookie;)Z
    move-result v4
    if-eqz v4, :L2
  .line 67
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 68
    invoke-interface { v2 }, Ljava/util/Iterator;->remove()V
    goto :L1
  :L2
  .line 70
    invoke-virtual { v3, p1 }, Lokhttp3/Cookie;->matches(Lokhttp3/HttpUrl;)Z
    move-result v4
    if-eqz v4, :L1
  .line 71
    invoke-interface { v1, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L3
  .line 75
    iget-object p1, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->persistor:Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    invoke-interface { p1, v0 }, Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;->removeAll(Ljava/util/Collection;)V
  :L4
  .line 77
    monitor-exit p0
    return-object v1
  :L5
    move-exception p1
  :L6
    monitor-exit p0
  :L7
    throw p1
.end method

.method public declared-synchronized saveFromResponse(Lokhttp3/HttpUrl;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lokhttp3/HttpUrl;",
      "Ljava/util/List<",
      "Lokhttp3/Cookie;",
      ">;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 43
    iget-object p1, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->cache:Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    invoke-interface { p1, p2 }, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;->addAll(Ljava/util/Collection;)V
  .line 44
    iget-object p1, p0, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->persistor:Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    invoke-static { p2 }, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;->filterPersistentCookies(Ljava/util/List;)Ljava/util/List;
    move-result-object p2
    invoke-interface { p1, p2 }, Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;->saveAll(Ljava/util/Collection;)V
  :L1
  .line 45
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
