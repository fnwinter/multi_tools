.class final Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;
.super Ljava/lang/Object;
.source "ParcelFileDescriptorRewinder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "InternalRewinder"
.end annotation

.field private final parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

.method constructor <init>(Landroid/os/ParcelFileDescriptor;)V
  .registers 2
  .line 71
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    iput-object p1, p0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;
    return-void
.end method

.method rewind()Landroid/os/ParcelFileDescriptor;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Landroid/system/ErrnoException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 77
    iget-object v0, p0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;
    invoke-virtual { v0 }, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object v0
    sget v1, Landroid/system/OsConstants;->SEEK_SET:I
    const-wide/16 v2, 0
    invoke-static { v0, v2, v3, v1 }, Landroid/system/Os;->lseek(Ljava/io/FileDescriptor;JI)J
  :L1
  .line 81
    iget-object v0, p0, Lcom/bumptech/glide/load/data/ParcelFileDescriptorRewinder$InternalRewinder;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;
    return-object v0
  :L2
    move-exception v0
  .line 79
    new-instance v1, Ljava/io/IOException;
    invoke-direct { v1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method
