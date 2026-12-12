.class public Lcom/bumptech/glide/signature/MediaStoreSignature;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Key;
.source "MediaStoreSignature.java"

.field private final dateModified:J

.field private final mimeType:Ljava/lang/String;

.field private final orientation:I

.method public constructor <init>(Ljava/lang/String;JI)V
  .registers 5
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    if-nez p1, :L0
  .line 31
    const-string p1, ""
  :L0
    iput-object p1, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->mimeType:Ljava/lang/String;
  .line 32
    iput-wide p2, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->dateModified:J
  .line 33
    iput p4, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->orientation:I
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 8
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-eqz p1, :L5
  .line 42
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L1
    goto :L5
  :L1
  .line 46
    check-cast p1, Lcom/bumptech/glide/signature/MediaStoreSignature;
  .line 48
    iget-wide v2, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->dateModified:J
    iget-wide v4, p1, Lcom/bumptech/glide/signature/MediaStoreSignature;->dateModified:J
    cmp-long v2, v2, v4
    if-eqz v2, :L2
    return v1
  :L2
  .line 51
    iget v2, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->orientation:I
    iget v3, p1, Lcom/bumptech/glide/signature/MediaStoreSignature;->orientation:I
    if-eq v2, v3, :L3
    return v1
  :L3
  .line 54
    iget-object v2, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->mimeType:Ljava/lang/String;
    iget-object p1, p1, Lcom/bumptech/glide/signature/MediaStoreSignature;->mimeType:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L4
    return v1
  :L4
    return v0
  :L5
    return v1
.end method

.method public hashCode()I
  .registers 6
  .line 62
    iget-object v0, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->mimeType:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    mul-int/lit8 v0, v0, 31
  .line 63
    iget-wide v1, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->dateModified:J
    const/16 v3, 32
    ushr-long v3, v1, v3
    xor-long/2addr v1, v3
    long-to-int v1, v1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 64
    iget v1, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->orientation:I
    add-int/2addr v0, v1
    return v0
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
  .registers 5
    const/16 v0, 12
  .line 70
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    iget-wide v1, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->dateModified:J
    invoke-virtual { v0, v1, v2 }, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;
    move-result-object v0
    iget v1, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->orientation:I
    invoke-virtual { v0, v1 }, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object v0
  .line 71
    invoke-virtual { p1, v0 }, Ljava/security/MessageDigest;->update([B)V
  .line 72
    iget-object v0, p0, Lcom/bumptech/glide/signature/MediaStoreSignature;->mimeType:Ljava/lang/String;
    sget-object v1, Lcom/bumptech/glide/signature/MediaStoreSignature;->CHARSET:Ljava/nio/charset/Charset;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/security/MessageDigest;->update([B)V
    return-void
.end method
