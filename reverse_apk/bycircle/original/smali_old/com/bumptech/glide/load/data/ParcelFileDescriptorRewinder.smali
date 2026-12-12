.class public final Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataRewinder;
.source "ParcelFileDescriptorRewinder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;,
    Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$Factory;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataRewinder<",
    "Landroid/os/ParcelFileDescriptor;",
    ">;"
  }
.end annotation

.field private final rewinder:Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;

.method public constructor <init>(Landroid/os/ParcelFileDescriptor;)V
  .registers 3
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    new-instance v0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;-><init>(Landroid/os/ParcelFileDescriptor;)V
    iput-object v0, p0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;->rewinder:Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;
    return-void
.end method

.method public static isSupported()Z
  .registers 1
    const/4 v0, 1
    return v0
.end method

.method public cleanup()V
  .registers 1
    return-void
.end method

.method public rewindAndGet()Landroid/os/ParcelFileDescriptor;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 34
    iget-object v0, p0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;->rewinder:Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;->rewind()Landroid/os/ParcelFileDescriptor;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic rewindAndGet()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 16
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;->rewindAndGet()Landroid/os/ParcelFileDescriptor;
    move-result-object v0
    return-object v0
.end method
