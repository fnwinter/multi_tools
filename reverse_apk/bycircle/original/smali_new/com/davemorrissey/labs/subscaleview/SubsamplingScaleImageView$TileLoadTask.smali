.class Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;
.super Landroid/os/AsyncTask;
.source "SubsamplingScaleImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "TileLoadTask"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/os/AsyncTask<",
    "Ljava/lang/Void;",
    "Ljava/lang/Void;",
    "Landroid/graphics/Bitmap;",
    ">;"
  }
.end annotation

.field private final decoderRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;",
      ">;"
    }
  .end annotation
.end field

.field private exception:Ljava/lang/Exception;

.field private final tileRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;",
      ">;"
    }
  .end annotation
.end field

.field private final viewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)V
  .registers 5
  .line 1634
    invoke-direct { p0 }, Landroid/os/AsyncTask;-><init>()V
  .line 1635
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->viewRef:Ljava/lang/ref/WeakReference;
  .line 1636
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-direct { p1, p2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->decoderRef:Ljava/lang/ref/WeakReference;
  .line 1637
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-direct { p1, p3 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->tileRef:Ljava/lang/ref/WeakReference;
    const/4 p1, 1
  .line 1638
    invoke-static { p3, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4002(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
    return-void
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L11
  .catch Ljava/lang/OutOfMemoryError; { :L0 .. :L1 } :L10
  .catchall { :L1 .. :L3 } :L7
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L11
  .catch Ljava/lang/OutOfMemoryError; { :L3 .. :L4 } :L10
  .catchall { :L5 .. :L6 } :L7
  .catch Ljava/lang/Exception; { :L6 .. :L9 } :L11
  .catch Ljava/lang/OutOfMemoryError; { :L6 .. :L9 } :L10
  .registers 8
  :L0
  .line 1644
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
  .line 1645
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->decoderRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
  .line 1646
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->tileRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
    const/4 v2, 0
    if-eqz v0, :L8
    if-eqz v1, :L8
    if-eqz p1, :L8
  .line 1647
    invoke-interface { v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;->isReady()Z
    move-result v3
    if-eqz v3, :L8
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v3
    if-eqz v3, :L8
  .line 1648
    const-string v3, "TileLoadTask.doInBackground, tile.sRect=%s, tile.sampleSize=%d"
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v4
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v4, v5 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { p1, v3, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1649
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Ljava/util/concurrent/locks/ReadWriteLock;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L1
  .line 1651
    invoke-interface { v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;->isReady()Z
    move-result v3
    if-eqz v3, :L5
  .line 1653
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$5000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v3
    invoke-static { p1, v2, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .line 1654
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/Rect;
    move-result-object v2
    if-eqz v2, :L2
  .line 1655
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$5000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/Rect;
    move-result-object v3
    iget v3, v3, Landroid/graphics/Rect;->left:I
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/Rect;
    move-result-object v4
    iget v4, v4, Landroid/graphics/Rect;->top:I
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Rect;->offset(II)V
  :L2
  .line 1657
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$5000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v1
    invoke-interface { v0, v2, v1 }, Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;->decodeRegion(Landroid/graphics/Rect;I)Landroid/graphics/Bitmap;
    move-result-object v0
  :L3
  .line 1662
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Ljava/util/concurrent/locks/ReadWriteLock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  :L4
    return-object v0
  :L5
  .line 1659
    invoke-static { v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4002(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  :L6
  .line 1662
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Ljava/util/concurrent/locks/ReadWriteLock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    goto :L12
  :L7
    move-exception v0
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Ljava/util/concurrent/locks/ReadWriteLock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw v0
  :L8
    if-eqz v1, :L12
  .line 1665
    invoke-static { v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4002(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  :L9
    goto :L12
  :L10
    move-exception p1
  .line 1671
    invoke-static { }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5400()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Failed to decode tile - OutOfMemoryError"
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 1672
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;
    goto :L12
  :L11
    move-exception p1
  .line 1668
    invoke-static { }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5400()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Failed to decode tile"
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 1669
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;
  :L12
    const/4 p1, 0
    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 1628
    check-cast p1, [Ljava/lang/Void;
    invoke-virtual { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    move-result-object p1
    return-object p1
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
  .registers 4
  .line 1679
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
  .line 1680
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->tileRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
    if-eqz v0, :L1
    if-eqz v1, :L1
    if-eqz p1, :L0
  .line 1683
    invoke-static { v1, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    const/4 p1, 0
  .line 1684
    invoke-static { v1, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4002(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  .line 1685
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5900(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)V
    return-void
  :L0
  .line 1686
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;
    if-eqz p1, :L1
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    move-result-object p1
    if-eqz p1, :L1
  .line 1687
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->access$5600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    move-result-object p1
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;
    invoke-interface { p1, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onTileLoadError(Ljava/lang/Exception;)V
  :L1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
  .registers 2
  .line 1628
    check-cast p1, Landroid/graphics/Bitmap;
    invoke-virtual { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;->onPostExecute(Landroid/graphics/Bitmap;)V
    return-void
.end method
