.class final Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;
.super Ljava/lang/Object;
.source "ResourceEncoderRegistry.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/provider/ResourceEncoderRegistry;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Entry"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field final encoder:Lcom/bumptech/glide/load/ResourceEncoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/ResourceEncoder<",
      "TT;>;"
    }
  .end annotation
.end field

.field private final resourceClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TT;>;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceEncoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "TT;>;",
      "Lcom/bumptech/glide/load/ResourceEncoder<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 47
    iput-object p1, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;->resourceClass:Ljava/lang/Class;
  .line 48
    iput-object p2, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;->encoder:Lcom/bumptech/glide/load/ResourceEncoder;
    return-void
.end method

.method handles(Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 3
  .line 53
    iget-object v0, p0, Lcom/bumptech/glide/provider/ResourceEncoderRegistry$Entry;->resourceClass:Ljava/lang/Class;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p1
    return p1
.end method
