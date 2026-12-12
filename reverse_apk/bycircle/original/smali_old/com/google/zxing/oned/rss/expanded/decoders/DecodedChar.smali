.class final Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
.super Lcom/google/zxing/oned/rss/expanded/decoders/DecodedObject;
.source "DecodedChar.java"

.field final static FNC1:C = '$'

.field private final value:C

.method constructor <init>(IC)V
  .registers 3
  .line 40
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedObject;-><init>(I)V
  .line 41
    iput-char p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->value:C
    return-void
.end method

.method getValue()C
  .registers 2
  .line 45
    iget-char v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->value:C
    return v0
.end method

.method isFNC1()Z
  .registers 3
  .line 49
    iget-char v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->value:C
    const/16 v1, 36
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
