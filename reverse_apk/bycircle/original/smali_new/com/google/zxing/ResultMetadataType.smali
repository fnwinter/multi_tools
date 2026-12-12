.class public final enum Lcom/google/zxing/ResultMetadataType;
.super Ljava/lang/Enum;
.source "ResultMetadataType.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/ResultMetadataType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/ResultMetadataType;

.field public final static enum BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;

.field public final static enum ERASURES_CORRECTED:Lcom/google/zxing/ResultMetadataType;

.field public final static enum ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;

.field public final static enum ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;

.field public final static enum ISSUE_NUMBER:Lcom/google/zxing/ResultMetadataType;

.field public final static enum ORIENTATION:Lcom/google/zxing/ResultMetadataType;

.field public final static enum OTHER:Lcom/google/zxing/ResultMetadataType;

.field public final static enum PDF417_EXTRA_METADATA:Lcom/google/zxing/ResultMetadataType;

.field public final static enum POSSIBLE_COUNTRY:Lcom/google/zxing/ResultMetadataType;

.field public final static enum STRUCTURED_APPEND_PARITY:Lcom/google/zxing/ResultMetadataType;

.field public final static enum STRUCTURED_APPEND_SEQUENCE:Lcom/google/zxing/ResultMetadataType;

.field public final static enum SUGGESTED_PRICE:Lcom/google/zxing/ResultMetadataType;

.field public final static enum SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;

.field public final static enum UPC_EAN_EXTENSION:Lcom/google/zxing/ResultMetadataType;

.method static constructor <clinit>()V
  .registers 16
  .line 30
    new-instance v0, Lcom/google/zxing/ResultMetadataType;
    const-string v1, "OTHER"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/ResultMetadataType;->OTHER:Lcom/google/zxing/ResultMetadataType;
  .line 39
    new-instance v1, Lcom/google/zxing/ResultMetadataType;
    const-string v2, "ORIENTATION"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/ResultMetadataType;->ORIENTATION:Lcom/google/zxing/ResultMetadataType;
  .line 50
    new-instance v2, Lcom/google/zxing/ResultMetadataType;
    const-string v3, "BYTE_SEGMENTS"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
  .line 56
    new-instance v3, Lcom/google/zxing/ResultMetadataType;
    const-string v4, "ERROR_CORRECTION_LEVEL"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
  .line 62
    new-instance v4, Lcom/google/zxing/ResultMetadataType;
    const-string v5, "ERRORS_CORRECTED"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/google/zxing/ResultMetadataType;->ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;
  .line 68
    new-instance v5, Lcom/google/zxing/ResultMetadataType;
    const-string v6, "ERASURES_CORRECTED"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/google/zxing/ResultMetadataType;->ERASURES_CORRECTED:Lcom/google/zxing/ResultMetadataType;
  .line 73
    new-instance v6, Lcom/google/zxing/ResultMetadataType;
    const-string v7, "ISSUE_NUMBER"
    const/4 v8, 6
    invoke-direct { v6, v7, v8 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v6, Lcom/google/zxing/ResultMetadataType;->ISSUE_NUMBER:Lcom/google/zxing/ResultMetadataType;
  .line 79
    new-instance v7, Lcom/google/zxing/ResultMetadataType;
    const-string v8, "SUGGESTED_PRICE"
    const/4 v9, 7
    invoke-direct { v7, v8, v9 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v7, Lcom/google/zxing/ResultMetadataType;->SUGGESTED_PRICE:Lcom/google/zxing/ResultMetadataType;
  .line 85
    new-instance v8, Lcom/google/zxing/ResultMetadataType;
    const-string v9, "POSSIBLE_COUNTRY"
    const/16 v10, 8
    invoke-direct { v8, v9, v10 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v8, Lcom/google/zxing/ResultMetadataType;->POSSIBLE_COUNTRY:Lcom/google/zxing/ResultMetadataType;
  .line 90
    new-instance v9, Lcom/google/zxing/ResultMetadataType;
    const-string v10, "UPC_EAN_EXTENSION"
    const/16 v11, 9
    invoke-direct { v9, v10, v11 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v9, Lcom/google/zxing/ResultMetadataType;->UPC_EAN_EXTENSION:Lcom/google/zxing/ResultMetadataType;
  .line 95
    new-instance v10, Lcom/google/zxing/ResultMetadataType;
    const-string v11, "PDF417_EXTRA_METADATA"
    const/16 v12, 10
    invoke-direct { v10, v11, v12 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v10, Lcom/google/zxing/ResultMetadataType;->PDF417_EXTRA_METADATA:Lcom/google/zxing/ResultMetadataType;
  .line 101
    new-instance v11, Lcom/google/zxing/ResultMetadataType;
    const-string v12, "STRUCTURED_APPEND_SEQUENCE"
    const/16 v13, 11
    invoke-direct { v11, v12, v13 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v11, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/google/zxing/ResultMetadataType;
  .line 107
    new-instance v12, Lcom/google/zxing/ResultMetadataType;
    const-string v13, "STRUCTURED_APPEND_PARITY"
    const/16 v14, 12
    invoke-direct { v12, v13, v14 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v12, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_PARITY:Lcom/google/zxing/ResultMetadataType;
  .line 114
    new-instance v13, Lcom/google/zxing/ResultMetadataType;
    const-string v14, "SYMBOLOGY_IDENTIFIER"
    const/16 v15, 13
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/ResultMetadataType;-><init>(Ljava/lang/String;I)V
    sput-object v13, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
  .line 25
    filled-new-array/range { v0 .. v13 }, [Lcom/google/zxing/ResultMetadataType;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/ResultMetadataType;->$VALUES:[Lcom/google/zxing/ResultMetadataType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 25
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/ResultMetadataType;
  .registers 2
  .line 25
    const-class v0, Lcom/google/zxing/ResultMetadataType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/ResultMetadataType;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/ResultMetadataType;
  .registers 1
  .line 25
    sget-object v0, Lcom/google/zxing/ResultMetadataType;->$VALUES:[Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v0 }, [Lcom/google/zxing/ResultMetadataType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/ResultMetadataType;
    return-object v0
.end method
