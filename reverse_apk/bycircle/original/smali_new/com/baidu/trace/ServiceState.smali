.class public final enum Lcom/baidu/trace/ServiceState;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/ServiceState;",
    ">;"
  }
.end annotation

.field public final static enum LOGGING:Lcom/baidu/trace/ServiceState;

.field public final static enum LOGOUTING:Lcom/baidu/trace/ServiceState;

.field public final static enum NOT_START:Lcom/baidu/trace/ServiceState;

.field public final static enum STARTED:Lcom/baidu/trace/ServiceState;

.field private final static synthetic b:[Lcom/baidu/trace/ServiceState;

.field private final a:I

.method static constructor <clinit>()V
  .registers 6
    new-instance v0, Lcom/baidu/trace/ServiceState;
    const-string v1, "NOT_START"
    const/4 v2, 0
    invoke-direct { v0, v1, v2, v2 }, Lcom/baidu/trace/ServiceState;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    new-instance v1, Lcom/baidu/trace/ServiceState;
    const-string v2, "LOGGING"
    const/4 v3, 1
    invoke-direct { v1, v2, v3, v3 }, Lcom/baidu/trace/ServiceState;-><init>(Ljava/lang/String;II)V
    sput-object v1, Lcom/baidu/trace/ServiceState;->LOGGING:Lcom/baidu/trace/ServiceState;
    new-instance v2, Lcom/baidu/trace/ServiceState;
    const-string v3, "STARTED"
    const/4 v4, 2
    invoke-direct { v2, v3, v4, v4 }, Lcom/baidu/trace/ServiceState;-><init>(Ljava/lang/String;II)V
    sput-object v2, Lcom/baidu/trace/ServiceState;->STARTED:Lcom/baidu/trace/ServiceState;
    new-instance v3, Lcom/baidu/trace/ServiceState;
    const-string v4, "LOGOUTING"
    const/4 v5, 3
    invoke-direct { v3, v4, v5, v5 }, Lcom/baidu/trace/ServiceState;-><init>(Ljava/lang/String;II)V
    sput-object v3, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/baidu/trace/ServiceState;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/ServiceState;->b:[Lcom/baidu/trace/ServiceState;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 4
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    iput p3, p0, Lcom/baidu/trace/ServiceState;->a:I
    return-void
.end method

.method public static fromValue(I)Lcom/baidu/trace/ServiceState;
  .registers 6
    invoke-static { }, Lcom/baidu/trace/ServiceState;->values()[Lcom/baidu/trace/ServiceState;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
    iget v4, v3, Lcom/baidu/trace/ServiceState;->a:I
    if-ne v4, p0, :L1
    return-object v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "No enum constant with value "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/ServiceState;
  .registers 2
    const-class v0, Lcom/baidu/trace/ServiceState;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/ServiceState;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/ServiceState;
  .registers 1
    sget-object v0, Lcom/baidu/trace/ServiceState;->b:[Lcom/baidu/trace/ServiceState;
    invoke-virtual { v0 }, [Lcom/baidu/trace/ServiceState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/ServiceState;
    return-object v0
.end method

.method public final getValue()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/ServiceState;->a:I
    return v0
.end method
