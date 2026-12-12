.class public final Lcom/google/zxing/oned/UPCAWriter;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Writer;
.source "UPCAWriter.java"

.field private final subWriter:Lcom/google/zxing/oned/EAN13Writer;

.method public constructor <init>()V
  .registers 2
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    new-instance v0, Lcom/google/zxing/oned/EAN13Writer;
    invoke-direct { v0 }, Lcom/google/zxing/oned/EAN13Writer;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCAWriter;->subWriter:Lcom/google/zxing/oned/EAN13Writer;
    return-void
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
  .line 37
    invoke-virtual/range { v0 .. v5 }, Lcom/google/zxing/oned/UPCAWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/BitMatrix;"
    }
  .end annotation
  .registers 13
  .line 46
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    if-ne p2, v0, :L0
  .line 50
    iget-object v1, p0, Lcom/google/zxing/oned/UPCAWriter;->subWriter:Lcom/google/zxing/oned/EAN13Writer;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "0"
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    move v4, p3
    move v5, p4
    move-object v6, p5
    invoke-virtual/range { v1 .. v6 }, Lcom/google/zxing/oned/EAN13Writer;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
  :L0
  .line 47
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Can only encode UPC-A, but got "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
