.class final Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner$UniqueKey;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Key;
.source "BitmapPreFillRunner.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "UniqueKey"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 173
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
  .registers 2
  .line 177
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    invoke-direct { p1 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw p1
.end method
