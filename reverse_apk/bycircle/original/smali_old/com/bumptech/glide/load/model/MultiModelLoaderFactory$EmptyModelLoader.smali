.class Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$EmptyModelLoader;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoader;
.source "MultiModelLoaderFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "EmptyModelLoader"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoader<",
    "Ljava/lang/Object;",
    "Ljava/lang/Object;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 221
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      "II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader$LoadData<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 5
    const/4 p1, 0
    return-object p1
.end method

.method public handles(Ljava/lang/Object;)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method
