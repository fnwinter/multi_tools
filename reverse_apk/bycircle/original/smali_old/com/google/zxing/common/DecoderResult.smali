.class public final Lcom/google/zxing/common/DecoderResult;
.super Ljava/lang/Object;
.source "DecoderResult.java"

.field private final byteSegments:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "[B>;"
    }
  .end annotation
.end field

.field private final ecLevel:Ljava/lang/String;

.field private erasures:Ljava/lang/Integer;

.field private errorsCorrected:Ljava/lang/Integer;

.field private numBits:I

.field private other:Ljava/lang/Object;

.field private final rawBytes:[B

.field private final structuredAppendParity:I

.field private final structuredAppendSequenceNumber:I

.field private final symbologyModifier:I

.field private final text:Ljava/lang/String;

.method public constructor <init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "[B>;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 13
    const/4 v6, -1
    const/4 v7, 0
    const/4 v5, -1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
  .line 46
    invoke-direct/range { v0 .. v7 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;III)V
    return-void
.end method

.method public constructor <init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "[B>;",
      "Ljava/lang/String;",
      "I)V"
    }
  .end annotation
  .registers 14
    const/4 v5, -1
    const/4 v6, -1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move v7, p5
  .line 54
    invoke-direct/range { v0 .. v7 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;III)V
    return-void
.end method

.method public constructor <init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "[B>;",
      "Ljava/lang/String;",
      "II)V"
    }
  .end annotation
  .registers 15
    const/4 v7, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move v5, p5
    move v6, p6
  .line 63
    invoke-direct/range { v0 .. v7 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;III)V
    return-void
.end method

.method public constructor <init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "[B>;",
      "Ljava/lang/String;",
      "III)V"
    }
  .end annotation
  .registers 8
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 73
    iput-object p1, p0, Lcom/google/zxing/common/DecoderResult;->rawBytes:[B
    if-nez p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
  .line 74
    array-length p1, p1
    mul-int/lit8 p1, p1, 8
  :L1
    iput p1, p0, Lcom/google/zxing/common/DecoderResult;->numBits:I
  .line 75
    iput-object p2, p0, Lcom/google/zxing/common/DecoderResult;->text:Ljava/lang/String;
  .line 76
    iput-object p3, p0, Lcom/google/zxing/common/DecoderResult;->byteSegments:Ljava/util/List;
  .line 77
    iput-object p4, p0, Lcom/google/zxing/common/DecoderResult;->ecLevel:Ljava/lang/String;
  .line 78
    iput p6, p0, Lcom/google/zxing/common/DecoderResult;->structuredAppendParity:I
  .line 79
    iput p5, p0, Lcom/google/zxing/common/DecoderResult;->structuredAppendSequenceNumber:I
  .line 80
    iput p7, p0, Lcom/google/zxing/common/DecoderResult;->symbologyModifier:I
    return-void
.end method

.method public getByteSegments()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "[B>;"
    }
  .end annotation
  .registers 2
  .line 117
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->byteSegments:Ljava/util/List;
    return-object v0
.end method

.method public getECLevel()Ljava/lang/String;
  .registers 2
  .line 124
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->ecLevel:Ljava/lang/String;
    return-object v0
.end method

.method public getErasures()Ljava/lang/Integer;
  .registers 2
  .line 142
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->erasures:Ljava/lang/Integer;
    return-object v0
.end method

.method public getErrorsCorrected()Ljava/lang/Integer;
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->errorsCorrected:Ljava/lang/Integer;
    return-object v0
.end method

.method public getNumBits()I
  .registers 2
  .line 95
    iget v0, p0, Lcom/google/zxing/common/DecoderResult;->numBits:I
    return v0
.end method

.method public getOther()Ljava/lang/Object;
  .registers 2
  .line 153
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->other:Ljava/lang/Object;
    return-object v0
.end method

.method public getRawBytes()[B
  .registers 2
  .line 87
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->rawBytes:[B
    return-object v0
.end method

.method public getStructuredAppendParity()I
  .registers 2
  .line 165
    iget v0, p0, Lcom/google/zxing/common/DecoderResult;->structuredAppendParity:I
    return v0
.end method

.method public getStructuredAppendSequenceNumber()I
  .registers 2
  .line 169
    iget v0, p0, Lcom/google/zxing/common/DecoderResult;->structuredAppendSequenceNumber:I
    return v0
.end method

.method public getSymbologyModifier()I
  .registers 2
  .line 173
    iget v0, p0, Lcom/google/zxing/common/DecoderResult;->symbologyModifier:I
    return v0
.end method

.method public getText()Ljava/lang/String;
  .registers 2
  .line 110
    iget-object v0, p0, Lcom/google/zxing/common/DecoderResult;->text:Ljava/lang/String;
    return-object v0
.end method

.method public hasStructuredAppend()Z
  .registers 2
  .line 161
    iget v0, p0, Lcom/google/zxing/common/DecoderResult;->structuredAppendParity:I
    if-ltz v0, :L0
    iget v0, p0, Lcom/google/zxing/common/DecoderResult;->structuredAppendSequenceNumber:I
    if-ltz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public setErasures(Ljava/lang/Integer;)V
  .registers 2
  .line 146
    iput-object p1, p0, Lcom/google/zxing/common/DecoderResult;->erasures:Ljava/lang/Integer;
    return-void
.end method

.method public setErrorsCorrected(Ljava/lang/Integer;)V
  .registers 2
  .line 135
    iput-object p1, p0, Lcom/google/zxing/common/DecoderResult;->errorsCorrected:Ljava/lang/Integer;
    return-void
.end method

.method public setNumBits(I)V
  .registers 2
  .line 103
    iput p1, p0, Lcom/google/zxing/common/DecoderResult;->numBits:I
    return-void
.end method

.method public setOther(Ljava/lang/Object;)V
  .registers 2
  .line 157
    iput-object p1, p0, Lcom/google/zxing/common/DecoderResult;->other:Ljava/lang/Object;
    return-void
.end method
