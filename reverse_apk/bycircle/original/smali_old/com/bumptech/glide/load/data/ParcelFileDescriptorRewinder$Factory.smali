.class public final Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataRewinder$Factory;
.source "ParcelFileDescriptorRewinder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Factory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataRewinder$Factory<",
    "Landroid/os/ParcelFileDescriptor;",
    ">;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build(Landroid/os/ParcelFileDescriptor;)Lcom/bumptech/glide/load/data/DataRewinder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/ParcelFileDescriptor;",
      ")",
      "Lcom/bumptech/glide/load/data/DataRewinder<",
      "Landroid/os/ParcelFileDescriptor;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 52
    new-instance v0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;-><init>(Landroid/os/ParcelFileDescriptor;)V
    return-object v0
.end method

.method public bridge synthetic build(Ljava/lang/Object;)Lcom/bumptech/glide/load/data/DataRewinder;
  .registers 2
  .line 45
    check-cast p1, Landroid/os/ParcelFileDescriptor;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$Factory;->build(Landroid/os/ParcelFileDescriptor;)Lcom/bumptech/glide/load/data/DataRewinder;
    move-result-object p1
    return-object p1
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "Landroid/os/ParcelFileDescriptor;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 58
    const-class v0, Landroid/os/ParcelFileDescriptor;
    return-object v0
.end method
