.class final Lcom/baidu/trace/b/a$d;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/b/a;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "d"
.end annotation

.field protected a:I

.field protected b:I

.field protected c:Ljava/lang/String;

.field protected d:Lcom/baidu/trace/b/a$c;

.field protected e:Ljava/lang/String;

.field protected f:Lcom/baidu/trace/model/BaseRequest;

.field protected g:Ljava/lang/Object;

.method static bridge synthetic \u002d$$Nest$sma(ILcom/baidu/trace/model/BaseRequest;ILjava/lang/String;ILjava/lang/Object;)V
  .registers 6
    invoke-static/range { p0 .. p5 }, Lcom/baidu/trace/b/a$d;->a(ILcom/baidu/trace/model/BaseRequest;ILjava/lang/String;ILjava/lang/Object;)V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$sma(ILcom/baidu/trace/model/BaseRequest;Ljava/lang/String;ILjava/lang/Object;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/b/a$d;->a(ILcom/baidu/trace/model/BaseRequest;Ljava/lang/String;ILjava/lang/Object;)V
    return-void
.end method

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private a(Lcom/baidu/trace/model/ProtocolType;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 5
    invoke-direct { p0, p2 }, Lcom/baidu/trace/b/a$d;->a(Ljava/lang/String;)Ljava/net/URL;
    move-result-object p2
    const-string v0, ""
    if-nez p2, :L0
    return-object v0
  :L0
    sget-object v1, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
    if-ne v1, p1, :L1
    invoke-virtual { p2 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object p1
    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;
    goto :L2
  :L1
    invoke-virtual { p2 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object p1
    check-cast p1, Ljava/net/HttpURLConnection;
  :L2
    invoke-direct { p0, p1 }, Lcom/baidu/trace/b/a$d;->a(Ljava/net/HttpURLConnection;)Z
    move-result p2
    if-eqz p2, :L3
    invoke-direct { p0, p1 }, Lcom/baidu/trace/b/a$d;->b(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L3
    return-object v0
.end method

.method private a(Ljava/lang/String;)Ljava/net/URL;
  .catch Ljava/net/MalformedURLException; { :L0 .. :L2 } :L3
  .registers 6
    const/4 v0, 0
  :L0
    sget-object v1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    iget-object v2, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    if-ne v1, v2, :L1
    new-instance v1, Ljava/net/URL;
    iget-object v2, p0, Lcom/baidu/trace/b/a$d;->e:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v3, "?"
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    goto :L2
  :L1
    sget-object v1, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    iget-object v2, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    if-ne v1, v2, :L3
    new-instance v1, Ljava/net/URL;
    invoke-direct { v1, p1 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
  :L2
    move-object v0, v1
  :L3
    return-object v0
.end method

.method private static a(ILcom/baidu/trace/model/BaseRequest;ILjava/lang/String;ILjava/lang/Object;)V
  .registers 21
    move v0, p0
    if-eqz v0, :L5
    const/4 v1, 1
    if-eq v0, v1, :L4
    const/4 v1, 2
    if-eq v0, v1, :L3
    const/4 v1, 3
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L0
    goto :L1
  :L0
    const/4 v4, 0
    move-object/from16 v7, p5
    check-cast v7, Lcom/baidu/trace/api/analysis/OnAnalysisListener;
    move-object/from16 v2, p1
    move/from16 v3, p4
    move/from16 v5, p2
    move-object/from16 v6, p3
    invoke-static/range { v2 .. v7 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  :L1
    return-void
  :L2
    move-object/from16 v13, p5
    check-cast v13, Lcom/baidu/trace/api/bos/OnBosListener;
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetd()Lcom/baidu/trace/b/a$a;
    move-result-object v14
    const/4 v10, 0
    move-object/from16 v8, p1
    move/from16 v9, p4
    move/from16 v11, p2
    move-object/from16 v12, p3
    invoke-static/range { v8 .. v14 }, Lcom/baidu/trace/j;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L3
    const/4 v2, 0
    move-object/from16 v5, p5
    check-cast v5, Lcom/baidu/trace/api/track/OnTrackListener;
    move-object/from16 v0, p1
    move/from16 v1, p4
    move/from16 v3, p2
    move-object/from16 v4, p3
    invoke-static/range { v0 .. v5 }, Lcom/baidu/trace/bt;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/track/OnTrackListener;)V
    return-void
  :L4
    const/4 v8, 0
    move-object/from16 v11, p5
    check-cast v11, Lcom/baidu/trace/api/entity/OnEntityListener;
    move-object/from16 v6, p1
    move/from16 v7, p4
    move/from16 v9, p2
    move-object/from16 v10, p3
    invoke-static/range { v6 .. v11 }, Lcom/baidu/trace/ad;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/entity/OnEntityListener;)V
    return-void
  :L5
    const/4 v2, 0
    move-object/from16 v5, p5
    check-cast v5, Lcom/baidu/trace/api/fence/OnFenceListener;
    move-object/from16 v0, p1
    move/from16 v1, p4
    move/from16 v3, p2
    move-object/from16 v4, p3
    invoke-static/range { v0 .. v5 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method private static a(ILcom/baidu/trace/model/BaseRequest;Ljava/lang/String;ILjava/lang/Object;)V
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L7
  .registers 20
    move v0, p0
    if-eqz v0, :L5
    const/4 v1, 1
    if-eq v0, v1, :L4
    const/4 v1, 2
    if-eq v0, v1, :L3
    const/4 v1, 3
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L0
    goto :L1
  :L0
    invoke-static/range { p2 .. p2 }, Lcom/baidu/trace/b/a;->\u002d$$Nest$smb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    move-object/from16 v7, p4
    check-cast v7, Lcom/baidu/trace/api/analysis/OnAnalysisListener;
    const/4 v4, 1
    const/4 v5, 0
    move-object/from16 v2, p1
    move/from16 v3, p3
    invoke-static/range { v2 .. v7 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  :L1
    return-void
  :L2
    invoke-static/range { p2 .. p2 }, Lcom/baidu/trace/b/a;->\u002d$$Nest$smb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v12
    move-object/from16 v13, p4
    check-cast v13, Lcom/baidu/trace/api/bos/OnBosListener;
    const/4 v14, 0
    const/4 v10, 1
    const/4 v11, 0
    move-object/from16 v8, p1
    move/from16 v9, p3
    invoke-static/range { v8 .. v14 }, Lcom/baidu/trace/j;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L3
    invoke-static/range { p2 .. p2 }, Lcom/baidu/trace/b/a;->\u002d$$Nest$smb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    move-object/from16 v5, p4
    check-cast v5, Lcom/baidu/trace/api/track/OnTrackListener;
    const/4 v2, 1
    const/4 v3, 0
    move-object/from16 v0, p1
    move/from16 v1, p3
    invoke-static/range { v0 .. v5 }, Lcom/baidu/trace/bt;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/track/OnTrackListener;)V
    return-void
  :L4
    invoke-static/range { p2 .. p2 }, Lcom/baidu/trace/b/a;->\u002d$$Nest$smb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    move-object/from16 v11, p4
    check-cast v11, Lcom/baidu/trace/api/entity/OnEntityListener;
    const/4 v8, 1
    const/4 v9, 0
    move-object/from16 v6, p1
    move/from16 v7, p3
    invoke-static/range { v6 .. v11 }, Lcom/baidu/trace/ad;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/entity/OnEntityListener;)V
    return-void
  :L5
    const-string v0, "UTF-8"
    move-object/from16 v1, p2
    invoke-static { v1, v0 }, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    move-object/from16 v6, p4
    check-cast v6, Lcom/baidu/trace/api/fence/OnFenceListener;
    const/4 v3, 1
    const/4 v4, 0
    move-object/from16 v1, p1
    move/from16 v2, p3
    invoke-static/range { v1 .. v6 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L6
    return-void
  :L7
    const-string/jumbo v11, "\u54cd\u5e94\u89e3\u6790\u5931\u8d25"
    move-object/from16 v12, p4
    check-cast v12, Lcom/baidu/trace/api/fence/OnFenceListener;
    const/4 v9, 0
    const/16 v10, 14000
    move-object/from16 v7, p1
    move/from16 v8, p3
    invoke-static/range { v7 .. v12 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method private a(Ljava/net/HttpURLConnection;)Z
  .catch Ljava/net/ProtocolException; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    invoke-virtual { v1 }, Lcom/baidu/trace/b/a$c;->name()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    const/16 v1, 10000
    invoke-virtual { p1, v1 }, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    const/16 v1, 15000
    invoke-virtual { p1, v1 }, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    invoke-virtual { p1, v0 }, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
  :L1
    const/4 p1, 1
    return p1
  :L2
    return v0
.end method

.method private b(Ljava/net/HttpURLConnection;)Ljava/lang/String;
  .catch Ljavax/net/ssl/SSLHandshakeException; { :L0 .. :L1 } :L21
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L15
  .catchall { :L0 .. :L1 } :L14
  .catch Ljavax/net/ssl/SSLHandshakeException; { :L2 .. :L8 } :L21
  .catch Ljava/lang/Exception; { :L2 .. :L8 } :L15
  .catchall { :L2 .. :L8 } :L14
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L12
  .catchall { :L9 .. :L10 } :L11
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L19
  .catchall { :L16 .. :L17 } :L18
  .catchall { :L21 .. :L22 } :L14
  .catch Ljava/io/IOException; { :L23 .. :L24 } :L26
  .catchall { :L23 .. :L24 } :L25
  .catch Ljava/io/IOException; { :L29 .. :L30 } :L32
  .catchall { :L29 .. :L30 } :L31
  .registers 11
    const-string v0, ""
    const/4 v1, 0
  :L0
    instance-of v2, p1, Ljavax/net/ssl/HttpsURLConnection;
  :L1
    const-string v3, "UTF-8"
    const/16 v4, 200
    const-string v5, "application/x-www-form-urlencoded;charset=UTF-8"
    const-string v6, "Content-Type"
    const/4 v7, 1
    if-eqz v2, :L5
  :L2
    move-object v2, p1
    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgete()Lcom/baidu/trace/b/a$b;
    move-result-object v8
    invoke-virtual { v2, v8 }, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    iget-object v8, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    if-ne v2, v8, :L4
    invoke-virtual { p1, v6, v5 }, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v7 }, Ljava/net/HttpURLConnection;->setDoOutput(Z)V
    invoke-virtual { p1, v7 }, Ljava/net/HttpURLConnection;->setDoInput(Z)V
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;
    move-result-object v2
    new-instance v4, Ljava/io/BufferedWriter;
    new-instance v5, Ljava/io/OutputStreamWriter;
    invoke-direct { v5, v2, v3 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    invoke-direct { v4, v5 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    iget-object v2, p0, Lcom/baidu/trace/b/a$d;->e:Ljava/lang/String;
    invoke-virtual { v4, v2 }, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    invoke-virtual { v4 }, Ljava/io/BufferedWriter;->flush()V
    invoke-virtual { v4 }, Ljava/io/BufferedWriter;->close()V
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->connect()V
  :L3
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    goto :L7
  :L4
    sget-object v2, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    iget-object v3, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    if-ne v2, v3, :L7
    invoke-virtual { p1, v6, v5 }, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v2
    if-ne v4, v2, :L7
    goto :L3
  :L5
    instance-of v2, p1, Ljava/net/HttpURLConnection;
    if-eqz v2, :L7
    sget-object v2, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    iget-object v8, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    if-ne v2, v8, :L6
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v2
    if-ne v4, v2, :L7
    goto :L3
  :L6
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    iget-object v4, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    if-ne v2, v4, :L7
    invoke-virtual { p1, v7 }, Ljava/net/HttpURLConnection;->setDoOutput(Z)V
    invoke-virtual { p1, v7 }, Ljava/net/HttpURLConnection;->setDoInput(Z)V
    invoke-virtual { p1, v6, v5 }, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;
    move-result-object v2
    new-instance v4, Ljava/io/BufferedWriter;
    new-instance v5, Ljava/io/OutputStreamWriter;
    invoke-direct { v5, v2, v3 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    invoke-direct { v4, v5 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    iget-object v2, p0, Lcom/baidu/trace/b/a$d;->e:Ljava/lang/String;
    invoke-virtual { v4, v2 }, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    invoke-virtual { v4 }, Ljava/io/BufferedWriter;->flush()V
    invoke-virtual { v4 }, Ljava/io/BufferedWriter;->close()V
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->connect()V
    goto :L3
  :L7
    invoke-static { v1 }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sma(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object v0
  :L8
    if-eqz v1, :L12
  :L9
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L10
    goto :L12
  :L11
    move-exception p1
    throw p1
  :L12
    if-eqz p1, :L13
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->disconnect()V
  :L13
    return-object v0
  :L14
    move-exception v0
    goto :L28
  :L15
    if-eqz v1, :L19
  :L16
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L17
    goto :L19
  :L18
    move-exception p1
    throw p1
  :L19
    if-eqz p1, :L20
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->disconnect()V
  :L20
    return-object v0
  :L21
    const-string v2, "BaiduTraceSDK"
    const-string v3, "current network is unavailable or unstable"
    invoke-static { v2, v3 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
  :L22
    if-eqz v1, :L26
  :L23
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L24
    goto :L26
  :L25
    move-exception p1
    throw p1
  :L26
    if-eqz p1, :L27
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->disconnect()V
  :L27
    return-object v0
  :L28
    if-eqz v1, :L32
  :L29
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L30
    goto :L32
  :L31
    move-exception p1
    throw p1
  :L32
    if-eqz p1, :L33
    invoke-virtual { p1 }, Ljava/net/HttpURLConnection;->disconnect()V
  :L33
    throw v0
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L3 .. :L7 } :L8
  .registers 13
    const-string v0, "http://api.map.baidu.com/sdkproxy/v2/lbs_tracesdk/trace/v3/"
    const-string v1, "https://api.map.baidu.com/sdkproxy/v2/lbs_tracesdk/trace/v3/"
    iget-object v2, p0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/BaseRequest;->isCanceled()Z
    move-result v2
    const-string v3, "request has been canceled!"
    if-eqz v2, :L0
    invoke-static { v3 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    return-void
  :L0
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetd()Lcom/baidu/trace/b/a$a;
    move-result-object v2
    if-nez v2, :L1
    return-void
  :L1
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetf()Ljava/lang/ref/WeakReference;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetf()Ljava/lang/ref/WeakReference;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetf()Ljava/lang/ref/WeakReference;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/content/Context;
    invoke-static { v2 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetd()Lcom/baidu/trace/b/a$a;
    move-result-object v0
    new-instance v1, Lcom/baidu/trace/b/b;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/b/b;-><init>(Lcom/baidu/trace/b/a$d;)V
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/b/a$a;->post(Ljava/lang/Runnable;)Z
    return-void
  :L2
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2 }, Ljava/lang/StringBuffer;-><init>()V
    const/4 v4, 3
  :L3
    sget-object v5, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
    sget-object v6, Lcom/baidu/trace/b/a;->b:Lcom/baidu/trace/model/ProtocolType;
    if-eq v5, v6, :L6
    iget v5, p0, Lcom/baidu/trace/b/a$d;->a:I
    if-ne v4, v5, :L4
    goto :L6
  :L4
    sget-object v1, Lcom/baidu/trace/model/ProtocolType;->HTTP:Lcom/baidu/trace/model/ProtocolType;
    sget-object v5, Lcom/baidu/trace/b/a;->b:Lcom/baidu/trace/model/ProtocolType;
    if-ne v1, v5, :L9
    sget-object v1, Lcom/baidu/trace/model/ProtocolType;->HTTP:Lcom/baidu/trace/model/ProtocolType;
    iget-object v5, p0, Lcom/baidu/trace/b/a$d;->c:Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v1, v0 }, Lcom/baidu/trace/b/a$d;->a(Lcom/baidu/trace/model/ProtocolType;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L5
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L9
  :L6
    sget-object v0, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
    iget-object v5, p0, Lcom/baidu/trace/b/a$d;->c:Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/baidu/trace/b/a$d;->a(Lcom/baidu/trace/model/ProtocolType;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L7
    goto :L5
  :L8
    const-string v0, "http request failed"
    invoke-static { v0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
  :L9
    iget-object v0, p0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/model/BaseRequest;->isCanceled()Z
    move-result v0
    if-eqz v0, :L10
    invoke-static { v3 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    return-void
  :L10
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L11
    iget v0, p0, Lcom/baidu/trace/b/a$d;->a:I
    if-ne v4, v0, :L11
    iget v0, p0, Lcom/baidu/trace/b/a$d;->b:I
    if-eq v4, v0, :L11
    iget-object v5, p0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    iget v6, p0, Lcom/baidu/trace/b/a$d;->b:I
    iget-object v1, p0, Lcom/baidu/trace/b/a$d;->g:Ljava/lang/Object;
    move-object v10, v1
    check-cast v10, Lcom/baidu/trace/api/bos/OnBosListener;
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetd()Lcom/baidu/trace/b/a$a;
    move-result-object v11
    const/4 v8, 0
    invoke-static { v0 }, Lcom/baidu/trace/b/a;->\u002d$$Nest$smb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const/4 v7, 1
    invoke-static/range { v5 .. v11 }, Lcom/baidu/trace/j;->a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L11
    invoke-static { }, Lcom/baidu/trace/b/a;->\u002d$$Nest$sfgetd()Lcom/baidu/trace/b/a$a;
    move-result-object v0
    new-instance v1, Lcom/baidu/trace/b/c;
    invoke-direct { v1, p0, v2 }, Lcom/baidu/trace/b/c;-><init>(Lcom/baidu/trace/b/a$d;Ljava/lang/StringBuffer;)V
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/b/a$a;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget-object v0, p0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v0
    iget v1, p0, Lcom/baidu/trace/b/a$d;->a:I
    iget v2, p0, Lcom/baidu/trace/b/a$d;->b:I
    iget-object v3, p0, Lcom/baidu/trace/b/a$d;->c:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/b/a$d;->d:Lcom/baidu/trace/b/a$c;
    iget-object v5, p0, Lcom/baidu/trace/b/a$d;->e:Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "TaskRunnable [tag="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", serviceTag="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", operateType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", action="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", requestType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", parameters="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
