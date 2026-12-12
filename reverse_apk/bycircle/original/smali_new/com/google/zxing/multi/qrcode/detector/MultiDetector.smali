.class public final Lcom/google/zxing/multi/qrcode/detector/MultiDetector;
.super Lcom/google/zxing/qrcode/detector/Detector;
.source "MultiDetector.java"

.field private final static EMPTY_DETECTOR_RESULTS:[Lcom/google/zxing/common/DetectorResult;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 41
    new-array v0, v0, [Lcom/google/zxing/common/DetectorResult;
    sput-object v0, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;->EMPTY_DETECTOR_RESULTS:[Lcom/google/zxing/common/DetectorResult;
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .registers 2
  .line 44
    invoke-direct { p0, p1 }, Lcom/google/zxing/qrcode/detector/Detector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    return-void
.end method

.method public detectMulti(Ljava/util/Map;)[Lcom/google/zxing/common/DetectorResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)[",
      "Lcom/google/zxing/common/DetectorResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/ReaderException; { :L3 .. :L4 } :L4
  .registers 6
  .line 48
    invoke-virtual { p0 }, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;->getImage()Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    if-nez p1, :L0
    const/4 v1, 0
    goto :L1
  :L0
  .line 49
    sget-object v1, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
  .line 50
    invoke-interface { p1, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/ResultPointCallback;
  :L1
  .line 51
    new-instance v2, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;
    invoke-direct { v2, v0, v1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPointCallback;)V
  .line 52
    invoke-virtual { v2, p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->findMulti(Ljava/util/Map;)[Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    move-result-object p1
  .line 54
    array-length v0, p1
    if-eqz v0, :L7
  .line 58
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 59
    array-length v1, p1
    const/4 v2, 0
  :L2
    if-ge v2, v1, :L5
    aget-object v3, p1, v2
  :L3
  .line 61
    invoke-virtual { p0, v3 }, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;->processFinderPatternInfo(Lcom/google/zxing/qrcode/detector/FinderPatternInfo;)Lcom/google/zxing/common/DetectorResult;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L5
  .line 66
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L6
  .line 67
    sget-object p1, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;->EMPTY_DETECTOR_RESULTS:[Lcom/google/zxing/common/DetectorResult;
    return-object p1
  :L6
  .line 69
    sget-object p1, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;->EMPTY_DETECTOR_RESULTS:[Lcom/google/zxing/common/DetectorResult;
    invoke-interface { v0, p1 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/common/DetectorResult;
    return-object p1
  :L7
  .line 55
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
