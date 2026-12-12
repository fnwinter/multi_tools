.class interface abstract Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
.super Ljava/lang/Object;
.source "HttpUrlFetcher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/HttpUrlFetcher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1544
  name = "HttpUrlConnectionFactory"
.end annotation

.method public abstract build(Ljava/net/URL;)Ljava/net/HttpURLConnection;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
.end method
