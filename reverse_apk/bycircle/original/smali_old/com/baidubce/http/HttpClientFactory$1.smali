.class Lcom/baidubce/http/HttpClientFactory$1;
.super Ljava/lang/Object;
.implements Ljavax/net/ssl/HostnameVerifier;
.source "HttpClientFactory.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/baidubce/http/HttpClientFactory;->createHttpClient(Lcom/baidubce/BceClientConfiguration;)Lokhttp3/OkHttpClient;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/baidubce/http/HttpClientFactory;

.method constructor <init>(Lcom/baidubce/http/HttpClientFactory;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/baidubce/http/HttpClientFactory$1;->this$0:Lcom/baidubce/http/HttpClientFactory;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
  .registers 4
  .line 35
    invoke-static { }, Ljavax/net/ssl/HttpsURLConnection;->getDefaultHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    move-result p1
    return p1
.end method
