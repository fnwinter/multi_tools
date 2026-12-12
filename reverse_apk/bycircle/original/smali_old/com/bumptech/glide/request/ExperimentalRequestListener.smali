.class public abstract Lcom/bumptech/glide/request/ExperimentalRequestListener;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/RequestListener;
.source "ExperimentalRequestListener.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<ResourceT:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/RequestListener<",
    "TResourceT;>;"
  }
.end annotation
.annotation runtime Ljava/lang/Deprecated;
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract onResourceReady(Ljava/lang/Object;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;ZZ)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TResourceT;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/request/target/Target<",
      "TResourceT;>;",
      "Lcom/bumptech/glide/load/DataSource;",
      "ZZ)Z"
    }
  .end annotation
.end method
