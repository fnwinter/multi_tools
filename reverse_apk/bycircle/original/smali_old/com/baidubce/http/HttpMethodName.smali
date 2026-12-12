.class public final enum Lcom/baidubce/http/HttpMethodName;
.super Ljava/lang/Enum;
.source "HttpMethodName.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/http/HttpMethodName;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/http/HttpMethodName;

.field public final static enum DELETE:Lcom/baidubce/http/HttpMethodName;

.field public final static enum GET:Lcom/baidubce/http/HttpMethodName;

.field public final static enum HEAD:Lcom/baidubce/http/HttpMethodName;

.field public final static enum POST:Lcom/baidubce/http/HttpMethodName;

.field public final static enum PUT:Lcom/baidubce/http/HttpMethodName;

.method static constructor <clinit>()V
  .registers 7
  .line 19
    new-instance v0, Lcom/baidubce/http/HttpMethodName;
    const-string v1, "GET"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidubce/http/HttpMethodName;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    new-instance v1, Lcom/baidubce/http/HttpMethodName;
    const-string v2, "POST"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidubce/http/HttpMethodName;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidubce/http/HttpMethodName;->POST:Lcom/baidubce/http/HttpMethodName;
    new-instance v2, Lcom/baidubce/http/HttpMethodName;
    const-string v3, "PUT"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidubce/http/HttpMethodName;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    new-instance v3, Lcom/baidubce/http/HttpMethodName;
    const-string v4, "DELETE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/baidubce/http/HttpMethodName;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/baidubce/http/HttpMethodName;->DELETE:Lcom/baidubce/http/HttpMethodName;
    new-instance v4, Lcom/baidubce/http/HttpMethodName;
    const-string v5, "HEAD"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/baidubce/http/HttpMethodName;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/baidubce/http/HttpMethodName;->HEAD:Lcom/baidubce/http/HttpMethodName;
  .line 18
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/baidubce/http/HttpMethodName;
    move-result-object v0
    sput-object v0, Lcom/baidubce/http/HttpMethodName;->$VALUES:[Lcom/baidubce/http/HttpMethodName;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 18
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/http/HttpMethodName;
  .registers 2
  .line 18
    const-class v0, Lcom/baidubce/http/HttpMethodName;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/http/HttpMethodName;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/http/HttpMethodName;
  .registers 1
  .line 18
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->$VALUES:[Lcom/baidubce/http/HttpMethodName;
    invoke-virtual { v0 }, [Lcom/baidubce/http/HttpMethodName;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/http/HttpMethodName;
    return-object v0
.end method
