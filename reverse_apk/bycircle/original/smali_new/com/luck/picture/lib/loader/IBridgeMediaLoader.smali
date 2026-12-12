.class public abstract Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
.super Ljava/lang/Object;
.source "IBridgeMediaLoader.java"

.field protected final static ALL_PROJECTION:[Ljava/lang/String;

.field protected final static COLUMN_BUCKET_DISPLAY_NAME:Ljava/lang/String; = "bucket_display_name"

.field protected final static COLUMN_BUCKET_ID:Ljava/lang/String; = "bucket_id"

.field protected final static COLUMN_COUNT:Ljava/lang/String; = "count"

.field protected final static COLUMN_DURATION:Ljava/lang/String; = "duration"

.field protected final static COLUMN_ORIENTATION:Ljava/lang/String; = "orientation"

.field protected final static DISTINCT_BUCKET_Id:Ljava/lang/String; = "DISTINCT bucket_id"

.field protected final static GROUP_BY_BUCKET_Id:Ljava/lang/String; = " GROUP BY (bucket_id"

.field protected final static MAX_SORT_SIZE:I = 60

.field protected final static NOT_BMP:Ljava/lang/String; = " AND (mime_type!='image/bmp')"

.field protected final static NOT_GIF:Ljava/lang/String; = " AND (mime_type!='image/gif')"

.field protected final static NOT_HEIC:Ljava/lang/String; = " AND (mime_type!='image/heic')"

.field protected final static NOT_VND_WAP_BMP:Ljava/lang/String; = " AND (mime_type!='image/vnd.wap.wbmp')"

.field protected final static NOT_WEBP:Ljava/lang/String; = " AND (mime_type!='image/webp')"

.field protected final static NOT_XMS_BMP:Ljava/lang/String; = " AND (mime_type!='image/x-ms-bmp')"

.field protected final static ORDER_BY:Ljava/lang/String; = "date_modified DESC"

.field protected final static PROJECTION:[Ljava/lang/String;

.field protected final static QUERY_URI:Landroid/net/Uri;

.field protected final static TAG:Ljava/lang/String; = "IBridgeMediaLoader"

.field protected final mConfig:Lcom/luck/picture/lib/config/SelectorConfig;

.field private final mContext:Landroid/content/Context;

.method static constructor <clinit>()V
  .registers 25
  .line 26
    const-string v0, "external"
    invoke-static { v0 }, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    sput-object v0, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->QUERY_URI:Landroid/net/Uri;
    const/16 v0, 12
  .line 63
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    const-string v3, "_id"
    aput-object v3, v1, v2
    const/4 v4, 1
    const-string v5, "_data"
    aput-object v5, v1, v4
    const/4 v6, 2
    const-string v7, "mime_type"
    aput-object v7, v1, v6
    const/4 v8, 3
    const-string/jumbo v9, "width"
    aput-object v9, v1, v8
    const/4 v10, 4
    const-string v11, "height"
    aput-object v11, v1, v10
    const/4 v12, 5
    const-string v13, "duration"
    aput-object v13, v1, v12
    const/4 v14, 6
    const-string v15, "_size"
    aput-object v15, v1, v14
    const/16 v16, 7
    const-string v17, "bucket_display_name"
    aput-object v17, v1, v16
    const/16 v18, 8
    const-string v19, "_display_name"
    aput-object v19, v1, v18
    const/16 v20, 9
    const-string v21, "bucket_id"
    aput-object v21, v1, v20
    const-string v22, "date_added"
    const/16 v23, 10
    aput-object v22, v1, v23
    const/16 v22, 11
    const-string v24, "orientation"
    aput-object v24, v1, v22
    sput-object v1, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->PROJECTION:[Ljava/lang/String;
    const/16 v1, 13
  .line 80
    new-array v1, v1, [Ljava/lang/String;
    aput-object v3, v1, v2
    aput-object v5, v1, v4
    aput-object v7, v1, v6
    aput-object v9, v1, v8
    aput-object v11, v1, v10
    aput-object v13, v1, v12
    aput-object v15, v1, v14
    aput-object v17, v1, v16
    aput-object v19, v1, v18
    aput-object v21, v1, v20
    const-string v2, "date_added"
    aput-object v2, v1, v23
    const/16 v2, 11
    const-string v3, "orientation"
    aput-object v3, v1, v2
    const-string v2, "COUNT(*) AS count"
    aput-object v2, v1, v0
    sput-object v1, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->ALL_PROJECTION:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 3
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    iput-object p1, p0, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->mContext:Landroid/content/Context;
  .line 49
    iput-object p2, p0, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-void
.end method

.method public abstract getAlbumFirstCover(J)Ljava/lang/String;
.end method

.method protected getAudioMimeTypeCondition()Ljava/lang/String;
  .registers 7
  .line 213
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyAudioList:Ljava/util/List;
  .line 214
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
  :L0
  .line 215
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v2, v3, :L3
  .line 216
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-nez v2, :L1
  .line 217
    const-string v4, " AND "
    goto :L2
  :L1
    const-string v4, " OR "
  :L2
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "mime_type='"
  .line 218
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "'"
  .line 219
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 221
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object v0
.end method

.method protected getContext()Landroid/content/Context;
  .registers 2
  .line 53
    iget-object v0, p0, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->mContext:Landroid/content/Context;
    return-object v0
.end method

.method protected getDurationCondition()Ljava/lang/String;
  .registers 8
  .line 156
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMaxSecond:I
    if-nez v0, :L0
    const-wide v0, 9223372036854775807L
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMaxSecond:I
    int-to-long v0, v0
  :L1
  .line 157
    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;
  .line 158
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v3
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMinSecond:I
    int-to-long v3, v3
    const-wide/16 v5, 0
    invoke-static { v5, v6, v3, v4 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    const-string v4, "="
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v3, v4, v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 157
    const-string v1, "%d <%s duration and duration <= %d"
    invoke-static { v2, v1, v0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected getFileSizeCondition()Ljava/lang/String;
  .registers 8
  .line 167
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-wide v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->filterMaxFileSize:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-nez v0, :L0
    const-wide v0, 9223372036854775807L
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-wide v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->filterMaxFileSize:J
  :L1
  .line 168
    sget-object v4, Ljava/util/Locale;->CHINA:Ljava/util/Locale;
  .line 169
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v5
    iget-wide v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->filterMinFileSize:J
    invoke-static { v2, v3, v5, v6 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v2
    const-string v3, "="
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v2, v3, v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 168
    const-string v1, "%d <%s _size and _size <= %d"
    invoke-static { v4, v1, v0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected getImageMimeTypeCondition()Ljava/lang/String;
  .registers 7
  .line 173
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
  .line 174
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
  :L0
  .line 175
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v2, v3, :L3
  .line 176
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-nez v2, :L1
  .line 177
    const-string v4, " AND "
    goto :L2
  :L1
    const-string v4, " OR "
  :L2
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "mime_type='"
  .line 178
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "'"
  .line 179
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 181
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isGif:Z
    if-nez v0, :L4
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofGIF()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
  .line 182
    const-string v0, " AND (mime_type!='image/gif')"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 184
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isWebp:Z
    if-nez v0, :L5
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofWEBP()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
  .line 185
    const-string v0, " AND (mime_type!='image/webp')"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 187
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isBmp:Z
    if-nez v0, :L6
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofBMP()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
  .line 188
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofXmsBMP()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
  .line 189
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofWapBMP()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
  .line 191
    const-string v0, " AND (mime_type!='image/bmp') AND (mime_type!='image/x-ms-bmp') AND (mime_type!='image/vnd.wap.wbmp')"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 193
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isHeic:Z
    if-nez v0, :L7
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofHeic()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L7
  .line 194
    const-string v0, " AND (mime_type!='image/heic')"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L7
  .line 197
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected abstract getSelection()Ljava/lang/String;
.end method

.method protected abstract getSelectionArgs()[Ljava/lang/String;
.end method

.method protected abstract getSortOrder()Ljava/lang/String;
.end method

.method protected getVideoMimeTypeCondition()Ljava/lang/String;
  .registers 7
  .line 201
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyVideoList:Ljava/util/List;
  .line 202
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
  :L0
  .line 203
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v2, v3, :L3
  .line 204
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-nez v2, :L1
  .line 205
    const-string v4, " AND "
    goto :L2
  :L1
    const-string v4, " OR "
  :L2
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "mime_type='"
  .line 206
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "'"
  .line 207
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 209
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public abstract loadAllAlbum(Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
.end method

.method public abstract loadOnlyInAppDirAllMedia(Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
.end method

.method public abstract loadPageMediaData(JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JII",
      "Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
.end method

.method protected abstract parseLocalMedia(Landroid/database/Cursor;Z)Lcom/luck/picture/lib/entity/LocalMedia;
.end method
