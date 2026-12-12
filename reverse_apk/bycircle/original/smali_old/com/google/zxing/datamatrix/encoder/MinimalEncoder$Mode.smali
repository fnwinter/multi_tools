.class final enum Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
.super Ljava/lang/Enum;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "Mode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field public final static enum ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field public final static enum B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field public final static enum C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field public final static enum EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field public final static enum TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field public final static enum X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.method static constructor <clinit>()V
  .registers 8
  .line 64
    new-instance v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const-string v1, "ASCII"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 65
    new-instance v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const-string v2, "C40"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 66
    new-instance v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const-string v3, "TEXT"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 67
    new-instance v3, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const-string v4, "X12"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 68
    new-instance v4, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const-string v5, "EDF"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 69
    new-instance v5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const-string v6, "B256"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 63
    filled-new-array/range { v0 .. v5 }, [Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->$VALUES:[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 63
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 2
  .line 63
    const-class v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 1
  .line 63
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->$VALUES:[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v0 }, [Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
.end method
