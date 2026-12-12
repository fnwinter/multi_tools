.class final enum Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
.super Ljava/lang/Enum;
.source "DecodedBitStreamParser.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "Mode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.field public final static enum ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.field public final static enum ALPHA_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.field public final static enum LOWER:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.field public final static enum MIXED:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.field public final static enum PUNCT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.field public final static enum PUNCT_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;

.method static constructor <clinit>()V
  .registers 8
  .line 36
    new-instance v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    const-string v1, "ALPHA"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .line 37
    new-instance v1, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    const-string v2, "LOWER"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->LOWER:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .line 38
    new-instance v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    const-string v3, "MIXED"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->MIXED:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .line 39
    new-instance v3, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    const-string v4, "PUNCT"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->PUNCT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .line 40
    new-instance v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    const-string v5, "ALPHA_SHIFT"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .line 41
    new-instance v5, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    const-string v6, "PUNCT_SHIFT"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->PUNCT_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .line 35
    filled-new-array/range { v0 .. v5 }, [Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->$VALUES:[Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 35
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .registers 2
  .line 35
    const-class v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .registers 1
  .line 35
    sget-object v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->$VALUES:[Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    invoke-virtual { v0 }, [Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    return-object v0
.end method
