.class public final Lcom/bumptech/glide/load/Options;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Key;
.source "Options.java"

.field private final values:Landroidx/collection/ArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/ArrayMap<",
      "Lcom/bumptech/glide/load/Option<",
      "*>;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    new-instance v0, Lcom/bumptech/glide/util/CachedHashCodeArrayMap;
    invoke-direct { v0 }, Lcom/bumptech/glide/util/CachedHashCodeArrayMap;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    return-void
.end method

.method private static updateDiskCacheKey(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;Ljava/security/MessageDigest;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/Option<",
      "TT;>;",
      "Ljava/lang/Object;",
      "Ljava/security/MessageDigest;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 61
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/Option;->update(Ljava/lang/Object;Ljava/security/MessageDigest;)V
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
  .line 32
    instance-of v0, p1, Lcom/bumptech/glide/load/Options;
    if-eqz v0, :L0
  .line 33
    check-cast p1, Lcom/bumptech/glide/load/Options;
  .line 34
    iget-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    iget-object p1, p1, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public get(Lcom/bumptech/glide/load/Option;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/Option<",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 3
  .line 27
    iget-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L0
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/Option;->getDefaultValue()Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public hashCode()I
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0 }, Landroidx/collection/ArrayMap;->hashCode()I
    move-result v0
    return v0
.end method

.method public putAll(Lcom/bumptech/glide/load/Options;)V
  .registers 3
  .line 15
    iget-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    iget-object p1, p1, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->putAll(Landroidx/collection/SimpleArrayMap;)V
    return-void
.end method

.method public set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/load/Options;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/Option<",
      "TT;>;TT;)",
      "Lcom/bumptech/glide/load/Options;"
    }
  .end annotation
  .registers 4
  .line 20
    iget-object v0, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1, p2 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object p0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 55
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Options{values="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
  .registers 5
    const/4 v0, 0
  :L0
  .line 46
    iget-object v1, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v1 }, Landroidx/collection/ArrayMap;->size()I
    move-result v1
    if-ge v0, v1, :L1
  .line 47
    iget-object v1, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v1, v0 }, Landroidx/collection/ArrayMap;->keyAt(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/load/Option;
  .line 48
    iget-object v2, p0, Lcom/bumptech/glide/load/Options;->values:Landroidx/collection/ArrayMap;
    invoke-virtual { v2, v0 }, Landroidx/collection/ArrayMap;->valueAt(I)Ljava/lang/Object;
    move-result-object v2
  .line 49
    invoke-static { v1, v2, p1 }, Lcom/bumptech/glide/load/Options;->updateDiskCacheKey(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;Ljava/security/MessageDigest;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method
