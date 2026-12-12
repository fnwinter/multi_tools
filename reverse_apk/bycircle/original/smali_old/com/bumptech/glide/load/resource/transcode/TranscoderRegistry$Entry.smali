.class final Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;
.super Ljava/lang/Object;
.source "TranscoderRegistry.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Entry"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Z:",
    "Ljava/lang/Object;",
    "R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private final fromClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TZ;>;"
    }
  .end annotation
.end field

.field private final toClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TR;>;"
    }
  .end annotation
.end field

.field final transcoder:Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder<",
      "TZ;TR;>;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "TZ;>;",
      "Ljava/lang/Class<",
      "TR;>;",
      "Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder<",
      "TZ;TR;>;)V"
    }
  .end annotation
  .registers 4
  .line 89
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 90
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->fromClass:Ljava/lang/Class;
  .line 91
    iput-object p2, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->toClass:Ljava/lang/Class;
  .line 92
    iput-object p3, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->transcoder:Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
    return-void
.end method

.method public handles(Ljava/lang/Class;Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 4
  .line 102
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->fromClass:Ljava/lang/Class;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry;->toClass:Ljava/lang/Class;
    invoke-virtual { p2, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method
