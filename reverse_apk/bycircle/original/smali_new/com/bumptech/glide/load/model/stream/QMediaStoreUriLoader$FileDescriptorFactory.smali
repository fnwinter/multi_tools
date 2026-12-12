.class public final Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$FileDescriptorFactory;
.super Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$Factory;
.source "QMediaStoreUriLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "FileDescriptorFactory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$Factory<",
    "Landroid/os/ParcelFileDescriptor;",
    ">;"
  }
.end annotation

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .line 239
    const-class v0, Landroid/os/ParcelFileDescriptor;
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$Factory;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    return-void
.end method
