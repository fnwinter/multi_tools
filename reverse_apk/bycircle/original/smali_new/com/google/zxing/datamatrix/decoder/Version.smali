.class public final Lcom/google/zxing/datamatrix/decoder/Version;
.super Ljava/lang/Object;
.source "Version.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/datamatrix/decoder/Version$ECB;,
    Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
  }
.end annotation

.field private final static VERSIONS:[Lcom/google/zxing/datamatrix/decoder/Version;

.field private final dataRegionSizeColumns:I

.field private final dataRegionSizeRows:I

.field private final ecBlocks:Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;

.field private final symbolSizeColumns:I

.field private final symbolSizeRows:I

.field private final totalCodewords:I

.field private final versionNumber:I

.method static constructor <clinit>()V
  .registers 1
  .line 29
    invoke-static { }, Lcom/google/zxing/datamatrix/decoder/Version;->buildVersions()[Lcom/google/zxing/datamatrix/decoder/Version;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/datamatrix/decoder/Version;->VERSIONS:[Lcom/google/zxing/datamatrix/decoder/Version;
    return-void
.end method

.method private constructor <init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
  .registers 8
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 45
    iput p1, p0, Lcom/google/zxing/datamatrix/decoder/Version;->versionNumber:I
  .line 46
    iput p2, p0, Lcom/google/zxing/datamatrix/decoder/Version;->symbolSizeRows:I
  .line 47
    iput p3, p0, Lcom/google/zxing/datamatrix/decoder/Version;->symbolSizeColumns:I
  .line 48
    iput p4, p0, Lcom/google/zxing/datamatrix/decoder/Version;->dataRegionSizeRows:I
  .line 49
    iput p5, p0, Lcom/google/zxing/datamatrix/decoder/Version;->dataRegionSizeColumns:I
  .line 50
    iput-object p6, p0, Lcom/google/zxing/datamatrix/decoder/Version;->ecBlocks:Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
  .line 54
    invoke-virtual { p6 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;->getECCodewords()I
    move-result p1
  .line 55
    invoke-virtual { p6 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;->getECBlocks()[Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    move-result-object p2
  .line 56
    array-length p3, p2
    const/4 p4, 0
    move p5, p4
  :L0
    if-ge p4, p3, :L1
    aget-object p6, p2, p4
  .line 57
    invoke-virtual { p6 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;->getCount()I
    move-result v0
    invoke-virtual { p6 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;->getDataCodewords()I
    move-result p6
    add-int/2addr p6, p1
    mul-int/2addr v0, p6
    add-int/2addr p5, v0
    add-int/lit8 p4, p4, 1
    goto :L0
  :L1
  .line 59
    iput p5, p0, Lcom/google/zxing/datamatrix/decoder/Version;->totalCodewords:I
    return-void
.end method

.method private static buildVersions()[Lcom/google/zxing/datamatrix/decoder/Version;
  .registers 80
  .line 173
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v7, 1
    const/4 v2, 3
    const/4 v8, 0
    invoke-direct { v1, v7, v2, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v9, 5
    invoke-direct { v6, v9, v1, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v1, 1
    const/16 v2, 10
    const/16 v3, 10
    const/16 v4, 8
    const/16 v5, 8
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    invoke-direct { v3, v7, v9, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v4, 7
    invoke-direct { v1, v4, v3, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v11, 2
    const/16 v12, 12
    const/16 v13, 12
    const/16 v14, 10
    const/16 v15, 10
    move-object/from16 v16, v1
    move-object v10, v2
    invoke-direct/range { v10 .. v16 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v5, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 8
    invoke-direct { v5, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v10, 10
    invoke-direct { v1, v10, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v11, 3
    const/16 v12, 14
    const/16 v13, 14
    const/16 v14, 12
    const/16 v15, 12
    move-object/from16 v16, v1
    move v1, v10
    move-object v10, v3
    invoke-direct/range { v10 .. v16 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v10, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v5, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v11, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v12, 12
    invoke-direct { v11, v7, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v5, v12, v11, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v11, 4
    const/16 v12, 16
    const/16 v13, 16
    const/16 v14, 14
    const/16 v15, 14
    move-object/from16 v16, v5
    invoke-direct/range { v10 .. v16 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v5, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v11, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v13, 18
    invoke-direct { v12, v7, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v11, v14, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v12, 5
    move v15, v13
    move/from16 v16, v14
    const/16 v14, 18
    move/from16 v17, v15
    const/16 v15, 16
    move/from16 v18, v16
    const/16 v16, 16
    move-object/from16 v79, v11
    move-object v11, v5
    move/from16 v5, v17
    move-object/from16 v17, v79
    invoke-direct/range { v11 .. v17 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v19, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v14, 22
    invoke-direct { v13, v7, v14, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v12, v5, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v20, 6
    const/16 v21, 20
    const/16 v22, 20
    const/16 v23, 18
    const/16 v24, 18
    move-object/from16 v25, v12
    invoke-direct/range { v19 .. v25 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v20, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v15, 30
    invoke-direct { v13, v7, v15, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v15, 20
    invoke-direct { v12, v15, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v21, 7
    const/16 v22, 22
    const/16 v23, 22
    const/16 v24, 20
    const/16 v25, 20
    move-object/from16 v26, v12
    invoke-direct/range { v20 .. v26 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v21, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v15, 36
    invoke-direct { v13, v7, v15, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 24
    invoke-direct { v12, v5, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v22, 8
    const/16 v23, 24
    const/16 v24, 24
    const/16 v25, 22
    const/16 v26, 22
    move-object/from16 v27, v12
    invoke-direct/range { v21 .. v27 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v22, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 44
    invoke-direct { v13, v7, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 28
    invoke-direct { v12, v5, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v23, 9
    const/16 v24, 26
    const/16 v25, 26
    const/16 v26, 24
    const/16 v27, 24
    move-object/from16 v28, v12
    invoke-direct/range { v22 .. v28 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v30, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 62
    invoke-direct { v13, v7, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v12, v15, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v31, 10
    const/16 v32, 32
    const/16 v33, 32
    const/16 v34, 14
    const/16 v35, 14
    move-object/from16 v36, v12
    invoke-direct/range { v30 .. v36 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v31, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v14, 86
    invoke-direct { v13, v7, v14, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v14, 42
    invoke-direct { v12, v14, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v32, 11
    const/16 v33, 36
    const/16 v34, 36
    const/16 v35, 16
    const/16 v36, 16
    move-object/from16 v37, v12
    invoke-direct/range { v31 .. v37 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v32, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v1, 114
    invoke-direct { v13, v7, v1, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v1, 48
    invoke-direct { v12, v1, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v33, 12
    const/16 v34, 40
    const/16 v35, 40
    const/16 v36, 18
    const/16 v37, 18
    move-object/from16 v38, v12
    invoke-direct/range { v32 .. v38 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v33, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v13, 144
    invoke-direct { v12, v7, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v13, 56
    invoke-direct { v1, v13, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v34, 13
    const/16 v35, 44
    const/16 v36, 44
    const/16 v37, 20
    const/16 v38, 20
    move-object/from16 v39, v1
    invoke-direct/range { v33 .. v39 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v34, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v4, 174
    invoke-direct { v12, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 68
    invoke-direct { v1, v4, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v35, 14
    const/16 v36, 48
    const/16 v37, 48
    const/16 v38, 22
    const/16 v39, 22
    move-object/from16 v40, v1
    invoke-direct/range { v34 .. v40 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v35, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 102
    const/4 v9, 2
    invoke-direct { v12, v9, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v14, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v36, 15
    const/16 v37, 52
    const/16 v38, 52
    const/16 v39, 24
    const/16 v40, 24
    move-object/from16 v41, v1
    invoke-direct/range { v35 .. v41 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v36, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v12, 140
    invoke-direct { v7, v9, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v13, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v37, 16
    const/16 v38, 64
    const/16 v39, 64
    const/16 v40, 14
    const/16 v41, 14
    move-object/from16 v42, v1
    invoke-direct/range { v36 .. v42 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v37, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v12, 92
    const/4 v14, 4
    invoke-direct { v7, v14, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v15, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v38, 17
    const/16 v39, 72
    const/16 v40, 72
    const/16 v41, 16
    const/16 v42, 16
    move-object/from16 v43, v1
    invoke-direct/range { v37 .. v43 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v45, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v12, 114
    invoke-direct { v7, v14, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v12, 48
    invoke-direct { v1, v12, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v46, 18
    const/16 v47, 80
    const/16 v48, 80
    const/16 v49, 18
    const/16 v50, 18
    move-object/from16 v51, v1
    invoke-direct/range { v45 .. v51 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v46, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v12, 144
    invoke-direct { v7, v14, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v13, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v47, 19
    const/16 v48, 88
    const/16 v49, 88
    const/16 v50, 20
    const/16 v51, 20
    move-object/from16 v52, v1
    invoke-direct/range { v46 .. v52 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v47, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v12, 174
    invoke-direct { v7, v14, v12, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v4, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v48, 20
    const/16 v49, 96
    const/16 v50, 96
    const/16 v51, 22
    const/16 v52, 22
    move-object/from16 v53, v1
    invoke-direct/range { v47 .. v53 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v48, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v12, 6
    const/16 v14, 136
    invoke-direct { v7, v12, v14, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v13, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v49, 21
    const/16 v50, 104
    const/16 v51, 104
    const/16 v52, 24
    const/16 v53, 24
    move-object/from16 v54, v1
    invoke-direct/range { v48 .. v54 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v49, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v14, 175
    invoke-direct { v7, v12, v14, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v4, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v50, 22
    const/16 v51, 120
    const/16 v52, 120
    const/16 v53, 18
    const/16 v54, 18
    move-object/from16 v55, v1
    invoke-direct/range { v49 .. v55 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v50, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 163
    invoke-direct { v4, v6, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v51, 23
    const/16 v52, 132
    const/16 v53, 132
    const/16 v54, 20
    const/16 v55, 20
    move-object/from16 v56, v1
    invoke-direct/range { v50 .. v56 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v51, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 156
    invoke-direct { v4, v6, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 155
    invoke-direct { v6, v9, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v5, v4, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v52, 24
    const/16 v53, 144
    const/16 v54, 144
    const/16 v55, 22
    const/16 v56, 22
    move-object/from16 v57, v1
    invoke-direct/range { v51 .. v57 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v52, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v6, 5
    const/4 v7, 1
    invoke-direct { v4, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v6, 7
    invoke-direct { v1, v6, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v53, 25
    const/16 v54, 8
    const/16 v55, 18
    const/16 v56, 6
    const/16 v57, 16
    move-object/from16 v58, v1
    invoke-direct/range { v52 .. v58 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v53, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 10
    invoke-direct { v4, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 11
    invoke-direct { v1, v6, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v54, 26
    const/16 v55, 8
    const/16 v56, 32
    const/16 v57, 6
    const/16 v58, 14
    move-object/from16 v59, v1
    invoke-direct/range { v53 .. v59 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v54, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 16
    const/4 v7, 1
    invoke-direct { v4, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 14
    invoke-direct { v1, v6, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v55, 27
    const/16 v56, 12
    const/16 v57, 26
    const/16 v58, 10
    const/16 v59, 24
    move-object/from16 v60, v1
    invoke-direct/range { v54 .. v60 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v55, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 22
    invoke-direct { v4, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 18
    invoke-direct { v1, v6, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v56, 28
    const/16 v57, 12
    const/16 v58, 36
    const/16 v59, 10
    const/16 v60, 16
    move-object/from16 v61, v1
    invoke-direct/range { v55 .. v61 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 32
    const/4 v7, 1
    invoke-direct { v4, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v7, 24
    invoke-direct { v1, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 29
    const/16 v58, 16
    const/16 v59, 36
    const/16 v60, 14
    const/16 v61, 16
    move-object/from16 v62, v1
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v57, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 49
    const/4 v9, 1
    invoke-direct { v4, v9, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v7, 28
    invoke-direct { v1, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v58, 30
    const/16 v59, 16
    const/16 v60, 48
    const/16 v61, 14
    const/16 v62, 22
    move-object/from16 v63, v1
    invoke-direct/range { v57 .. v63 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v58, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 18
    invoke-direct { v4, v9, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v7, 15
    invoke-direct { v1, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v59, 31
    const/16 v60, 8
    const/16 v61, 48
    const/16 v62, 6
    const/16 v63, 22
    move-object/from16 v64, v1
    invoke-direct/range { v58 .. v64 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v59, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v7, 1
    const/16 v9, 24
    invoke-direct { v4, v7, v9, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v9, 18
    invoke-direct { v1, v9, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v60, 32
    const/16 v61, 8
    const/16 v62, 64
    const/16 v63, 6
    const/16 v64, 14
    move-object/from16 v65, v1
    invoke-direct/range { v59 .. v65 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v60, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    invoke-direct { v4, v7, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v7, 22
    invoke-direct { v1, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v61, 33
    const/16 v62, 8
    const/16 v63, 80
    const/16 v64, 6
    const/16 v65, 18
    move-object/from16 v66, v1
    invoke-direct/range { v60 .. v66 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v61, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v7, 38
    const/4 v9, 1
    invoke-direct { v4, v9, v7, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v9, 28
    invoke-direct { v1, v9, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v62, 34
    const/16 v63, 8
    const/16 v64, 96
    const/16 v65, 6
    const/16 v66, 22
    move-object/from16 v67, v1
    invoke-direct/range { v61 .. v67 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v62, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v9, 49
    const/4 v12, 1
    invoke-direct { v4, v12, v9, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v6, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v63, 35
    const/16 v64, 8
    const/16 v65, 120
    const/16 v66, 6
    const/16 v67, 18
    move-object/from16 v68, v1
    invoke-direct/range { v62 .. v68 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 63
    const/4 v9, 1
    invoke-direct { v4, v9, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v15, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 36
    const/16 v65, 8
    const/16 v66, 144
    const/16 v67, 6
    const/16 v68, 22
    move-object/from16 v69, v1
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v64, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 43
    const/4 v9, 1
    invoke-direct { v4, v9, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 27
    invoke-direct { v1, v6, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v65, 37
    const/16 v66, 12
    const/16 v67, 64
    const/16 v68, 10
    const/16 v69, 14
    move-object/from16 v70, v1
    invoke-direct/range { v64 .. v70 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v65, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 64
    const/4 v9, 1
    invoke-direct { v4, v9, v6, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v15, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v66, 38
    const/16 v67, 12
    const/16 v68, 88
    const/16 v69, 10
    const/16 v70, 20
    move-object/from16 v71, v1
    invoke-direct/range { v65 .. v71 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v66, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v15, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v67, 39
    const/16 v68, 16
    const/16 v69, 64
    const/16 v70, 14
    const/16 v71, 14
    move-object/from16 v72, v1
    invoke-direct/range { v66 .. v72 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v67, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 44
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 28
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v68, 40
    const/16 v69, 20
    const/16 v70, 36
    const/16 v71, 18
    const/16 v72, 16
    move-object/from16 v73, v1
    invoke-direct/range { v67 .. v73 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v68, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    invoke-direct { v4, v9, v13, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 34
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v69, 41
    const/16 v70, 20
    const/16 v71, 44
    const/16 v72, 18
    const/16 v73, 20
    move-object/from16 v74, v1
    invoke-direct/range { v68 .. v74 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v42, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 84
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 42
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v13, 42
    const/16 v14, 20
    const/16 v15, 64
    const/16 v16, 18
    const/16 v17, 14
    move-object/from16 v18, v1
    move-object/from16 v12, v42
    invoke-direct/range { v12 .. v18 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v43, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 72
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v13, 43
    const/16 v14, 22
    const/16 v15, 48
    const/16 v16, 20
    const/16 v17, 22
    move-object/from16 v18, v1
    move-object/from16 v12, v43
    invoke-direct/range { v12 .. v18 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 80
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 41
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v13, 44
    const/16 v14, 24
    const/16 v16, 22
    move-object/from16 v18, v1
    invoke-direct/range { v12 .. v18 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v69, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 108
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 46
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v70, 45
    const/16 v71, 24
    const/16 v72, 64
    const/16 v73, 22
    const/16 v74, 14
    move-object/from16 v75, v1
    invoke-direct/range { v69 .. v75 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v70, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 70
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v1, v7, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v71, 46
    const/16 v72, 26
    const/16 v73, 40
    const/16 v74, 24
    const/16 v75, 18
    move-object/from16 v76, v1
    invoke-direct/range { v70 .. v76 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v71, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 90
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 42
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v72, 47
    const/16 v73, 26
    const/16 v74, 48
    const/16 v75, 24
    const/16 v76, 22
    move-object/from16 v77, v1
    invoke-direct/range { v71 .. v77 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v72, Lcom/google/zxing/datamatrix/decoder/Version;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 118
    const/4 v9, 1
    invoke-direct { v4, v9, v5, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 50
    invoke-direct { v1, v5, v4, v8 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v73, 48
    const/16 v74, 26
    const/16 v75, 64
    const/16 v76, 24
    const/16 v77, 14
    move-object/from16 v78, v1
    invoke-direct/range { v72 .. v78 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    move-object v1, v0
    move-object v4, v10
    move-object v5, v11
    move-object/from16 v44, v12
    move-object/from16 v6, v19
    move-object/from16 v7, v20
    move-object/from16 v8, v21
    move-object/from16 v9, v22
    move-object/from16 v10, v30
    move-object/from16 v11, v31
    move-object/from16 v12, v32
    move-object/from16 v13, v33
    move-object/from16 v14, v34
    move-object/from16 v15, v35
    move-object/from16 v16, v36
    move-object/from16 v17, v37
    move-object/from16 v18, v45
    move-object/from16 v19, v46
    move-object/from16 v20, v47
    move-object/from16 v21, v48
    move-object/from16 v22, v49
    move-object/from16 v23, v50
    move-object/from16 v24, v51
    move-object/from16 v25, v52
    move-object/from16 v26, v53
    move-object/from16 v27, v54
    move-object/from16 v28, v55
    move-object/from16 v29, v56
    move-object/from16 v30, v57
    move-object/from16 v31, v58
    move-object/from16 v32, v59
    move-object/from16 v33, v60
    move-object/from16 v34, v61
    move-object/from16 v35, v62
    move-object/from16 v36, v63
    move-object/from16 v37, v64
    move-object/from16 v38, v65
    move-object/from16 v39, v66
    move-object/from16 v40, v67
    move-object/from16 v41, v68
    move-object/from16 v45, v69
    move-object/from16 v46, v70
    move-object/from16 v47, v71
    move-object/from16 v48, v72
    filled-new-array/range { v1 .. v48 }, [Lcom/google/zxing/datamatrix/decoder/Version;
    move-result-object v0
    return-object v0
.end method

.method public static getVersionForDimensions(II)Lcom/google/zxing/datamatrix/decoder/Version;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
    and-int/lit8 v0, p0, 1
    if-nez v0, :L3
    and-int/lit8 v0, p1, 1
    if-nez v0, :L3
  .line 103
    sget-object v0, Lcom/google/zxing/datamatrix/decoder/Version;->VERSIONS:[Lcom/google/zxing/datamatrix/decoder/Version;
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
  .line 104
    iget v4, v3, Lcom/google/zxing/datamatrix/decoder/Version;->symbolSizeRows:I
    if-ne v4, p0, :L1
    iget v4, v3, Lcom/google/zxing/datamatrix/decoder/Version;->symbolSizeColumns:I
    if-ne v4, p1, :L1
    return-object v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 109
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L3
  .line 100
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method public getDataRegionSizeColumns()I
  .registers 2
  .line 79
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->dataRegionSizeColumns:I
    return v0
.end method

.method public getDataRegionSizeRows()I
  .registers 2
  .line 75
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->dataRegionSizeRows:I
    return v0
.end method

.method getECBlocks()Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
  .registers 2
  .line 87
    iget-object v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->ecBlocks:Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    return-object v0
.end method

.method public getSymbolSizeColumns()I
  .registers 2
  .line 71
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->symbolSizeColumns:I
    return v0
.end method

.method public getSymbolSizeRows()I
  .registers 2
  .line 67
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->symbolSizeRows:I
    return v0
.end method

.method public getTotalCodewords()I
  .registers 2
  .line 83
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->totalCodewords:I
    return v0
.end method

.method public getVersionNumber()I
  .registers 2
  .line 63
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->versionNumber:I
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 166
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/Version;->versionNumber:I
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
