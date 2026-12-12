.class public Lcom/baidubce/util/MD5DigestCalculatingInputStream;
.super Ljava/io/FilterInputStream;
.source "MD5DigestCalculatingInputStream.java"

.field private digest:Ljava/security/MessageDigest;

.method public constructor <init>(Ljava/io/InputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/NoSuchAlgorithmException;
    }
  .end annotation
  .registers 2
  .line 33
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
  .line 35
    const-string p1, "MD5"
    invoke-static { p1 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->digest:Ljava/security/MessageDigest;
    return-void
.end method

.method public getMd5Digest()[B
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->digest:Ljava/security/MessageDigest;
    invoke-virtual { v0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object v0
    return-object v0
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 66
    iget-object v0, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->in:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->read()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 68
    iget-object v1, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->digest:Ljava/security/MessageDigest;
    int-to-byte v2, v0
    invoke-virtual { v1, v2 }, Ljava/security/MessageDigest;->update(B)V
  :L0
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 78
    iget-object v0, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->in:Ljava/io/InputStream;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/io/InputStream;->read([BII)I
    move-result p3
    const/4 v0, -1
    if-eq p3, v0, :L0
  .line 80
    iget-object v0, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->digest:Ljava/security/MessageDigest;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/security/MessageDigest;->update([BII)V
  :L0
    return p3
.end method

.method public declared-synchronized reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .catchall { :L5 .. :L6 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 50
    const-string v0, "MD5"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->digest:Ljava/security/MessageDigest;
  :L1
    goto :L3
  :L2
    move-exception v0
    goto :L5
  :L3
  .line 58
    iget-object v0, p0, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->in:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->reset()V
  :L4
  .line 59
    monitor-exit p0
    return-void
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method
