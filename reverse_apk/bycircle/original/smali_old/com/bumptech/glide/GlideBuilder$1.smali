.class Lcom/bumptech/glide/GlideBuilder$1;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/Glide$RequestOptionsFactory;
.source "GlideBuilder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/GlideBuilder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/GlideBuilder;

.method constructor <init>(Lcom/bumptech/glide/GlideBuilder;)V
  .registers 2
  .line 56
    iput-object p1, p0, Lcom/bumptech/glide/GlideBuilder$1;->this$0:Lcom/bumptech/glide/GlideBuilder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build()Lcom/bumptech/glide/request/RequestOptions;
  .registers 2
  .line 60
    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v0 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    return-object v0
.end method
