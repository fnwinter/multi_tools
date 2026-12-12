.class Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
.super Ljava/lang/Object;
.source "MultiPointOutputStream.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "StreamsState"
.end annotation

.field isNoMoreStream:Z

.field newNoMoreStreamBlockList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field noMoreStreamBlockList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 348
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 351
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->noMoreStreamBlockList:Ljava/util/List;
  .line 354
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->newNoMoreStreamBlockList:Ljava/util/List;
    return-void
.end method

.method isStreamsEndOrChanged()Z
  .registers 2
  .line 357
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isNoMoreStream:Z
    if-nez v0, :L1
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->newNoMoreStreamBlockList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method
