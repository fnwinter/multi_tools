.class final Lcom/baidu/trace/b/a$b;
.super Ljava/lang/Object;
.implements Ljavax/net/ssl/HostnameVerifier;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/b/a;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "b"
.end annotation

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/baidu/trace/b/a$b-IA;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/b/a$b;-><init>()V
    return-void
.end method

.method public final verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
  .registers 3
    const-string p2, "api.map.baidu.com"
    invoke-virtual { p2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method
