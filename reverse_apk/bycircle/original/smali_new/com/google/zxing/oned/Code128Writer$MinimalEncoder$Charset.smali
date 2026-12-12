.class final enum Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
.super Ljava/lang/Enum;
.source "Code128Writer.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "Charset"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;

.field public final static enum A:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;

.field public final static enum B:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;

.field public final static enum C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;

.field public final static enum NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;

.method static constructor <clinit>()V
  .registers 6
  .line 367
    new-instance v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    const-string v1, "A"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->A:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    new-instance v1, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    const-string v2, "B"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->B:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    new-instance v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    const-string v3, "C"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    new-instance v3, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    const-string v4, "NONE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->$VALUES:[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 367
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
  .registers 2
  .line 367
    const-class v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
  .registers 1
  .line 367
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->$VALUES:[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    invoke-virtual { v0 }, [Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    return-object v0
.end method
