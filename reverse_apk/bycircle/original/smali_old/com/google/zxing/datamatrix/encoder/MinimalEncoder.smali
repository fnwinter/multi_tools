.class public final Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;,
    Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;,
    Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;,
    Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  }
.end annotation

.field final static C40_SHIFT2_CHARS:[C

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 27
  .line 71
    new-array v0, v0, [C
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->C40_SHIFT2_CHARS:[C
    return-void
  :L0
  .array-data 2
    33t 0t
    34t 0t
    35t 0t
    36t 0t
    37t 0t
    38t 0t
    39t 0t
    40t 0t
    41t 0t
    42t 0t
    43t 0t
    44t 0t
    45t 0t
    46t 0t
    47t 0t
    58t 0t
    59t 0t
    60t 0t
    61t 0t
    62t 0t
    63t 0t
    64t 0t
    91t 0t
    92t 0t
    93t 0t
    94t 0t
    95t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 75
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$600(C)Z
  .registers 1
  .line 61
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isInC40Shift1Set(C)Z
    move-result p0
    return p0
.end method

.method static synthetic access$700(C)Z
  .registers 1
  .line 61
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isInTextShift1Set(C)Z
    move-result p0
    return p0
.end method

.method static synthetic access$800(CI)Z
  .registers 2
  .line 61
    invoke-static { p0, p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isInC40Shift2Set(CI)Z
    move-result p0
    return p0
.end method

.method static synthetic access$900(CI)Z
  .registers 2
  .line 61
    invoke-static { p0, p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isInTextShift2Set(CI)Z
    move-result p0
    return p0
.end method

.method static addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  .registers 5
  .line 157
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
    move-result v0
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$200(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
    move-result v1
    add-int/2addr v0, v1
  .line 158
    aget-object v1, p0, v0
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v2
    aget-object v1, v1, v2
    if-eqz v1, :L0
    aget-object v1, p0, v0
  .line 159
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v2
    aget-object v1, v1, v2
    invoke-static { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
    move-result v1
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
    move-result v2
    if-le v1, v2, :L1
  :L0
  .line 160
    aget-object p0, p0, v0
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v0
    aput-object p1, p0, v0
  :L1
    return-void
.end method

.method static addEdges(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;[[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;ILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  .registers 21
    move-object/from16 v7, p0
    move-object/from16 v8, p1
    move/from16 v9, p2
  .line 204
    invoke-virtual { v7, v9 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->isECI(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 205
    new-instance v10, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v4, 1
    const/4 v6, 0
    move-object v0, v10
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v10 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
    return-void
  :L0
  .line 209
    invoke-virtual { v7, v9 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    const/4 v10, 3
    const/4 v11, 0
    const/4 v12, 1
    if-eqz p3, :L1
  .line 210
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v1
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v1, v2, :L10
  :L1
  .line 212
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    const/4 v13, 2
    if-eqz v0, :L2
    invoke-virtual { v7, v9, v13 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->haveNCharacters(II)Z
    move-result v0
    if-eqz v0, :L2
    add-int/lit8 v0, v9, 1
  .line 213
    invoke-virtual { v7, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L2
  .line 215
    new-instance v14, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v4, 2
    const/4 v6, 0
    move-object v0, v14
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v14 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
    goto :L3
  :L2
  .line 218
    new-instance v14, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v4, 1
    const/4 v6, 0
    move-object v0, v14
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v14 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  :L3
  .line 221
    new-array v14, v13, [Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    aput-object v0, v14, v11
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    aput-object v0, v14, v12
    move v15, v11
  :L4
    if-ge v15, v13, :L8
  .line 222
    aget-object v2, v14, v15
  .line 223
    new-array v0, v12, [I
  .line 224
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v2, v1, :L5
    move v1, v12
    goto :L6
  :L5
    move v1, v11
  :L6
    invoke-static { v7, v9, v1, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->getNumberOfC40Words(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;IZ[I)I
    move-result v1
    if-lez v1, :L7
  .line 225
    new-instance v6, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    aget v4, v0, v11
    const/16 v16, 0
    move-object v0, v6
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    move-object v11, v6
    move-object/from16 v6, v16
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v11 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  :L7
    add-int/lit8 v15, v15, 1
    const/4 v11, 0
    goto :L4
  :L8
  .line 229
    invoke-virtual { v7, v9, v10 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->haveNCharacters(II)Z
    move-result v0
    if-eqz v0, :L9
  .line 230
    invoke-virtual { v7, v9 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeX12(C)Z
    move-result v0
    if-eqz v0, :L9
    add-int/lit8 v0, v9, 1
  .line 231
    invoke-virtual { v7, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeX12(C)Z
    move-result v0
    if-eqz v0, :L9
    add-int/lit8 v0, v9, 2
  .line 232
    invoke-virtual { v7, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeX12(C)Z
    move-result v0
    if-eqz v0, :L9
  .line 233
    new-instance v11, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v4, 3
    const/4 v6, 0
    move-object v0, v11
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v11 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  :L9
  .line 236
    new-instance v11, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v4, 1
    const/4 v6, 0
    move-object v0, v11
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v11 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  :L10
    const/4 v11, 0
  :L11
    if-ge v11, v10, :L12
    add-int v0, v9, v11
  .line 244
    invoke-virtual { v7, v0, v12 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->haveNCharacters(II)Z
    move-result v1
    if-eqz v1, :L12
    invoke-virtual { v7, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeEDIFACT(C)Z
    move-result v0
    if-eqz v0, :L12
  .line 245
    new-instance v13, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    add-int/lit8 v11, v11, 1
    const/4 v6, 0
    move-object v0, v13
    move-object/from16 v1, p0
    move/from16 v3, p2
    move v4, v11
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v13 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
    goto :L11
  :L12
    if-ne v11, v10, :L13
    const/4 v0, 4
  .line 250
    invoke-virtual { v7, v9, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->haveNCharacters(II)Z
    move-result v0
    if-eqz v0, :L13
    add-int/lit8 v0, v9, 3
    invoke-virtual { v7, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeEDIFACT(C)Z
    move-result v0
    if-eqz v0, :L13
  .line 251
    new-instance v10, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v4, 4
    const/4 v6, 0
    move-object v0, v10
    move-object/from16 v1, p0
    move/from16 v3, p2
    move-object/from16 v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v8, v10 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdge([[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  :L13
    return-void
.end method

.method static encode(Ljava/lang/String;Ljava/nio/charset/Charset;ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;I)[B
  .registers 13
  .line 153
    new-instance v7, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    const/4 v6, 0
    move-object v0, v7
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move-object v4, p3
    move v5, p4
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;ILcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
    invoke-static { v7 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->encodeMinimally(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->getBytes()[B
    move-result-object p0
    return-object p0
.end method

.method public static encodeHighLevel(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
    const/4 v0, -1
  .line 110
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_NONE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    const/4 v2, 0
    invoke-static { p0, v2, v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->encodeHighLevel(Ljava/lang/String;Ljava/nio/charset/Charset;ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static encodeHighLevel(Ljava/lang/String;Ljava/nio/charset/Charset;ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;)Ljava/lang/String;
  .registers 7
  .line 128
    const-string v0, "[)>\u001e05\u001d"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const-string v2, "\u001e\u0004"
    if-eqz v1, :L0
    invoke-virtual { p0, v2 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
  .line 130
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -2
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    const/4 v0, 5
    goto :L2
  :L0
  .line 131
    const-string v0, "[)>\u001e06\u001d"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { p0, v2 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
  .line 133
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -2
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    const/4 v0, 6
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 135
    new-instance v1, Ljava/lang/String;
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->encode(Ljava/lang/String;Ljava/nio/charset/Charset;ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;I)[B
    move-result-object p0
    sget-object p1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-direct { v1, p0, p1 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    return-object v1
.end method

.method static encodeMinimally(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;
  .registers 10
  .line 441
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->length()I
    move-result v0
    add-int/lit8 v1, v0, 1
    const/4 v2, 2
  .line 445
    new-array v2, v2, [I
    const/4 v3, 1
    const/4 v4, 6
    aput v4, v2, v3
    const/4 v5, 0
    aput v1, v2, v5
    const-class v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    invoke-static { v1, v2 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    const/4 v2, 0
  .line 446
    invoke-static { p0, v1, v5, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdges(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;[[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;ILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
    move v6, v3
  :L0
    if-gt v6, v0, :L6
    move v7, v5
  :L1
    if-ge v7, v4, :L3
  .line 450
    aget-object v8, v1, v6
    aget-object v8, v8, v7
    if-eqz v8, :L2
    if-ge v6, v0, :L2
  .line 451
    invoke-static { p0, v1, v6, v8 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->addEdges(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;[[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;ILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  :L2
    add-int/lit8 v7, v7, 1
    goto :L1
  :L3
    move v7, v5
  :L4
    if-ge v7, v4, :L5
    add-int/lit8 v8, v6, -1
  .line 456
    aget-object v8, v1, v8
    aput-object v2, v8, v7
    add-int/lit8 v7, v7, 1
    goto :L4
  :L5
    add-int/lit8 v6, v6, 1
    goto :L0
  :L6
    const/4 v2, -1
    const v6, 2147483647
  :L7
    if-ge v5, v4, :L11
  .line 463
    aget-object v7, v1, v0
    aget-object v7, v7, v5
    if-eqz v7, :L10
    if-lt v5, v3, :L8
    const/4 v8, 3
    if-gt v5, v8, :L8
  .line 465
    invoke-static { v7 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
    move-result v7
    add-int/2addr v7, v3
    goto :L9
  :L8
    invoke-static { v7 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
    move-result v7
  :L9
    if-ge v7, v6, :L10
    move v2, v5
    move v6, v7
  :L10
    add-int/lit8 v5, v5, 1
    goto :L7
  :L11
    if-ltz v2, :L12
  .line 477
    new-instance p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;
    aget-object v0, v1, v0
    aget-object v0, v0, v2
    invoke-direct { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
    return-object p0
  :L12
  .line 475
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Failed to encode \""
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, "\""
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method static getNumberOfC40Words(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;IZ[I)I
  .registers 9
    const/4 v0, 0
    move v1, p1
    move v2, v0
  :L0
  .line 173
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->length()I
    move-result v3
    if-ge v1, v3, :L12
  .line 174
    invoke-virtual { p0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->isECI(I)Z
    move-result v3
    if-eqz v3, :L1
  .line 175
    aput v0, p3, v0
    return v0
  :L1
  .line 178
    invoke-virtual { p0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v3
    if-eqz p2, :L2
  .line 179
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeC40(C)Z
    move-result v4
    if-nez v4, :L3
  :L2
    if-nez p2, :L4
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeText(C)Z
    move-result v4
    if-eqz v4, :L4
  :L3
    add-int/lit8 v2, v2, 1
    goto :L9
  :L4
  .line 181
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v4
    invoke-static { v3, v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v4
    if-nez v4, :L5
    add-int/lit8 v2, v2, 2
    goto :L9
  :L5
    and-int/lit16 v3, v3, 255
    const/16 v4, 128
    if-lt v3, v4, :L8
    if-eqz p2, :L6
    add-int/lit8 v4, v3, -128
    int-to-char v4, v4
  .line 185
    invoke-static { v4 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeC40(C)Z
    move-result v4
    if-nez v4, :L7
  :L6
    if-nez p2, :L8
    add-int/lit8 v3, v3, -128
    int-to-char v3, v3
  .line 186
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeText(C)Z
    move-result v3
    if-eqz v3, :L8
  :L7
    add-int/lit8 v2, v2, 3
    goto :L9
  :L8
    add-int/lit8 v2, v2, 4
  :L9
  .line 193
    rem-int/lit8 v3, v2, 3
    if-eqz v3, :L11
    add-int/lit8 v3, v2, -2
    rem-int/lit8 v3, v3, 3
    if-nez v3, :L10
    add-int/lit8 v3, v1, 1
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->length()I
    move-result v4
    if-ne v3, v4, :L10
    goto :L11
  :L10
    add-int/lit8 v1, v1, 1
    goto :L0
  :L11
    sub-int/2addr v1, p1
    add-int/lit8 v1, v1, 1
  .line 194
    aput v1, p3, v0
    int-to-double p0, v2
    const-wide/high16 p2, 16392
    div-double/2addr p0, p2
  .line 195
    invoke-static { p0, p1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide p0
    double-to-int p0, p0
    return p0
  :L12
  .line 198
    aput v0, p3, v0
    return v0
.end method

.method static isExtendedASCII(CI)Z
  .registers 2
    if-eq p0, p1, :L0
    const/16 p1, 128
    if-lt p0, p1, :L0
    const/16 p1, 255
    if-gt p0, p1, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static isInC40Shift1Set(C)Z
  .registers 2
    const/16 v0, 31
    if-gt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static isInC40Shift2Set(CI)Z
  .registers 8
  .line 87
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->C40_SHIFT2_CHARS:[C
    array-length v1, v0
    const/4 v2, 0
    move v3, v2
  :L0
    const/4 v4, 1
    if-ge v3, v1, :L2
    aget-char v5, v0, v3
    if-ne v5, p0, :L1
    return v4
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    if-ne p0, p1, :L3
    move v2, v4
  :L3
    return v2
.end method

.method private static isInTextShift1Set(C)Z
  .registers 1
  .line 96
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isInC40Shift1Set(C)Z
    move-result p0
    return p0
.end method

.method private static isInTextShift2Set(CI)Z
  .registers 2
  .line 100
    invoke-static { p0, p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isInC40Shift2Set(CI)Z
    move-result p0
    return p0
.end method
