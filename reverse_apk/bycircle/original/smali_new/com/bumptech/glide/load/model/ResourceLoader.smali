.class public Lcom/bumptech/glide/load/model/ResourceLoader;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoader;
.source "ResourceLoader.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/model/ResourceLoader$UriFactory;,
    Lcom/bumptech/glide/load/model/ResourceLoader$AssetFileDescriptorFactory;,
    Lcom/bumptech/glide/load/model/ResourceLoader$FileDescriptorFactory;,
    Lcom/bumptech/glide/load/model/ResourceLoader$StreamFactory;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Data:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoader<",
    "Ljava/lang/Integer;",
    "TData;>;"
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "ResourceLoader"

.field private final resources:Landroid/content/res/Resources;

.field private final uriLoader:Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Landroid/net/Uri;",
      "TData;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/content/res/Resources;Lcom/bumptech/glide/load/model/ModelLoader;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/res/Resources;",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Landroid/net/Uri;",
      "TData;>;)V"
    }
  .end annotation
  .registers 3
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    iput-object p1, p0, Lcom/bumptech/glide/load/model/ResourceLoader;->resources:Landroid/content/res/Resources;
  .line 29
    iput-object p2, p0, Lcom/bumptech/glide/load/model/ResourceLoader;->uriLoader:Lcom/bumptech/glide/load/model/ModelLoader;
    return-void
.end method

.method private getResourceUri(Ljava/lang/Integer;)Landroid/net/Uri;
  .catch Landroid/content/res/Resources$NotFoundException; { :L0 .. :L1 } :L2
  .registers 6
    const-string v0, "android.resource://"
  :L0
  .line 42
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ResourceLoader;->resources:Landroid/content/res/Resources;
  .line 45
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 47
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p0, Lcom/bumptech/glide/load/model/ResourceLoader;->resources:Landroid/content/res/Resources;
  .line 47
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/bumptech/glide/load/model/ResourceLoader;->resources:Landroid/content/res/Resources;
  .line 49
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 42
    invoke-static { v0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v0
    const/4 v1, 5
  .line 51
    const-string v2, "ResourceLoader"
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L3
  .line 52
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "Received invalid resource id: "
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    const/4 p1, 0
    return-object p1
.end method

.method public buildLoadData(Ljava/lang/Integer;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Integer;",
      "II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader$LoadData<",
      "TData;>;"
    }
  .end annotation
  .registers 6
  .line 35
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/model/ResourceLoader;->getResourceUri(Ljava/lang/Integer;)Landroid/net/Uri;
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 36
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ResourceLoader;->uriLoader:Lcom/bumptech/glide/load/model/ModelLoader;
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/model/ModelLoader;->buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
  .registers 5
  .line 20
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/model/ResourceLoader;->buildLoadData(Ljava/lang/Integer;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    move-result-object p1
    return-object p1
.end method

.method public handles(Ljava/lang/Integer;)Z
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public bridge synthetic handles(Ljava/lang/Object;)Z
  .registers 2
  .line 20
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/model/ResourceLoader;->handles(Ljava/lang/Integer;)Z
    move-result p1
    return p1
.end method
