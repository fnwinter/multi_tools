.class final Lcom/google/zxing/datamatrix/encoder/DataMatrixSymbolInfo144;
.super Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
.source "DataMatrixSymbolInfo144.java"

.method constructor <init>()V
  .registers 10
    const/4 v7, -1
    const/16 v8, 62
    const/4 v1, 0
    const/16 v2, 1558
    const/16 v3, 620
    const/16 v4, 22
    const/16 v5, 22
    const/16 v6, 36
    move-object v0, p0
  .line 22
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    return-void
.end method

.method public getDataLengthForInterleavedBlock(I)I
  .registers 3
    const/16 v0, 8
    if-gt p1, v0, :L0
    const/16 p1, 156
    goto :L1
  :L0
    const/16 p1, 155
  :L1
    return p1
.end method

.method public getInterleavedBlockCount()I
  .registers 2
    const/16 v0, 10
    return v0
.end method
