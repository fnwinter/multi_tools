.class public final Lcom/davemorrissey/labs/subscaleview/ImageSource;
.super Ljava/lang/Object;
.source "ImageSource.java"

.field final static ASSET_SCHEME:Ljava/lang/String; = "file:///android_asset/"

.field final static FILE_SCHEME:Ljava/lang/String; = "file:///"

.field private final bitmap:Landroid/graphics/Bitmap;

.field private cached:Z

.field private final resource:Ljava/lang/Integer;

.field private sHeight:I

.field private sRegion:Landroid/graphics/Rect;

.field private sWidth:I

.field private tile:Z

.field private final uri:Landroid/net/Uri;

.method private constructor <init>(I)V
  .registers 3
  .line 63
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 64
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->bitmap:Landroid/graphics/Bitmap;
  .line 65
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->uri:Landroid/net/Uri;
  .line 66
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->resource:Ljava/lang/Integer;
    const/4 p1, 1
  .line 67
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tile:Z
    return-void
.end method

.method private constructor <init>(Landroid/graphics/Bitmap;Z)V
  .registers 4
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->bitmap:Landroid/graphics/Bitmap;
    const/4 v0, 0
  .line 36
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->uri:Landroid/net/Uri;
  .line 37
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->resource:Ljava/lang/Integer;
    const/4 v0, 0
  .line 38
    iput-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tile:Z
  .line 39
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sWidth:I
  .line 40
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sHeight:I
  .line 41
    iput-boolean p2, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->cached:Z
    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;)V
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L1
  .registers 6
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 46
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
  .line 47
    const-string v1, "file:///"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L1
  .line 48
    new-instance v2, Ljava/io/File;
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    sub-int/2addr v1, v3
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v2, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 49
    invoke-virtual { v2 }, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 51
    const-string v1, "UTF-8"
    invoke-static { v0, v1 }, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
  :L1
    const/4 v0, 0
  .line 57
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->bitmap:Landroid/graphics/Bitmap;
  .line 58
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->uri:Landroid/net/Uri;
  .line 59
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->resource:Ljava/lang/Integer;
  .line 60
    iput-boolean v3, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tile:Z
    return-void
.end method

.method public static asset(Ljava/lang/String;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 3
    if-eqz p0, :L0
  .line 91
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "file:///android_asset/"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->uri(Ljava/lang/String;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object p0
    return-object p0
  :L0
  .line 89
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "Asset name must not be null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static bitmap(Landroid/graphics/Bitmap;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 3
    if-eqz p0, :L0
  .line 140
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/ImageSource;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;-><init>(Landroid/graphics/Bitmap;Z)V
    return-object v0
  :L0
  .line 138
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "Bitmap must not be null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static cachedBitmap(Landroid/graphics/Bitmap;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 3
    if-eqz p0, :L0
  .line 156
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/ImageSource;
    const/4 v1, 1
    invoke-direct { v0, p0, v1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;-><init>(Landroid/graphics/Bitmap;Z)V
    return-object v0
  :L0
  .line 154
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "Bitmap must not be null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static resource(I)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 2
  .line 77
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/ImageSource;
    invoke-direct { v0, p0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;-><init>(I)V
    return-object v0
.end method

.method private setInvariants()V
  .registers 3
  .line 223
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sRegion:Landroid/graphics/Rect;
    if-eqz v0, :L0
    const/4 v1, 1
  .line 224
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tile:Z
  .line 225
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sWidth:I
  .line 226
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sRegion:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sHeight:I
  :L0
    return-void
.end method

.method public static uri(Landroid/net/Uri;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 2
    if-eqz p0, :L0
  .line 126
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/ImageSource;
    invoke-direct { v0, p0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;-><init>(Landroid/net/Uri;)V
    return-object v0
  :L0
  .line 124
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "Uri must not be null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static uri(Ljava/lang/String;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 3
    if-eqz p0, :L2
  .line 106
    const-string v0, "://"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
  .line 107
    const-string v0, "/"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
  .line 108
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  :L0
  .line 110
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "file:///"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L1
  .line 112
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/ImageSource;
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    invoke-direct { v0, p0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;-><init>(Landroid/net/Uri;)V
    return-object v0
  :L2
  .line 104
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "Uri must not be null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public dimensions(II)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 4
  .line 214
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->bitmap:Landroid/graphics/Bitmap;
    if-nez v0, :L0
  .line 215
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sWidth:I
  .line 216
    iput p2, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sHeight:I
  :L0
  .line 218
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->setInvariants()V
    return-object p0
.end method

.method protected final getBitmap()Landroid/graphics/Bitmap;
  .registers 2
  .line 235
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->bitmap:Landroid/graphics/Bitmap;
    return-object v0
.end method

.method protected final getResource()Ljava/lang/Integer;
  .registers 2
  .line 239
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->resource:Ljava/lang/Integer;
    return-object v0
.end method

.method protected final getSHeight()I
  .registers 2
  .line 251
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sHeight:I
    return v0
.end method

.method protected final getSRegion()Landroid/graphics/Rect;
  .registers 2
  .line 255
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sRegion:Landroid/graphics/Rect;
    return-object v0
.end method

.method protected final getSWidth()I
  .registers 2
  .line 247
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sWidth:I
    return v0
.end method

.method protected final getTile()Z
  .registers 2
  .line 243
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tile:Z
    return v0
.end method

.method protected final getUri()Landroid/net/Uri;
  .registers 2
  .line 231
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->uri:Landroid/net/Uri;
    return-object v0
.end method

.method protected final isCached()Z
  .registers 2
  .line 259
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->cached:Z
    return v0
.end method

.method public region(Landroid/graphics/Rect;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 2
  .line 199
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->sRegion:Landroid/graphics/Rect;
  .line 200
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->setInvariants()V
    return-object p0
.end method

.method public tiling(Z)Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 2
  .line 187
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tile:Z
    return-object p0
.end method

.method public tilingDisabled()Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 2
    const/4 v0, 0
  .line 176
    invoke-virtual { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tiling(Z)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v0
    return-object v0
.end method

.method public tilingEnabled()Lcom/davemorrissey/labs/subscaleview/ImageSource;
  .registers 2
    const/4 v0, 1
  .line 166
    invoke-virtual { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tiling(Z)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v0
    return-object v0
.end method
