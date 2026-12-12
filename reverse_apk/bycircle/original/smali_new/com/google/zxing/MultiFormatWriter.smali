.class public final Lcom/google/zxing/MultiFormatWriter;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Writer;
.source "MultiFormatWriter.java"

.method public constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
  .line 49
    invoke-virtual/range { v0 .. v5 }, Lcom/google/zxing/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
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
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 13
  .line 59
    sget-object v0, Lcom/google/zxing/MultiFormatWriter$1;->$SwitchMap$com$google$zxing$BarcodeFormat:[I
    invoke-virtual { p2 }, Lcom/google/zxing/BarcodeFormat;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L14
    move-object v3, p2
  .line 100
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "No encoder available for format "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L0
  .line 97
    new-instance v0, Lcom/google/zxing/aztec/AztecWriter;
    invoke-direct { v0 }, Lcom/google/zxing/aztec/AztecWriter;-><init>()V
    goto :L13
  :L1
  .line 94
    new-instance v0, Lcom/google/zxing/datamatrix/DataMatrixWriter;
    invoke-direct { v0 }, Lcom/google/zxing/datamatrix/DataMatrixWriter;-><init>()V
    goto :L13
  :L2
  .line 91
    new-instance v0, Lcom/google/zxing/oned/CodaBarWriter;
    invoke-direct { v0 }, Lcom/google/zxing/oned/CodaBarWriter;-><init>()V
    goto :L13
  :L3
  .line 88
    new-instance v0, Lcom/google/zxing/pdf417/PDF417Writer;
    invoke-direct { v0 }, Lcom/google/zxing/pdf417/PDF417Writer;-><init>()V
    goto :L13
  :L4
  .line 85
    new-instance v0, Lcom/google/zxing/oned/ITFWriter;
    invoke-direct { v0 }, Lcom/google/zxing/oned/ITFWriter;-><init>()V
    goto :L13
  :L5
  .line 82
    new-instance v0, Lcom/google/zxing/oned/Code128Writer;
    invoke-direct { v0 }, Lcom/google/zxing/oned/Code128Writer;-><init>()V
    goto :L13
  :L6
  .line 79
    new-instance v0, Lcom/google/zxing/oned/Code93Writer;
    invoke-direct { v0 }, Lcom/google/zxing/oned/Code93Writer;-><init>()V
    goto :L13
  :L7
  .line 76
    new-instance v0, Lcom/google/zxing/oned/Code39Writer;
    invoke-direct { v0 }, Lcom/google/zxing/oned/Code39Writer;-><init>()V
    goto :L13
  :L8
  .line 73
    new-instance v0, Lcom/google/zxing/qrcode/QRCodeWriter;
    invoke-direct { v0 }, Lcom/google/zxing/qrcode/QRCodeWriter;-><init>()V
    goto :L13
  :L9
  .line 70
    new-instance v0, Lcom/google/zxing/oned/UPCAWriter;
    invoke-direct { v0 }, Lcom/google/zxing/oned/UPCAWriter;-><init>()V
    goto :L13
  :L10
  .line 67
    new-instance v0, Lcom/google/zxing/oned/EAN13Writer;
    invoke-direct { v0 }, Lcom/google/zxing/oned/EAN13Writer;-><init>()V
    goto :L13
  :L11
  .line 64
    new-instance v0, Lcom/google/zxing/oned/UPCEWriter;
    invoke-direct { v0 }, Lcom/google/zxing/oned/UPCEWriter;-><init>()V
    goto :L13
  :L12
  .line 61
    new-instance v0, Lcom/google/zxing/oned/EAN8Writer;
    invoke-direct { v0 }, Lcom/google/zxing/oned/EAN8Writer;-><init>()V
  :L13
    move-object v2, p1
    move-object v3, p2
    move v4, p3
    move v5, p4
    move-object v6, p5
    move-object v1, v0
  .line 102
    invoke-interface/range { v1 .. v6 }, Lcom/google/zxing/Writer;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
  :L14
  .packed-switch 1
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method
