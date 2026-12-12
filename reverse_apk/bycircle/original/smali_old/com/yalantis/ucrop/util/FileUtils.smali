.class public Lcom/yalantis/ucrop/util/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"

.field public final static GIF:Ljava/lang/String; = ".gif"

.field public final static JPEG:Ljava/lang/String; = ".jpeg"

.field private final static TAG:Ljava/lang/String; = "FileUtils"

.field public final static WEBP:Ljava/lang/String; = ".webp"

.field private final static sf:Ljava/text/SimpleDateFormat;

.method static constructor <clinit>()V
  .registers 2
  .line 248
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyyMMddHHmmssSSS"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/yalantis/ucrop/util/FileUtils;->sf:Ljava/text/SimpleDateFormat;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static copyFile(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L8
  .catchall { :L2 .. :L3 } :L7
  .catchall { :L6 .. :L7 } :L7
  .registers 11
  .line 461
    invoke-virtual { p1, p2 }, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 0
  :L1
  .line 468
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
  :L2
  .line 469
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    invoke-virtual { p0, p2 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v0
  .line 471
    instance-of p0, p1, Ljava/io/FileInputStream;
    if-eqz p0, :L6
    instance-of p0, v0, Ljava/io/FileOutputStream;
    if-eqz p0, :L6
  .line 472
    move-object p0, p1
    check-cast p0, Ljava/io/FileInputStream;
    invoke-virtual { p0 }, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v1
  .line 473
    move-object p0, v0
    check-cast p0, Ljava/io/FileOutputStream;
    invoke-virtual { p0 }, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v6
  .line 474
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v4
    const-wide/16 v2, 0
    invoke-virtual/range { v1 .. v6 }, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J
  :L3
    if-eqz p1, :L4
  .line 480
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L4
    if-eqz v0, :L5
  .line 481
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L5
    return-void
  :L6
  .line 476
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p2, "The input or output URI don't represent a file. uCrop requires then to represent files in order to work properly."
    invoke-direct { p0, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L7
    move-exception p0
    move-object v7, v0
    move-object v0, p1
    move-object p1, v7
    goto :L9
  :L8
    move-exception p0
    move-object p1, v0
  :L9
    if-eqz v0, :L10
  .line 480
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L10
    if-eqz p1, :L11
  .line 481
    invoke-virtual { p1 }, Ljava/io/OutputStream;->close()V
  :L11
  .line 482
    throw p0
.end method

.method public static copyFile(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L7
  .catchall { :L2 .. :L3 } :L6
  .registers 12
  .line 434
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 0
  :L1
  .line 441
    new-instance v1, Ljava/io/FileInputStream;
    new-instance v2, Ljava/io/File;
    invoke-direct { v2, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-direct { v1, v2 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual { v1 }, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object p0
  :L2
  .line 442
    new-instance v1, Ljava/io/FileOutputStream;
    new-instance v2, Ljava/io/File;
    invoke-direct { v2, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-direct { v1, v2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-virtual { v1 }, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v0
  .line 443
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v6
    const-wide/16 v4, 0
    move-object v3, p0
    move-object v8, v0
    invoke-virtual/range { v3 .. v8 }, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J
  :L3
    if-eqz p0, :L4
  .line 445
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->close()V
  :L4
    if-eqz v0, :L5
  .line 446
    invoke-virtual { v0 }, Ljava/nio/channels/FileChannel;->close()V
  :L5
    return-void
  :L6
    move-exception p1
    move-object v9, v0
    move-object v0, p0
    move-object p0, v9
    goto :L8
  :L7
    move-exception p1
    move-object p0, v0
  :L8
    if-eqz v0, :L9
  .line 445
    invoke-virtual { v0 }, Ljava/nio/channels/FileChannel;->close()V
  :L9
    if-eqz p0, :L10
  .line 446
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->close()V
  :L10
  .line 447
    throw p1
.end method

.method public static getCreateFileName()Ljava/lang/String;
  .registers 3
  .line 262
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 263
    sget-object v2, Lcom/yalantis/ucrop/util/FileUtils;->sf:Ljava/text/SimpleDateFormat;
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 251
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 252
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sget-object v2, Lcom/yalantis/ucrop/util/FileUtils;->sf:Ljava/text/SimpleDateFormat;
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L9
  .catchall { :L0 .. :L1 } :L8
  .catch Ljava/lang/IllegalArgumentException; { :L2 .. :L3 } :L5
  .catchall { :L2 .. :L3 } :L13
  .catchall { :L10 .. :L11 } :L13
  .registers 12
    const/4 v0, 1
  .line 317
    new-array v3, v0, [Ljava/lang/String;
    const/4 v0, 0
    const-string v7, "_data"
    aput-object v7, v3, v0
    const/4 v0, 0
  :L0
  .line 322
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v6, 0
    move-object v2, p1
    move-object v4, p2
    move-object v5, p3
    invoke-virtual/range { v1 .. v6 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  :L1
    if-eqz p0, :L6
  :L2
  .line 324
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result p1
    if-eqz p1, :L6
  .line 325
    invoke-interface { p0, v7 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result p1
  .line 326
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p1
  :L3
    if-eqz p0, :L4
  .line 332
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  :L4
    return-object p1
  :L5
    move-exception p1
    goto :L10
  :L6
    if-eqz p0, :L12
  :L7
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    goto :L12
  :L8
    move-exception p1
    goto :L14
  :L9
    move-exception p1
    move-object p0, v0
  :L10
  .line 329
    const-string p2, "FileUtils"
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object p3
    const-string v1, "getDataColumn: _data - [%s]"
    invoke-virtual { p1 }, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { p3, v1, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p2, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L11
    if-eqz p0, :L12
    goto :L7
  :L12
    return-object v0
  :L13
    move-exception p1
    move-object v0, p0
  :L14
    if-eqz v0, :L15
  .line 332
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
  :L15
  .line 334
    throw p1
.end method

.method public static getInputPath(Landroid/net/Uri;)Ljava/lang/String;
  .registers 2
  .line 158
    invoke-virtual { p0 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isContent(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 159
    invoke-virtual { p0 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isHasHttp(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    invoke-virtual { p0 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p0
    goto :L2
  :L1
    invoke-virtual { p0 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p0
  :L2
    return-object p0
.end method

.method public static getMimeTypeFromMediaContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
  .registers 4
  .line 235
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v0
    const-string v1, "content"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 236
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
  .line 237
    invoke-virtual { p0, p1 }, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p0
    goto :L1
  :L0
  .line 240
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p0
  .line 239
    invoke-static { p0 }, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 241
    invoke-static { }, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;
    move-result-object p1
  .line 242
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
  .line 241
    invoke-virtual { p1, p0 }, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
.end method

.method public static getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
  .catch Ljava/lang/NumberFormatException; { :L1 .. :L2 } :L3
  .registers 7
  .line 355
    invoke-static { p0, p1 }, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L8
  .line 356
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/FileUtils;->isExternalStorageDocument(Landroid/net/Uri;)Z
    move-result v0
    const-string v2, ":"
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v0, :L0
  .line 357
    invoke-static { p1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p0
  .line 358
    invoke-virtual { p0, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p0
  .line 359
    aget-object p1, p0, v4
  .line 361
    const-string v0, "primary"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L11
  .line 362
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "/"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    aget-object p0, p0, v3
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 368
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/FileUtils;->isDownloadsDocument(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L4
  .line 370
    invoke-static { p1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p1
  .line 371
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L11
  :L1
  .line 373
    const-string v0, "content://downloads/public_downloads"
  .line 374
    invoke-static { v0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-static { p1 }, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v2
  .line 373
    invoke-static { v0, v2, v3 }, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;
    move-result-object p1
  .line 375
    invoke-static { p0, p1, v1, v1 }, Lcom/yalantis/ucrop/util/FileUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L2
    return-object p0
  :L3
    move-exception p0
  .line 377
    const-string p1, "FileUtils"
    invoke-virtual { p0 }, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-object v1
  :L4
  .line 384
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/FileUtils;->isMediaDocument(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L11
  .line 385
    invoke-static { p1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p1
  .line 386
    invoke-virtual { p1, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 387
    aget-object v0, p1, v4
  .line 390
    const-string v2, "image"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L5
  .line 391
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L7
  :L5
  .line 392
    const-string v2, "video"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
  .line 393
    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L7
  :L6
  .line 394
    const-string v2, "audio"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  .line 395
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
  :L7
  .line 399
    new-array v0, v3, [Ljava/lang/String;
    aget-object p1, p1, v3
    aput-object p1, v0, v4
  .line 403
    const-string p1, "_id=?"
    invoke-static { p0, v1, p1, v0 }, Lcom/yalantis/ucrop/util/FileUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L8
  .line 407
    const-string v0, "content"
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L10
  .line 410
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/FileUtils;->isGooglePhotosUri(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L9
  .line 411
    invoke-virtual { p1 }, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L9
  .line 414
    invoke-static { p0, p1, v1, v1 }, Lcom/yalantis/ucrop/util/FileUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L10
  .line 417
    const-string p0, "file"
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L11
  .line 418
    invoke-virtual { p1 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L11
    return-object v1
.end method

.method public static getPostfixDefaultEmpty(Landroid/content/Context;ZLandroid/net/Uri;)Ljava/lang/String;
  .registers 3
    if-eqz p1, :L1
  .line 141
    invoke-static { p0, p2 }, Lcom/yalantis/ucrop/util/FileUtils;->getMimeTypeFromMediaContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p0
  .line 142
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/FileUtils;->isGif(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L0
  .line 143
    const-string p0, ".gif"
    goto :L2
  :L0
  .line 144
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/FileUtils;->isWebp(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
  .line 145
    const-string p0, ".webp"
    goto :L2
  :L1
  .line 148
    const-string p0, ""
  :L2
    return-object p0
.end method

.method public static getPostfixDefaultJPEG(Landroid/content/Context;ZLandroid/net/Uri;)Ljava/lang/String;
  .registers 3
    if-eqz p1, :L1
  .line 120
    invoke-static { p0, p2 }, Lcom/yalantis/ucrop/util/FileUtils;->getMimeTypeFromMediaContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p0
  .line 121
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/FileUtils;->isGif(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L0
  .line 122
    const-string p0, ".gif"
    goto :L2
  :L0
  .line 123
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/FileUtils;->isWebp(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
  .line 124
    const-string p0, ".webp"
    goto :L2
  :L1
  .line 127
    const-string p0, ".jpeg"
  :L2
    return-object p0
.end method

.method public static isContent(Ljava/lang/String;)Z
  .registers 2
  .line 77
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 80
    const-string v0, "content://"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isDownloadsDocument(Landroid/net/Uri;)Z
  .registers 2
  .line 281
    const-string v0, "com.android.providers.downloads.documents"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isExternalStorageDocument(Landroid/net/Uri;)Z
  .registers 2
  .line 272
    const-string v0, "com.android.externalstorage.documents"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isGif(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L1
  .line 212
    const-string v0, "image/gif"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "image/GIF"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
  :L0
    const/4 p0, 1
    goto :L2
  :L1
    const/4 p0, 0
  :L2
    return p0
.end method

.method public static isGooglePhotosUri(Landroid/net/Uri;)Z
  .registers 2
  .line 298
    const-string v0, "com.google.android.apps.photos.content"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isHasAudio(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 189
    const-string v0, "audio"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isHasHttp(Ljava/lang/String;)Z
  .registers 3
  .line 199
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 202
    const-string v0, "http"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "https"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "/http"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "/https"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L2
  :L1
    const/4 v1, 1
  :L2
    return v1
.end method

.method public static isHasVideo(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 179
    const-string v0, "video"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isMediaDocument(Landroid/net/Uri;)Z
  .registers 2
  .line 290
    const-string v0, "com.android.providers.media.documents"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isUrlHasVideo(Ljava/lang/String;)Z
  .registers 2
  .line 169
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    const-string v0, ".mp4"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isWebp(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L1
  .line 222
    const-string v0, "image/webp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "image/WEBP"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
  :L0
    const/4 p0, 1
    goto :L2
  :L1
    const/4 p0, 0
  :L2
    return p0
.end method

.method public static replaceOutputUri(Landroid/content/Context;ZLandroid/net/Uri;Landroid/net/Uri;)Landroid/net/Uri;
  .catch Ljava/lang/Exception; { :L0 .. :L6 } :L7
  .registers 4
  :L0
  .line 94
    invoke-static { p0, p1, p2 }, Lcom/yalantis/ucrop/util/FileUtils;->getPostfixDefaultEmpty(Landroid/content/Context;ZLandroid/net/Uri;)Ljava/lang/String;
    move-result-object p0
  .line 95
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L1
    return-object p3
  :L1
  .line 98
    invoke-virtual { p3 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/FileUtils;->isContent(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L2
    invoke-virtual { p3 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p1
    goto :L3
  :L2
    invoke-virtual { p3 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p1
  :L3
  .line 99
    const-string p2, "."
    invoke-virtual { p1, p2 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result p2
  .line 100
    invoke-virtual { p1, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2, p0 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p0
  .line 101
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/FileUtils;->isContent(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L5
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
  :L4
    move-object p3, p0
    goto :L8
  :L5
    new-instance p1, Ljava/io/File;
    invoke-direct { p1, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p0
  :L6
    goto :L4
  :L7
    move-exception p0
  .line 104
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L8
    return-object p3
.end method

.method public static writeFileFromIS(Ljava/io/InputStream;Ljava/io/OutputStream;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L14
  .catchall { :L0 .. :L1 } :L13
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L11
  .catchall { :L1 .. :L2 } :L9
  .catch Ljava/lang/Exception; { :L3 .. :L6 } :L8
  .catchall { :L3 .. :L6 } :L7
  .catchall { :L15 .. :L16 } :L17
  .registers 7
    const/4 v0, 0
    const/4 v1, 0
  :L0
  .line 496
    new-instance v2, Ljava/io/BufferedInputStream;
    invoke-direct { v2, p0 }, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
  .line 497
    new-instance p0, Ljava/io/BufferedOutputStream;
    invoke-direct { p0, p1 }, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L2
    const/16 v1, 1024
  :L3
  .line 498
    new-array v1, v1, [B
  :L4
  .line 499
    invoke-virtual { v2, v1 }, Ljava/io/BufferedInputStream;->read([B)I
    move-result v3
    const/4 v4, -1
    if-eq v3, v4, :L5
  .line 500
    invoke-virtual { p1, v1, v0, v3 }, Ljava/io/OutputStream;->write([BII)V
    goto :L4
  :L5
  .line 502
    invoke-virtual { p1 }, Ljava/io/OutputStream;->flush()V
  :L6
  .line 508
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 509
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    const/4 p0, 1
    return p0
  :L7
    move-exception p1
    goto :L10
  :L8
    move-exception p1
    goto :L12
  :L9
    move-exception p1
    move-object p0, v1
  :L10
    move-object v1, v2
    goto :L18
  :L11
    move-exception p1
    move-object p0, v1
  :L12
    move-object v1, v2
    goto :L15
  :L13
    move-exception p1
    move-object p0, v1
    goto :L18
  :L14
    move-exception p1
    move-object p0, v1
  :L15
  .line 505
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L16
  .line 508
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 509
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    return v0
  :L17
    move-exception p1
  :L18
  .line 508
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 509
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 510
    throw p1
.end method
