.class public interface abstract Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
.super Ljava/lang/Object;
.implements Ljava/lang/Iterable;
.source "CookieCache.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/lang/Iterable<",
    "Lokhttp3/Cookie;",
    ">;"
  }
.end annotation

.method public abstract addAll(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Lokhttp3/Cookie;",
      ">;)V"
    }
  .end annotation
.end method

.method public abstract clear()V
.end method
