.class public Lcom/yalantis/ucrop/OkHttpClientStore;
.super Ljava/lang/Object;
.source "OkHttpClientStore.java"

.field public final static INSTANCE:Lcom/yalantis/ucrop/OkHttpClientStore;

.field private client:Lokhttp3/OkHttpClient;

.method static constructor <clinit>()V
  .registers 1
  .line 11
    new-instance v0, Lcom/yalantis/ucrop/OkHttpClientStore;
    invoke-direct { v0 }, Lcom/yalantis/ucrop/OkHttpClientStore;-><init>()V
    sput-object v0, Lcom/yalantis/ucrop/OkHttpClientStore;->INSTANCE:Lcom/yalantis/ucrop/OkHttpClientStore;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getClient()Lokhttp3/OkHttpClient;
  .registers 2
  .line 22
    iget-object v0, p0, Lcom/yalantis/ucrop/OkHttpClientStore;->client:Lokhttp3/OkHttpClient;
    if-nez v0, :L0
  .line 23
    new-instance v0, Lokhttp3/OkHttpClient;
    invoke-direct { v0 }, Lokhttp3/OkHttpClient;-><init>()V
    iput-object v0, p0, Lcom/yalantis/ucrop/OkHttpClientStore;->client:Lokhttp3/OkHttpClient;
  :L0
  .line 25
    iget-object v0, p0, Lcom/yalantis/ucrop/OkHttpClientStore;->client:Lokhttp3/OkHttpClient;
    return-object v0
.end method

.method setClient(Lokhttp3/OkHttpClient;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/yalantis/ucrop/OkHttpClientStore;->client:Lokhttp3/OkHttpClient;
    return-void
.end method
