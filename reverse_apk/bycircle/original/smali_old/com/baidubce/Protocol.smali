.class public final enum Lcom/baidubce/Protocol;
.super Ljava/lang/Enum;
.source "Protocol.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/Protocol;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/Protocol;

.field public final static enum HTTP:Lcom/baidubce/Protocol;

.field public final static enum HTTPS:Lcom/baidubce/Protocol;

.field private defaultPort:I

.field private protocol:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 6
  .line 29
    new-instance v0, Lcom/baidubce/Protocol;
    const-string v1, "http"
    const/16 v2, 80
    const-string v3, "HTTP"
    const/4 v4, 0
    invoke-direct { v0, v3, v4, v1, v2 }, Lcom/baidubce/Protocol;-><init>(Ljava/lang/String;ILjava/lang/String;I)V
    sput-object v0, Lcom/baidubce/Protocol;->HTTP:Lcom/baidubce/Protocol;
  .line 35
    new-instance v1, Lcom/baidubce/Protocol;
    const-string v2, "https"
    const/16 v3, 443
    const-string v4, "HTTPS"
    const/4 v5, 1
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/baidubce/Protocol;-><init>(Ljava/lang/String;ILjava/lang/String;I)V
    sput-object v1, Lcom/baidubce/Protocol;->HTTPS:Lcom/baidubce/Protocol;
  .line 23
    filled-new-array { v0, v1 }, [Lcom/baidubce/Protocol;
    move-result-object v0
    sput-object v0, Lcom/baidubce/Protocol;->$VALUES:[Lcom/baidubce/Protocol;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I)V"
    }
  .end annotation
  .registers 5
  .line 44
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 45
    iput-object p3, p0, Lcom/baidubce/Protocol;->protocol:Ljava/lang/String;
  .line 46
    iput p4, p0, Lcom/baidubce/Protocol;->defaultPort:I
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/Protocol;
  .registers 2
  .line 23
    const-class v0, Lcom/baidubce/Protocol;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/Protocol;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/Protocol;
  .registers 1
  .line 23
    sget-object v0, Lcom/baidubce/Protocol;->$VALUES:[Lcom/baidubce/Protocol;
    invoke-virtual { v0 }, [Lcom/baidubce/Protocol;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/Protocol;
    return-object v0
.end method

.method public getDefaultPort()I
  .registers 2
  .line 50
    iget v0, p0, Lcom/baidubce/Protocol;->defaultPort:I
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/baidubce/Protocol;->protocol:Ljava/lang/String;
    return-object v0
.end method
