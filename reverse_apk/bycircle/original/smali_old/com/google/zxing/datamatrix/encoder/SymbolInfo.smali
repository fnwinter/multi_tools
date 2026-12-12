.class public Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
.super Ljava/lang/Object;
.source "SymbolInfo.java"

.field final static PROD_SYMBOLS:[Lcom/google/zxing/datamatrix/encoder/SymbolInfo;

.field private static symbols:[Lcom/google/zxing/datamatrix/encoder/SymbolInfo;

.field private final dataCapacity:I

.field private final dataRegions:I

.field private final errorCodewords:I

.field public final matrixHeight:I

.field public final matrixWidth:I

.field private final rectangular:Z

.field private final rsBlockData:I

.field private final rsBlockError:I

.method static constructor <clinit>()V
  .registers 16
    const/16 v0, 30
  .line 28
    new-array v0, v0, [Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    new-instance v8, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v6, 8
    const/4 v7, 1
    const/4 v2, 0
    const/4 v3, 3
    const/4 v4, 5
    const/16 v5, 8
    move-object v1, v8
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v1, 0
    aput-object v8, v0, v1
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v14, 10
    const/4 v15, 1
    const/4 v10, 0
    const/4 v11, 5
    const/4 v12, 7
    const/16 v13, 10
    move-object v9, v1
    invoke-direct/range { v9 .. v15 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 1
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/4 v8, 6
    const/4 v9, 1
    const/4 v4, 1
    const/4 v5, 5
    const/4 v6, 7
    const/16 v7, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 2
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 12
    const/4 v4, 0
    const/16 v5, 8
    const/16 v6, 10
    const/16 v7, 12
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 3
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/4 v8, 6
    const/4 v9, 2
    const/4 v4, 1
    const/16 v5, 10
    const/16 v6, 11
    const/16 v7, 14
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 4
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 14
    const/4 v9, 1
    const/4 v4, 0
    const/16 v5, 12
    const/16 v6, 12
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 5
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 10
    const/4 v4, 1
    const/16 v5, 16
    const/16 v6, 14
    const/16 v7, 24
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 6
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 16
    const/4 v4, 0
    const/16 v5, 18
    const/16 v7, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/4 v2, 7
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 18
    const/16 v5, 22
    const/16 v6, 18
    const/16 v7, 18
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 8
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 10
    const/4 v9, 2
    const/4 v4, 1
    const/16 v7, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 9
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 20
    const/4 v9, 1
    const/4 v4, 0
    const/16 v5, 30
    const/16 v6, 20
    const/16 v7, 20
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 10
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 14
    const/4 v9, 2
    const/4 v4, 1
    const/16 v5, 32
    const/16 v6, 24
    const/16 v7, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 11
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 22
    const/4 v9, 1
    const/4 v4, 0
    const/16 v5, 36
    const/16 v7, 22
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 12
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 24
    const/16 v5, 44
    const/16 v6, 28
    const/16 v7, 24
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 13
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 14
    const/4 v9, 2
    const/4 v4, 1
    const/16 v5, 49
    const/16 v7, 22
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 14
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/4 v9, 4
    const/4 v4, 0
    const/16 v5, 62
    const/16 v6, 36
    const/16 v7, 14
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 15
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 16
    const/16 v5, 86
    const/16 v6, 42
    const/16 v7, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 16
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 18
    const/16 v5, 114
    const/16 v6, 48
    const/16 v7, 18
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 17
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 20
    const/16 v5, 144
    const/16 v6, 56
    const/16 v7, 20
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 18
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v8, 22
    const/16 v5, 174
    const/16 v6, 68
    const/16 v7, 22
    move-object v3, v1
    invoke-direct/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIII)V
    const/16 v2, 19
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 102
    const/16 v11, 42
    const/16 v5, 204
    const/16 v6, 84
    const/16 v7, 24
    const/16 v8, 24
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 20
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 140
    const/16 v11, 56
    const/16 v5, 280
    const/16 v6, 112
    const/16 v7, 14
    const/16 v8, 14
    const/16 v9, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 21
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 92
    const/16 v11, 36
    const/16 v5, 368
    const/16 v6, 144
    const/16 v7, 16
    const/16 v8, 16
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 22
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 114
    const/16 v11, 48
    const/16 v5, 456
    const/16 v6, 192
    const/16 v7, 18
    const/16 v8, 18
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 23
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 144
    const/16 v11, 56
    const/16 v5, 576
    const/16 v6, 224
    const/16 v7, 20
    const/16 v8, 20
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 24
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 174
    const/16 v11, 68
    const/16 v5, 696
    const/16 v6, 272
    const/16 v7, 22
    const/16 v8, 22
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 25
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 136
    const/16 v11, 56
    const/16 v5, 816
    const/16 v6, 336
    const/16 v7, 24
    const/16 v8, 24
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 26
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 175
    const/16 v11, 68
    const/16 v5, 1050
    const/16 v6, 408
    const/16 v7, 18
    const/16 v8, 18
    const/16 v9, 36
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 27
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    const/16 v10, 163
    const/16 v11, 62
    const/16 v5, 1304
    const/16 v6, 496
    const/16 v7, 20
    const/16 v8, 20
    move-object v3, v1
    invoke-direct/range { v3 .. v11 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    const/16 v2, 28
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/DataMatrixSymbolInfo144;
    invoke-direct { v1 }, Lcom/google/zxing/datamatrix/encoder/DataMatrixSymbolInfo144;-><init>()V
    const/16 v2, 29
    aput-object v1, v0, v2
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->PROD_SYMBOLS:[Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
  .line 64
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->symbols:[Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    return-void
.end method

.method public constructor <init>(ZIIIII)V
  .registers 16
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
    move v6, p6
    move v7, p2
    move v8, p3
  .line 86
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;-><init>(ZIIIIIII)V
    return-void
.end method

.method constructor <init>(ZIIIIIII)V
  .registers 9
  .line 92
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 93
    iput-boolean p1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rectangular:Z
  .line 94
    iput p2, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataCapacity:I
  .line 95
    iput p3, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->errorCodewords:I
  .line 96
    iput p4, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixWidth:I
  .line 97
    iput p5, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixHeight:I
  .line 98
    iput p6, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataRegions:I
  .line 99
    iput p7, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rsBlockData:I
  .line 100
    iput p8, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rsBlockError:I
    return-void
.end method

.method private getHorizontalDataRegions()I
  .registers 4
  .line 156
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataRegions:I
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v2, 4
    if-eq v0, v2, :L2
    const/16 v1, 16
    if-eq v0, v1, :L1
    const/16 v1, 36
    if-ne v0, v1, :L0
    const/4 v0, 6
    return v0
  :L0
  .line 167
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot handle this number of data regions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    return v2
  :L2
    return v1
.end method

.method private getVerticalDataRegions()I
  .registers 4
  .line 172
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataRegions:I
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v2, 2
    if-eq v0, v2, :L3
    const/4 v1, 4
    if-eq v0, v1, :L2
    const/16 v2, 16
    if-eq v0, v2, :L1
    const/16 v1, 36
    if-ne v0, v1, :L0
    const/4 v0, 6
    return v0
  :L0
  .line 183
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot handle this number of data regions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    return v1
  :L2
    return v2
  :L3
    return v1
.end method

.method public static lookup(I)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
  .registers 3
  .line 104
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_NONE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object p0
    return-object p0
.end method

.method public static lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
  .registers 3
    const/4 v0, 1
  .line 108
    invoke-static { p0, p1, v0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object p0
    return-object p0
.end method

.method public static lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
  .registers 11
  .line 126
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->symbols:[Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L6
    aget-object v3, v0, v2
  .line 127
    sget-object v4, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_SQUARE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    if-ne p1, v4, :L1
    iget-boolean v4, v3, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rectangular:Z
    if-eqz v4, :L1
    goto :L5
  :L1
  .line 130
    sget-object v4, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_RECTANGLE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    if-ne p1, v4, :L2
    iget-boolean v4, v3, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rectangular:Z
    if-nez v4, :L2
    goto :L5
  :L2
    if-eqz p2, :L3
  .line 134
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolWidth()I
    move-result v4
    invoke-virtual { p2 }, Lcom/google/zxing/Dimension;->getWidth()I
    move-result v5
    if-lt v4, v5, :L5
  .line 135
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolHeight()I
    move-result v4
    invoke-virtual { p2 }, Lcom/google/zxing/Dimension;->getHeight()I
    move-result v5
    if-ge v4, v5, :L3
    goto :L5
  :L3
    if-eqz p3, :L4
  .line 139
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolWidth()I
    move-result v4
    invoke-virtual { p3 }, Lcom/google/zxing/Dimension;->getWidth()I
    move-result v5
    if-gt v4, v5, :L5
  .line 140
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolHeight()I
    move-result v4
    invoke-virtual { p3 }, Lcom/google/zxing/Dimension;->getHeight()I
    move-result v5
    if-le v4, v5, :L4
    goto :L5
  :L4
  .line 143
    iget v4, v3, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataCapacity:I
    if-gt p0, v4, :L5
    return-object v3
  :L5
    add-int/lit8 v2, v2, 1
    goto :L0
  :L6
    if-nez p4, :L7
    const/4 p0, 0
    return-object p0
  :L7
  .line 148
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Can't find a symbol arrangement that matches the message. Data codewords: "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private static lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
  .registers 4
    const/4 v0, 0
  .line 118
    invoke-static { p0, p1, v0, v0, p2 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object p0
    return-object p0
.end method

.method public static lookup(IZZ)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
  .registers 3
    if-eqz p1, :L0
  .line 112
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_NONE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    goto :L1
  :L0
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_SQUARE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
  :L1
  .line 114
    invoke-static { p0, p1, p2 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object p0
    return-object p0
.end method

.method public static overrideSymbolSet([Lcom/google/zxing/datamatrix/encoder/SymbolInfo;)V
  .registers 1
  .line 81
    sput-object p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->symbols:[Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    return-void
.end method

.method public getCodewordCount()I
  .registers 3
  .line 204
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataCapacity:I
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->errorCodewords:I
    add-int/2addr v0, v1
    return v0
.end method

.method public final getDataCapacity()I
  .registers 2
  .line 212
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataCapacity:I
    return v0
.end method

.method public getDataLengthForInterleavedBlock(I)I
  .registers 2
  .line 220
    iget p1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rsBlockData:I
    return p1
.end method

.method public final getErrorCodewords()I
  .registers 2
  .line 216
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->errorCodewords:I
    return v0
.end method

.method public final getErrorLengthForInterleavedBlock(I)I
  .registers 2
  .line 224
    iget p1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rsBlockError:I
    return p1
.end method

.method public getInterleavedBlockCount()I
  .registers 3
  .line 208
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataCapacity:I
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rsBlockData:I
    div-int/2addr v0, v1
    return v0
.end method

.method public final getSymbolDataHeight()I
  .registers 3
  .line 192
    invoke-direct { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getVerticalDataRegions()I
    move-result v0
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixHeight:I
    mul-int/2addr v0, v1
    return v0
.end method

.method public final getSymbolDataWidth()I
  .registers 3
  .line 188
    invoke-direct { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getHorizontalDataRegions()I
    move-result v0
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixWidth:I
    mul-int/2addr v0, v1
    return v0
.end method

.method public final getSymbolHeight()I
  .registers 3
  .line 200
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataHeight()I
    move-result v0
    invoke-direct { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getVerticalDataRegions()I
    move-result v1
    mul-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
    return v0
.end method

.method public final getSymbolWidth()I
  .registers 3
  .line 196
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataWidth()I
    move-result v0
    invoke-direct { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getHorizontalDataRegions()I
    move-result v1
    mul-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
    return v0
.end method

.method public final toString()Ljava/lang/String;
  .registers 4
  .line 229
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-boolean v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->rectangular:Z
    if-eqz v1, :L0
    const-string v1, "Rectangular Symbol:"
    goto :L1
  :L0
    const-string v1, "Square Symbol:"
  :L1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " data region "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixWidth:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 120
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixHeight:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", symbol size "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 231
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolWidth()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolHeight()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", symbol data size "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 232
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataWidth()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataHeight()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", codewords "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->dataCapacity:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 43
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->errorCodewords:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
