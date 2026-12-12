.class Lcom/bumptech/glide/load/data/HttpUrlFetcher$DefaultHttpUrlConnectionFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
.source "HttpUrlFetcher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/HttpUrlFetcher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "DefaultHttpUrlConnectionFactory"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 236
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build(Ljava/net/URL;)Ljava/net/HttpURLConnection;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 240
    invoke-virtual { p1 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object p1
    check-cast p1, Ljava/net/HttpURLConnection;
    return-object p1
.end method
