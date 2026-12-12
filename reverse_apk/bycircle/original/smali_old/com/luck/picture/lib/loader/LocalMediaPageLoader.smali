.class public final Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
.super Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
.source "LocalMediaPageLoader.java"

.method public constructor <init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 3
  .line 47
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;-><init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;J)Ljava/lang/String;
  .registers 3
  .line 43
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelection(J)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$100(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;J)[Ljava/lang/String;
  .registers 3
  .line 43
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgs(J)[Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$200(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;)Z
  .registers 1
  .line 43
    invoke-direct { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->isWithAllQuery()Z
    move-result p0
    return p0
.end method

.method static synthetic access$300(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 1
  .line 43
    invoke-static { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getFirstUri(Landroid/database/Cursor;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$400(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 1
  .line 43
    invoke-static { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getFirstUrl(Landroid/database/Cursor;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$500(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 1
  .line 43
    invoke-static { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getFirstCoverMimeType(Landroid/database/Cursor;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$600(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;Ljava/util/List;)V
  .registers 2
  .line 43
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->synchronousFirstCover(Ljava/util/List;)V
    return-void
.end method

.method private static getFirstCoverMimeType(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 2
  .line 452
    const-string v0, "mime_type"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v0
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getFirstUri(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 4
  .line 440
    const-string v0, "_id"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v0
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v0
  .line 441
    const-string v2, "mime_type"
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v2
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p0
  .line 442
    invoke-static { v0, v1, p0 }, Lcom/luck/picture/lib/utils/MediaUtils;->getRealPathUri(JLjava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getFirstUrl(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 2
  .line 462
    const-string v0, "_data"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v0
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private getPageSelection(J)Ljava/lang/String;
  .registers 9
  .line 466
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getDurationCondition()Ljava/lang/String;
    move-result-object v4
  .line 467
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getFileSizeCondition()Ljava/lang/String;
    move-result-object v5
  .line 468
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    if-eqz v0, :L3
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v1, 3
    if-eq v0, v1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 480
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getAudioMimeTypeCondition()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, p2, v0, v4, v5 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgsForAudioMediaCondition(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 477
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getVideoMimeTypeCondition()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, p2, v0, v4, v5 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgsForVideoMediaCondition(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
  .line 474
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getImageMimeTypeCondition()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, p2, v0, v5 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgsForImageMediaCondition(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L3
  .line 471
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getImageMimeTypeCondition()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getVideoMimeTypeCondition()Ljava/lang/String;
    move-result-object v3
    move-wide v0, p1
    invoke-static/range { v0 .. v5 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgsForAllMediaCondition(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getPageSelectionArgs(J)[Ljava/lang/String;
  .registers 9
  .line 537
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    const/4 v1, 2
    const/4 v2, 3
    const/4 v3, 1
    if-eqz v0, :L3
    if-eq v0, v3, :L2
    if-eq v0, v1, :L1
    if-eq v0, v2, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 560
    invoke-static { v1, p1, p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForPageSingleMediaType(IJ)[Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 557
    invoke-static { v2, p1, p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForPageSingleMediaType(IJ)[Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
  .line 554
    invoke-static { v3, p1, p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForPageSingleMediaType(IJ)[Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L3
    const-wide/16 v4, -1
    cmp-long v0, p1, v4
    const/4 v4, 0
    if-nez v0, :L4
  .line 541
    new-array p1, v1, [Ljava/lang/String;
  .line 542
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    aput-object p2, p1, v4
  .line 543
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    aput-object p2, p1, v3
    return-object p1
  :L4
  .line 547
    new-array v0, v2, [Ljava/lang/String;
  .line 548
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    aput-object v5, v0, v4
  .line 549
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    aput-object v2, v0, v3
  .line 550
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    aput-object p1, v0, v1
    return-object v0
.end method

.method private static getPageSelectionArgsForAllMediaCondition(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 8
  .line 490
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "(media_type=?"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 492
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, " OR media_type=?"
  .line 493
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 494
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " AND "
  .line 495
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 496
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, ") AND "
  .line 497
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-wide/16 p2, -1
    cmp-long p0, p0, p2
    if-nez p0, :L0
  .line 500
    invoke-virtual { v0, p5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 502
    const-string p0, "bucket_id=? AND "
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getPageSelectionArgsForAudioMediaCondition(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .line 527
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "(media_type=?"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 528
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, " AND "
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, ") AND "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-wide/16 p2, -1
    cmp-long p0, p0, p2
    if-nez p0, :L0
  .line 530
    invoke-virtual { v0, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 532
    const-string p0, "bucket_id=? AND "
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getPageSelectionArgsForImageMediaCondition(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .line 507
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "(media_type=?"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-wide/16 v1, -1
    cmp-long p0, p0, v1
    if-nez p0, :L0
  .line 510
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ") AND "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 512
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ") AND bucket_id=? AND "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getPageSelectionArgsForVideoMediaCondition(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .line 517
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "(media_type=?"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 518
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, " AND "
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, ") AND "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-wide/16 p2, -1
    cmp-long p0, p0, p2
    if-nez p0, :L0
  .line 520
    invoke-virtual { v0, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 522
    const-string p0, "bucket_id=? AND "
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private getSelectionArgsForAllMediaCondition(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .line 62
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "(media_type=?"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 65
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string v1, " OR media_type=?"
  .line 66
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
  .line 67
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string p4, " AND "
  .line 68
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
  .line 69
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, ") AND "
  .line 70
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 72
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 73
    invoke-direct { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->isWithAllQuery()Z
    move-result p1
    if-eqz p1, :L0
  .line 74
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 76
    const-string p1, ") GROUP BY (bucket_id"
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getSelectionArgsForAudioMediaCondition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 123
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 124
    invoke-direct { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->isWithAllQuery()Z
    move-result v1
    if-eqz v1, :L0
  .line 125
    const-string v1, "media_type=?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, " AND "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 127
    const-string v1, "(media_type=?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, ") AND "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ") GROUP BY (bucket_id"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getSelectionArgsForImageMediaCondition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 88
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 89
    invoke-direct { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->isWithAllQuery()Z
    move-result v1
    if-eqz v1, :L0
  .line 90
    const-string v1, "media_type=?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 91
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, " AND "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 93
    const-string v1, "(media_type=?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 94
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, ") AND "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ") GROUP BY (bucket_id"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 95
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private static getSelectionArgsForPageSingleMediaType(IJ)[Ljava/lang/String;
  .registers 6
    const-wide/16 v0, -1
    cmp-long v0, p1, v0
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
  .line 138
    new-array p1, v1, [Ljava/lang/String;
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    aput-object p0, p1, v2
    goto :L1
  :L0
    const/4 v0, 2
    new-array v0, v0, [Ljava/lang/String;
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    aput-object p0, v0, v2
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    aput-object p0, v0, v1
    move-object p1, v0
  :L1
    return-object p1
.end method

.method private getSelectionArgsForVideoMediaCondition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 107
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 108
    invoke-direct { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->isWithAllQuery()Z
    move-result v1
    if-eqz v1, :L0
  .line 109
    const-string v1, "media_type=?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, " AND "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 111
    const-string v1, "(media_type=?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, ") AND "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ") GROUP BY (bucket_id"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private isWithAllQuery()Z
  .registers 2
  .line 617
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
  .line 620
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPageSyncAsCount:Z
    return v0
.end method

.method private synchronousFirstCover(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const/4 v0, 0
  :L0
  .line 420
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L4
  .line 421
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-nez v1, :L1
    goto :L3
  :L1
  .line 425
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v2
    invoke-virtual { p0, v2, v3 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getAlbumFirstCover(J)Ljava/lang/String;
    move-result-object v2
  .line 426
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L2
    goto :L3
  :L2
  .line 429
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  :L3
    add-int/lit8 v0, v0, 1
    goto :L0
  :L4
    return-void
.end method

.method public getAlbumFirstCover(J)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L16
  .catchall { :L0 .. :L1 } :L15
  .catch Ljava/lang/Exception; { :L2 .. :L5 } :L16
  .catchall { :L2 .. :L5 } :L15
  .catch Ljava/lang/Exception; { :L7 .. :L9 } :L13
  .catchall { :L7 .. :L9 } :L21
  .catchall { :L17 .. :L18 } :L21
  .registers 18
    const/4 v1, 0
  :L0
  .line 145
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isR()Z
    move-result v0
  :L1
    const/4 v2, 2
    const/4 v3, 3
    const-string v4, "_data"
    const-string v5, "mime_type"
    const-string v6, "_id"
    const/4 v7, 0
    const/4 v8, 1
    if-eqz v0, :L4
  :L2
  .line 146
    invoke-direct/range { p0 .. p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelection(J)Ljava/lang/String;
    move-result-object v0
    invoke-direct/range { p0 .. p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgs(J)[Ljava/lang/String;
    move-result-object v9
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSortOrder()Ljava/lang/String;
    move-result-object v10
    invoke-static { v0, v9, v8, v7, v10 }, Lcom/luck/picture/lib/utils/MediaUtils;->createQueryArgsBundle(Ljava/lang/String;[Ljava/lang/String;IILjava/lang/String;)Landroid/os/Bundle;
    move-result-object v0
  .line 147
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getContext()Landroid/content/Context;
    move-result-object v9
    invoke-virtual { v9 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v9
    sget-object v10, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->QUERY_URI:Landroid/net/Uri;
    new-array v3, v3, [Ljava/lang/String;
    aput-object v6, v3, v7
    aput-object v5, v3, v8
    aput-object v4, v3, v2
    invoke-virtual { v9, v10, v3, v0, v1 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v0
  :L3
    move-object v2, v0
    goto :L6
  :L4
  .line 152
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSortOrder()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v9, " limit 1 offset 0"
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v14
  .line 153
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v9
    sget-object v10, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->QUERY_URI:Landroid/net/Uri;
    new-array v11, v3, [Ljava/lang/String;
    aput-object v6, v11, v7
    aput-object v5, v11, v8
    aput-object v4, v11, v2
  .line 156
    invoke-direct/range { p0 .. p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelection(J)Ljava/lang/String;
    move-result-object v12
    invoke-direct/range { p0 .. p2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getPageSelectionArgs(J)[Ljava/lang/String;
    move-result-object v13
  .line 153
    invoke-virtual/range { v9 .. v14 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0
  :L5
    goto :L3
  :L6
    if-eqz v2, :L14
  :L7
  .line 158
    invoke-interface { v2 }, Landroid/database/Cursor;->getCount()I
    move-result v0
    if-lez v0, :L14
  .line 159
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v0
    if-eqz v0, :L11
  .line 160
    invoke-interface { v2, v6 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v0
    invoke-interface { v2, v0 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v6
  .line 161
    invoke-interface { v2, v5 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v0
    invoke-interface { v2, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 162
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v3
    if-eqz v3, :L8
    invoke-static { v6, v7, v0 }, Lcom/luck/picture/lib/utils/MediaUtils;->getRealPathUri(JLjava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L9
  :L8
  .line 163
    invoke-interface { v2, v4 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v0
    invoke-interface { v2, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L9
    if-eqz v2, :L10
  .line 170
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v1
    if-nez v1, :L10
  .line 171
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L10
    return-object v0
  :L11
    if-eqz v2, :L12
  .line 170
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L12
  .line 171
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L12
    return-object v1
  :L13
    move-exception v0
    goto :L17
  :L14
    if-eqz v2, :L20
  .line 170
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L20
    goto :L19
  :L15
    move-exception v0
    goto :L22
  :L16
    move-exception v0
    move-object v2, v1
  :L17
  .line 168
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L18
    if-eqz v2, :L20
  .line 170
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L20
  :L19
  .line 171
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L20
    return-object v1
  :L21
    move-exception v0
    move-object v1, v2
  :L22
    if-eqz v1, :L23
  .line 170
    invoke-interface { v1 }, Landroid/database/Cursor;->isClosed()Z
    move-result v2
    if-nez v2, :L23
  .line 171
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L23
  .line 173
    throw v0
.end method

.method protected getSelection()Ljava/lang/String;
  .registers 5
  .line 567
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getDurationCondition()Ljava/lang/String;
    move-result-object v0
  .line 568
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getFileSizeCondition()Ljava/lang/String;
    move-result-object v1
  .line 569
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v2
    iget v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    if-eqz v2, :L3
    const/4 v3, 1
    if-eq v2, v3, :L2
    const/4 v1, 2
    if-eq v2, v1, :L1
    const/4 v1, 3
    if-eq v2, v1, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 582
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getAudioMimeTypeCondition()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForAudioMediaCondition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
  .line 579
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getVideoMimeTypeCondition()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForVideoMediaCondition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L2
  .line 576
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getImageMimeTypeCondition()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v1, v0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForImageMediaCondition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L3
  .line 573
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getImageMimeTypeCondition()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getVideoMimeTypeCondition()Ljava/lang/String;
    move-result-object v3
  .line 572
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSelectionArgsForAllMediaCondition(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected getSelectionArgs()[Ljava/lang/String;
  .registers 6
  .line 589
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    const/4 v1, 3
    const/4 v2, 2
    const/4 v3, 0
    const/4 v4, 1
    if-eqz v0, :L3
    if-eq v0, v4, :L2
    if-eq v0, v2, :L1
    if-eq v0, v1, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 603
    new-array v0, v4, [Ljava/lang/String;
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    aput-object v1, v0, v3
    return-object v0
  :L1
  .line 600
    new-array v0, v4, [Ljava/lang/String;
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    aput-object v1, v0, v3
    return-object v0
  :L2
  .line 597
    new-array v0, v4, [Ljava/lang/String;
    invoke-static { v4 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    aput-object v1, v0, v3
    return-object v0
  :L3
  .line 592
    new-array v0, v2, [Ljava/lang/String;
  .line 593
    invoke-static { v4 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    aput-object v2, v0, v3
  .line 594
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    aput-object v1, v0, v4
    return-object v0
.end method

.method protected getSortOrder()Ljava/lang/String;
  .registers 2
  .line 610
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->sortOrder:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const-string v0, "date_modified DESC"
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->sortOrder:Ljava/lang/String;
  :L1
    return-object v0
.end method

.method public loadAllAlbum(Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 263
    new-instance v0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$3;
    invoke-direct { v0, p0, p1 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$3;-><init>(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeByIo(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public loadOnlyInAppDirAllMedia(Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 239
    new-instance v0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$2;
    invoke-direct { v0, p0, p1 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$2;-><init>(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener;)V
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeByIo(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public loadPageMediaData(JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JII",
      "Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 14
  .line 180
    new-instance v7, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;
    move-object v0, v7
    move-object v1, p0
    move-wide v2, p1
    move v4, p4
    move v5, p3
    move-object v6, p5
    invoke-direct/range { v0 .. v6 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;-><init>(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
    invoke-static { v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeByIo(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method protected parseLocalMedia(Landroid/database/Cursor;Z)Lcom/luck/picture/lib/entity/LocalMedia;
  .registers 27
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 626
    sget-object v2, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v3, 0
    aget-object v2, v2, v3
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v2
  .line 627
    sget-object v3, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v4, 1
    aget-object v3, v3, v4
    invoke-interface { v1, v3 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v3
  .line 628
    sget-object v4, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v5, 2
    aget-object v4, v4, v5
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v4
  .line 629
    sget-object v5, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v6, 3
    aget-object v5, v5, v6
    invoke-interface { v1, v5 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v5
  .line 630
    sget-object v6, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v7, 4
    aget-object v6, v6, v7
    invoke-interface { v1, v6 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v6
  .line 631
    sget-object v7, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v8, 5
    aget-object v7, v7, v8
    invoke-interface { v1, v7 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v7
  .line 632
    sget-object v8, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v9, 6
    aget-object v8, v8, v9
    invoke-interface { v1, v8 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v8
  .line 633
    sget-object v9, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/4 v10, 7
    aget-object v9, v9, v10
    invoke-interface { v1, v9 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v9
  .line 634
    sget-object v10, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/16 v11, 8
    aget-object v10, v10, v11
    invoke-interface { v1, v10 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v10
  .line 635
    sget-object v11, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/16 v12, 9
    aget-object v11, v11, v12
    invoke-interface { v1, v11 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v11
  .line 636
    sget-object v12, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/16 v13, 10
    aget-object v12, v12, v13
    invoke-interface { v1, v12 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v12
  .line 637
    sget-object v13, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->PROJECTION:[Ljava/lang/String;
    const/16 v14, 11
    aget-object v13, v13, v14
    invoke-interface { v1, v13 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v13
  .line 638
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v14
  .line 639
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
  .line 640
    invoke-interface { v1, v3 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 641
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v4
    if-eqz v4, :L0
    invoke-static { v14, v15, v2 }, Lcom/luck/picture/lib/utils/MediaUtils;->getRealPathUri(JLjava/lang/String;)Ljava/lang/String;
    move-result-object v4
    goto :L1
  :L0
    move-object v4, v3
  :L1
  .line 642
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v16
    if-eqz v16, :L2
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofJPEG()Ljava/lang/String;
    move-result-object v2
  :L2
  .line 643
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isFilterInvalidFile:Z
    const/16 v16, 0
    if-eqz v0, :L4
  .line 644
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasImage(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
  .line 645
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L4
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->isImageFileExists(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    return-object v16
  :L3
  .line 649
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->isFileExists(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    return-object v16
  :L4
  .line 656
    const-string v0, "image/*"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v17
    if-eqz v17, :L5
  .line 657
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/MediaUtils;->getMimeTypeFromMediaUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    move-object/from16 v17, v4
  .line 658
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v4
    iget-boolean v4, v4, Lcom/luck/picture/lib/config/SelectorConfig;->isGif:Z
    if-nez v4, :L6
  .line 659
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasGif(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L6
    return-object v16
  :L5
    move-object/from16 v17, v4
  :L6
  .line 664
    invoke-virtual { v2, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L7
    return-object v16
  :L7
  .line 667
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isWebp:Z
    if-nez v0, :L8
  .line 668
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofWEBP()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L8
    return-object v16
  :L8
  .line 672
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isBmp:Z
    if-nez v0, :L9
  .line 673
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasBmp(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L9
    return-object v16
  :L9
  .line 677
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isHeic:Z
    if-nez v0, :L10
  .line 678
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasHeic(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L10
    return-object v16
  :L10
  .line 682
    invoke-interface { v1, v5 }, Landroid/database/Cursor;->getInt(I)I
    move-result v0
  .line 683
    invoke-interface { v1, v6 }, Landroid/database/Cursor;->getInt(I)I
    move-result v4
  .line 684
    invoke-interface { v1, v13 }, Landroid/database/Cursor;->getInt(I)I
    move-result v13
    move/from16 v18, v0
    const/16 v0, 90
    if-eq v13, v0, :L12
    const/16 v0, 270
    if-ne v13, v0, :L11
    goto :L12
  :L11
    move/from16 v0, v18
    goto :L13
  :L12
  .line 686
    invoke-interface { v1, v6 }, Landroid/database/Cursor;->getInt(I)I
    move-result v0
  .line 687
    invoke-interface { v1, v5 }, Landroid/database/Cursor;->getInt(I)I
    move-result v4
  :L13
  .line 689
    invoke-interface { v1, v7 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v5
  .line 690
    invoke-interface { v1, v8 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v7
  .line 691
    invoke-interface { v1, v9 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v9
  .line 692
    invoke-interface { v1, v10 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v10
    move-wide/from16 v18, v14
  .line 693
    invoke-interface { v1, v11 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v13
  .line 694
    invoke-interface { v1, v12 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v11
  .line 695
    invoke-static { v10 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L14
  .line 696
    invoke-static { v3 }, Lcom/luck/picture/lib/config/PictureMimeType;->getUrlToFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
  :L14
  .line 698
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isFilterSizeDuration:Z
    const-wide/16 v20, 0
    if-eqz v1, :L15
    cmp-long v1, v7, v20
    if-lez v1, :L15
    const-wide/16 v22, 1024
    cmp-long v1, v7, v22
    if-gez v1, :L15
    return-object v16
  :L15
  .line 702
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L17
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L16
    goto :L17
  :L16
    move-wide/from16 v22, v11
    goto :L21
  :L17
  .line 703
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMinSecond:I
    if-lez v1, :L18
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMinSecond:I
    move-wide/from16 v22, v11
    int-to-long v11, v1
    cmp-long v1, v5, v11
    if-gez v1, :L19
    return-object v16
  :L18
    move-wide/from16 v22, v11
  :L19
  .line 707
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMaxSecond:I
    if-lez v1, :L20
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMaxSecond:I
    int-to-long v11, v1
    cmp-long v1, v5, v11
    if-lez v1, :L20
    return-object v16
  :L20
  .line 711
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isFilterSizeDuration:Z
    if-eqz v1, :L21
    cmp-long v1, v5, v20
    if-gtz v1, :L21
    return-object v16
  :L21
    if-eqz p2, :L22
  .line 716
    invoke-static { }, Lcom/luck/picture/lib/entity/LocalMedia;->obtain()Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v1
    goto :L23
  :L22
    invoke-static { }, Lcom/luck/picture/lib/entity/LocalMedia;->create()Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v1
  :L23
    move-wide/from16 v11, v18
  .line 717
    invoke-virtual { v1, v11, v12 }, Lcom/luck/picture/lib/entity/LocalMedia;->setId(J)V
  .line 718
    invoke-virtual { v1, v13, v14 }, Lcom/luck/picture/lib/entity/LocalMedia;->setBucketId(J)V
    move-object/from16 v11, v17
  .line 719
    invoke-virtual { v1, v11 }, Lcom/luck/picture/lib/entity/LocalMedia;->setPath(Ljava/lang/String;)V
  .line 720
    invoke-virtual { v1, v3 }, Lcom/luck/picture/lib/entity/LocalMedia;->setRealPath(Ljava/lang/String;)V
  .line 721
    invoke-virtual { v1, v10 }, Lcom/luck/picture/lib/entity/LocalMedia;->setFileName(Ljava/lang/String;)V
  .line 722
    invoke-virtual { v1, v9 }, Lcom/luck/picture/lib/entity/LocalMedia;->setParentFolderName(Ljava/lang/String;)V
  .line 723
    invoke-virtual { v1, v5, v6 }, Lcom/luck/picture/lib/entity/LocalMedia;->setDuration(J)V
  .line 724
    invoke-virtual/range { p0 .. p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v3
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-virtual { v1, v3 }, Lcom/luck/picture/lib/entity/LocalMedia;->setChooseModel(I)V
  .line 725
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setMimeType(Ljava/lang/String;)V
  .line 726
    invoke-virtual { v1, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setWidth(I)V
  .line 727
    invoke-virtual { v1, v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->setHeight(I)V
  .line 728
    invoke-virtual { v1, v7, v8 }, Lcom/luck/picture/lib/entity/LocalMedia;->setSize(J)V
    move-wide/from16 v2, v22
  .line 729
    invoke-virtual { v1, v2, v3 }, Lcom/luck/picture/lib/entity/LocalMedia;->setDateAddedTime(J)V
    move-object/from16 v0, p0
  .line 730
    iget-object v2, v0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->onQueryFilterListener:Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;
    if-eqz v2, :L24
  .line 731
    iget-object v2, v0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->onQueryFilterListener:Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;
    invoke-interface { v2, v1 }, Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;->onFilter(Lcom/luck/picture/lib/entity/LocalMedia;)Z
    move-result v2
    if-eqz v2, :L24
    return-object v16
  :L24
    return-object v1
.end method
