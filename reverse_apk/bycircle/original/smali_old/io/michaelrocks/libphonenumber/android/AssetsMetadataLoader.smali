.class public Lio/michaelrocks/libphonenumber/android/AssetsMetadataLoader;
.super Ljava/lang/Object;
.implements Lio/michaelrocks/libphonenumber/android/MetadataLoader;
.source "AssetsMetadataLoader.java"

.field private final assetManager:Landroid/content/res/AssetManager;

.method public constructor <init>(Landroid/content/res/AssetManager;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "assetManager"
    }
  .end annotation
  .registers 2
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/AssetsMetadataLoader;->assetManager:Landroid/content/res/AssetManager;
    return-void
.end method

.method public loadMetadata(Ljava/lang/String;)Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "metadataFileName"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
    const/4 v0, 1
  .line 33
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
  :L0
  .line 35
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/AssetsMetadataLoader;->assetManager:Landroid/content/res/AssetManager;
    invoke-virtual { v0, p1 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p1
  :L1
    return-object p1
  :L2
    const/4 p1, 0
    return-object p1
.end method
