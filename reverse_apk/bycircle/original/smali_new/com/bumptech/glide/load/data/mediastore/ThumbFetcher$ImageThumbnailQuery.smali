.class Lcom/bumptech/glide/load/data/mediastore/ThumbFetcher$ImageThumbnailQuery;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;
.source "ThumbFetcher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/mediastore/ThumbFetcher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ImageThumbnailQuery"
.end annotation

.field private final static PATH_PROJECTION:[Ljava/lang/String;

.field private final static PATH_SELECTION:Ljava/lang/String; = "kind = 1 AND image_id = ?"

.field private final contentResolver:Landroid/content/ContentResolver;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 1
  .line 150
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "_data"
    aput-object v2, v0, v1
    sput-object v0, Lcom/bumptech/glide/load/data/mediastore/ThumbFetcher$ImageThumbnailQuery;->PATH_PROJECTION:[Ljava/lang/String;
    return-void
.end method

.method constructor <init>(Landroid/content/ContentResolver;)V
  .registers 2
  .line 146
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 147
    iput-object p1, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbFetcher$ImageThumbnailQuery;->contentResolver:Landroid/content/ContentResolver;
    return-void
.end method

.method public query(Landroid/net/Uri;)Landroid/database/Cursor;
  .registers 8
  .line 163
    invoke-virtual { p1 }, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object p1
  .line 164
    iget-object v0, p0, Lcom/bumptech/glide/load/data/mediastore/ThumbFetcher$ImageThumbnailQuery;->contentResolver:Landroid/content/ContentResolver;
    sget-object v1, Landroid/provider/MediaStore$Images$Thumbnails;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    sget-object v2, Lcom/bumptech/glide/load/data/mediastore/ThumbFetcher$ImageThumbnailQuery;->PATH_PROJECTION:[Ljava/lang/String;
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/String;
    const/4 v3, 0
    aput-object p1, v4, v3
    const/4 v5, 0
    const-string v3, "kind = 1 AND image_id = ?"
    invoke-virtual/range { v0 .. v5 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method
