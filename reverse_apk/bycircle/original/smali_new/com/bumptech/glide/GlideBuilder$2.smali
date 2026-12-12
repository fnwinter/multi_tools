.class Lcom/bumptech/glide/GlideBuilder$2;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/Glide$RequestOptionsFactory;
.source "GlideBuilder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bumptech/glide/GlideBuilder;->setDefaultRequestOptions(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/GlideBuilder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/GlideBuilder;

.field final synthetic val$requestOptions:Lcom/bumptech/glide/request/RequestOptions;

.method constructor <init>(Lcom/bumptech/glide/GlideBuilder;Lcom/bumptech/glide/request/RequestOptions;)V
  .registers 3
  .line 225
    iput-object p1, p0, Lcom/bumptech/glide/GlideBuilder$2;->this$0:Lcom/bumptech/glide/GlideBuilder;
    iput-object p2, p0, Lcom/bumptech/glide/GlideBuilder$2;->val$requestOptions:Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build()Lcom/bumptech/glide/request/RequestOptions;
  .registers 2
  .line 229
    iget-object v0, p0, Lcom/bumptech/glide/GlideBuilder$2;->val$requestOptions:Lcom/bumptech/glide/request/RequestOptions;
    if-eqz v0, :L0
    return-object v0
  :L0
    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v0 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    return-object v0
.end method
