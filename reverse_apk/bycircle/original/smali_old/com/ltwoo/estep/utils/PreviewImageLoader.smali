.class public Lcom/ltwoo/estep/utils/PreviewImageLoader;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/loader/IZoomMediaLoader;
.source "PreviewImageLoader.java"

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public clearMemory(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "c"
    }
  .end annotation
  .registers 2
  .line 74
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/Glide;->clearMemory()V
    return-void
.end method

.method public displayGifImage(Landroidx/fragment/app/Fragment;Ljava/lang/String;Landroid/widget/ImageView;Lcom/previewlibrary/loader/MySimpleTarget;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      16
    }
    names = {
      "context",
      "path",
      "imageView",
      "simpleTarget"
    }
  .end annotation
  .registers 5
  .line 46
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    sget-object p2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->RESOURCE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 47
    invoke-static { p2 }, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategyOf(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    const p2, 17301579
  .line 49
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
  .line 50
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestBuilder;->dontAnimate()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
    new-instance p2, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;
    invoke-direct { p2, p0, p4 }, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;-><init>(Lcom/ltwoo/estep/utils/PreviewImageLoader;Lcom/previewlibrary/loader/MySimpleTarget;)V
  .line 51
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->listener(Lcom/bumptech/glide/request/RequestListener;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 64
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public displayImage(Landroidx/fragment/app/Fragment;Ljava/lang/String;Landroid/widget/ImageView;Lcom/previewlibrary/loader/MySimpleTarget;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      16
    }
    names = {
      "context",
      "path",
      "imageView",
      "simpleTarget"
    }
  .end annotation
  .registers 5
  .line 26
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    const p2, 17301579
  .line 27
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
    new-instance p2, Lcom/ltwoo/estep/utils/PreviewImageLoader$1;
    invoke-direct { p2, p0, p4 }, Lcom/ltwoo/estep/utils/PreviewImageLoader$1;-><init>(Lcom/ltwoo/estep/utils/PreviewImageLoader;Lcom/previewlibrary/loader/MySimpleTarget;)V
  .line 28
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->listener(Lcom/bumptech/glide/request/RequestListener;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 41
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public onStop(Landroidx/fragment/app/Fragment;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 69
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->onStop()V
    return-void
.end method
