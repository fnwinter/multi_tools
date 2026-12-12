.class public Lcom/baidubce/BceResponseMetadata;
.super Ljava/lang/Object;
.source "BceResponseMetadata.java"

.field private bceContentSha256:Ljava/lang/String;

.field private bceRequestId:Ljava/lang/String;

.field private contentDisposition:Ljava/lang/String;

.field private contentEncoding:Ljava/lang/String;

.field private contentLength:J

.field private contentMd5:Ljava/lang/String;

.field private contentRange:Ljava/lang/String;

.field private contentType:Ljava/lang/String;

.field private date:Ljava/util/Date;

.field private eTag:Ljava/lang/String;

.field private expires:Ljava/util/Date;

.field private lastModified:Ljava/util/Date;

.field private location:Ljava/lang/String;

.field private server:Ljava/lang/String;

.field private transferEncoding:Ljava/lang/String;

.method public constructor <init>()V
  .registers 3
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, -1
  .line 31
    iput-wide v0, p0, Lcom/baidubce/BceResponseMetadata;->contentLength:J
    return-void
.end method

.method public getBceContentSha256()Ljava/lang/String;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->bceContentSha256:Ljava/lang/String;
    return-object v0
.end method

.method public getBceRequestId()Ljava/lang/String;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->bceRequestId:Ljava/lang/String;
    return-object v0
.end method

.method public getContentDisposition()Ljava/lang/String;
  .registers 2
  .line 68
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->contentDisposition:Ljava/lang/String;
    return-object v0
.end method

.method public getContentEncoding()Ljava/lang/String;
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->contentEncoding:Ljava/lang/String;
    return-object v0
.end method

.method public getContentLength()J
  .registers 3
  .line 84
    iget-wide v0, p0, Lcom/baidubce/BceResponseMetadata;->contentLength:J
    return-wide v0
.end method

.method public getContentMd5()Ljava/lang/String;
  .registers 2
  .line 92
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->contentMd5:Ljava/lang/String;
    return-object v0
.end method

.method public getContentRange()Ljava/lang/String;
  .registers 2
  .line 100
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->contentRange:Ljava/lang/String;
    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
  .registers 2
  .line 108
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->contentType:Ljava/lang/String;
    return-object v0
.end method

.method public getDate()Ljava/util/Date;
  .registers 2
  .line 116
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->date:Ljava/util/Date;
    return-object v0
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 124
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getExpires()Ljava/util/Date;
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->expires:Ljava/util/Date;
    return-object v0
.end method

.method public getLastModified()Ljava/util/Date;
  .registers 2
  .line 140
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->lastModified:Ljava/util/Date;
    return-object v0
.end method

.method public getLocation()Ljava/lang/String;
  .registers 2
  .line 156
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->location:Ljava/lang/String;
    return-object v0
.end method

.method public getServer()Ljava/lang/String;
  .registers 2
  .line 148
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->server:Ljava/lang/String;
    return-object v0
.end method

.method public getTransferEncoding()Ljava/lang/String;
  .registers 2
  .line 164
    iget-object v0, p0, Lcom/baidubce/BceResponseMetadata;->transferEncoding:Ljava/lang/String;
    return-object v0
.end method

.method public setBceContentSha256(Ljava/lang/String;)V
  .registers 2
  .line 64
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->bceContentSha256:Ljava/lang/String;
    return-void
.end method

.method public setBceRequestId(Ljava/lang/String;)V
  .registers 2
  .line 56
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->bceRequestId:Ljava/lang/String;
    return-void
.end method

.method public setContentDisposition(Ljava/lang/String;)V
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->contentDisposition:Ljava/lang/String;
    return-void
.end method

.method public setContentEncoding(Ljava/lang/String;)V
  .registers 2
  .line 80
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->contentEncoding:Ljava/lang/String;
    return-void
.end method

.method public setContentLength(J)V
  .registers 3
  .line 88
    iput-wide p1, p0, Lcom/baidubce/BceResponseMetadata;->contentLength:J
    return-void
.end method

.method public setContentMd5(Ljava/lang/String;)V
  .registers 2
  .line 96
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->contentMd5:Ljava/lang/String;
    return-void
.end method

.method public setContentRange(Ljava/lang/String;)V
  .registers 2
  .line 104
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->contentRange:Ljava/lang/String;
    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
  .registers 2
  .line 112
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->contentType:Ljava/lang/String;
    return-void
.end method

.method public setDate(Ljava/util/Date;)V
  .registers 2
  .line 120
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->date:Ljava/util/Date;
    return-void
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 128
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setExpires(Ljava/util/Date;)V
  .registers 2
  .line 136
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->expires:Ljava/util/Date;
    return-void
.end method

.method public setLastModified(Ljava/util/Date;)V
  .registers 2
  .line 144
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->lastModified:Ljava/util/Date;
    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
  .registers 2
  .line 160
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->location:Ljava/lang/String;
    return-void
.end method

.method public setServer(Ljava/lang/String;)V
  .registers 2
  .line 152
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->server:Ljava/lang/String;
    return-void
.end method

.method public setTransferEncoding(Ljava/lang/String;)V
  .registers 2
  .line 168
    iput-object p1, p0, Lcom/baidubce/BceResponseMetadata;->transferEncoding:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 173
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "BceResponseMetadata [\n  bceRequestId="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->bceRequestId:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  bceContentSha256="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->bceContentSha256:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  contentDisposition="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->contentDisposition:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  contentEncoding="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->contentEncoding:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  contentLength="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v1, p0, Lcom/baidubce/BceResponseMetadata;->contentLength:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  contentMd5="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->contentMd5:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  contentRange="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->contentRange:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  contentType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->contentType:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  date="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->date:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  eTag="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->eTag:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  expires="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->expires:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  lastModified="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->lastModified:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  server="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->server:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  location="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceResponseMetadata;->location:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
