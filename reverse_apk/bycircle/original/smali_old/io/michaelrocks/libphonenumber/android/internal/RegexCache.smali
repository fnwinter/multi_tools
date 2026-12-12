.class public Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
.super Ljava/lang/Object;
.source "RegexCache.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
  }
.end annotation

.field private cache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache<",
      "Ljava/lang/String;",
      "Ljava/util/regex/Pattern;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "size"
    }
  .end annotation
  .registers 3
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    new-instance v0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
    invoke-direct { v0, p1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;-><init>(I)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->cache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
    return-void
.end method

.method containsRegex(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regex"
    }
  .end annotation
  .registers 3
  .line 46
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->cache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
    invoke-virtual { v0, p1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regex"
    }
  .end annotation
  .registers 4
  .line 36
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->cache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
    invoke-virtual { v0, p1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/regex/Pattern;
    if-nez v0, :L0
  .line 38
    invoke-static { p1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
  .line 39
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->cache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
    invoke-virtual { v1, p1, v0 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V
  :L0
    return-object v0
.end method
