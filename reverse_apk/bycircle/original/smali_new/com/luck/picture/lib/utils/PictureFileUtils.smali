.class public Lcom/luck/picture/lib/utils/PictureFileUtils;
.super Ljava/lang/Object;
.source "PictureFileUtils.java"

.field private final static BYTE_SIZE:I = 1024

.field private final static POSTFIX_AMR:Ljava/lang/String; = ".amr"

.field private final static POSTFIX_JPG:Ljava/lang/String; = ".jpg"

.field private final static POSTFIX_MP4:Ljava/lang/String; = ".mp4"

.field final static TAG:Ljava/lang/String; = "PictureFileUtils"

.method private constructor <init>()V
  .registers 1
  .line 143
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static close(Ljava/io/Closeable;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 2
  .line 581
    instance-of v0, p0, Ljava/io/Closeable;
    if-eqz v0, :L1
  :L0
  .line 583
    invoke-interface { p0 }, Ljava/io/Closeable;->close()V
  :L1
    return-void
.end method

.method public static copyFile(Ljava/lang/String;Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L12
  .catchall { :L1 .. :L2 } :L11
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L9
  .catchall { :L2 .. :L3 } :L7
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L6
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L13 .. :L14 } :L16
  .registers 10
  .line 309
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L15
  :L0
    const/4 v1, 0
  :L1
  .line 315
    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct { v0, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v2
  :L2
  .line 316
    new-instance p0, Ljava/io/FileOutputStream;
    invoke-direct { p0, p1 }, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v7
  :L3
  .line 317
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v5
    const-wide/16 v3, 0
    invoke-virtual/range { v2 .. v7 }, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J
  :L4
  .line 321
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 322
    invoke-static { v7 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    return-void
  :L5
    move-exception v0
    move-object p0, v0
    goto :L8
  :L6
    move-exception v0
    move-object p0, v0
    goto :L10
  :L7
    move-exception v0
    move-object p0, v0
    move-object v7, v1
  :L8
    move-object v1, v2
    goto :L17
  :L9
    move-exception v0
    move-object p0, v0
    move-object v7, v1
  :L10
    move-object v1, v2
    goto :L13
  :L11
    move-exception v0
    move-object p0, v0
    move-object v7, v1
    goto :L17
  :L12
    move-exception v0
    move-object p0, v0
    move-object v7, v1
  :L13
  .line 319
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L14
  .line 321
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 322
    invoke-static { v7 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  :L15
    return-void
  :L16
    move-exception v0
    move-object p0, v0
  :L17
  .line 321
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 322
    invoke-static { v7 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 323
    throw p0
.end method

.method public static createCameraFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
  .registers 5
  .line 57
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->createMediaFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static createFilePath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 470
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->getLastSourceSuffix(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 471
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 p1, 2
  .line 474
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getRootDirFile(Landroid/content/Context;I)Ljava/io/File;
    move-result-object p0
    const-string p1, "VID_"
    goto :L2
  :L0
  .line 475
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 3
  .line 478
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getRootDirFile(Landroid/content/Context;I)Ljava/io/File;
    move-result-object p0
    const-string p1, "AUD_"
    goto :L2
  :L1
    const/4 p1, 1
  .line 482
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getRootDirFile(Landroid/content/Context;I)Ljava/io/File;
    move-result-object p0
    const-string p1, "IMG_"
  :L2
  .line 484
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L3
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L3
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static createMediaFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
  .registers 5
  .line 71
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->createOutFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method private static createOutFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
  .registers 7
  .line 85
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
  .line 87
    invoke-static { p4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
  .line 90
    const-string p4, "mounted"
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v0
    invoke-static { p4, v0 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p4
    if-eqz p4, :L0
  .line 91
    sget-object p0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;
    invoke-static { p0 }, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
  .line 92
    new-instance p4, Ljava/io/File;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "Camera"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p4, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    goto :L1
  :L0
  .line 94
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getRootDirFile(Landroid/content/Context;I)Ljava/io/File;
    move-result-object p0
  .line 95
    new-instance p4, Ljava/io/File;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p4, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L1
  .line 97
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :L4
  .line 98
    invoke-virtual { p0 }, Ljava/io/File;->mkdirs()Z
    goto :L4
  :L2
  .line 102
    new-instance p0, Ljava/io/File;
    invoke-direct { p0, p4 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 103
    invoke-virtual { p0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object p4
    invoke-static { p4 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/io/File;
    invoke-virtual { p4 }, Ljava/io/File;->exists()Z
    move-result p4
    if-nez p4, :L3
  .line 104
    invoke-virtual { p0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/io/File;->mkdirs()Z
  :L3
    move-object p4, p0
  :L4
  .line 107
    invoke-virtual { p4 }, Ljava/io/File;->exists()Z
    move-result p0
    if-nez p0, :L5
  .line 108
    invoke-virtual { p4 }, Ljava/io/File;->mkdirs()Z
  :L5
  .line 111
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    const/4 v0, 2
    if-eq p1, v0, :L10
    const/4 v0, 3
    if-eq p1, v0, :L8
  .line 120
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L6
    const-string p3, ".jpg"
  :L6
    if-eqz p0, :L7
  .line 121
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string p1, "IMG_"
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L7
  .line 122
    new-instance p0, Ljava/io/File;
    invoke-direct { p0, p4, p2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    return-object p0
  :L8
    if-eqz p0, :L9
  .line 117
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string p1, "AUD_"
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ".amr"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L9
  .line 118
    new-instance p0, Ljava/io/File;
    invoke-direct { p0, p4, p2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    return-object p0
  :L10
    if-eqz p0, :L11
  .line 114
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string p1, "VID_"
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ".mp4"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L11
  .line 115
    new-instance p0, Ljava/io/File;
    invoke-direct { p0, p4, p2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    return-object p0
.end method

.method public static deleteAllCacheDirFile(Landroid/content/Context;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 7
  .line 402
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L2
  .line 404
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L2
  .line 406
    array-length v2, v0
    move v3, v1
  :L0
    if-ge v3, v2, :L2
    aget-object v4, v0, v3
  .line 407
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :L1
  .line 408
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
  .line 414
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L5
  .line 416
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L5
  .line 418
    array-length v2, v0
    move v3, v1
  :L3
    if-ge v3, v2, :L5
    aget-object v4, v0, v3
  .line 419
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :L4
  .line 420
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
  :L4
    add-int/lit8 v3, v3, 1
    goto :L3
  :L5
  .line 426
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L8
  .line 428
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L8
  .line 430
    array-length v0, p0
  :L6
    if-ge v1, v0, :L8
    aget-object v2, p0, v1
  .line 431
    invoke-virtual { v2 }, Ljava/io/File;->isFile()Z
    move-result v3
    if-eqz v3, :L7
  .line 432
    invoke-virtual { v2 }, Ljava/io/File;->delete()Z
  :L7
    add-int/lit8 v1, v1, 1
    goto :L6
  :L8
    return-void
.end method

.method public static deleteCacheDirFile(Landroid/content/Context;I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 378
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v0
    if-ne p1, v0, :L0
  .line 379
    sget-object p1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;
    goto :L1
  :L0
    sget-object p1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
  :L1
  .line 378
    invoke-virtual { p0, p1 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L4
  .line 381
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L4
  .line 383
    array-length p1, p0
    const/4 v0, 0
  :L2
    if-ge v0, p1, :L4
    aget-object v1, p0, v0
  .line 384
    invoke-virtual { v1 }, Ljava/io/File;->isFile()Z
    move-result v2
    if-eqz v2, :L3
  .line 385
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
  :L3
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
    return-void
.end method

.method public static formatAccurateUnitFileSize(J)Ljava/lang/String;
  .registers 7
    const-wide/16 v0, 0
    cmp-long v0, p0, v0
    if-ltz v0, :L5
    const-wide/16 v0, 1000
    cmp-long v0, p0, v0
    if-gez v0, :L0
    long-to-double p0, p0
  .line 562
    const-string v0, ""
    goto :L3
  :L0
    const-wide/32 v0, 1000000
    cmp-long v0, p0, v0
    if-gez v0, :L1
    long-to-double p0, p0
    const-wide v0, 4652007308841189376L
    div-double/2addr p0, v0
  .line 565
    const-string v0, "KB"
    goto :L3
  :L1
    const-wide/32 v0, 1000000000
    cmp-long v0, p0, v0
    if-gez v0, :L2
    long-to-double p0, p0
    const-wide v0, 4696837146684686336L
    div-double/2addr p0, v0
  .line 568
    const-string v0, "MB"
    goto :L3
  :L2
    long-to-double p0, p0
    const-wide v0, 4741671816366391296L
    div-double/2addr p0, v0
  .line 571
    const-string v0, "GB"
  :L3
  .line 573
    new-instance v1, Ljava/util/Locale;
    const-string/jumbo v2, "zh"
    invoke-direct { v1, v2 }, Ljava/util/Locale;-><init>(Ljava/lang/String;)V
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const-string p1, "%.2f"
    invoke-static { v1, p1, p0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 574
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Math;->round(D)J
    move-result-wide v1
    long-to-double v1, v1
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v3
    sub-double/2addr v1, v3
    const-wide/16 v3, 0
    cmpl-double v1, v1, v3
    if-nez v1, :L4
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Math;->round(D)J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
  :L4
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L5
  .line 560
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "byteSize shouldn't be less than zero!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static formatFileSize(J)Ljava/lang/String;
  .registers 11
    const-wide/16 v0, 0
    cmp-long v0, p0, v0
    if-ltz v0, :L7
    const-wide/16 v0, 1024
    cmp-long v0, p0, v0
    const-wide/16 v1, 0
  .line 523
    const-string v3, "%.2f"
    if-gez v0, :L1
    long-to-double p0, p0
  .line 524
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { v3, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 525
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v3
  .line 526
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v5
  .line 527
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    long-to-double v7, v5
    sub-double/2addr v7, v3
    cmpl-double v0, v7, v1
    if-nez v0, :L0
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
  :L0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "B"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
    const-wide/32 v4, 1048576
    cmp-long v0, p0, v4
    if-gez v0, :L3
    long-to-double p0, p0
    const-wide/high16 v4, 16528
    div-double/2addr p0, v4
  .line 529
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { v3, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 530
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v3
  .line 531
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v5
  .line 532
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    long-to-double v7, v5
    sub-double/2addr v7, v3
    cmpl-double v0, v7, v1
    if-nez v0, :L2
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
  :L2
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "KB"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
    const-wide/32 v4, 1073741824
    cmp-long v0, p0, v4
    if-gez v0, :L5
    long-to-double p0, p0
    const-wide/high16 v4, 16688
    div-double/2addr p0, v4
  .line 534
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { v3, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 535
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v3
  .line 536
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v5
  .line 537
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    long-to-double v7, v5
    sub-double/2addr v7, v3
    cmpl-double v0, v7, v1
    if-nez v0, :L4
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
  :L4
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "MB"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L5
    long-to-double p0, p0
    const-wide/high16 v4, 16848
    div-double/2addr p0, v4
  .line 539
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { v3, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 540
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;)D
    move-result-wide v3
  .line 541
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v5
  .line 542
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    long-to-double v7, v5
    sub-double/2addr v7, v3
    cmpl-double v0, v7, v1
    if-nez v0, :L6
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
  :L6
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "GB"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
  .line 522
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "byteSize shouldn't be less than zero!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L6
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L7 .. :L8 } :L5
  .registers 13
    const/4 v0, 1
  .line 197
    new-array v3, v0, [Ljava/lang/String;
    const/4 v0, 0
    const-string v7, "_data"
    aput-object v7, v3, v0
    const/4 v8, 0
  :L0
  .line 202
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v6, 0
    move-object v2, p1
    move-object v4, p2
    move-object v5, p3
    invoke-virtual/range { v1 .. v6 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v8
    if-eqz v8, :L3
  .line 204
    invoke-interface { v8 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result p0
    if-eqz p0, :L3
  .line 205
    invoke-interface { v8, v7 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result p0
  .line 206
    invoke-interface { v8, p0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p0
  :L1
    if-eqz v8, :L2
  .line 212
    invoke-interface { v8 }, Landroid/database/Cursor;->close()V
  :L2
    return-object p0
  :L3
    if-eqz v8, :L9
  :L4
    invoke-interface { v8 }, Landroid/database/Cursor;->close()V
    goto :L9
  :L5
    move-exception v0
    move-object p0, v0
    goto :L10
  :L6
    move-exception v0
    move-object p0, v0
  :L7
  .line 209
    const-string p1, "PictureFileUtils"
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object p2
    const-string p3, "getDataColumn: _data - [%s]"
    invoke-virtual { p0 }, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p2, p3, p0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L8
    if-eqz v8, :L9
    goto :L4
  :L9
  .line 215
    const-string p0, ""
    return-object p0
  :L10
    if-eqz v8, :L11
  .line 212
    invoke-interface { v8 }, Landroid/database/Cursor;->close()V
  :L11
  .line 214
    throw p0
.end method

.method public static getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
  .registers 7
  .line 232
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
  .line 236
    invoke-static { p0, p1 }, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L6
  .line 237
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->isExternalStorageDocument(Landroid/net/Uri;)Z
    move-result v0
    const-string v2, ":"
    const/4 v3, 0
    const/4 v4, 1
    if-eqz v0, :L1
  .line 238
    invoke-static { p1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p1
  .line 239
    invoke-virtual { p1, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 240
    aget-object v0, p1, v3
  .line 242
    const-string v1, "primary"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L9
  .line 243
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v0
    const-string v1, "/"
    if-eqz v0, :L0
  .line 244
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v2, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;
    invoke-virtual { p0, v2 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    aget-object p1, p1, v4
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 246
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    aget-object p1, p1, v4
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 253
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->isDownloadsDocument(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L2
  .line 255
    invoke-static { p1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p1
  .line 256
    const-string v0, "content://downloads/public_downloads"
  .line 257
    invoke-static { v0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ValueOf;->toLong(Ljava/lang/Object;)J
    move-result-wide v2
  .line 256
    invoke-static { v0, v2, v3 }, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;
    move-result-object p1
  .line 259
    invoke-static { p0, p1, v1, v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 262
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->isMediaDocument(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L9
  .line 263
    invoke-static { p1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p1
  .line 264
    invoke-virtual { p1, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 265
    aget-object v0, p1, v3
  .line 268
    const-string v2, "image"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
  .line 269
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L5
  :L3
  .line 270
    const-string/jumbo v2, "video"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
  .line 271
    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L5
  :L4
  .line 272
    const-string v2, "audio"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 273
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
  :L5
  .line 277
    new-array v0, v4, [Ljava/lang/String;
    aget-object p1, p1, v4
    aput-object p1, v0, v3
  .line 281
    const-string p1, "_id=?"
    invoke-static { p0, v1, p1, v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L6
  .line 285
    const-string v0, "content"
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L8
  .line 288
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->isGooglePhotosUri(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L7
  .line 289
    invoke-virtual { p1 }, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
  .line 292
    invoke-static { p0, p1, v1, v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L8
  .line 295
    const-string p0, "file"
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L9
  .line 296
    invoke-virtual { p1 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L9
  .line 299
    const-string p0, ""
    return-object p0
.end method

.method private static getRootDirFile(Landroid/content/Context;I)Ljava/io/File;
  .registers 2
  .line 134
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/FileDirMap;->getFileDirPath(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object p0
  .line 135
    new-instance p1, Ljava/io/File;
    invoke-direct { p1, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object p1
.end method

.method public static getVideoThumbnailDir(Landroid/content/Context;)Ljava/lang/String;
  .registers 3
  .line 361
    const-string v0, ""
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
  .line 362
    new-instance v0, Ljava/io/File;
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    const-string v1, "VideoThumbnail"
    invoke-direct { v0, p0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 363
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result p0
    if-nez p0, :L0
  .line 364
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
  :L0
  .line 366
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isDownloadsDocument(Landroid/net/Uri;)Z
  .registers 2
  .line 161
    const-string v0, "com.android.providers.downloads.documents"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isExternalStorageDocument(Landroid/net/Uri;)Z
  .registers 2
  .line 152
    const-string v0, "com.android.externalstorage.documents"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isFileExists(Ljava/lang/String;)Z
  .registers 2
  .line 508
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isGooglePhotosUri(Landroid/net/Uri;)Z
  .registers 2
  .line 178
    const-string v0, "com.google.android.apps.photos.content"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isImageFileExists(Ljava/lang/String;)Z
  .registers 4
  .line 494
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 495
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    const/4 v2, 2
  .line 496
    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  .line 497
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 498
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    if-lez p0, :L0
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    if-lez p0, :L0
    return v1
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isMediaDocument(Landroid/net/Uri;)Z
  .registers 2
  .line 170
    const-string v0, "com.android.providers.media.documents"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static parUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
  .registers 4
  .line 449
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".luckProvider"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 452
    invoke-static { p0, v0, p1 }, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;
    move-result-object p0
    return-object p0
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
  .line 338
    new-instance v2, Ljava/io/BufferedInputStream;
    invoke-direct { v2, p0 }, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
  .line 339
    new-instance p0, Ljava/io/BufferedOutputStream;
    invoke-direct { p0, p1 }, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L2
    const/16 v1, 1024
  :L3
  .line 340
    new-array v1, v1, [B
  :L4
  .line 341
    invoke-virtual { v2, v1 }, Ljava/io/BufferedInputStream;->read([B)I
    move-result v3
    const/4 v4, -1
    if-eq v3, v4, :L5
  .line 342
    invoke-virtual { p1, v1, v0, v3 }, Ljava/io/OutputStream;->write([BII)V
    goto :L4
  :L5
  .line 344
    invoke-virtual { p1 }, Ljava/io/OutputStream;->flush()V
  :L6
  .line 350
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 351
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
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
  .line 347
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L16
  .line 350
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 351
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    return v0
  :L17
    move-exception p1
  :L18
  .line 350
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 351
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 352
    throw p1
.end method
