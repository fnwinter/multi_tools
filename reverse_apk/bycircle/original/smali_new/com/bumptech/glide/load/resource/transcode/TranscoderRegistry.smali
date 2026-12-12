.class public Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry;
.super Ljava/lang/Object;
.source "TranscoderRegistry.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;
  }
.end annotation

.field private final transcoders:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry<",
      "**>;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 13
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry;->transcoders:Ljava/util/List;
    return-void
.end method

.method public declared-synchronized get(Ljava/lang/Class;Ljava/lang/Class;)Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TZ;>;",
      "Ljava/lang/Class<",
      "TR;>;)",
      "Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder<",
      "TZ;TR;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L2 .. :L4 } :L6
  .catchall { :L5 .. :L7 } :L6
  .registers 6
    monitor-enter p0
  :L0
  .line 49
    invoke-virtual { p2, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L2
  .line 50
    invoke-static { }, Lcom/bumptech/glide/load/resource/transcode/UnitTranscoder;->get()Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
    move-result-object p1
  :L1
    monitor-exit p0
    return-object p1
  :L2
  .line 52
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry;->transcoders:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;
  .line 53
    invoke-virtual { v1, p1, p2 }, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->handles(Ljava/lang/Class;Ljava/lang/Class;)Z
    move-result v2
    if-eqz v2, :L3
  .line 54
    iget-object p1, v1, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->transcoder:Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
  :L4
    monitor-exit p0
    return-object p1
  :L5
  .line 58
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "No transcoder registered to transcode from "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " to "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
    move-exception p1
    monitor-exit p0
  :L7
    throw p1
.end method

.method public declared-synchronized getTranscodeClasses(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TZ;>;",
      "Ljava/lang/Class<",
      "TR;>;)",
      "Ljava/util/List<",
      "Ljava/lang/Class<",
      "TR;>;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L2 .. :L4 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 6
    monitor-enter p0
  :L0
  .line 65
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 67
    invoke-virtual { p2, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v1
    if-eqz v1, :L2
  .line 68
    invoke-interface { v0, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 69
    monitor-exit p0
    return-object v0
  :L2
  .line 72
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry;->transcoders:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;
  .line 73
    invoke-virtual { v2, p1, p2 }, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->handles(Ljava/lang/Class;Ljava/lang/Class;)Z
    move-result v2
    if-eqz v2, :L3
  .line 74
    invoke-interface { v0, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    goto :L3
  :L5
  .line 78
    monitor-exit p0
    return-object v0
  :L6
    move-exception p1
  :L7
    monitor-exit p0
  :L8
    throw p1
.end method

.method public declared-synchronized register(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TZ;>;",
      "Ljava/lang/Class<",
      "TR;>;",
      "Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder<",
      "TZ;TR;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 6
    monitor-enter p0
  :L0
  .line 29
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry;->transcoders:Ljava/util/List;
    new-instance v1, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;
    invoke-direct { v1, p1, p2, p3 }, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;-><init>(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 30
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
