.class final enum Lcom/google/zxing/oned/Code128Writer$CType;
.super Ljava/lang/Enum;
.source "Code128Writer.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/oned/Code128Writer;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "CType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/oned/Code128Writer$CType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/oned/Code128Writer$CType;

.field public final static enum FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;

.field public final static enum ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;

.field public final static enum TWO_DIGITS:Lcom/google/zxing/oned/Code128Writer$CType;

.field public final static enum UNCODABLE:Lcom/google/zxing/oned/Code128Writer$CType;

.method static constructor <clinit>()V
  .registers 6
  .line 57
    new-instance v0, Lcom/google/zxing/oned/Code128Writer$CType;
    const-string v1, "UNCODABLE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/oned/Code128Writer$CType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->UNCODABLE:Lcom/google/zxing/oned/Code128Writer$CType;
  .line 58
    new-instance v1, Lcom/google/zxing/oned/Code128Writer$CType;
    const-string v2, "ONE_DIGIT"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/oned/Code128Writer$CType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/oned/Code128Writer$CType;->ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;
  .line 59
    new-instance v2, Lcom/google/zxing/oned/Code128Writer$CType;
    const-string v3, "TWO_DIGITS"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/oned/Code128Writer$CType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/google/zxing/oned/Code128Writer$CType;->TWO_DIGITS:Lcom/google/zxing/oned/Code128Writer$CType;
  .line 60
    new-instance v3, Lcom/google/zxing/oned/Code128Writer$CType;
    const-string v4, "FNC_1"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/oned/Code128Writer$CType;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/oned/Code128Writer$CType;->FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;
  .line 56
    filled-new-array { v0, v1, v2, v3 }, [Lcom/google/zxing/oned/Code128Writer$CType;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->$VALUES:[Lcom/google/zxing/oned/Code128Writer$CType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 56
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/oned/Code128Writer$CType;
  .registers 2
  .line 56
    const-class v0, Lcom/google/zxing/oned/Code128Writer$CType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/oned/Code128Writer$CType;
  .registers 1
  .line 56
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->$VALUES:[Lcom/google/zxing/oned/Code128Writer$CType;
    invoke-virtual { v0 }, [Lcom/google/zxing/oned/Code128Writer$CType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/oned/Code128Writer$CType;
    return-object v0
.end method
