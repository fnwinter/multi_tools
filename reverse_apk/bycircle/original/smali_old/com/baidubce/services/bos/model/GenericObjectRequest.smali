.class public abstract Lcom/baidubce/services/bos/model/GenericObjectRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "GenericObjectRequest.java"

.field private final static MAX_OBJECT_KEY_LENGTH:I = 1024

.field private final static MIN_OBJECT_KEY_LENGTH:I

.field private key:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 28
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
  .line 29
    invoke-virtual { p0, p2 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;->setKey(Ljava/lang/String;)V
    return-void
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 33
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GenericObjectRequest;->key:Ljava/lang/String;
    return-object v0
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 5
  .line 37
    const-string v0, "key should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const-string v1, "Invalid objectKey:"
    if-ltz v0, :L1
  .line 42
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v2, 1024
    if-gt v0, v2, :L0
  .line 46
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GenericObjectRequest;->key:Ljava/lang/String;
    return-void
  :L0
  .line 43
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". objectKey should not be greater than 1024."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 39
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". objectKey should not be less than 0."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public abstract withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
.end method
