.class Lcom/bumptech/glide/load/model/FileLoader$FileDescriptorFactory$1;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
.source "FileLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bumptech/glide/load/model/FileLoader$FileDescriptorFactory;-><init>()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/FileLoader$FileOpener<",
    "Landroid/os/ParcelFileDescriptor;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 162
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public close(Landroid/os/ParcelFileDescriptor;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 170
    invoke-virtual { p1 }, Landroid/os/ParcelFileDescriptor;->close()V
    return-void
.end method

.method public bridge synthetic close(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 162
    check-cast p1, Landroid/os/ParcelFileDescriptor;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/model/FileLoader$FileDescriptorFactory$1;->close(Landroid/os/ParcelFileDescriptor;)V
    return-void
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
  .line 175
    const-class v0, Landroid/os/ParcelFileDescriptor;
    return-object v0
.end method

.method public open(Ljava/io/File;)Landroid/os/ParcelFileDescriptor;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 3
    const/high16 v0, 4096
  .line 165
    invoke-static { p1, v0 }, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic open(Ljava/io/File;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 2
  .line 162
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/model/FileLoader$FileDescriptorFactory$1;->open(Ljava/io/File;)Landroid/os/ParcelFileDescriptor;
    move-result-object p1
    return-object p1
.end method
