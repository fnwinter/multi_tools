.class final Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;
.super Lcom/google/zxing/oned/rss/expanded/decoders/DecodedObject;
.source "DecodedNumeric.java"

.field final static FNC1:I = 10

.field private final firstDigit:I

.field private final secondDigit:I

.method constructor <init>(III)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 4
  .line 43
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedObject;-><init>(I)V
    if-ltz p2, :L0
    const/16 p1, 10
    if-gt p2, p1, :L0
    if-ltz p3, :L0
    if-gt p3, p1, :L0
  .line 49
    iput p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I
  .line 50
    iput p3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I
    return-void
  :L0
  .line 46
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
.end method

.method getFirstDigit()I
  .registers 2
  .line 54
    iget v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I
    return v0
.end method

.method getSecondDigit()I
  .registers 2
  .line 58
    iget v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I
    return v0
.end method

.method getValue()I
  .registers 3
  .line 62
    iget v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I
    mul-int/lit8 v0, v0, 10
    iget v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I
    add-int/2addr v0, v1
    return v0
.end method

.method isFirstDigitFNC1()Z
  .registers 3
  .line 66
    iget v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I
    const/16 v1, 10
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method isSecondDigitFNC1()Z
  .registers 3
  .line 70
    iget v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I
    const/16 v1, 10
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
