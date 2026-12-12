.class Lcom/ltwoo/estep/utils/PreviewImageLoader$2;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/RequestListener;
.source "PreviewImageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/PreviewImageLoader;->displayGifImage(Landroidx/fragment/app/Fragment;Ljava/lang/String;Landroid/widget/ImageView;Lcom/previewlibrary/loader/MySimpleTarget;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/RequestListener<",
    "Landroid/graphics/Bitmap;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/utils/PreviewImageLoader;

.field final synthetic val$simpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;

.method constructor <init>(Lcom/ltwoo/estep/utils/PreviewImageLoader;Lcom/previewlibrary/loader/MySimpleTarget;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$simpleTarget"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 51
    iput-object p1, p0, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;->this$0:Lcom/ltwoo/estep/utils/PreviewImageLoader;
    iput-object p2, p0, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;->val$simpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "e",
      "model",
      "target",
      "isFirstResource"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/GlideException;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/request/target/Target<",
      "Landroid/graphics/Bitmap;",
      ">;Z)Z"
    }
  .end annotation
  .registers 5
  .line 54
    iget-object p1, p0, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;->val$simpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;
    const/4 p2, 0
    invoke-interface { p1, p2 }, Lcom/previewlibrary/loader/MySimpleTarget;->onLoadFailed(Landroid/graphics/drawable/Drawable;)V
    const/4 p1, 0
    return p1
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "resource",
      "model",
      "target",
      "dataSource",
      "isFirstResource"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Bitmap;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/request/target/Target<",
      "Landroid/graphics/Bitmap;",
      ">;",
      "Lcom/bumptech/glide/load/DataSource;",
      "Z)Z"
    }
  .end annotation
  .registers 6
  .line 60
    iget-object p1, p0, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;->val$simpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;
    invoke-interface { p1 }, Lcom/previewlibrary/loader/MySimpleTarget;->onResourceReady()V
    const/4 p1, 0
    return p1
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      "resource",
      "model",
      "target",
      "dataSource",
      "isFirstResource"
    }
  .end annotation
  .registers 6
  .line 51
    check-cast p1, Landroid/graphics/Bitmap;
    invoke-virtual/range { p0 .. p5 }, Lcom/ltwoo/estep/utils/PreviewImageLoader$2;->onResourceReady(Landroid/graphics/Bitmap;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
    move-result p1
    return p1
.end method
