.class final Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.implements Ljava/io/Serializable;
.source "MultiFinderPatternFinder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "ModuleSizeComparator"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Lcom/google/zxing/qrcode/detector/FinderPattern;",
    ">;",
    "Ljava/io/Serializable;"
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 81
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$1;)V
  .registers 2
  .line 81
    invoke-direct { p0 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;-><init>()V
    return-void
.end method

.method public compare(Lcom/google/zxing/qrcode/detector/FinderPattern;Lcom/google/zxing/qrcode/detector/FinderPattern;)I
  .registers 6
  .line 84
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result p2
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result p1
    sub-float/2addr p2, p1
    float-to-double p1, p2
    const-wide/16 v0, 0
    cmpg-double v2, p1, v0
    if-gez v2, :L0
    const/4 p1, -1
    goto :L2
  :L0
    cmpl-double p1, p1, v0
    if-lez p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 81
    check-cast p1, Lcom/google/zxing/qrcode/detector/FinderPattern;
    check-cast p2, Lcom/google/zxing/qrcode/detector/FinderPattern;
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;->compare(Lcom/google/zxing/qrcode/detector/FinderPattern;Lcom/google/zxing/qrcode/detector/FinderPattern;)I
    move-result p1
    return p1
.end method
