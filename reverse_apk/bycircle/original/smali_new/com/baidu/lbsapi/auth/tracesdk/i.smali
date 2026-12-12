.class Lcom/baidu/lbsapi/auth/tracesdk/i;
.super Ljava/lang/Object;
.implements Ljavax/net/ssl/HostnameVerifier;

.field final synthetic a:Lcom/baidu/lbsapi/auth/tracesdk/h;

.method constructor <init>(Lcom/baidu/lbsapi/auth/tracesdk/h;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/i;->a:Lcom/baidu/lbsapi/auth/tracesdk/h;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
  .registers 4
    const-string v0, "api.map.baidu.com"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 1
    return p1
  :L0
    invoke-static { }, Ljavax/net/ssl/HttpsURLConnection;->getDefaultHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    move-result p1
    return p1
.end method
