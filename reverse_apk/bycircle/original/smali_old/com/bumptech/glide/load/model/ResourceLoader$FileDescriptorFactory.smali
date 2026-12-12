.class public Lcom/bumptech/glide/load/model/ResourceLoader$FileDescriptorFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "ResourceLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/ResourceLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "FileDescriptorFactory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "Ljava/lang/Integer;",
    "Landroid/os/ParcelFileDescriptor;",
    ">;"
  }
.end annotation

.field private final resources:Landroid/content/res/Resources;

.method public constructor <init>(Landroid/content/res/Resources;)V
  .registers 2
  .line 91
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 92
    iput-object p1, p0, Lcom/bumptech/glide/load/model/ResourceLoader$FileDescriptorFactory;->resources:Landroid/content/res/Resources;
    return-void
.end method

.method public build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Ljava/lang/Integer;",
      "Landroid/os/ParcelFileDescriptor;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 98
    new-instance v0, Lcom/bumptech/glide/load/model/ResourceLoader;
    iget-object v1, p0, Lcom/bumptech/glide/load/model/ResourceLoader$FileDescriptorFactory;->resources:Landroid/content/res/Resources;
    const-class v2, Landroid/net/Uri;
    const-class v3, Landroid/os/ParcelFileDescriptor;
  .line 99
    invoke-virtual { p1, v2, v3 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->build(Ljava/lang/Class;Ljava/lang/Class;)Lcom/bumptech/glide/load/model/ModelLoader;
    move-result-object p1
    invoke-direct { v0, v1, p1 }, Lcom/bumptech/glide/load/model/ResourceLoader;-><init>(Landroid/content/res/Resources;Lcom/bumptech/glide/load/model/ModelLoader;)V
    return-object v0
.end method

.method public teardown()V
  .registers 1
    return-void
.end method
