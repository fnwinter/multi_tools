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
  .registers 70
  .line 173
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object v7, v0
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v15, 1
    const/4 v2, 3
    const/4 v14, 0
    invoke-direct { v1, v15, v2, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v13, 5
    invoke-direct { v6, v13, v1, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v1, 1
    const/16 v2, 10
    const/16 v3, 10
    const/16 v4, 8
    const/16 v5, 8
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v16, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v8, v16
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    invoke-direct { v1, v15, v13, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v2, 7
    invoke-direct { v0, v2, v1, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v17, 2
    const/16 v18, 12
    const/16 v19, 12
    const/16 v20, 10
    const/16 v21, 10
    move-object/from16 v22, v0
    invoke-direct/range { v16 .. v22 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v22, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v9, v22
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 8
    invoke-direct { v1, v15, v3, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 10
    invoke-direct { v0, v4, v1, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v23, 3
    const/16 v24, 14
    const/16 v25, 14
    const/16 v26, 12
    const/16 v27, 12
    move-object/from16 v28, v0
    invoke-direct/range { v22 .. v28 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v28, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v10, v28
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 12
    invoke-direct { v1, v15, v5, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v0, v5, v1, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v29, 4
    const/16 v30, 16
    const/16 v31, 16
    const/16 v32, 14
    const/16 v33, 14
    move-object/from16 v34, v0
    invoke-direct/range { v28 .. v34 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v16, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v11, v16
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 18
    invoke-direct { v1, v15, v5, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 14
    invoke-direct { v0, v6, v1, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v17, 5
    const/16 v18, 18
    const/16 v19, 18
    const/16 v20, 16
    const/16 v21, 16
    move-object/from16 v22, v0
    invoke-direct/range { v16 .. v22 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v22, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v12, v22
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 22
    invoke-direct { v1, v15, v6, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v0, v5, v1, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v23, 6
    const/16 v24, 20
    const/16 v25, 20
    const/16 v26, 18
    const/16 v27, 18
    move-object/from16 v28, v0
    invoke-direct/range { v22 .. v28 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v35, Lcom/google/zxing/datamatrix/decoder/Version;
    move v0, v13
    move-object/from16 v13, v35
    new-instance v1, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v5, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 30
    invoke-direct { v5, v15, v6, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 20
    invoke-direct { v1, v6, v5, v14 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v36, 7
    const/16 v37, 22
    const/16 v38, 22
    const/16 v39, 20
    const/16 v40, 20
    move-object/from16 v41, v1
    invoke-direct/range { v35 .. v41 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v16, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object v1, v14
    move-object/from16 v14, v16
    new-instance v5, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v4, 36
    invoke-direct { v6, v15, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v2, 24
    invoke-direct { v5, v2, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v17, 8
    const/16 v18, 24
    const/16 v19, 24
    const/16 v20, 22
    const/16 v21, 22
    move-object/from16 v22, v5
    invoke-direct/range { v16 .. v22 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v22, Lcom/google/zxing/datamatrix/decoder/Version;
    move v5, v15
    move-object/from16 v15, v22
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v0, 44
    invoke-direct { v2, v5, v0, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v0, 28
    invoke-direct { v6, v0, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v23, 9
    const/16 v24, 26
    const/16 v25, 26
    const/16 v26, 24
    const/16 v27, 24
    move-object/from16 v28, v6
    invoke-direct/range { v22 .. v28 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v48, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v16, v48
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v0, 62
    invoke-direct { v6, v5, v0, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v2, v4, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v49, 10
    const/16 v50, 32
    const/16 v51, 32
    const/16 v52, 14
    const/16 v53, 14
    move-object/from16 v54, v2
    invoke-direct/range { v48 .. v54 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v18, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v17, v18
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v0, 86
    invoke-direct { v6, v5, v0, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v0, 42
    invoke-direct { v2, v0, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v19, 11
    const/16 v20, 36
    const/16 v21, 36
    const/16 v22, 16
    const/16 v23, 16
    move-object/from16 v24, v2
    invoke-direct/range { v18 .. v24 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v24, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v18, v24
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v6, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 114
    invoke-direct { v6, v5, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 48
    invoke-direct { v2, v3, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v25, 12
    const/16 v26, 40
    const/16 v27, 40
    const/16 v28, 18
    const/16 v29, 18
    move-object/from16 v30, v2
    invoke-direct/range { v24 .. v30 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v48, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v19, v48
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v6, 144
    invoke-direct { v3, v5, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v6, 56
    invoke-direct { v2, v6, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v49, 13
    const/16 v50, 44
    const/16 v51, 44
    const/16 v52, 20
    const/16 v53, 20
    move-object/from16 v54, v2
    invoke-direct/range { v48 .. v54 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v21, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v20, v21
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v4, 174
    invoke-direct { v3, v5, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 68
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v22, 14
    const/16 v23, 48
    const/16 v24, 48
    const/16 v25, 22
    const/16 v26, 22
    move-object/from16 v27, v2
    invoke-direct/range { v21 .. v27 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v21, v56
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 102
    const/4 v4, 2
    invoke-direct { v3, v4, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v2, v0, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 15
    const/16 v58, 52
    const/16 v59, 52
    const/16 v60, 24
    const/16 v61, 24
    move-object/from16 v62, v2
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v22, v63
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 140
    invoke-direct { v3, v4, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v2, v6, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 16
    const/16 v65, 64
    const/16 v66, 64
    const/16 v67, 14
    const/16 v68, 14
    move-object/from16 v69, v2
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v23, v56
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 92
    const/4 v0, 4
    invoke-direct { v3, v0, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 36
    invoke-direct { v2, v5, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 17
    const/16 v58, 72
    const/16 v59, 72
    const/16 v60, 16
    const/16 v61, 16
    move-object/from16 v62, v2
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v24, v63
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 114
    invoke-direct { v3, v0, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 48
    invoke-direct { v2, v5, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 18
    const/16 v65, 80
    const/16 v66, 80
    const/16 v67, 18
    const/16 v68, 18
    move-object/from16 v69, v2
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v25, v56
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 144
    invoke-direct { v3, v0, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v2, v6, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 19
    const/16 v58, 88
    const/16 v59, 88
    const/16 v60, 20
    const/16 v61, 20
    move-object/from16 v62, v2
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v26, v63
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 174
    invoke-direct { v3, v0, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v0, 68
    invoke-direct { v2, v0, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 20
    const/16 v65, 96
    const/16 v66, 96
    const/16 v67, 22
    const/16 v68, 22
    move-object/from16 v69, v2
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v27, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 6
    const/16 v5, 136
    invoke-direct { v2, v3, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v0, v6, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 21
    const/16 v58, 104
    const/16 v59, 104
    const/16 v60, 24
    const/16 v61, 24
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v28, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 175
    invoke-direct { v2, v3, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 68
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 22
    const/16 v65, 120
    const/16 v66, 120
    const/16 v67, 18
    const/16 v68, 18
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v29, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 163
    const/16 v5, 8
    invoke-direct { v2, v5, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 62
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 23
    const/16 v58, 132
    const/16 v59, 132
    const/16 v60, 20
    const/16 v61, 20
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v30, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 156
    const/16 v5, 8
    invoke-direct { v2, v5, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    new-instance v3, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 155
    invoke-direct { v3, v4, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 62
    invoke-direct { v0, v4, v2, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 24
    const/16 v65, 144
    const/16 v66, 144
    const/16 v67, 22
    const/16 v68, 22
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v31, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 5
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/4 v3, 7
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 25
    const/16 v58, 8
    const/16 v59, 18
    const/16 v60, 6
    const/16 v61, 16
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v32, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 1
    const/16 v4, 10
    invoke-direct { v2, v3, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 11
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 26
    const/16 v65, 8
    const/16 v66, 32
    const/16 v67, 6
    const/16 v68, 14
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v33, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 16
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 14
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 27
    const/16 v58, 12
    const/16 v59, 26
    const/16 v60, 10
    const/16 v61, 24
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v34, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 1
    const/16 v4, 22
    invoke-direct { v2, v3, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 18
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 28
    const/16 v65, 12
    const/16 v66, 36
    const/16 v67, 10
    const/16 v68, 16
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v35, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 32
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 24
    invoke-direct { v0, v4, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 29
    const/16 v58, 16
    const/16 v59, 36
    const/16 v60, 14
    const/16 v61, 16
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v36, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v4, 49
    const/4 v5, 1
    invoke-direct { v2, v5, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 28
    invoke-direct { v0, v4, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 30
    const/16 v65, 16
    const/16 v66, 48
    const/16 v67, 14
    const/16 v68, 22
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v37, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v4, 1
    const/16 v5, 18
    invoke-direct { v2, v4, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 15
    invoke-direct { v0, v4, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 31
    const/16 v58, 8
    const/16 v59, 48
    const/16 v60, 6
    const/16 v61, 22
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v38, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v4, 1
    const/16 v5, 24
    invoke-direct { v2, v4, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 18
    invoke-direct { v0, v4, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 32
    const/16 v65, 8
    const/16 v66, 64
    const/16 v67, 6
    const/16 v68, 14
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v39, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v4, 22
    invoke-direct { v0, v4, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 33
    const/16 v59, 80
    const/16 v61, 18
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v40, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v4, 38
    const/4 v5, 1
    invoke-direct { v2, v5, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v5, 28
    invoke-direct { v0, v5, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 34
    const/16 v66, 96
    const/16 v68, 22
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v41, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v5, 49
    const/4 v4, 1
    invoke-direct { v2, v4, v5, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 35
    const/16 v59, 120
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v42, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 63
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 36
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 36
    const/16 v66, 144
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v43, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 43
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 27
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 37
    const/16 v58, 12
    const/16 v59, 64
    const/16 v60, 10
    const/16 v61, 14
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v44, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 64
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 36
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 38
    const/16 v65, 12
    const/16 v66, 88
    const/16 v67, 10
    const/16 v68, 20
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v56, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v45, v56
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 1
    const/16 v4, 62
    invoke-direct { v2, v3, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 36
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v57, 39
    const/16 v58, 16
    const/16 v60, 14
    move-object/from16 v62, v0
    invoke-direct/range { v56 .. v62 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v46, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 1
    const/16 v4, 44
    invoke-direct { v2, v3, v4, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 28
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 40
    const/16 v65, 20
    const/16 v66, 36
    const/16 v67, 18
    const/16 v68, 16
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v55, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v47, v55
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/4 v3, 1
    invoke-direct { v2, v3, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 34
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v56, 41
    const/16 v57, 20
    const/16 v58, 44
    const/16 v59, 18
    const/16 v60, 20
    move-object/from16 v61, v0
    invoke-direct/range { v55 .. v61 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v48, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 84
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 42
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 42
    const/16 v66, 64
    const/16 v68, 14
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v55, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v49, v55
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 72
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 38
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v56, 43
    const/16 v57, 22
    const/16 v58, 48
    const/16 v59, 20
    const/16 v60, 22
    move-object/from16 v61, v0
    invoke-direct/range { v55 .. v61 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v50, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 80
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 41
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 44
    const/16 v65, 24
    const/16 v66, 48
    const/16 v67, 22
    const/16 v68, 22
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v55, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v51, v55
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 108
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 46
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v56, 45
    const/16 v57, 24
    const/16 v58, 64
    const/16 v59, 22
    const/16 v60, 14
    move-object/from16 v61, v0
    invoke-direct/range { v55 .. v61 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v52, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 70
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 38
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 46
    const/16 v65, 26
    const/16 v66, 40
    const/16 v67, 24
    const/16 v68, 18
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v55, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v53, v55
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 90
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 42
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v56, 47
    const/16 v57, 26
    const/16 v58, 48
    const/16 v59, 24
    const/16 v60, 22
    move-object/from16 v61, v0
    invoke-direct/range { v55 .. v61 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    new-instance v63, Lcom/google/zxing/datamatrix/decoder/Version;
    move-object/from16 v54, v63
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    const/16 v3, 118
    const/4 v4, 1
    invoke-direct { v2, v4, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;-><init>(IILcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v3, 50
    invoke-direct { v0, v3, v2, v1 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;-><init>(ILcom/google/zxing/datamatrix/decoder/Version$ECB;Lcom/google/zxing/datamatrix/decoder/Version$1;)V
    const/16 v64, 48
    const/16 v66, 64
    const/16 v68, 14
    move-object/from16 v69, v0
    invoke-direct/range { v63 .. v69 }, Lcom/google/zxing/datamatrix/decoder/Version;-><init>(IIIIILcom/google/zxing/datamatrix/decoder/Version$ECBlocks;)V
    filled-new-array/range { v7 .. v54 }, [Lcom/google/zxing/datamatrix/decoder/Version;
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
