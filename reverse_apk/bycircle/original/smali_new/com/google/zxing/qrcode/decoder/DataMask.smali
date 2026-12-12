.class abstract enum Lcom/google/zxing/qrcode/decoder/DataMask;
.super Ljava/lang/Enum;
.source "DataMask.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/qrcode/decoder/DataMask;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_000:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_001:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_010:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_011:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_100:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_101:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_110:Lcom/google/zxing/qrcode/decoder/DataMask;

.field public final static enum DATA_MASK_111:Lcom/google/zxing/qrcode/decoder/DataMask;

.method static constructor <clinit>()V
  .registers 17
  .line 39
    new-instance v0, Lcom/google/zxing/qrcode/decoder/DataMask$1;
    const-string v1, "DATA_MASK_000"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/qrcode/decoder/DataMask$1;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_000:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 49
    new-instance v1, Lcom/google/zxing/qrcode/decoder/DataMask$2;
    const-string v3, "DATA_MASK_001"
    const/4 v4, 1
    invoke-direct { v1, v3, v4 }, Lcom/google/zxing/qrcode/decoder/DataMask$2;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_001:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 59
    new-instance v3, Lcom/google/zxing/qrcode/decoder/DataMask$3;
    const-string v5, "DATA_MASK_010"
    const/4 v6, 2
    invoke-direct { v3, v5, v6 }, Lcom/google/zxing/qrcode/decoder/DataMask$3;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_010:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 69
    new-instance v5, Lcom/google/zxing/qrcode/decoder/DataMask$4;
    const-string v7, "DATA_MASK_011"
    const/4 v8, 3
    invoke-direct { v5, v7, v8 }, Lcom/google/zxing/qrcode/decoder/DataMask$4;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_011:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 79
    new-instance v7, Lcom/google/zxing/qrcode/decoder/DataMask$5;
    const-string v9, "DATA_MASK_100"
    const/4 v10, 4
    invoke-direct { v7, v9, v10 }, Lcom/google/zxing/qrcode/decoder/DataMask$5;-><init>(Ljava/lang/String;I)V
    sput-object v7, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_100:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 90
    new-instance v9, Lcom/google/zxing/qrcode/decoder/DataMask$6;
    const-string v11, "DATA_MASK_101"
    const/4 v12, 5
    invoke-direct { v9, v11, v12 }, Lcom/google/zxing/qrcode/decoder/DataMask$6;-><init>(Ljava/lang/String;I)V
    sput-object v9, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_101:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 101
    new-instance v11, Lcom/google/zxing/qrcode/decoder/DataMask$7;
    const-string v13, "DATA_MASK_110"
    const/4 v14, 6
    invoke-direct { v11, v13, v14 }, Lcom/google/zxing/qrcode/decoder/DataMask$7;-><init>(Ljava/lang/String;I)V
    sput-object v11, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_110:Lcom/google/zxing/qrcode/decoder/DataMask;
  .line 112
    new-instance v13, Lcom/google/zxing/qrcode/decoder/DataMask$8;
    const-string v15, "DATA_MASK_111"
    move/from16 v16, v2
    const/4 v2, 7
    invoke-direct { v13, v15, v2 }, Lcom/google/zxing/qrcode/decoder/DataMask$8;-><init>(Ljava/lang/String;I)V
    sput-object v13, Lcom/google/zxing/qrcode/decoder/DataMask;->DATA_MASK_111:Lcom/google/zxing/qrcode/decoder/DataMask;
    const/16 v15, 8
  .line 32
    new-array v15, v15, [Lcom/google/zxing/qrcode/decoder/DataMask;
    aput-object v0, v15, v16
    aput-object v1, v15, v4
    aput-object v3, v15, v6
    aput-object v5, v15, v8
    aput-object v7, v15, v10
    aput-object v9, v15, v12
    aput-object v11, v15, v14
    aput-object v13, v15, v2
    sput-object v15, Lcom/google/zxing/qrcode/decoder/DataMask;->$VALUES:[Lcom/google/zxing/qrcode/decoder/DataMask;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 32
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/google/zxing/qrcode/decoder/DataMask$1;)V
  .registers 4
  .line 32
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/qrcode/decoder/DataMask;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/qrcode/decoder/DataMask;
  .registers 2
  .line 32
    const-class v0, Lcom/google/zxing/qrcode/decoder/DataMask;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/qrcode/decoder/DataMask;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/qrcode/decoder/DataMask;
  .registers 1
  .line 32
    sget-object v0, Lcom/google/zxing/qrcode/decoder/DataMask;->$VALUES:[Lcom/google/zxing/qrcode/decoder/DataMask;
    invoke-virtual { v0 }, [Lcom/google/zxing/qrcode/decoder/DataMask;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/qrcode/decoder/DataMask;
    return-object v0
.end method

.method abstract isMasked(II)Z
.end method

.method final unmaskBitMatrix(Lcom/google/zxing/common/BitMatrix;I)V
  .registers 7
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, p2, :L4
    move v2, v0
  :L1
    if-ge v2, p2, :L3
  .line 132
    invoke-virtual { p0, v1, v2 }, Lcom/google/zxing/qrcode/decoder/DataMask;->isMasked(II)Z
    move-result v3
    if-eqz v3, :L2
  .line 133
    invoke-virtual { p1, v2, v1 }, Lcom/google/zxing/common/BitMatrix;->flip(II)V
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L4
    return-void
.end method
