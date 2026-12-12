.class public final enum Lcom/clj/fastble/data/BleScanState;
.super Ljava/lang/Enum;
.source "BleScanState.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/clj/fastble/data/BleScanState;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/clj/fastble/data/BleScanState;

.field public final static enum STATE_IDLE:Lcom/clj/fastble/data/BleScanState;

.field public final static enum STATE_SCANNING:Lcom/clj/fastble/data/BleScanState;

.field private code:I

.method static constructor <clinit>()V
  .registers 4
  .line 6
    new-instance v0, Lcom/clj/fastble/data/BleScanState;
    const/4 v1, 0
    const/4 v2, -1
    const-string v3, "STATE_IDLE"
    invoke-direct { v0, v3, v1, v2 }, Lcom/clj/fastble/data/BleScanState;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/clj/fastble/data/BleScanState;->STATE_IDLE:Lcom/clj/fastble/data/BleScanState;
  .line 7
    new-instance v1, Lcom/clj/fastble/data/BleScanState;
    const-string v2, "STATE_SCANNING"
    const/4 v3, 1
    invoke-direct { v1, v2, v3, v3 }, Lcom/clj/fastble/data/BleScanState;-><init>(Ljava/lang/String;II)V
    sput-object v1, Lcom/clj/fastble/data/BleScanState;->STATE_SCANNING:Lcom/clj/fastble/data/BleScanState;
  .line 4
    filled-new-array { v0, v1 }, [Lcom/clj/fastble/data/BleScanState;
    move-result-object v0
    sput-object v0, Lcom/clj/fastble/data/BleScanState;->$VALUES:[Lcom/clj/fastble/data/BleScanState;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 4
  .line 11
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 12
    iput p3, p0, Lcom/clj/fastble/data/BleScanState;->code:I
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/clj/fastble/data/BleScanState;
  .registers 2
  .line 4
    const-class v0, Lcom/clj/fastble/data/BleScanState;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/clj/fastble/data/BleScanState;
    return-object p0
.end method

.method public static values()[Lcom/clj/fastble/data/BleScanState;
  .registers 1
  .line 4
    sget-object v0, Lcom/clj/fastble/data/BleScanState;->$VALUES:[Lcom/clj/fastble/data/BleScanState;
    invoke-virtual { v0 }, [Lcom/clj/fastble/data/BleScanState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/clj/fastble/data/BleScanState;
    return-object v0
.end method

.method public getCode()I
  .registers 2
  .line 16
    iget v0, p0, Lcom/clj/fastble/data/BleScanState;->code:I
    return v0
.end method
