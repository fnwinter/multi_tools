.class public final enum Lcom/baidubce/BceServiceException$ErrorType;
.super Ljava/lang/Enum;
.source "BceServiceException.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/BceServiceException;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "ErrorType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/BceServiceException$ErrorType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/BceServiceException$ErrorType;

.field public final static enum Client:Lcom/baidubce/BceServiceException$ErrorType;

.field public final static enum Service:Lcom/baidubce/BceServiceException$ErrorType;

.field public final static enum Unknown:Lcom/baidubce/BceServiceException$ErrorType;

.method static constructor <clinit>()V
  .registers 5
  .line 32
    new-instance v0, Lcom/baidubce/BceServiceException$ErrorType;
    const-string v1, "Client"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidubce/BceServiceException$ErrorType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidubce/BceServiceException$ErrorType;->Client:Lcom/baidubce/BceServiceException$ErrorType;
    new-instance v1, Lcom/baidubce/BceServiceException$ErrorType;
    const-string v2, "Service"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidubce/BceServiceException$ErrorType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidubce/BceServiceException$ErrorType;->Service:Lcom/baidubce/BceServiceException$ErrorType;
    new-instance v2, Lcom/baidubce/BceServiceException$ErrorType;
    const-string v3, "Unknown"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidubce/BceServiceException$ErrorType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidubce/BceServiceException$ErrorType;->Unknown:Lcom/baidubce/BceServiceException$ErrorType;
  .line 31
    filled-new-array { v0, v1, v2 }, [Lcom/baidubce/BceServiceException$ErrorType;
    move-result-object v0
    sput-object v0, Lcom/baidubce/BceServiceException$ErrorType;->$VALUES:[Lcom/baidubce/BceServiceException$ErrorType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 31
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/BceServiceException$ErrorType;
  .registers 2
  .line 31
    const-class v0, Lcom/baidubce/BceServiceException$ErrorType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/BceServiceException$ErrorType;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/BceServiceException$ErrorType;
  .registers 1
  .line 31
    sget-object v0, Lcom/baidubce/BceServiceException$ErrorType;->$VALUES:[Lcom/baidubce/BceServiceException$ErrorType;
    invoke-virtual { v0 }, [Lcom/baidubce/BceServiceException$ErrorType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/BceServiceException$ErrorType;
    return-object v0
.end method
