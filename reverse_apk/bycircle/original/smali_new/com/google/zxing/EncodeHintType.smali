.class public final enum Lcom/google/zxing/EncodeHintType;
.super Ljava/lang/Enum;
.source "EncodeHintType.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/EncodeHintType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/EncodeHintType;

.field public final static enum AZTEC_LAYERS:Lcom/google/zxing/EncodeHintType;

.field public final static enum CHARACTER_SET:Lcom/google/zxing/EncodeHintType;

.field public final static enum CODE128_COMPACT:Lcom/google/zxing/EncodeHintType;

.field public final static enum DATA_MATRIX_COMPACT:Lcom/google/zxing/EncodeHintType;

.field public final static enum DATA_MATRIX_SHAPE:Lcom/google/zxing/EncodeHintType;

.field public final static enum ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;

.field public final static enum FORCE_C40:Lcom/google/zxing/EncodeHintType;

.field public final static enum FORCE_CODE_SET:Lcom/google/zxing/EncodeHintType;

.field public final static enum GS1_FORMAT:Lcom/google/zxing/EncodeHintType;

.field public final static enum MARGIN:Lcom/google/zxing/EncodeHintType;

.field public final static enum MAX_SIZE:Lcom/google/zxing/EncodeHintType;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public final static enum MIN_SIZE:Lcom/google/zxing/EncodeHintType;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public final static enum PDF417_AUTO_ECI:Lcom/google/zxing/EncodeHintType;

.field public final static enum PDF417_COMPACT:Lcom/google/zxing/EncodeHintType;

.field public final static enum PDF417_COMPACTION:Lcom/google/zxing/EncodeHintType;

.field public final static enum PDF417_DIMENSIONS:Lcom/google/zxing/EncodeHintType;

.field public final static enum QR_COMPACT:Lcom/google/zxing/EncodeHintType;

.field public final static enum QR_MASK_PATTERN:Lcom/google/zxing/EncodeHintType;

.field public final static enum QR_VERSION:Lcom/google/zxing/EncodeHintType;

.method static constructor <clinit>()V
  .registers 21
  .line 35
    new-instance v1, Lcom/google/zxing/EncodeHintType;
    const-string v0, "ERROR_CORRECTION"
    const/4 v2, 0
    invoke-direct { v1, v0, v2 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/EncodeHintType;->ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;
  .line 40
    new-instance v2, Lcom/google/zxing/EncodeHintType;
    const-string v0, "CHARACTER_SET"
    const/4 v3, 1
    invoke-direct { v2, v0, v3 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
  .line 45
    new-instance v3, Lcom/google/zxing/EncodeHintType;
    const-string v0, "DATA_MATRIX_SHAPE"
    const/4 v4, 2
    invoke-direct { v3, v0, v4 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/EncodeHintType;->DATA_MATRIX_SHAPE:Lcom/google/zxing/EncodeHintType;
  .line 61
    new-instance v4, Lcom/google/zxing/EncodeHintType;
    const-string v0, "DATA_MATRIX_COMPACT"
    const/4 v5, 3
    invoke-direct { v4, v0, v5 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/google/zxing/EncodeHintType;->DATA_MATRIX_COMPACT:Lcom/google/zxing/EncodeHintType;
  .line 69
    new-instance v5, Lcom/google/zxing/EncodeHintType;
    const-string v0, "MIN_SIZE"
    const/4 v6, 4
    invoke-direct { v5, v0, v6 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/google/zxing/EncodeHintType;->MIN_SIZE:Lcom/google/zxing/EncodeHintType;
  .line 77
    new-instance v6, Lcom/google/zxing/EncodeHintType;
    const-string v0, "MAX_SIZE"
    const/4 v7, 5
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v6, Lcom/google/zxing/EncodeHintType;->MAX_SIZE:Lcom/google/zxing/EncodeHintType;
  .line 85
    new-instance v7, Lcom/google/zxing/EncodeHintType;
    const-string v0, "MARGIN"
    const/4 v8, 6
    invoke-direct { v7, v0, v8 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v7, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;
  .line 91
    new-instance v8, Lcom/google/zxing/EncodeHintType;
    const-string v0, "PDF417_COMPACT"
    const/4 v9, 7
    invoke-direct { v8, v0, v9 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v8, Lcom/google/zxing/EncodeHintType;->PDF417_COMPACT:Lcom/google/zxing/EncodeHintType;
  .line 98
    new-instance v9, Lcom/google/zxing/EncodeHintType;
    const-string v0, "PDF417_COMPACTION"
    const/16 v10, 8
    invoke-direct { v9, v0, v10 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v9, Lcom/google/zxing/EncodeHintType;->PDF417_COMPACTION:Lcom/google/zxing/EncodeHintType;
  .line 104
    new-instance v10, Lcom/google/zxing/EncodeHintType;
    const-string v0, "PDF417_DIMENSIONS"
    const/16 v11, 9
    invoke-direct { v10, v0, v11 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v10, Lcom/google/zxing/EncodeHintType;->PDF417_DIMENSIONS:Lcom/google/zxing/EncodeHintType;
  .line 114
    new-instance v11, Lcom/google/zxing/EncodeHintType;
    const-string v0, "PDF417_AUTO_ECI"
    const/16 v12, 10
    invoke-direct { v11, v0, v12 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v11, Lcom/google/zxing/EncodeHintType;->PDF417_AUTO_ECI:Lcom/google/zxing/EncodeHintType;
  .line 123
    new-instance v12, Lcom/google/zxing/EncodeHintType;
    const-string v0, "AZTEC_LAYERS"
    const/16 v13, 11
    invoke-direct { v12, v0, v13 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v12, Lcom/google/zxing/EncodeHintType;->AZTEC_LAYERS:Lcom/google/zxing/EncodeHintType;
  .line 129
    new-instance v13, Lcom/google/zxing/EncodeHintType;
    const-string v0, "QR_VERSION"
    const/16 v14, 12
    invoke-direct { v13, v0, v14 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v13, Lcom/google/zxing/EncodeHintType;->QR_VERSION:Lcom/google/zxing/EncodeHintType;
  .line 137
    new-instance v14, Lcom/google/zxing/EncodeHintType;
    const-string v0, "QR_MASK_PATTERN"
    const/16 v15, 13
    invoke-direct { v14, v0, v15 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v14, Lcom/google/zxing/EncodeHintType;->QR_MASK_PATTERN:Lcom/google/zxing/EncodeHintType;
  .line 148
    new-instance v15, Lcom/google/zxing/EncodeHintType;
    const-string v0, "QR_COMPACT"
    move-object/from16 v16, v1
    const/16 v1, 14
    invoke-direct { v15, v0, v1 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v15, Lcom/google/zxing/EncodeHintType;->QR_COMPACT:Lcom/google/zxing/EncodeHintType;
  .line 154
    new-instance v0, Lcom/google/zxing/EncodeHintType;
    const-string v1, "GS1_FORMAT"
    move-object/from16 v17, v2
    const/16 v2, 15
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/EncodeHintType;->GS1_FORMAT:Lcom/google/zxing/EncodeHintType;
  .line 161
    new-instance v1, Lcom/google/zxing/EncodeHintType;
    const-string v2, "FORCE_CODE_SET"
    move-object/from16 v18, v0
    const/16 v0, 16
    invoke-direct { v1, v2, v0 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/EncodeHintType;->FORCE_CODE_SET:Lcom/google/zxing/EncodeHintType;
  .line 167
    new-instance v0, Lcom/google/zxing/EncodeHintType;
    const-string v2, "FORCE_C40"
    move-object/from16 v19, v1
    const/16 v1, 17
    invoke-direct { v0, v2, v1 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/EncodeHintType;->FORCE_C40:Lcom/google/zxing/EncodeHintType;
  .line 175
    new-instance v1, Lcom/google/zxing/EncodeHintType;
    const-string v2, "CODE128_COMPACT"
    move-object/from16 v20, v0
    const/16 v0, 18
    invoke-direct { v1, v2, v0 }, Lcom/google/zxing/EncodeHintType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/EncodeHintType;->CODE128_COMPACT:Lcom/google/zxing/EncodeHintType;
    move-object/from16 v2, v17
    move-object/from16 v17, v19
    move-object/from16 v19, v1
    move-object/from16 v1, v16
    move-object/from16 v16, v18
    move-object/from16 v18, v20
  .line 24
    filled-new-array/range { v1 .. v19 }, [Lcom/google/zxing/EncodeHintType;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/EncodeHintType;->$VALUES:[Lcom/google/zxing/EncodeHintType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 24
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/EncodeHintType;
  .registers 2
  .line 24
    const-class v0, Lcom/google/zxing/EncodeHintType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/EncodeHintType;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/EncodeHintType;
  .registers 1
  .line 24
    sget-object v0, Lcom/google/zxing/EncodeHintType;->$VALUES:[Lcom/google/zxing/EncodeHintType;
    invoke-virtual { v0 }, [Lcom/google/zxing/EncodeHintType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/EncodeHintType;
    return-object v0
.end method
