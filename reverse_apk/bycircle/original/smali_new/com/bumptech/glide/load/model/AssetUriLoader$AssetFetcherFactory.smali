.class public interface abstract Lcom/bumptech/glide/load/model/AssetUriLoader$AssetFetcherFactory;
.super Ljava/lang/Object;
.source "AssetUriLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/AssetUriLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "AssetFetcherFactory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Data:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public abstract buildFetcher(Landroid/content/res/AssetManager;Ljava/lang/String;)Lcom/bumptech/glide/load/data/DataFetcher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/res/AssetManager;",
      "Ljava/lang/String;",
      ")",
      "Lcom/bumptech/glide/load/data/DataFetcher<",
      "TData;>;"
    }
  .end annotation
.end method
