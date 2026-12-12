.class public final Lcom/bumptech/glide/load/HttpException;
.super Ljava/io/IOException;
.source "HttpException.java"

.field public final static UNKNOWN:I = -1

.field private final static serialVersionUID:J = 1L

.field private final statusCode:I

.method public constructor <init>(I)V
  .registers 3
  .line 22
    const-string v0, "Http request failed"
    invoke-direct { p0, v0, p1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    const/4 v0, -1
  .line 31
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 35
    invoke-direct { p0, p1, p2, v0 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/Throwable;)V
  .registers 5
  .line 39
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", status code: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1, p3 }, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .line 40
    iput p2, p0, Lcom/bumptech/glide/load/HttpException;->statusCode:I
    return-void
.end method

.method public getStatusCode()I
  .registers 2
  .line 48
    iget v0, p0, Lcom/bumptech/glide/load/HttpException;->statusCode:I
    return v0
.end method
