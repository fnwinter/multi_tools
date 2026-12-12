.class public Lcom/baidu/lbsapi/auth/tracesdk/h;
.super Ljava/lang/Object;

.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Ljava/util/HashMap;

.field private d:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->b:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->c:Ljava/util/HashMap;
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->a:Landroid/content/Context;
    return-void
.end method

.method private a(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L20
  .catch Ljava/lang/Exception; { :L3 .. :L12 } :L20
  .catch Ljava/lang/Exception; { :L13 .. :L15 } :L20
  .registers 10
    const-string v0, "cmwap"
    const/4 v1, 0
  :L0
    const-string v2, "connectivity"
    invoke-virtual { p1, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/net/ConnectivityManager;
    if-nez p1, :L1
    return-object v1
  :L1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
  :L2
    const/16 v3, 29
    const-string v4, "wifi"
    if-lt v2, v3, :L10
  :L3
    invoke-virtual { p1 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    move-result-object p1
    if-eqz p1, :L9
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v0
    const/4 v2, 0
    invoke-virtual { p1, v2 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v2
    const/4 v3, 3
    invoke-virtual { p1, v3 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v3
    const/4 v5, 6
    invoke-virtual { p1, v5 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v5
    const/4 v6, 4
    invoke-virtual { p1, v6 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v6
    const/4 v7, 5
    invoke-virtual { p1, v7 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result p1
    if-eqz v0, :L4
    const-string v4, "WIFI"
    goto :L9
  :L4
    if-eqz v2, :L5
    const-string v4, "CELLULAR"
    goto :L9
  :L5
    if-eqz v3, :L6
    const-string v4, "ETHERNET"
    goto :L9
  :L6
    if-eqz v5, :L7
    const-string v4, "LoWPAN"
    goto :L9
  :L7
    if-eqz v6, :L8
    const-string v4, "VPN"
    goto :L9
  :L8
    if-eqz p1, :L9
    const-string v4, "WifiAware"
  :L9
    return-object v4
  :L10
    invoke-virtual { p1 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p1
    if-eqz p1, :L19
    invoke-virtual { p1 }, Landroid/net/NetworkInfo;->isAvailable()Z
    move-result v2
    if-nez v2, :L11
    goto :L19
  :L11
    invoke-virtual { p1 }, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L16
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
  :L12
    const-string v3, "ctwap"
    if-nez v2, :L14
  :L13
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    const-string v5, "uniwap"
    invoke-virtual { v2, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L14
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    const-string v5, "3gwap"
    invoke-virtual { v2, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L14
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L16
  :L14
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
  :L15
    if-eqz p1, :L17
    goto :L18
  :L16
    move-object v0, v4
  :L17
    move-object v3, v0
  :L18
    return-object v3
  :L19
    return-object v1
  :L20
    move-exception p1
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L21
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L21
    return-object v1
.end method

.method private a(Ljavax/net/ssl/HttpsURLConnection;)V
  .catch Ljava/net/MalformedURLException; { :L1 .. :L2 } :L67
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L60
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L53
  .catchall { :L1 .. :L2 } :L52
  .catch Ljava/net/MalformedURLException; { :L2 .. :L3 } :L50
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L48
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L46
  .catchall { :L2 .. :L3 } :L45
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L26
  .catchall { :L3 .. :L4 } :L25
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L22
  .catchall { :L4 .. :L5 } :L19
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L14
  .catchall { :L6 .. :L7 } :L13
  .catch Ljava/io/IOException; { :L7 .. :L10 } :L12
  .catchall { :L7 .. :L10 } :L11
  .catch Ljava/net/MalformedURLException; { :L16 .. :L18 } :L44
  .catch Ljava/io/IOException; { :L16 .. :L18 } :L43
  .catch Ljava/lang/Exception; { :L16 .. :L18 } :L42
  .catchall { :L16 .. :L18 } :L45
  .catchall { :L27 .. :L29 } :L37
  .catch Ljava/net/MalformedURLException; { :L30 .. :L32 } :L44
  .catch Ljava/io/IOException; { :L30 .. :L32 } :L43
  .catch Ljava/lang/Exception; { :L30 .. :L32 } :L42
  .catchall { :L30 .. :L32 } :L45
  .catch Ljava/io/IOException; { :L33 .. :L34 } :L35
  .catch Ljava/net/MalformedURLException; { :L39 .. :L42 } :L44
  .catch Ljava/io/IOException; { :L39 .. :L42 } :L43
  .catch Ljava/lang/Exception; { :L39 .. :L42 } :L42
  .catchall { :L39 .. :L42 } :L45
  .catchall { :L54 .. :L56 } :L52
  .catch Ljava/io/IOException; { :L57 .. :L58 } :L59
  .catchall { :L61 .. :L63 } :L52
  .catch Ljava/io/IOException; { :L64 .. :L65 } :L66
  .catchall { :L68 .. :L70 } :L52
  .catch Ljava/io/IOException; { :L71 .. :L72 } :L73
  .catch Ljava/io/IOException; { :L78 .. :L79 } :L80
  .registers 14
    const-string v0, "httpsPost failed,IOException:"
    const-string v1, "UTF-8"
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "https Post start,url:"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v3, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->b:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->c:Ljava/util/HashMap;
    if-nez v2, :L0
    const-string p1, "httpsPost request paramters is null."
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    return-void
  :L0
    const/16 v2, 200
    const/4 v3, -1
    const/4 v4, 0
    const/4 v5, 0
    const/16 v6, -11
  :L1
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;
    move-result-object v7
  :L2
    new-instance v8, Ljava/io/BufferedWriter;
    new-instance v9, Ljava/io/OutputStreamWriter;
    invoke-direct { v9, v7, v1 }, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    invoke-direct { v8, v9 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    iget-object v9, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->c:Ljava/util/HashMap;
    invoke-static { v9 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->b(Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v8, v9 }, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    iget-object v9, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->c:Ljava/util/HashMap;
    invoke-static { v9 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->b(Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-virtual { v8 }, Ljava/io/BufferedWriter;->flush()V
    invoke-virtual { v8 }, Ljava/io/BufferedWriter;->close()V
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->connect()V
  :L3
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v8
  :L4
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I
    move-result v9
  :L5
    if-ne v2, v9, :L15
  :L6
    new-instance v10, Ljava/io/BufferedReader;
    new-instance v11, Ljava/io/InputStreamReader;
    invoke-direct { v11, v8, v1 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    invoke-direct { v10, v11 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L7
    new-instance v1, Ljava/lang/StringBuffer;
    invoke-direct { v1 }, Ljava/lang/StringBuffer;-><init>()V
  :L8
    invoke-virtual { v10 }, Ljava/io/BufferedReader;->read()I
    move-result v4
    if-eq v4, v3, :L9
    int-to-char v4, v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    goto :L8
  :L9
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
  :L10
    move-object v4, v10
    goto :L15
  :L11
    move-exception v1
    goto :L21
  :L12
    move-exception v1
    goto :L24
  :L13
    move-exception v1
    goto :L20
  :L14
    move-exception v1
    goto :L23
  :L15
    if-eqz v8, :L17
    if-eqz v4, :L17
  :L16
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->close()V
    invoke-virtual { v8 }, Ljava/io/InputStream;->close()V
  :L17
    if-eqz p1, :L18
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
  :L18
    const/4 p1, 1
    move v5, p1
    goto :L32
  :L19
    move-exception v1
    move v9, v3
  :L20
    move-object v10, v4
  :L21
    move-object v4, v8
    goto :L38
  :L22
    move-exception v1
    move v9, v3
  :L23
    move-object v10, v4
  :L24
    move-object v4, v8
    goto :L27
  :L25
    move-exception v1
    move v9, v3
    move-object v10, v4
    goto :L38
  :L26
    move-exception v1
    move v9, v3
    move-object v10, v4
  :L27
    sget-boolean v8, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v8, :L28
    invoke-virtual { v1 }, Ljava/io/IOException;->printStackTrace()V
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v11, "httpsPost parse failed;"
    invoke-direct { v8, v11 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v8, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L28
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v6, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
  :L29
    if-eqz v4, :L31
    if-eqz v10, :L31
  :L30
    invoke-virtual { v10 }, Ljava/io/BufferedReader;->close()V
    invoke-virtual { v4 }, Ljava/io/InputStream;->close()V
  :L31
    if-eqz p1, :L32
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
  :L32
    if-eqz v7, :L74
  :L33
    invoke-virtual { v7 }, Ljava/io/OutputStream;->close()V
  :L34
    goto/16 :L74
  :L35
    move-exception p1
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L74
  :L36
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
    goto/16 :L74
  :L37
    move-exception v1
  :L38
    if-eqz v4, :L40
    if-eqz v10, :L40
  :L39
    invoke-virtual { v10 }, Ljava/io/BufferedReader;->close()V
    invoke-virtual { v4 }, Ljava/io/InputStream;->close()V
  :L40
    if-eqz p1, :L41
    invoke-virtual { p1 }, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
  :L41
    throw v1
  :L42
    move-exception p1
    goto :L47
  :L43
    move-exception p1
    goto :L49
  :L44
    move-exception p1
    goto :L51
  :L45
    move-exception p1
    move-object v4, v7
    goto/16 :L77
  :L46
    move-exception p1
    move v9, v3
  :L47
    move-object v4, v7
    goto :L54
  :L48
    move-exception p1
    move v9, v3
  :L49
    move-object v4, v7
    goto :L61
  :L50
    move-exception p1
    move v9, v3
  :L51
    move-object v4, v7
    goto :L68
  :L52
    move-exception p1
    goto/16 :L77
  :L53
    move-exception p1
    move v9, v3
  :L54
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L55
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L55
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "httpsPost failed,Exception:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v6, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
  :L56
    if-eqz v4, :L74
  :L57
    invoke-virtual { v4 }, Ljava/io/OutputStream;->close()V
  :L58
    goto :L74
  :L59
    move-exception p1
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L74
    goto :L36
  :L60
    move-exception p1
    move v9, v3
  :L61
    sget-boolean v1, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v1, :L62
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L62
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v6, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
  :L63
    if-eqz v4, :L74
  :L64
    invoke-virtual { v4 }, Ljava/io/OutputStream;->close()V
  :L65
    goto :L74
  :L66
    move-exception p1
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L74
    goto/16 :L36
  :L67
    move-exception p1
    move v9, v3
  :L68
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L69
    invoke-virtual { p1 }, Ljava/net/MalformedURLException;->printStackTrace()V
  :L69
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "httpsPost failed,MalformedURLException:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v6, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
  :L70
    if-eqz v4, :L74
  :L71
    invoke-virtual { v4 }, Ljava/io/OutputStream;->close()V
  :L72
    goto :L74
  :L73
    move-exception p1
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L74
    goto/16 :L36
  :L74
    if-eqz v5, :L75
    if-eq v2, v9, :L75
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "httpsPost failed,statusCode:"
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v6, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    return-void
  :L75
    iget-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    if-nez p1, :L76
    const-string p1, "httpsPost failed,mResult is null"
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const-string p1, "httpsPost failed,internal error"
    invoke-static { v3, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    return-void
  :L76
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "httpsPost success end,parse result = "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    return-void
  :L77
    if-eqz v4, :L81
  :L78
    invoke-virtual { v4 }, Ljava/io/OutputStream;->close()V
  :L79
    goto :L81
  :L80
    move-exception v0
    sget-boolean v1, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v1, :L81
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L81
    throw p1
.end method

.method private static b(Ljava/util/HashMap;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/UnsupportedEncodingException;
    }
  .end annotation
  .registers 6
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/util/HashMap;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
    const/4 v1, 1
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
    if-eqz v1, :L1
    const/4 v1, 0
    goto :L2
  :L1
    const-string v3, "&"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    const-string v4, "UTF-8"
    invoke-static { v3, v4 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, "="
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static { v2, v4 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L0
  :L3
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private b()Ljavax/net/ssl/HttpsURLConnection;
  .catch Ljava/net/MalformedURLException; { :L0 .. :L7 } :L11
  .catch Ljava/lang/Exception; { :L0 .. :L7 } :L8
  .registers 9
    const-string v0, "Current network is not available."
    const/16 v1, -11
    const/4 v2, 0
  :L0
    new-instance v3, Ljava/net/URL;
    iget-object v4, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->b:Ljava/lang/String;
    invoke-direct { v3, v4 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "https URL: "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v5, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->b:Ljava/lang/String;
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->a:Landroid/content/Context;
    invoke-direct { p0, v4 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->a(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :L6
    const-string v5, ""
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L1
    goto :L6
  :L1
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v5, "checkNetwork = "
    invoke-direct { v0, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const-string v0, "cmwap"
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/16 v5, 80
    if-eqz v0, :L3
    new-instance v0, Ljava/net/Proxy;
    sget-object v4, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;
    new-instance v6, Ljava/net/InetSocketAddress;
    const-string v7, "10.0.0.172"
    invoke-direct { v6, v7, v5 }, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    invoke-direct { v0, v4, v6 }, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V
    invoke-virtual { v3, v0 }, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;
    move-result-object v0
  :L2
    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;
    goto :L5
  :L3
    const-string v0, "ctwap"
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    new-instance v0, Ljava/net/Proxy;
    sget-object v4, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;
    new-instance v6, Ljava/net/InetSocketAddress;
    const-string v7, "10.0.0.200"
    invoke-direct { v6, v7, v5 }, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    invoke-direct { v0, v4, v6 }, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V
    invoke-virtual { v3, v0 }, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;
    move-result-object v0
    goto :L2
  :L4
    invoke-virtual { v3 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    goto :L2
  :L5
    new-instance v3, Lcom/baidu/lbsapi/auth/tracesdk/i;
    invoke-direct { v3, p0 }, Lcom/baidu/lbsapi/auth/tracesdk/i;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/h;)V
    invoke-virtual { v0, v3 }, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    const/4 v3, 1
    invoke-virtual { v0, v3 }, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V
    invoke-virtual { v0, v3 }, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V
    const-string v3, "POST"
    invoke-virtual { v0, v3 }, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V
    const v3, 50000
    invoke-virtual { v0, v3 }, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V
    invoke-virtual { v0, v3 }, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V
    return-object v0
  :L6
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->c(Ljava/lang/String;)V
    const/16 v3, -10
    invoke-static { v3, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
  :L7
    return-object v2
  :L8
    move-exception v0
    sget-boolean v3, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v3, :L9
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L9
    const-string v0, "Init httpsurlconnection failed."
  :L10
    invoke-static { v1, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    return-object v2
  :L11
    move-exception v0
    sget-boolean v3, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v3, :L12
    invoke-virtual { v0 }, Ljava/net/MalformedURLException;->printStackTrace()V
    invoke-virtual { v0 }, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L12
    const-string v0, "Auth server could not be parsed as a URL."
    goto :L10
.end method

.method private c(Ljava/util/HashMap;)Ljava/util/HashMap;
  .registers 6
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    invoke-virtual { p1 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v0, v2, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L1
    return-object v0
.end method

.method protected a(Ljava/util/HashMap;)Ljava/lang/String;
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->c(Ljava/util/HashMap;)Ljava/util/HashMap;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->c:Ljava/util/HashMap;
    const-string v0, "url"
    invoke-virtual { p1, v0 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->b:Ljava/lang/String;
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->b()Ljavax/net/ssl/HttpsURLConnection;
    move-result-object p1
    if-nez p1, :L1
    const-string p1, "syncConnect failed,httpsURLConnection is null"
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->c(Ljava/lang/String;)V
  :L0
    iget-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->d:Ljava/lang/String;
    return-object p1
  :L1
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->a(Ljavax/net/ssl/HttpsURLConnection;)V
    goto :L0
.end method

.method protected a()Z
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L7
  .registers 6
    const-string v0, "checkNetwork start"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/h;->a:Landroid/content/Context;
    const-string v2, "connectivity"
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/net/ConnectivityManager;
    if-nez v1, :L1
    return v0
  :L1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    const/4 v4, 1
    if-lt v2, v3, :L3
    invoke-virtual { v1 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    move-result-object v1
    if-eqz v1, :L2
    const/16 v2, 12
    invoke-virtual { v1, v2 }, Landroid/net/NetworkCapabilities;->hasCapability(I)Z
    move-result v2
    if-eqz v2, :L2
    const/16 v2, 16
    invoke-virtual { v1, v2 }, Landroid/net/NetworkCapabilities;->hasCapability(I)Z
    move-result v1
    if-eqz v1, :L2
    return v4
  :L2
    return v0
  :L3
    invoke-virtual { v1 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object v1
    if-eqz v1, :L6
    invoke-virtual { v1 }, Landroid/net/NetworkInfo;->isAvailable()Z
    move-result v1
  :L4
    if-nez v1, :L5
    goto :L6
  :L5
    const-string v0, "checkNetwork end"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    return v4
  :L6
    return v0
  :L7
    move-exception v1
    sget-boolean v2, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v2, :L8
    invoke-virtual { v1 }, Ljava/lang/Exception;->printStackTrace()V
  :L8
    return v0
.end method
