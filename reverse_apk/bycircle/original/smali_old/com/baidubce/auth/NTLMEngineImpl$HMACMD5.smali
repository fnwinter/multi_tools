.class Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;
.super Ljava/lang/Object;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "HMACMD5"
.end annotation

.field protected ipad:[B

.field protected md5:Ljava/security/MessageDigest;

.field protected opad:[B

.method constructor <init>([B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L6
  .registers 9
  .line 1681
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  :L0
  .line 1684
    const-string v0, "MD5"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
  :L1
    const/16 v1, 64
  .line 1693
    new-array v2, v1, [B
    iput-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->ipad:[B
  .line 1694
    new-array v2, v1, [B
    iput-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->opad:[B
  .line 1696
    array-length v2, p1
    if-le v2, v1, :L2
  .line 1699
    invoke-virtual { v0, p1 }, Ljava/security/MessageDigest;->update([B)V
  .line 1700
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    invoke-virtual { p1 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object p1
  .line 1701
    array-length v2, p1
  :L2
    const/4 v0, 0
  :L3
    const/16 v3, 92
    const/16 v4, 54
    if-ge v0, v2, :L4
  .line 1705
    iget-object v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->ipad:[B
    aget-byte v6, p1, v0
    xor-int/2addr v4, v6
    int-to-byte v4, v4
    aput-byte v4, v5, v0
  .line 1706
    iget-object v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->opad:[B
    aget-byte v5, p1, v0
    xor-int/2addr v3, v5
    int-to-byte v3, v3
    aput-byte v3, v4, v0
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
    if-ge v0, v1, :L5
  .line 1710
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->ipad:[B
    aput-byte v4, p1, v0
  .line 1711
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->opad:[B
    aput-byte v3, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L4
  :L5
  .line 1716
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    invoke-virtual { p1 }, Ljava/security/MessageDigest;->reset()V
  .line 1717
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->ipad:[B
    invoke-virtual { p1, v0 }, Ljava/security/MessageDigest;->update([B)V
    return-void
  :L6
    move-exception p1
  .line 1688
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Error getting md5 message digest implementation: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 1689
    invoke-virtual { p1 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method getOutput()[B
  .registers 4
  .line 1725
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    invoke-virtual { v0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object v0
  .line 1726
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    iget-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->opad:[B
    invoke-virtual { v1, v2 }, Ljava/security/MessageDigest;->update([B)V
  .line 1727
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    invoke-virtual { v1, v0 }, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object v0
    return-object v0
.end method

.method update([B)V
  .registers 3
  .line 1734
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    invoke-virtual { v0, p1 }, Ljava/security/MessageDigest;->update([B)V
    return-void
.end method

.method update([BII)V
  .registers 5
  .line 1741
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->md5:Ljava/security/MessageDigest;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/security/MessageDigest;->update([BII)V
    return-void
.end method
