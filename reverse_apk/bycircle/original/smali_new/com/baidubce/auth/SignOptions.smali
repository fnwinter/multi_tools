.class public Lcom/baidubce/auth/SignOptions;
.super Ljava/lang/Object;
.source "SignOptions.java"

.field public final static DEFAULT:Lcom/baidubce/auth/SignOptions;

.field public final static DEFAULT_EXPIRATION_IN_SECONDS:I = 1800

.field private expirationInSeconds:I

.field private headersToSign:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private timestamp:Ljava/util/Date;

.method static constructor <clinit>()V
  .registers 1
  .line 56
    new-instance v0, Lcom/baidubce/auth/SignOptions;
    invoke-direct { v0 }, Lcom/baidubce/auth/SignOptions;-><init>()V
    sput-object v0, Lcom/baidubce/auth/SignOptions;->DEFAULT:Lcom/baidubce/auth/SignOptions;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 63
    iput-object v0, p0, Lcom/baidubce/auth/SignOptions;->headersToSign:Ljava/util/Set;
  .line 68
    iput-object v0, p0, Lcom/baidubce/auth/SignOptions;->timestamp:Ljava/util/Date;
    const/16 v0, 1800
  .line 73
    iput v0, p0, Lcom/baidubce/auth/SignOptions;->expirationInSeconds:I
    return-void
.end method

.method public getExpirationInSeconds()I
  .registers 2
  .line 117
    iget v0, p0, Lcom/baidubce/auth/SignOptions;->expirationInSeconds:I
    return v0
.end method

.method public getHeadersToSign()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/baidubce/auth/SignOptions;->headersToSign:Ljava/util/Set;
    return-object v0
.end method

.method public getTimestamp()Ljava/util/Date;
  .registers 2
  .line 99
    iget-object v0, p0, Lcom/baidubce/auth/SignOptions;->timestamp:Ljava/util/Date;
    return-object v0
.end method

.method public setExpirationInSeconds(I)V
  .registers 2
  .line 127
    iput p1, p0, Lcom/baidubce/auth/SignOptions;->expirationInSeconds:I
    return-void
.end method

.method public setHeadersToSign(Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 90
    iput-object p1, p0, Lcom/baidubce/auth/SignOptions;->headersToSign:Ljava/util/Set;
    return-void
.end method

.method public setTimestamp(Ljava/util/Date;)V
  .registers 2
  .line 108
    iput-object p1, p0, Lcom/baidubce/auth/SignOptions;->timestamp:Ljava/util/Date;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 132
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "SignOptions [\n  headersToSign="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/auth/SignOptions;->headersToSign:Ljava/util/Set;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ",\n  timestamp="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/SignOptions;->timestamp:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ",\n  expirationInSeconds="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/baidubce/auth/SignOptions;->expirationInSeconds:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
