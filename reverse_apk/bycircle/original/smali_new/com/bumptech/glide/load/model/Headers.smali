.class public interface abstract Lcom/bumptech/glide/load/model/Headers;
.super Ljava/lang/Object;
.source "Headers.java"

.field public final static DEFAULT:Lcom/bumptech/glide/load/model/Headers;

.field public final static NONE:Lcom/bumptech/glide/load/model/Headers;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 19
    new-instance v0, Lcom/bumptech/glide/load/model/Headers$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/model/Headers$1;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/model/Headers;->NONE:Lcom/bumptech/glide/load/model/Headers;
  .line 31
    new-instance v0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;-><init>()V
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->build()Lcom/bumptech/glide/load/model/LazyHeaders;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/model/Headers;->DEFAULT:Lcom/bumptech/glide/load/model/Headers;
    return-void
.end method

.method public abstract getHeaders()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end method
