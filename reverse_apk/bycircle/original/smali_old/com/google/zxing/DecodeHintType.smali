.class public final enum Lcom/google/zxing/DecodeHintType;
.super Ljava/lang/Enum;
.source "DecodeHintType.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/DecodeHintType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/DecodeHintType;

.field public final static enum ALLOWED_EAN_EXTENSIONS:Lcom/google/zxing/DecodeHintType;

.field public final static enum ALLOWED_LENGTHS:Lcom/google/zxing/DecodeHintType;

.field public final static enum ALSO_INVERTED:Lcom/google/zxing/DecodeHintType;

.field public final static enum ASSUME_CODE_39_CHECK_DIGIT:Lcom/google/zxing/DecodeHintType;

.field public final static enum ASSUME_GS1:Lcom/google/zxing/DecodeHintType;

.field public final static enum CHARACTER_SET:Lcom/google/zxing/DecodeHintType;

.field public final static enum NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;

.field public final static enum OTHER:Lcom/google/zxing/DecodeHintType;

.field public final static enum POSSIBLE_FORMATS:Lcom/google/zxing/DecodeHintType;

.field public final static enum PURE_BARCODE:Lcom/google/zxing/DecodeHintType;

.field public final static enum RETURN_CODABAR_START_END:Lcom/google/zxing/DecodeHintType;

.field public final static enum TRY_HARDER:Lcom/google/zxing/DecodeHintType;

.field private final valueType:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 15
  .line 35
    new-instance v0, Lcom/google/zxing/DecodeHintType;
    const/4 v1, 0
    const-class v2, Ljava/lang/Object;
    const-string v3, "OTHER"
    invoke-direct { v0, v3, v1, v2 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v0, Lcom/google/zxing/DecodeHintType;->OTHER:Lcom/google/zxing/DecodeHintType;
  .line 41
    new-instance v1, Lcom/google/zxing/DecodeHintType;
    const/4 v2, 1
    const-class v3, Ljava/lang/Void;
    const-string v4, "PURE_BARCODE"
    invoke-direct { v1, v4, v2, v3 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v1, Lcom/google/zxing/DecodeHintType;->PURE_BARCODE:Lcom/google/zxing/DecodeHintType;
  .line 47
    new-instance v2, Lcom/google/zxing/DecodeHintType;
    const/4 v3, 2
    const-class v4, Ljava/util/List;
    const-string v5, "POSSIBLE_FORMATS"
    invoke-direct { v2, v5, v3, v4 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v2, Lcom/google/zxing/DecodeHintType;->POSSIBLE_FORMATS:Lcom/google/zxing/DecodeHintType;
  .line 53
    new-instance v3, Lcom/google/zxing/DecodeHintType;
    const/4 v4, 3
    const-class v5, Ljava/lang/Void;
    const-string v6, "TRY_HARDER"
    invoke-direct { v3, v6, v4, v5 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v3, Lcom/google/zxing/DecodeHintType;->TRY_HARDER:Lcom/google/zxing/DecodeHintType;
  .line 58
    new-instance v4, Lcom/google/zxing/DecodeHintType;
    const/4 v5, 4
    const-class v6, Ljava/lang/String;
    const-string v7, "CHARACTER_SET"
    invoke-direct { v4, v7, v5, v6 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v4, Lcom/google/zxing/DecodeHintType;->CHARACTER_SET:Lcom/google/zxing/DecodeHintType;
  .line 63
    new-instance v5, Lcom/google/zxing/DecodeHintType;
    const-string v6, "ALLOWED_LENGTHS"
    const/4 v7, 5
    const-class v8, [I
    invoke-direct { v5, v6, v7, v8 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v5, Lcom/google/zxing/DecodeHintType;->ALLOWED_LENGTHS:Lcom/google/zxing/DecodeHintType;
  .line 69
    new-instance v6, Lcom/google/zxing/DecodeHintType;
    const/4 v7, 6
    const-class v9, Ljava/lang/Void;
    const-string v10, "ASSUME_CODE_39_CHECK_DIGIT"
    invoke-direct { v6, v10, v7, v9 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v6, Lcom/google/zxing/DecodeHintType;->ASSUME_CODE_39_CHECK_DIGIT:Lcom/google/zxing/DecodeHintType;
  .line 76
    new-instance v7, Lcom/google/zxing/DecodeHintType;
    const/4 v9, 7
    const-class v10, Ljava/lang/Void;
    const-string v11, "ASSUME_GS1"
    invoke-direct { v7, v11, v9, v10 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v7, Lcom/google/zxing/DecodeHintType;->ASSUME_GS1:Lcom/google/zxing/DecodeHintType;
  .line 83
    new-instance v9, Lcom/google/zxing/DecodeHintType;
    const/16 v10, 8
    const-class v11, Ljava/lang/Void;
    const-string v12, "RETURN_CODABAR_START_END"
    invoke-direct { v9, v12, v10, v11 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v9, Lcom/google/zxing/DecodeHintType;->RETURN_CODABAR_START_END:Lcom/google/zxing/DecodeHintType;
  .line 89
    new-instance v10, Lcom/google/zxing/DecodeHintType;
    const/16 v11, 9
    const-class v12, Lcom/google/zxing/ResultPointCallback;
    const-string v13, "NEED_RESULT_POINT_CALLBACK"
    invoke-direct { v10, v13, v11, v12 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v10, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
  .line 99
    new-instance v11, Lcom/google/zxing/DecodeHintType;
    const-string v12, "ALLOWED_EAN_EXTENSIONS"
    const/16 v13, 10
    invoke-direct { v11, v12, v13, v8 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v11, Lcom/google/zxing/DecodeHintType;->ALLOWED_EAN_EXTENSIONS:Lcom/google/zxing/DecodeHintType;
  .line 105
    new-instance v12, Lcom/google/zxing/DecodeHintType;
    const/16 v8, 11
    const-class v13, Ljava/lang/Void;
    const-string v14, "ALSO_INVERTED"
    invoke-direct { v12, v14, v8, v13 }, Lcom/google/zxing/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V
    sput-object v12, Lcom/google/zxing/DecodeHintType;->ALSO_INVERTED:Lcom/google/zxing/DecodeHintType;
    move-object v8, v9
    move-object v9, v10
    move-object v10, v11
    move-object v11, v12
  .line 30
    filled-new-array/range { v0 .. v11 }, [Lcom/google/zxing/DecodeHintType;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/DecodeHintType;->$VALUES:[Lcom/google/zxing/DecodeHintType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .registers 4
  .line 120
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 121
    iput-object p3, p0, Lcom/google/zxing/DecodeHintType;->valueType:Ljava/lang/Class;
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/DecodeHintType;
  .registers 2
  .line 30
    const-class v0, Lcom/google/zxing/DecodeHintType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/DecodeHintType;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/DecodeHintType;
  .registers 1
  .line 30
    sget-object v0, Lcom/google/zxing/DecodeHintType;->$VALUES:[Lcom/google/zxing/DecodeHintType;
    invoke-virtual { v0 }, [Lcom/google/zxing/DecodeHintType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/DecodeHintType;
    return-object v0
.end method

.method public getValueType()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 125
    iget-object v0, p0, Lcom/google/zxing/DecodeHintType;->valueType:Ljava/lang/Class;
    return-object v0
.end method
