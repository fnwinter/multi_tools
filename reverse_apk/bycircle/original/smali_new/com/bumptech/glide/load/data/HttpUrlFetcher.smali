.class public Lcom/bumptech/glide/load/data/HttpUrlFetcher;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataFetcher;
.source "HttpUrlFetcher.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/data/HttpUrlFetcher$DefaultHttpUrlConnectionFactory;,
    Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataFetcher<",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field final static DEFAULT_CONNECTION_FACTORY:Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;

.field final static INVALID_STATUS_CODE:I = -1

.field private final static MAXIMUM_REDIRECTS:I = 5

.field final static REDIRECT_HEADER_FIELD:Ljava/lang/String; = "Location"

.field private final static TAG:Ljava/lang/String; = "HttpUrlFetcher"

.field private final connectionFactory:Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;

.field private final glideUrl:Lcom/bumptech/glide/load/model/GlideUrl;

.field private volatile isCancelled:Z

.field private stream:Ljava/io/InputStream;

.field private final timeout:I

.field private urlConnection:Ljava/net/HttpURLConnection;

.method static constructor <clinit>()V
  .registers 1
  .line 29
    new-instance v0, Lcom/bumptech/glide/load/data/HttpUrlFetcher$DefaultHttpUrlConnectionFactory;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher$DefaultHttpUrlConnectionFactory;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->DEFAULT_CONNECTION_FACTORY:Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/load/model/GlideUrl;I)V
  .registers 4
  .line 43
    sget-object v0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->DEFAULT_CONNECTION_FACTORY:Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
    invoke-direct { p0, p1, p2, v0 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;-><init>(Lcom/bumptech/glide/load/model/GlideUrl;ILcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;)V
    return-void
.end method

.method constructor <init>(Lcom/bumptech/glide/load/model/GlideUrl;ILcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;)V
  .registers 4
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    iput-object p1, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->glideUrl:Lcom/bumptech/glide/load/model/GlideUrl;
  .line 49
    iput p2, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->timeout:I
  .line 50
    iput-object p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->connectionFactory:Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
    return-void
.end method

.method private buildAndConfigureConnection(Ljava/net/URL;Ljava/util/Map;)Ljava/net/HttpURLConnection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/net/URL;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/net/HttpURLConnection;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/bumptech/glide/load/HttpException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L4
  .registers 6
    const/4 v0, 0
  :L0
  .line 149
    iget-object v1, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->connectionFactory:Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;
    invoke-interface { v1, p1 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher$HttpUrlConnectionFactory;->build(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    move-result-object p1
  :L1
  .line 153
    invoke-interface { p2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 154
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { p1, v2, v1 }, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L3
  .line 156
    iget p2, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->timeout:I
    invoke-virtual { p1, p2 }, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
  .line 157
    iget p2, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->timeout:I
    invoke-virtual { p1, p2 }, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
  .line 158
    invoke-virtual { p1, v0 }, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
    const/4 p2, 1
  .line 159
    invoke-virtual { p1, p2 }, Ljava/net/HttpURLConnection;->setDoInput(Z)V
  .line 162
    invoke-virtual { p1, v0 }, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
    return-object p1
  :L4
    move-exception p1
  .line 151
    new-instance p2, Lcom/bumptech/glide/load/HttpException;
    const-string v1, "URL.openConnection threw"
    invoke-direct { p2, v1, v0, p1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    throw p2
.end method

.method private static getHttpStatusCodeOrInvalid(Ljava/net/HttpURLConnection;)I
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 136
    invoke-virtual { p0 }, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result p0
  :L1
    return p0
  :L2
    move-exception p0
    const/4 v0, 3
  .line 138
    const-string v1, "HttpUrlFetcher"
    invoke-static { v1, v0 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L3
  .line 139
    const-string v0, "Failed to get a response code"
    invoke-static { v1, v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    const/4 p0, -1
    return p0
.end method

.method private getStreamForSuccessfulRequest(Ljava/net/HttpURLConnection;)Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/bumptech/glide/load/HttpException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L3 } :L4
  .registers 6
  .line 179
    const-string v0, "HttpUrlFetcher"
  .line 0
    const-string v1, "Got non empty content encoding: "
  :L0
  .line 179
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L1
  .line 180
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getContentLength()I
    move-result v0
  .line 181
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    int-to-long v2, v0
    invoke-static { v1, v2, v3 }, Lcom/bumptech/glide/util/ContentLengthInputStream;->obtain(Ljava/io/InputStream;J)Ljava/io/InputStream;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->stream:Ljava/io/InputStream;
    goto :L3
  :L1
    const/4 v2, 3
  .line 183
    invoke-static { v0, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L2
  .line 184
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 186
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->stream:Ljava/io/InputStream;
  :L3
  .line 192
    iget-object p1, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->stream:Ljava/io/InputStream;
    return-object p1
  :L4
    move-exception v0
  .line 189
    new-instance v1, Lcom/bumptech/glide/load/HttpException;
    const-string v2, "Failed to obtain InputStream"
  .line 190
    invoke-static { p1 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->getHttpStatusCodeOrInvalid(Ljava/net/HttpURLConnection;)I
    move-result p1
    invoke-direct { v1, v2, p1, v0 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    throw v1
.end method

.method private static isHttpOk(I)Z
  .registers 2
  .line 168
    div-int/lit8 p0, p0, 100
    const/4 v0, 2
    if-ne p0, v0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method private static isHttpRedirect(I)Z
  .registers 2
  .line 173
    div-int/lit8 p0, p0, 100
    const/4 v0, 3
    if-ne p0, v0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method private loadDataWithRedirects(Ljava/net/URL;ILjava/net/URL;Ljava/util/Map;)Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/net/URL;",
      "I",
      "Ljava/net/URL;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/io/InputStream;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/bumptech/glide/load/HttpException;
    }
  .end annotation
  .catch Ljava/net/URISyntaxException; { :L0 .. :L2 } :L2
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L14
  .catch Ljava/net/MalformedURLException; { :L7 .. :L8 } :L9
  .catch Ljava/io/IOException; { :L12 .. :L13 } :L13
  .registers 7
    const/4 v0, 5
    const/4 v1, -1
    if-ge p2, v0, :L15
    if-eqz p3, :L2
  :L0
  .line 81
    invoke-virtual { p1 }, Ljava/net/URL;->toURI()Ljava/net/URI;
    move-result-object v0
    invoke-virtual { p3 }, Ljava/net/URL;->toURI()Ljava/net/URI;
    move-result-object p3
    invoke-virtual { v0, p3 }, Ljava/net/URI;->equals(Ljava/lang/Object;)Z
    move-result p3
    if-nez p3, :L1
    goto :L2
  :L1
  .line 82
    new-instance p3, Lcom/bumptech/glide/load/HttpException;
    const-string v0, "In re-direct loop"
    invoke-direct { p3, v0, v1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;I)V
    throw p3
  :L2
  .line 89
    invoke-direct { p0, p1, p4 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->buildAndConfigureConnection(Ljava/net/URL;Ljava/util/Map;)Ljava/net/HttpURLConnection;
    move-result-object p3
    iput-object p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
  :L3
  .line 93
    invoke-virtual { p3 }, Ljava/net/HttpURLConnection;->connect()V
  .line 95
    iget-object p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    invoke-virtual { p3 }, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object p3
    iput-object p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->stream:Ljava/io/InputStream;
  :L4
  .line 101
    iget-boolean p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->isCancelled:Z
    if-eqz p3, :L5
    const/4 p1, 0
    return-object p1
  :L5
  .line 105
    iget-object p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    invoke-static { p3 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->getHttpStatusCodeOrInvalid(Ljava/net/HttpURLConnection;)I
    move-result p3
  .line 106
    invoke-static { p3 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->isHttpOk(I)Z
    move-result v0
    if-eqz v0, :L6
  .line 107
    iget-object p1, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->getStreamForSuccessfulRequest(Ljava/net/HttpURLConnection;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
  :L6
  .line 108
    invoke-static { p3 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->isHttpRedirect(I)Z
    move-result v0
    if-eqz v0, :L11
  .line 109
    iget-object v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    const-string v1, "Location"
    invoke-virtual { v0, v1 }, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 110
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L10
  :L7
  .line 115
    new-instance v1, Ljava/net/URL;
    invoke-direct { v1, p1, v0 }, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V
  :L8
  .line 121
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->cleanup()V
    add-int/lit8 p2, p2, 1
  .line 122
    invoke-direct { p0, v1, p2, p1, p4 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->loadDataWithRedirects(Ljava/net/URL;ILjava/net/URL;Ljava/util/Map;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
  :L9
    move-exception p1
  .line 117
    new-instance p2, Lcom/bumptech/glide/load/HttpException;
    new-instance p4, Ljava/lang/StringBuilder;
    const-string v1, "Bad redirect url: "
    invoke-direct { p4, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p4
    invoke-direct { p2, p4, p3, p1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    throw p2
  :L10
  .line 111
    new-instance p1, Lcom/bumptech/glide/load/HttpException;
    const-string p2, "Received empty or null redirect url"
    invoke-direct { p1, p2, p3 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;I)V
    throw p1
  :L11
    if-ne p3, v1, :L12
  .line 124
    new-instance p1, Lcom/bumptech/glide/load/HttpException;
    invoke-direct { p1, p3 }, Lcom/bumptech/glide/load/HttpException;-><init>(I)V
    throw p1
  :L12
  .line 127
    new-instance p1, Lcom/bumptech/glide/load/HttpException;
    iget-object p2, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    invoke-virtual { p2 }, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2, p3 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;I)V
    throw p1
  :L13
    move-exception p1
  .line 129
    new-instance p2, Lcom/bumptech/glide/load/HttpException;
    const-string p4, "Failed to get a response message"
    invoke-direct { p2, p4, p3, p1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    throw p2
  :L14
    move-exception p1
  .line 97
    new-instance p2, Lcom/bumptech/glide/load/HttpException;
    iget-object p3, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
  .line 98
    invoke-static { p3 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->getHttpStatusCodeOrInvalid(Ljava/net/HttpURLConnection;)I
    move-result p3
    const-string p4, "Failed to connect or obtain data"
    invoke-direct { p2, p4, p3, p1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    throw p2
  :L15
  .line 75
    new-instance p1, Lcom/bumptech/glide/load/HttpException;
    const-string p2, "Too many (> 5) redirects!"
    invoke-direct { p1, p2, v1 }, Lcom/bumptech/glide/load/HttpException;-><init>(Ljava/lang/String;I)V
    throw p1
.end method

.method public cancel()V
  .registers 2
    const/4 v0, 1
  .line 214
    iput-boolean v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->isCancelled:Z
    return-void
.end method

.method public cleanup()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L1
  .registers 2
  .line 197
    iget-object v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->stream:Ljava/io/InputStream;
    if-eqz v0, :L1
  :L0
  .line 199
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L1
  .line 204
    iget-object v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    if-eqz v0, :L2
  .line 205
    invoke-virtual { v0 }, Ljava/net/HttpURLConnection;->disconnect()V
  :L2
    const/4 v0, 0
  .line 207
    iput-object v0, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->urlConnection:Ljava/net/HttpURLConnection;
    return-void
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 220
    const-class v0, Ljava/io/InputStream;
    return-object v0
.end method

.method public getDataSource()Lcom/bumptech/glide/load/DataSource;
  .registers 2
  .line 226
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->REMOTE:Lcom/bumptech/glide/load/DataSource;
    return-object v0
.end method

.method public loadData(Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/load/data/DataFetcher$DataCallback<",
      "-",
      "Ljava/io/InputStream;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L6 } :L2
  .registers 11
  .line 56
    const-string p1, "Finished http url fetcher fetch in "
    const-string v0, "HttpUrlFetcher"
    invoke-static { }, Lcom/bumptech/glide/util/LogTime;->getLogTime()J
    move-result-wide v1
    const/4 v3, 2
  :L0
  .line 58
    iget-object v4, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->glideUrl:Lcom/bumptech/glide/load/model/GlideUrl;
    invoke-virtual { v4 }, Lcom/bumptech/glide/load/model/GlideUrl;->toURL()Ljava/net/URL;
    move-result-object v4
    iget-object v5, p0, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->glideUrl:Lcom/bumptech/glide/load/model/GlideUrl;
    invoke-virtual { v5 }, Lcom/bumptech/glide/load/model/GlideUrl;->getHeaders()Ljava/util/Map;
    move-result-object v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-direct { p0, v4, v6, v7, v5 }, Lcom/bumptech/glide/load/data/HttpUrlFetcher;->loadDataWithRedirects(Ljava/net/URL;ILjava/net/URL;Ljava/util/Map;)Ljava/io/InputStream;
    move-result-object v4
  .line 59
    invoke-interface { p2, v4 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V
  :L1
  .line 66
    invoke-static { v0, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p2
    if-eqz p2, :L7
  .line 67
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { v1, v2 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v1
    invoke-virtual { p2, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L2
    move-exception p2
    goto :L8
  :L3
    move-exception v4
    const/4 v5, 3
  :L4
  .line 61
    invoke-static { v0, v5 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L5
  .line 62
    const-string v5, "Failed to load data for url"
    invoke-static { v0, v5, v4 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L5
  .line 64
    invoke-interface { p2, v4 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onLoadFailed(Ljava/lang/Exception;)V
  :L6
  .line 66
    invoke-static { v0, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p2
    if-eqz p2, :L7
  .line 67
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { v1, v2 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v1
    invoke-virtual { p2, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L7
    return-void
  :L8
  .line 66
    invoke-static { v0, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v3
    if-eqz v3, :L9
  .line 67
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { v1, v2 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v1
    invoke-virtual { v3, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L9
    throw p2
.end method
