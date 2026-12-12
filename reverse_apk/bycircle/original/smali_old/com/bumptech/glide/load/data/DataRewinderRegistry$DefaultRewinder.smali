.class final Lcom/bumptech/glide/load/data/DataRewinderRegistry$DefaultRewinder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataRewinder;
.source "DataRewinderRegistry.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/DataRewinderRegistry;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DefaultRewinder"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataRewinder<",
    "Ljava/lang/Object;",
    ">;"
  }
.end annotation

.field private final data:Ljava/lang/Object;

.method constructor <init>(Ljava/lang/Object;)V
  .registers 2
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 57
    iput-object p1, p0, Lcom/bumptech/glide/load/data/DataRewinderRegistry$DefaultRewinder;->data:Ljava/lang/Object;
    return-void
.end method

.method public cleanup()V
  .registers 1
    return-void
.end method

.method public rewindAndGet()Ljava/lang/Object;
  .registers 2
  .line 63
    iget-object v0, p0, Lcom/bumptech/glide/load/data/DataRewinderRegistry$DefaultRewinder;->data:Ljava/lang/Object;
    return-object v0
.end method
