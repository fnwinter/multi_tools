.class public abstract Lcom/king/zxing/analyze/ImageAnalyzer;
.super Ljava/lang/Object;
.implements Lcom/king/camera/scan/analyze/Analyzer;
.source "ImageAnalyzer.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/king/camera/scan/analyze/Analyzer<",
    "Lcom/google/zxing/Result;",
    ">;"
  }
.end annotation

.field private final joinQueue:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final queue:Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Queue<",
      "[B>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 3
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    iput-object v0, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->queue:Ljava/util/Queue;
  .line 30
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object v0, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->joinQueue:Ljava/util/concurrent/atomic/AtomicBoolean;
    return-void
.end method

.method public abstract analyze([BII)Lcom/google/zxing/Result;
.end method

.method public analyze(Landroidx/camera/core/ImageProxy;Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/camera/core/ImageProxy;",
      "Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener<",
      "Lcom/google/zxing/Result;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L2 .. :L11 } :L12
  .registers 14
  .line 45
    iget-object v0, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->joinQueue:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v0
    const/4 v1, 1
    if-nez v0, :L0
  .line 46
    invoke-interface { p1 }, Landroidx/camera/core/ImageProxy;->getWidth()I
    move-result v0
    invoke-interface { p1 }, Landroidx/camera/core/ImageProxy;->getHeight()I
    move-result v2
    mul-int/2addr v0, v2
  .line 47
    div-int/lit8 v2, v0, 4
    mul-int/lit8 v2, v2, 2
    add-int/2addr v0, v2
    new-array v0, v0, [B
  .line 48
    iget-object v2, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->queue:Ljava/util/Queue;
    invoke-interface { v2, v0 }, Ljava/util/Queue;->add(Ljava/lang/Object;)Z
  .line 49
    iget-object v0, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->joinQueue:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  :L0
  .line 52
    iget-object v0, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->queue:Ljava/util/Queue;
    invoke-interface { v0 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
    if-nez v0, :L1
    goto :L13
  :L1
    const/4 v2, 0
  :L2
  .line 58
    invoke-interface { p1 }, Landroidx/camera/core/ImageProxy;->getImageInfo()Landroidx/camera/core/ImageInfo;
    move-result-object v3
    invoke-interface { v3 }, Landroidx/camera/core/ImageInfo;->getRotationDegrees()I
    move-result v3
  .line 59
    invoke-interface { p1 }, Landroidx/camera/core/ImageProxy;->getWidth()I
    move-result v4
  .line 60
    invoke-interface { p1 }, Landroidx/camera/core/ImageProxy;->getHeight()I
    move-result v5
  .line 62
    invoke-static { p1, v0 }, Lcom/king/camera/scan/util/ImageUtils;->yuv_420_888toNv21(Landroidx/camera/core/ImageProxy;[B)V
    const/16 p1, 90
    const/4 v6, 0
    if-eq v3, p1, :L4
    const/16 p1, 270
    if-ne v3, p1, :L3
    goto :L4
  :L3
  .line 74
    invoke-virtual { p0, v0, v4, v5 }, Lcom/king/zxing/analyze/ImageAnalyzer;->analyze([BII)Lcom/google/zxing/Result;
    move-result-object p1
    goto :L9
  :L4
  .line 66
    array-length p1, v0
    new-array p1, p1, [B
    move v7, v6
  :L5
    if-ge v7, v5, :L8
    move v8, v6
  :L6
    if-ge v8, v4, :L7
    mul-int v9, v8, v5
    add-int/2addr v9, v5
    sub-int/2addr v9, v7
    sub-int/2addr v9, v1
    mul-int v10, v7, v4
    add-int/2addr v10, v8
  .line 69
    aget-byte v10, v0, v10
    aput-byte v10, p1, v9
    add-int/lit8 v8, v8, 1
    goto :L6
  :L7
    add-int/lit8 v7, v7, 1
    goto :L5
  :L8
  .line 72
    invoke-virtual { p0, p1, v5, v4 }, Lcom/king/zxing/analyze/ImageAnalyzer;->analyze([BII)Lcom/google/zxing/Result;
    move-result-object p1
  :L9
    if-eqz p1, :L10
  .line 77
    new-instance v1, Lcom/king/camera/scan/FrameMetadata;
    invoke-direct { v1, v4, v5, v3 }, Lcom/king/camera/scan/FrameMetadata;-><init>(III)V
  .line 81
    iget-object v3, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->joinQueue:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v3, v6 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  .line 82
    new-instance v3, Lcom/king/camera/scan/AnalyzeResult;
    const/16 v4, 17
    invoke-direct { v3, v0, v4, v1, p1 }, Lcom/king/camera/scan/AnalyzeResult;-><init>([BILcom/king/camera/scan/FrameMetadata;Ljava/lang/Object;)V
    invoke-interface { p2, v3 }, Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;->onSuccess(Lcom/king/camera/scan/AnalyzeResult;)V
    return-void
  :L10
  .line 84
    iget-object p1, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->queue:Ljava/util/Queue;
    invoke-interface { p1, v0 }, Ljava/util/Queue;->add(Ljava/lang/Object;)Z
  .line 85
    invoke-interface { p2, v2 }, Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;->onFailure(Ljava/lang/Exception;)V
  :L11
    return-void
  :L12
  .line 89
    iget-object p1, p0, Lcom/king/zxing/analyze/ImageAnalyzer;->queue:Ljava/util/Queue;
    invoke-interface { p1, v0 }, Ljava/util/Queue;->add(Ljava/lang/Object;)Z
  .line 90
    invoke-interface { p2, v2 }, Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;->onFailure(Ljava/lang/Exception;)V
  :L13
    return-void
.end method
