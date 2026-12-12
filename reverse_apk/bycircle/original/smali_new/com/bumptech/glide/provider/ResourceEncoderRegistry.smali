.class public Lcom/bumptech/glide/provider/ResourceEncoderRegistry;
.super Ljava/lang/Object;
.source "ResourceEncoderRegistry.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;
  }
.end annotation

.field private final encoders:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry<",
      "*>;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry;->encoders:Ljava/util/List;
    return-void
.end method

.method public declared-synchronized append(Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceEncoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TZ;>;",
      "Lcom/bumptech/glide/load/ResourceEncoder<",
      "TZ;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 20
    iget-object v0, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry;->encoders:Ljava/util/List;
    new-instance v1, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;
    invoke-direct { v1, p1, p2 }, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;-><init>(Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceEncoder;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 21
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized get(Ljava/lang/Class;)Lcom/bumptech/glide/load/ResourceEncoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TZ;>;)",
      "Lcom/bumptech/glide/load/ResourceEncoder<",
      "TZ;>;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 6
    monitor-enter p0
  :L0
  .line 32
    iget-object v0, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry;->encoders:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
  .line 33
    iget-object v2, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry;->encoders:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;
  .line 34
    invoke-virtual { v2, p1 }, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;->handles(Ljava/lang/Class;)Z
    move-result v3
    if-eqz v3, :L3
  .line 35
    iget-object p1, v2, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;->encoder:Lcom/bumptech/glide/load/ResourceEncoder;
  :L2
    monitor-exit p0
    return-object p1
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 39
    monitor-exit p0
    const/4 p1, 0
    return-object p1
  :L5
    move-exception p1
  :L6
    monitor-exit p0
  :L7
    throw p1
.end method

.method public declared-synchronized prepend(Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceEncoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TZ;>;",
      "Lcom/bumptech/glide/load/ResourceEncoder<",
      "TZ;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 25
    iget-object v0, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry;->encoders:Ljava/util/List;
    new-instance v1, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;
    invoke-direct { v1, p1, p2 }, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;-><init>(Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceEncoder;)V
    const/4 p1, 0
    invoke-interface { v0, p1, v1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L1
  .line 26
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
