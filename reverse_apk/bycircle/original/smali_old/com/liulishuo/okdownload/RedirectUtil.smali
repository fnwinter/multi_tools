.class public Lcom/liulishuo/okdownload/RedirectUtil;
.super Ljava/lang/Object;
.source "RedirectUtil.java"

.field final static HTTP_PERMANENT_REDIRECT:I = 308

.field final static HTTP_TEMPORARY_REDIRECT:I = 307

.field public final static MAX_REDIRECT_TIMES:I = 10

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getRedirectedUrl(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 59
    const-string v0, "Location"
    invoke-interface { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L0
    return-object p0
  :L0
  .line 61
    new-instance p0, Ljava/net/ProtocolException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Response code is "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " but can't find Location field"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static isRedirect(I)Z
  .registers 2
    const/16 v0, 301
    if-eq p0, v0, :L1
    const/16 v0, 302
    if-eq p0, v0, :L1
    const/16 v0, 303
    if-eq p0, v0, :L1
    const/16 v0, 300
    if-eq p0, v0, :L1
    const/16 v0, 307
    if-eq p0, v0, :L1
    const/16 v0, 308
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method
