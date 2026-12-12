.class final enum Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
.super Ljava/lang/Enum;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "VersionSize"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;

.field public final static enum LARGE:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;

.field public final static enum MEDIUM:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;

.field public final static enum SMALL:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;

.field private final description:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 6
  .line 61
    new-instance v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    const/4 v1, 0
    const-string/jumbo v2, "version 1-9"
    const-string v3, "SMALL"
    invoke-direct { v0, v3, v1, v2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->SMALL:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .line 62
    new-instance v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    const/4 v2, 1
    const-string/jumbo v3, "version 10-26"
    const-string v4, "MEDIUM"
    invoke-direct { v1, v4, v2, v3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->MEDIUM:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .line 63
    new-instance v2, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    const/4 v3, 2
    const-string/jumbo v4, "version 27-40"
    const-string v5, "LARGE"
    invoke-direct { v2, v5, v3, v4 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->LARGE:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .line 60
    filled-new-array { v0, v1, v2 }, [Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->$VALUES:[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 67
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 68
    iput-object p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->description:Ljava/lang/String;
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .registers 2
  .line 60
    const-class v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .registers 1
  .line 60
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->$VALUES:[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    invoke-virtual { v0 }, [Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->description:Ljava/lang/String;
    return-object v0
.end method
