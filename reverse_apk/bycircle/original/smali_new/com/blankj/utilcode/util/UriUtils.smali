.class public final Lcom/blankj/utilcode/util/UriUtils;
.super Ljava/lang/Object;
.source "UriUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static copyUri2Cache(Landroid/net/Uri;)Ljava/io/File;
  .catch Ljava/io/FileNotFoundException; { :L0 .. :L1 } :L9
  .catchall { :L0 .. :L1 } :L8
  .catch Ljava/io/FileNotFoundException; { :L1 .. :L2 } :L7
  .catchall { :L1 .. :L2 } :L16
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catchall { :L10 .. :L11 } :L16
  .catch Ljava/io/IOException; { :L12 .. :L13 } :L14
  .catch Ljava/io/IOException; { :L18 .. :L19 } :L20
  .registers 8
    const-string v0, ""
  .line 320
    const-string v1, "UriUtils"
    const-string v2, "copyUri2Cache() called"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v1, 0
  :L0
  .line 323
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-virtual { v2, p0 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p0
  :L1
  .line 324
    new-instance v2, Ljava/io/File;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/app/Application;->getCacheDir()Ljava/io/File;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v5
    invoke-virtual { v4, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v3, v0 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 325
    invoke-virtual { v2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;)Z
  :L2
    if-eqz p0, :L6
  :L3
  .line 333
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L4
    return-object v2
  :L5
    move-exception p0
  .line 335
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L6
    return-object v2
  :L7
    move-exception v0
    goto :L10
  :L8
    move-exception v0
    goto :L17
  :L9
    move-exception v0
    move-object p0, v1
  :L10
  .line 328
    invoke-virtual { v0 }, Ljava/io/FileNotFoundException;->printStackTrace()V
  :L11
    if-eqz p0, :L15
  :L12
  .line 333
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L13
    goto :L15
  :L14
    move-exception p0
  .line 335
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L15
    return-object v1
  :L16
    move-exception v0
    move-object v1, p0
  :L17
    if-eqz v1, :L21
  :L18
  .line 333
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L19
    goto :L21
  :L20
    move-exception p0
  .line 335
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L21
  .line 338
    throw v0
.end method

.method public static file2Uri(Ljava/io/File;)Landroid/net/Uri;
  .registers 3
  .line 58
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isFileExists(Ljava/io/File;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 60
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".utilcode.fileprovider"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 61
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-static { v1, v0, p0 }, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;
    move-result-object p0
    return-object p0
.end method

.method private static getFileFromUri(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
  .registers 3
    const/4 v0, 0
  .line 268
    invoke-static { p0, v0, v0, p1 }, Lcom/blankj/utilcode/util/UriUtils;->getFileFromUri(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method private static getFileFromUri(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L10
  .catchall { :L3 .. :L4 } :L9
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L10
  .catchall { :L5 .. :L6 } :L9
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L10
  .catchall { :L7 .. :L8 } :L9
  .catchall { :L10 .. :L11 } :L9
  .registers 12
  .line 275
    const-string v0, "com.google.android.apps.photos.content"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 276
    invoke-virtual { p0 }, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
  .line 277
    new-instance p1, Ljava/io/File;
    invoke-virtual { p0 }, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object p1
  :L0
  .line 279
    const-string v0, "com.tencent.mtt.fileprovider"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 280
    invoke-virtual { p0 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object v0
  .line 281
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 282
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object p0
  .line 283
    new-instance p1, Ljava/io/File;
    const-string p2, "/QQBrowser"
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result p2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p3
    invoke-virtual { v0, p2, p3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p0, p2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    return-object p1
  :L1
  .line 285
    const-string v0, "com.huawei.hidisk.fileprovider"
    invoke-virtual { p0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 286
    invoke-virtual { p0 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object v0
  .line 287
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 288
    new-instance p0, Ljava/io/File;
    const-string p1, "/root"
    const-string p2, ""
    invoke-virtual { v0, p1, p2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object p0
  :L2
  .line 292
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v0, 1
    new-array v3, v0, [Ljava/lang/String;
    const/4 v0, 0
    const-string v7, "_data"
    aput-object v7, v3, v0
    const/4 v6, 0
    move-object v2, p0
    move-object v4, p1
    move-object v5, p2
    invoke-virtual/range { v1 .. v6 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    const/4 p1, 0
  .line 294
    const-string p2, "UriUtils"
    if-nez p0, :L3
  .line 295
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " parse failed(cursor is null). -> "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p2, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object p1
  :L3
  .line 299
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v0
    if-eqz v0, :L7
  .line 300
    invoke-interface { p0, v7 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -1
    if-le v0, v1, :L5
  .line 302
    new-instance v1, Ljava/io/File;
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L4
  .line 315
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object v1
  :L5
  .line 304
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " parse failed(columnIndex: "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " is wrong). -> "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L6
  .line 315
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object p1
  :L7
  .line 308
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed(moveToFirst return false). -> "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L8
  .line 315
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object p1
  :L9
    move-exception v0
    move-object p1, v0
    goto :L12
  :L10
  .line 312
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-static { p2, p3 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L11
  .line 315
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object p1
  :L12
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 316
    throw p1
.end method

.method public static res2Uri(Ljava/lang/String;)Landroid/net/Uri;
  .registers 3
  .line 48
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "android.resource://"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    return-object p0
.end method

.method public static uri2Bytes(Landroid/net/Uri;)[B
  .catch Ljava/io/FileNotFoundException; { :L0 .. :L1 } :L9
  .catchall { :L0 .. :L1 } :L8
  .catch Ljava/io/FileNotFoundException; { :L1 .. :L2 } :L7
  .catchall { :L1 .. :L2 } :L16
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catchall { :L10 .. :L11 } :L16
  .catch Ljava/io/IOException; { :L12 .. :L13 } :L14
  .catch Ljava/io/IOException; { :L18 .. :L19 } :L20
  .registers 5
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 351
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v1, p0 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p0
  :L1
  .line 352
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->inputStream2Bytes(Ljava/io/InputStream;)[B
    move-result-object v0
  :L2
    if-eqz p0, :L6
  :L3
  .line 360
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L4
    return-object v0
  :L5
    move-exception p0
  .line 362
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L6
    return-object v0
  :L7
    move-exception v1
    goto :L10
  :L8
    move-exception p0
    move-object v3, v0
    move-object v0, p0
    move-object p0, v3
    goto :L17
  :L9
    move-exception v1
    move-object p0, v0
  :L10
  .line 354
    invoke-virtual { v1 }, Ljava/io/FileNotFoundException;->printStackTrace()V
  .line 355
    const-string v1, "UriUtils"
    const-string/jumbo v2, "uri to bytes failed."
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L11
    if-eqz p0, :L15
  :L12
  .line 360
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L13
    goto :L15
  :L14
    move-exception p0
  .line 362
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L15
    return-object v0
  :L16
    move-exception v0
  :L17
    if-eqz p0, :L21
  :L18
  .line 360
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L19
    goto :L21
  :L20
    move-exception p0
  .line 362
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L21
  .line 365
    throw v0
.end method

.method public static uri2File(Landroid/net/Uri;)Ljava/io/File;
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 75
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UriUtils;->uri2FileReal(Landroid/net/Uri;)Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L1
    return-object v0
  :L1
  .line 77
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UriUtils;->copyUri2Cache(Landroid/net/Uri;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static uri2FileNoCacheCopy(Landroid/net/Uri;)Ljava/io/File;
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 88
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UriUtils;->uri2FileReal(Landroid/net/Uri;)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method private static uri2FileReal(Landroid/net/Uri;)Ljava/io/File;
  .catch Ljava/lang/Exception; { :L14 .. :L15 } :L23
  .catch Ljava/lang/Exception; { :L16 .. :L20 } :L22
  .catch Ljava/lang/Exception; { :L29 .. :L30 } :L36
  .catch Ljava/lang/Exception; { :L32 .. :L33 } :L34
  .registers 20
    move-object/from16 v1, p0
  .line 98
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "UriUtils"
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 99
    invoke-virtual { v1 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v0
  .line 100
    invoke-virtual { v1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v3
  .line 101
    invoke-virtual { v1 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object v4
    const/4 v5, 2
  .line 102
    const-string v6, "/"
    const/4 v7, 0
    const/4 v8, 1
    const/4 v9, 0
    if-eqz v4, :L9
  .line 103
    new-array v10, v5, [Ljava/lang/String;
    const-string v11, "/external/"
    aput-object v11, v10, v9
    const-string v11, "/external_path/"
    aput-object v11, v10, v8
    move v11, v9
  :L0
  .line 105
    const-string v12, " -> "
    if-ge v11, v5, :L3
    aget-object v13, v10, v11
  .line 106
    invoke-virtual { v4, v13 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v14
    if-eqz v14, :L1
  .line 107
    new-instance v14, Ljava/io/File;
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v16
    move/from16 v17, v5
    invoke-virtual/range { v16 .. v16 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
  .line 108
    invoke-virtual { v4, v13, v6 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v15
    invoke-virtual { v5, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v14, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 109
    invoke-virtual { v14 }, Ljava/io/File;->exists()Z
    move-result v5
    if-eqz v5, :L2
  .line 110
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v14
  :L1
    move/from16 v17, v5
  :L2
    add-int/lit8 v11, v11, 1
    move/from16 v5, v17
    goto :L0
  :L3
    move/from16 v17, v5
  .line 116
    const-string v5, "/files_path/"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L4
  .line 117
    new-instance v10, Ljava/io/File;
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v13
    invoke-virtual { v13 }, Landroid/app/Application;->getFilesDir()Ljava/io/File;
    move-result-object v13
    invoke-virtual { v13 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v11, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
  .line 118
    invoke-virtual { v4, v5, v6 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v11, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v10, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    goto/16 :L8
  :L4
  .line 119
    const-string v5, "/cache_path/"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L5
  .line 120
    new-instance v10, Ljava/io/File;
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v13
    invoke-virtual { v13 }, Landroid/app/Application;->getCacheDir()Ljava/io/File;
    move-result-object v13
    invoke-virtual { v13 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v11, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
  .line 121
    invoke-virtual { v4, v5, v6 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v11, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v10, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    goto :L8
  :L5
  .line 122
    const-string v5, "/external_files_path/"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L6
  .line 123
    new-instance v10, Ljava/io/File;
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v13
    invoke-virtual { v13, v7 }, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v13
    invoke-virtual { v13 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v11, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
  .line 124
    invoke-virtual { v4, v5, v6 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v11, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v10, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    goto :L8
  :L6
  .line 125
    const-string v5, "/external_cache_path/"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L7
  .line 126
    new-instance v10, Ljava/io/File;
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v13
    invoke-virtual { v13 }, Landroid/app/Application;->getExternalCacheDir()Ljava/io/File;
    move-result-object v13
    invoke-virtual { v13 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v11, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
  .line 127
    invoke-virtual { v4, v5, v6 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v11, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v10, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    goto :L8
  :L7
    move-object v10, v7
  :L8
    if-eqz v10, :L10
  .line 129
    invoke-virtual { v10 }, Ljava/io/File;->exists()Z
    move-result v5
    if-eqz v5, :L10
  .line 130
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v10
  :L9
    move/from16 v17, v5
  :L10
  .line 134
    const-string v5, "file"
    invoke-virtual { v5, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L12
    if-eqz v4, :L11
  .line 135
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, v4 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object v0
  :L11
  .line 136
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> 0"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v7
  :L12
  .line 140
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v4
    invoke-static { v4, v1 }, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z
    move-result v4
    const-string v5, "content"
    if-eqz v4, :L45
  .line 141
    const-string v4, "com.android.externalstorage.documents"
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    const-string v10, ":"
    if-eqz v4, :L26
  .line 142
    invoke-static { v1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 143
    invoke-virtual { v0, v10 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  .line 144
    aget-object v3, v0, v9
  .line 145
    const-string v4, "primary"
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L13
  .line 146
    new-instance v1, Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget-object v0, v0, v8
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object v1
  :L13
  .line 150
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v4
    const-string v5, "storage"
    invoke-virtual { v4, v5 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/os/storage/StorageManager;
  :L14
  .line 152
    const-string v5, "android.os.storage.StorageVolume"
    invoke-static { v5 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v5
  .line 153
    invoke-virtual { v4 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v10
    const-string v11, "getVolumeList"
    new-array v12, v9, [Ljava/lang/Class;
    invoke-virtual { v10, v11, v12 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v10
  .line 154
    const-string v11, "getUuid"
    new-array v12, v9, [Ljava/lang/Class;
    invoke-virtual { v5, v11, v12 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v11
  .line 155
    const-string v12, "getState"
    new-array v13, v9, [Ljava/lang/Class;
    invoke-virtual { v5, v12, v13 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v12
  .line 156
    const-string v13, "getPath"
    new-array v14, v9, [Ljava/lang/Class;
    invoke-virtual { v5, v13, v14 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v13
  .line 157
    const-string v14, "isPrimary"
    new-array v15, v9, [Ljava/lang/Class;
    invoke-virtual { v5, v14, v15 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v14
  .line 158
    const-string v15, "isEmulated"
  :L15
    move-object/from16 v16, v7
  :L16
    new-array v7, v9, [Ljava/lang/Class;
    invoke-virtual { v5, v15, v7 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v5
  .line 160
    new-array v7, v9, [Ljava/lang/Object;
    invoke-virtual { v10, v4, v7 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
  .line 162
    invoke-static { v4 }, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I
    move-result v7
    move v10, v9
  :L17
    if-ge v10, v7, :L25
  .line 164
    invoke-static { v4, v10 }, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;
    move-result-object v15
    move/from16 v18, v8
  .line 167
    const-string v8, "mounted"
    move-object/from16 v17, v0
    new-array v0, v9, [Ljava/lang/Object;
    invoke-virtual { v12, v15, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v8, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L18
    const-string v0, "mounted_ro"
    new-array v8, v9, [Ljava/lang/Object;
  .line 168
    invoke-virtual { v12, v15, v8 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    invoke-virtual { v0, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L21
  :L18
  .line 174
    new-array v0, v9, [Ljava/lang/Object;
    invoke-virtual { v14, v15, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L19
    new-array v0, v9, [Ljava/lang/Object;
  .line 175
    invoke-virtual { v5, v15, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L19
    goto :L21
  :L19
  .line 179
    new-array v0, v9, [Ljava/lang/Object;
    invoke-virtual { v11, v15, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-eqz v0, :L21
  .line 181
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L21
  .line 182
    new-instance v0, Ljava/io/File;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    new-array v4, v9, [Ljava/lang/Object;
    invoke-virtual { v13, v15, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    aget-object v4, v17, v18
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v0, v3 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L20
    return-object v0
  :L21
    add-int/lit8 v10, v10, 1
    move-object/from16 v0, v17
    move/from16 v8, v18
    goto :L17
  :L22
    move-exception v0
    goto :L24
  :L23
    move-exception v0
    move-object/from16 v16, v7
  :L24
  .line 186
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " parse failed. "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v0 }, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " -> 1_0"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L25
  .line 189
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> 1_0"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v16
  :L26
    move-object/from16 v16, v7
    move/from16 v18, v8
  .line 192
    const-string v4, "com.android.providers.downloads.documents"
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L37
  .line 193
    invoke-static { v1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 194
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L27
  .line 195
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed(id is null). -> 1_1"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v16
  :L27
  .line 198
    const-string v3, "raw:"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L28
  .line 199
    new-instance v1, Ljava/io/File;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object v1
  :L28
  .line 200
    const-string v3, "msf:"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L29
  .line 201
    invoke-virtual { v0, v10 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    aget-object v0, v0, v18
  :L29
  .line 206
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v3
  :L30
    const/4 v0, 3
  .line 211
    new-array v5, v0, [Ljava/lang/String;
    const-string v6, "content://downloads/public_downloads"
    aput-object v6, v5, v9
    const-string v6, "content://downloads/all_downloads"
    aput-object v6, v5, v18
    const-string v6, "content://downloads/my_downloads"
    aput-object v6, v5, v17
  :L31
    if-ge v9, v0, :L35
  .line 217
    aget-object v6, v5, v9
  .line 218
    invoke-static { v6 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v6
    invoke-static { v6, v3, v4 }, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;
    move-result-object v6
  :L32
  .line 220
    const-string v7, "1_1"
    invoke-static { v6, v7 }, Lcom/blankj/utilcode/util/UriUtils;->getFileFromUri(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
    move-result-object v6
  :L33
    if-eqz v6, :L34
    return-object v6
  :L34
    add-int/lit8 v9, v9, 1
    goto :L31
  :L35
  .line 228
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> 1_1"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L36
    return-object v16
  :L37
  .line 231
    const-string v4, "com.android.providers.media.documents"
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L43
  .line 232
    invoke-static { v1 }, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 233
    invoke-virtual { v0, v10 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  .line 234
    aget-object v3, v0, v9
  .line 236
    const-string v4, "image"
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L39
  .line 237
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
  :L38
    move/from16 v2, v18
    goto :L41
  :L39
  .line 238
    const-string/jumbo v4, "video"
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L40
  .line 239
    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L38
  :L40
  .line 240
    const-string v4, "audio"
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L42
  .line 241
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L38
  :L41
  .line 247
    new-array v3, v2, [Ljava/lang/String;
    aget-object v0, v0, v2
    aput-object v0, v3, v9
  .line 248
    const-string v0, "_id=?"
    const-string v2, "1_2"
    invoke-static { v1, v0, v3, v2 }, Lcom/blankj/utilcode/util/UriUtils;->getFileFromUri(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    return-object v0
  :L42
  .line 243
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> 1_2"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v16
  :L43
  .line 250
    invoke-virtual { v5, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L44
  .line 251
    const-string v0, "1_3"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/UriUtils;->getFileFromUri(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    return-object v0
  :L44
  .line 254
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> 1_4"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v16
  :L45
    move-object/from16 v16, v7
  .line 258
    invoke-virtual { v5, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L46
  .line 259
    const-string v0, "2"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/UriUtils;->getFileFromUri(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    return-object v0
  :L46
  .line 262
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " parse failed. -> 3"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-object v16
.end method
