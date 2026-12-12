.class public abstract Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoader;
.source "BaseGlideUrlLoader.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Model:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoader<",
    "TModel;",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field private final concreteLoader:Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
.end field

.field private final modelCache:Lcom/bumptech/glide/load/model/ModelCache;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelCache<",
      "TModel;",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      ">;"
    }
  .end annotation
.end field

.method protected constructor <init>(Lcom/bumptech/glide/load/model/ModelLoader;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      "Ljava/io/InputStream;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 29
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;-><init>(Lcom/bumptech/glide/load/model/ModelLoader;Lcom/bumptech/glide/load/model/ModelCache;)V
    return-void
.end method

.method protected constructor <init>(Lcom/bumptech/glide/load/model/ModelLoader;Lcom/bumptech/glide/load/model/ModelCache;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      "Ljava/io/InputStream;",
      ">;",
      "Lcom/bumptech/glide/load/model/ModelCache<",
      "TModel;",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->concreteLoader:Lcom/bumptech/glide/load/model/ModelLoader;
  .line 36
    iput-object p2, p0, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->modelCache:Lcom/bumptech/glide/load/model/ModelCache;
    return-void
.end method

.method private static getAlternateKeys(Ljava/util/Collection;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/Key;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 79
    new-instance v0, Ljava/util/ArrayList;
    invoke-interface { p0 }, Ljava/util/Collection;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 80
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 81
    new-instance v2, Lcom/bumptech/glide/load/model/GlideUrl;
    invoke-direct { v2, v1 }, Lcom/bumptech/glide/load/model/GlideUrl;-><init>(Ljava/lang/String;)V
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-object v0
.end method

.method public buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TModel;II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader$LoadData<",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
  .registers 8
  .line 44
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->modelCache:Lcom/bumptech/glide/load/model/ModelCache;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 45
    invoke-virtual { v0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/ModelCache;->get(Ljava/lang/Object;II)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/model/GlideUrl;
    goto :L1
  :L0
    move-object v0, v1
  :L1
    if-nez v0, :L4
  .line 49
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->getUrl(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Ljava/lang/String;
    move-result-object v0
  .line 50
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L2
    return-object v1
  :L2
  .line 54
    new-instance v1, Lcom/bumptech/glide/load/model/GlideUrl;
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->getHeaders(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/Headers;
    move-result-object v2
    invoke-direct { v1, v0, v2 }, Lcom/bumptech/glide/load/model/GlideUrl;-><init>(Ljava/lang/String;Lcom/bumptech/glide/load/model/Headers;)V
  .line 56
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->modelCache:Lcom/bumptech/glide/load/model/ModelCache;
    if-eqz v0, :L3
  .line 57
    invoke-virtual { v0, p1, p2, p3, v1 }, Lcom/bumptech/glide/load/model/ModelCache;->put(Ljava/lang/Object;IILjava/lang/Object;)V
  :L3
    move-object v0, v1
  :L4
  .line 63
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->getAlternateUrls(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Ljava/util/List;
    move-result-object p1
  .line 64
    iget-object v1, p0, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->concreteLoader:Lcom/bumptech/glide/load/model/ModelLoader;
  .line 65
    invoke-interface { v1, v0, p2, p3, p4 }, Lcom/bumptech/glide/load/model/ModelLoader;->buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    move-result-object p2
    if-eqz p2, :L6
  .line 66
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p3
    if-eqz p3, :L5
    goto :L6
  :L5
  .line 69
    new-instance p3, Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    iget-object p4, p2, Lcom/bumptech/glide/load/model/ModelLoader$LoadData;->sourceKey:Lcom/bumptech/glide/load/Key;
  .line 71
    invoke-static { p1 }, Lcom/bumptech/glide/load/model/stream/BaseGlideUrlLoader;->getAlternateKeys(Ljava/util/Collection;)Ljava/util/List;
    move-result-object p1
    iget-object p2, p2, Lcom/bumptech/glide/load/model/ModelLoader$LoadData;->fetcher:Lcom/bumptech/glide/load/data/DataFetcher;
    invoke-direct { p3, p4, p1, p2 }, Lcom/bumptech/glide/load/model/ModelLoader$LoadData;-><init>(Lcom/bumptech/glide/load/Key;Ljava/util/List;Lcom/bumptech/glide/load/data/DataFetcher;)V
    return-object p3
  :L6
    return-object p2
.end method

.method protected getAlternateUrls(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TModel;II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 107
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method protected getHeaders(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/Headers;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TModel;II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/model/Headers;"
    }
  .end annotation
  .registers 5
  .line 122
    sget-object p1, Lcom/bumptech/glide/load/model/Headers;->DEFAULT:Lcom/bumptech/glide/load/model/Headers;
    return-object p1
.end method

.method protected abstract getUrl(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TModel;II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Ljava/lang/String;"
    }
  .end annotation
.end method
