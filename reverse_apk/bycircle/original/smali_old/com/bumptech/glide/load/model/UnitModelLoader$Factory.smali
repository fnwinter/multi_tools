.class public Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "UnitModelLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/UnitModelLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Model:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "TModel;TModel;>;"
  }
.end annotation

.field private final static FACTORY:Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/UnitModelLoader$Factory<",
      "*>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 91
    new-instance v0, Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;->FACTORY:Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;
    return-void
.end method

.method public constructor <init>()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 102
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getInstance()Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()",
      "Lcom/bumptech/glide/load/model/UnitModelLoader$Factory<",
      "TT;>;"
    }
  .end annotation
  .registers 1
  .line 95
    sget-object v0, Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;->FACTORY:Lcom/bumptech/glide/load/model/UnitModelLoader$Factory;
    return-object v0
.end method

.method public build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TModel;TModel;>;"
    }
  .end annotation
  .registers 2
  .line 109
    invoke-static { }, Lcom/bumptech/glide/load/model/UnitModelLoader;->getInstance()Lcom/bumptech/glide/load/model/UnitModelLoader;
    move-result-object p1
    return-object p1
.end method

.method public teardown()V
  .registers 1
    return-void
.end method
