.class Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;
.super Ljava/lang/Object;
.source "ThumbnailStreamOpener.java"

.field private final static DEFAULT_SERVICE:Lcom/bumptech/glide/load/data/mediastore/FileService;

.field private final static TAG:Ljava/lang/String; = "ThumbStreamOpener"

.field private final byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;

.field private final contentResolver:Landroid/content/ContentResolver;

.field private final parsers:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/ImageHeaderParser;",
      ">;"
    }
  .end annotation
.end field

.field private final query:Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;

.field private final service:Lcom/bumptech/glide/load/data/mediastore/FileService;

.method static constructor <clinit>()V
  .registers 1
  .line 21
    new-instance v0, Lcom/bumptech/glide/load/data/mediastore/FileService;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/data/mediastore/FileService;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->DEFAULT_SERVICE:Lcom/bumptech/glide/load/data/mediastore/FileService;
    return-void
.end method

.method constructor <init>(Ljava/util/List;Lcom/bumptech/glide/load/data/mediastore/FileService;Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;Landroid/content/ContentResolver;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/ImageHeaderParser;",
      ">;",
      "Lcom/bumptech/glide/load/data/mediastore/FileService;",
      "Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;",
      "Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;",
      "Landroid/content/ContentResolver;",
      ")V"
    }
  .end annotation
  .registers 6
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput-object p2, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->service:Lcom/bumptech/glide/load/data/mediastore/FileService;
  .line 44
    iput-object p3, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->query:Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;
  .line 45
    iput-object p4, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .line 46
    iput-object p5, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->contentResolver:Landroid/content/ContentResolver;
  .line 47
    iput-object p1, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->parsers:Ljava/util/List;
    return-void
.end method

.method constructor <init>(Ljava/util/List;Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;Landroid/content/ContentResolver;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/ImageHeaderParser;",
      ">;",
      "Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;",
      "Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;",
      "Landroid/content/ContentResolver;",
      ")V"
    }
  .end annotation
  .registers 11
  .line 34
    sget-object v2, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->DEFAULT_SERVICE:Lcom/bumptech/glide/load/data/mediastore/FileService;
    move-object v0, p0
    move-object v1, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;-><init>(Ljava/util/List;Lcom/bumptech/glide/load/data/mediastore/FileService;Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;Landroid/content/ContentResolver;)V
    return-void
.end method

.method private getPath(Landroid/net/Uri;)Ljava/lang/String;
  .catch Ljava/lang/SecurityException; { :L0 .. :L1 } :L9
  .catchall { :L0 .. :L1 } :L8
  .catch Ljava/lang/SecurityException; { :L2 .. :L3 } :L5
  .catchall { :L2 .. :L3 } :L14
  .catchall { :L11 .. :L12 } :L14
  .registers 8
  .line 97
    const-string v0, "ThumbStreamOpener"
  .line 0
    const-string v1, "Failed to query for thumbnail for Uri: "
    const/4 v2, 0
  :L0
  .line 99
    iget-object v3, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->query:Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;
    invoke-interface { v3, p1 }, Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;->query(Landroid/net/Uri;)Landroid/database/Cursor;
    move-result-object v3
  :L1
    if-eqz v3, :L6
  :L2
  .line 100
    invoke-interface { v3 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v4
    if-eqz v4, :L6
    const/4 v4, 0
  .line 101
    invoke-interface { v3, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p1
  :L3
    if-eqz v3, :L4
  .line 112
    invoke-interface { v3 }, Landroid/database/Cursor;->close()V
  :L4
    return-object p1
  :L5
    move-exception v4
    goto :L10
  :L6
    if-eqz v3, :L7
    invoke-interface { v3 }, Landroid/database/Cursor;->close()V
  :L7
    return-object v2
  :L8
    move-exception p1
    goto :L15
  :L9
    move-exception v4
    move-object v3, v2
  :L10
    const/4 v5, 3
  :L11
  .line 106
    invoke-static { v0, v5 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L12
  .line 107
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, v4 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L12
    if-eqz v3, :L13
  .line 112
    invoke-interface { v3 }, Landroid/database/Cursor;->close()V
  :L13
    return-object v2
  :L14
    move-exception p1
    move-object v2, v3
  :L15
    if-eqz v2, :L16
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L16
    throw p1
.end method

.method private isValid(Ljava/io/File;)Z
  .registers 6
  .line 118
    iget-object v0, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->service:Lcom/bumptech/glide/load/data/mediastore/FileService;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/data/mediastore/FileService;->exists(Ljava/io/File;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->service:Lcom/bumptech/glide/load/data/mediastore/FileService;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/data/mediastore/FileService;->length(Ljava/io/File;)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v2, v0
    if-gez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method getOrientation(Landroid/net/Uri;)I
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L6
  .catch Ljava/lang/NullPointerException; { :L0 .. :L1 } :L5
  .catchall { :L0 .. :L1 } :L4
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L3
  .catchall { :L8 .. :L9 } :L4
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L11
  .catch Ljava/io/IOException; { :L13 .. :L14 } :L14
  .registers 7
  .line 51
    const-string v0, "ThumbStreamOpener"
  .line 0
    const-string v1, "Failed to open uri: "
    const/4 v2, 0
  :L0
  .line 53
    iget-object v3, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->contentResolver:Landroid/content/ContentResolver;
    invoke-virtual { v3, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v2
  .line 54
    iget-object v3, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->parsers:Ljava/util/List;
    iget-object v4, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    invoke-static { v3, v2, v4 }, Lcom/bumptech/glide/load/ImageHeaderParserUtils;->getOrientation(Ljava/util/List;Ljava/io/InputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)I
    move-result p1
  :L1
    if-eqz v2, :L3
  :L2
  .line 63
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L3
    return p1
  :L4
    move-exception p1
    goto :L12
  :L5
    move-exception v3
    goto :L7
  :L6
    move-exception v3
  :L7
    const/4 v4, 3
  :L8
  .line 57
    invoke-static { v0, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v4
    if-eqz v4, :L9
  .line 58
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, v3 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L9
    if-eqz v2, :L11
  :L10
  .line 63
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L11
    const/4 p1, -1
    return p1
  :L12
    if-eqz v2, :L14
  :L13
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L14
  .line 66
    throw p1
.end method

.method public open(Landroid/net/Uri;)Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .catch Ljava/lang/NullPointerException; { :L2 .. :L3 } :L4
  .registers 7
  .line 73
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->getPath(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 74
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
    return-object v2
  :L0
  .line 78
    iget-object v1, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->service:Lcom/bumptech/glide/load/data/mediastore/FileService;
    invoke-virtual { v1, v0 }, Lcom/bumptech/glide/load/data/mediastore/FileService;->get(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
  .line 79
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->isValid(Ljava/io/File;)Z
    move-result v1
    if-nez v1, :L1
    return-object v2
  :L1
  .line 83
    invoke-static { v0 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object v0
  :L2
  .line 85
    iget-object v1, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbnailStreamOpener;->contentResolver:Landroid/content/ContentResolver;
    invoke-virtual { v1, v0 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
  :L3
    return-object p1
  :L4
    move-exception v1
  .line 90
    new-instance v2, Ljava/io/FileNotFoundException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "NPE opening uri: "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v3, " -> "
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v2, p1 }, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
  .line 91
    invoke-virtual { v2, v1 }, Ljava/io/FileNotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    move-result-object p1
    check-cast p1, Ljava/io/FileNotFoundException;
    throw p1
.end method
