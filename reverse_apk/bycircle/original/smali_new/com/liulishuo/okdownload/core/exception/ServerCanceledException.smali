.class public Lcom/liulishuo/okdownload/core/exception/ServerCanceledException;
.super Ljava/io/IOException;
.source "ServerCanceledException.java"

.field private final responseCode:I

.method public constructor <init>(IJ)V
  .registers 6
  .line 25
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Response code can't handled on internal "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " with current offset "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2, p3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p0, p2 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
  .line 27
    iput p1, p0, Lcom/liulishuo/okdownload/core/exception/ServerCanceledException;->responseCode:I
    return-void
.end method

.method public getResponseCode()I
  .registers 2
  .line 31
    iget v0, p0, Lcom/liulishuo/okdownload/core/exception/ServerCanceledException;->responseCode:I
    return v0
.end method
