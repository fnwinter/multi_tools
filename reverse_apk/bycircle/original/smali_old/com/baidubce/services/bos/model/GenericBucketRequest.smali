.class public abstract Lcom/baidubce/services/bos/model/GenericBucketRequest;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "GenericBucketRequest.java"

.field private final static MAX_BUCKET_NAME_LENGTH:I = 63

.field private final static MIN_BUCKET_NAME_LENGTH:I = 3

.field private bucketName:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 28
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
  .line 29
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;->setBucketName(Ljava/lang/String;)V
    return-void
.end method

.method private static isLowercaseOrDigit(C)Z
  .registers 2
  .line 68
    invoke-static { p0 }, Ljava/lang/Character;->isDigit(C)Z
    move-result v0
    if-nez v0, :L1
    const/16 v0, 97
    if-lt p0, v0, :L0
    const/16 v0, 122
    if-gt p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 33
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GenericBucketRequest;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 7
  .line 37
    const-string v0, "bucketName should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
  .line 39
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 3
    if-lt v0, v1, :L7
  .line 43
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 63
    const-string v2, "Invalid bucketName:"
    if-gt v0, v1, :L6
    const/4 v0, 0
  .line 47
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;->isLowercaseOrDigit(C)Z
    move-result v0
    if-eqz v0, :L5
  .line 51
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;->isLowercaseOrDigit(C)Z
    move-result v0
    if-eqz v0, :L4
    move v0, v1
  :L0
  .line 55
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v3
    sub-int/2addr v3, v1
    if-ge v0, v3, :L3
  .line 56
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v3
  .line 57
    invoke-static { v3 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;->isLowercaseOrDigit(C)Z
    move-result v4
    if-nez v4, :L2
    const/16 v4, 45
    if-ne v3, v4, :L1
    goto :L2
  :L1
  .line 58
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". bucketName should contain only lowercase leters, digits and hyphens(-)."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 62
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GenericBucketRequest;->bucketName:Ljava/lang/String;
    return-void
  :L4
  .line 52
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". bucketName should end with a lowercase letter or digit."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L5
  .line 48
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". bucketName should start with a lowercase letter or digit."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
  .line 44
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". bucketName should not be greater than 63."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
  .line 40
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid bucketNamse:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". bucketName should not be less than 3."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public abstract withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
.end method
