.class public Lcom/bumptech/glide/provider/EncoderRegistry;
.super Ljava/lang/Object;
.source "EncoderRegistry.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/provider/EncoderRegistry$Entry;
  }
.end annotation

.field private final encoders:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/provider/EncoderRegistry$Entry<",
      "*>;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 13
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/provider/EncoderRegistry;->encoders:Ljava/util/List;
    return-void
.end method

.method public declared-synchronized append(Ljava/lang/Class;Lcom/bumptech/glide/load/Encoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;",
      "Lcom/bumptech/glide/load/Encoder<",
      "TT;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 27
    iget-object v0, p0, Lcom/bumptech/glide/provider/EncoderRegistry;->encoders:Ljava/util/List;
    new-instance v1, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;
    invoke-direct { v1, p1, p2 }, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;-><init>(Ljava/lang/Class;Lcom/bumptech/glide/load/Encoder;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 28
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized getEncoder(Ljava/lang/Class;)Lcom/bumptech/glide/load/Encoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)",
      "Lcom/bumptech/glide/load/Encoder<",
      "TT;>;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 5
    monitor-enter p0
  :L0
  .line 18
    iget-object v0, p0, Lcom/bumptech/glide/provider/EncoderRegistry;->encoders:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;
  .line 19
    invoke-virtual { v1, p1 }, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;->handles(Ljava/lang/Class;)Z
    move-result v2
    if-eqz v2, :L1
  .line 20
    iget-object p1, v1, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;->encoder:Lcom/bumptech/glide/load/Encoder;
  :L2
    monitor-exit p0
    return-object p1
  :L3
  .line 23
    monitor-exit p0
    const/4 p1, 0
    return-object p1
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method public declared-synchronized prepend(Ljava/lang/Class;Lcom/bumptech/glide/load/Encoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;",
      "Lcom/bumptech/glide/load/Encoder<",
      "TT;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 31
    iget-object v0, p0, Lcom/bumptech/glide/provider/EncoderRegistry;->encoders:Ljava/util/List;
    new-instance v1, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;
    invoke-direct { v1, p1, p2 }, Lcom/bumptech/glide/provider/EncoderRegistry$Entry;-><init>(Ljava/lang/Class;Lcom/bumptech/glide/load/Encoder;)V
    const/4 p1, 0
    invoke-interface { v0, p1, v1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L1
  .line 32
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
