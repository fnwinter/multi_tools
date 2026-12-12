.class public final enum Lcom/baidubce/ErrorCode;
.super Ljava/lang/Enum;
.source "ErrorCode.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/ErrorCode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/ErrorCode;

.field public final static enum ACCESS_DENIED:Lcom/baidubce/ErrorCode;

.field public final static enum INAPPROPRIATE_JSON:Lcom/baidubce/ErrorCode;

.field public final static enum INTERNAL_ERROR:Lcom/baidubce/ErrorCode;

.field public final static enum INVALID_ACCESS_KEY_ID:Lcom/baidubce/ErrorCode;

.field public final static enum INVALID_HTTP_AUTH_HEADER:Lcom/baidubce/ErrorCode;

.field public final static enum INVALID_HTTP_REQUEST:Lcom/baidubce/ErrorCode;

.field public final static enum INVALID_URI:Lcom/baidubce/ErrorCode;

.field public final static enum INVALID_VERSION:Lcom/baidubce/ErrorCode;

.field public final static enum MALFORMED_JSON:Lcom/baidubce/ErrorCode;

.field public final static enum OPT_IN_REQUIRED:Lcom/baidubce/ErrorCode;

.field public final static enum PRECONDITION_FAILED:Lcom/baidubce/ErrorCode;

.field public final static enum REQUEST_EXPIRED:Lcom/baidubce/ErrorCode;

.field public final static enum REQUEST_TIME_TOO_SKEWED:Lcom/baidubce/ErrorCode;

.field public final static enum SIGNATURE_DOES_NOT_MATCH:Lcom/baidubce/ErrorCode;

.field private code:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 17
  .line 19
    new-instance v0, Lcom/baidubce/ErrorCode;
    const/4 v1, 0
    const-string v2, "AccessDenied"
    const-string v3, "ACCESS_DENIED"
    invoke-direct { v0, v3, v1, v2 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/baidubce/ErrorCode;->ACCESS_DENIED:Lcom/baidubce/ErrorCode;
  .line 20
    new-instance v1, Lcom/baidubce/ErrorCode;
    const/4 v2, 1
    const-string v3, "InappropriateJSON"
    const-string v4, "INAPPROPRIATE_JSON"
    invoke-direct { v1, v4, v2, v3 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/baidubce/ErrorCode;->INAPPROPRIATE_JSON:Lcom/baidubce/ErrorCode;
  .line 21
    new-instance v2, Lcom/baidubce/ErrorCode;
    const/4 v3, 2
    const-string v4, "InternalError"
    const-string v5, "INTERNAL_ERROR"
    invoke-direct { v2, v5, v3, v4 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/baidubce/ErrorCode;->INTERNAL_ERROR:Lcom/baidubce/ErrorCode;
  .line 22
    new-instance v3, Lcom/baidubce/ErrorCode;
    const/4 v4, 3
    const-string v5, "InvalidAccessKeyId"
    const-string v6, "INVALID_ACCESS_KEY_ID"
    invoke-direct { v3, v6, v4, v5 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v3, Lcom/baidubce/ErrorCode;->INVALID_ACCESS_KEY_ID:Lcom/baidubce/ErrorCode;
  .line 23
    new-instance v4, Lcom/baidubce/ErrorCode;
    const/4 v5, 4
    const-string v6, "InvalidHTTPAuthHeader"
    const-string v7, "INVALID_HTTP_AUTH_HEADER"
    invoke-direct { v4, v7, v5, v6 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v4, Lcom/baidubce/ErrorCode;->INVALID_HTTP_AUTH_HEADER:Lcom/baidubce/ErrorCode;
  .line 24
    new-instance v5, Lcom/baidubce/ErrorCode;
    const/4 v6, 5
    const-string v7, "InvalidHTTPRequest"
    const-string v8, "INVALID_HTTP_REQUEST"
    invoke-direct { v5, v8, v6, v7 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v5, Lcom/baidubce/ErrorCode;->INVALID_HTTP_REQUEST:Lcom/baidubce/ErrorCode;
  .line 25
    new-instance v6, Lcom/baidubce/ErrorCode;
    const/4 v7, 6
    const-string v8, "InvalidURI"
    const-string v9, "INVALID_URI"
    invoke-direct { v6, v9, v7, v8 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v6, Lcom/baidubce/ErrorCode;->INVALID_URI:Lcom/baidubce/ErrorCode;
  .line 26
    new-instance v7, Lcom/baidubce/ErrorCode;
    const/4 v8, 7
    const-string v9, "MalformedJSON"
    const-string v10, "MALFORMED_JSON"
    invoke-direct { v7, v10, v8, v9 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v7, Lcom/baidubce/ErrorCode;->MALFORMED_JSON:Lcom/baidubce/ErrorCode;
  .line 27
    new-instance v8, Lcom/baidubce/ErrorCode;
    const/16 v9, 8
    const-string v10, "InvalidVersion"
    const-string v11, "INVALID_VERSION"
    invoke-direct { v8, v11, v9, v10 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v8, Lcom/baidubce/ErrorCode;->INVALID_VERSION:Lcom/baidubce/ErrorCode;
  .line 28
    new-instance v9, Lcom/baidubce/ErrorCode;
    const/16 v10, 9
    const-string v11, "OptInRequired"
    const-string v12, "OPT_IN_REQUIRED"
    invoke-direct { v9, v12, v10, v11 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v9, Lcom/baidubce/ErrorCode;->OPT_IN_REQUIRED:Lcom/baidubce/ErrorCode;
  .line 29
    new-instance v10, Lcom/baidubce/ErrorCode;
    const/16 v11, 10
    const-string v12, "PreconditionFailed"
    const-string v13, "PRECONDITION_FAILED"
    invoke-direct { v10, v13, v11, v12 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v10, Lcom/baidubce/ErrorCode;->PRECONDITION_FAILED:Lcom/baidubce/ErrorCode;
  .line 30
    new-instance v11, Lcom/baidubce/ErrorCode;
    const/16 v12, 11
    const-string v13, "RequestExpired"
    const-string v14, "REQUEST_EXPIRED"
    invoke-direct { v11, v14, v12, v13 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v11, Lcom/baidubce/ErrorCode;->REQUEST_EXPIRED:Lcom/baidubce/ErrorCode;
  .line 31
    new-instance v12, Lcom/baidubce/ErrorCode;
    const/16 v13, 12
    const-string v14, "RequestTimeTooSkewed"
    const-string v15, "REQUEST_TIME_TOO_SKEWED"
    invoke-direct { v12, v15, v13, v14 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v12, Lcom/baidubce/ErrorCode;->REQUEST_TIME_TOO_SKEWED:Lcom/baidubce/ErrorCode;
  .line 32
    new-instance v13, Lcom/baidubce/ErrorCode;
    const/16 v14, 13
    const-string v15, "SignatureDoesNotMatch"
    move-object/from16 v16, v12
    const-string v12, "SIGNATURE_DOES_NOT_MATCH"
    invoke-direct { v13, v12, v14, v15 }, Lcom/baidubce/ErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v13, Lcom/baidubce/ErrorCode;->SIGNATURE_DOES_NOT_MATCH:Lcom/baidubce/ErrorCode;
    move-object/from16 v12, v16
  .line 18
    filled-new-array/range { v0 .. v13 }, [Lcom/baidubce/ErrorCode;
    move-result-object v0
    sput-object v0, Lcom/baidubce/ErrorCode;->$VALUES:[Lcom/baidubce/ErrorCode;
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
  .line 36
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 37
    iput-object p3, p0, Lcom/baidubce/ErrorCode;->code:Ljava/lang/String;
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/ErrorCode;
  .registers 2
  .line 18
    const-class v0, Lcom/baidubce/ErrorCode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/ErrorCode;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/ErrorCode;
  .registers 1
  .line 18
    sget-object v0, Lcom/baidubce/ErrorCode;->$VALUES:[Lcom/baidubce/ErrorCode;
    invoke-virtual { v0 }, [Lcom/baidubce/ErrorCode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/ErrorCode;
    return-object v0
.end method

.method public equals(Ljava/lang/String;)Z
  .registers 3
  .line 46
    iget-object v0, p0, Lcom/baidubce/ErrorCode;->code:Ljava/lang/String;
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/baidubce/ErrorCode;->code:Ljava/lang/String;
    return-object v0
.end method
