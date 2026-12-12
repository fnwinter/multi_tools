.class public final Lcom/blankj/utilcode/util/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;
  }
.end annotation

.field private final static LINE_SEP:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 39
    const-string v0, "line.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/FileUtils;->LINE_SEP:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 42
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static copy(Ljava/io/File;Ljava/io/File;)Z
  .registers 3
    const/4 v0, 0
  .line 288
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileUtils;->copy(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static copy(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 4
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 303
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :L1
  .line 304
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->copyDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
  :L1
  .line 306
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static copy(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 3
  .line 262
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    const/4 v0, 0
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileUtils;->copy(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static copy(Ljava/lang/String;Ljava/lang/String;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 3
  .line 276
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->copy(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method private static copyDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 4
    const/4 v0, 0
  .line 320
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileUtils;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
    move-result p0
    return p0
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 4
    const/4 v0, 0
  .line 334
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileUtils;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
    move-result p0
    return p0
.end method

.method private static copyOrMoveDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
  .registers 12
    const/4 v0, 0
    if-eqz p0, :L10
    if-nez p1, :L0
    goto/16 :L10
  :L0
  .line 427
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 428
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 429
    invoke-virtual { v2, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
    return v0
  :L1
  .line 430
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L10
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-nez v1, :L2
    goto :L10
  :L2
  .line 431
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->createOrExistsDir(Ljava/io/File;)Z
    move-result p1
    if-nez p1, :L3
    return v0
  :L3
  .line 432
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p1
    if-eqz p1, :L7
  .line 433
    array-length v1, p1
    if-lez v1, :L7
  .line 434
    array-length v1, p1
    move v3, v0
  :L4
    if-ge v3, v1, :L7
    aget-object v4, p1, v3
  .line 435
    new-instance v5, Ljava/io/File;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v4 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-direct { v5, v6 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 436
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v6
    if-eqz v6, :L5
  .line 437
    invoke-static { v4, v5, p2, p3 }, Lcom/blankj/utilcode/util/FileUtils;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
    move-result v4
    if-nez v4, :L6
    return v0
  :L5
  .line 438
    invoke-virtual { v4 }, Ljava/io/File;->isDirectory()Z
    move-result v6
    if-eqz v6, :L6
  .line 439
    invoke-static { v4, v5, p2, p3 }, Lcom/blankj/utilcode/util/FileUtils;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
    move-result v4
    if-nez v4, :L6
    return v0
  :L6
    add-int/lit8 v3, v3, 1
    goto :L4
  :L7
    if-eqz p3, :L9
  .line 443
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteDir(Ljava/io/File;)Z
    move-result p0
    if-eqz p0, :L8
    goto :L9
  :L8
    return v0
  :L9
    const/4 p0, 1
    return p0
  :L10
    return v0
.end method

.method private static copyOrMoveFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
  .catch Ljava/io/FileNotFoundException; { :L6 .. :L7 } :L10
  .registers 7
    const/4 v0, 0
    if-eqz p0, :L11
    if-nez p1, :L0
    goto :L11
  :L0
  .line 452
    invoke-virtual { p0, p1 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    return v0
  :L1
  .line 454
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L11
    invoke-virtual { p0 }, Ljava/io/File;->isFile()Z
    move-result v1
    if-nez v1, :L2
    goto :L11
  :L2
  .line 455
    invoke-virtual { p1 }, Ljava/io/File;->exists()Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L5
    if-eqz p2, :L4
  .line 456
    invoke-interface { p2, p0, p1 }, Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;->onReplace(Ljava/io/File;Ljava/io/File;)Z
    move-result p2
    if-eqz p2, :L3
    goto :L4
  :L3
    return v2
  :L4
  .line 457
    invoke-virtual { p1 }, Ljava/io/File;->delete()Z
    move-result p2
    if-nez p2, :L5
    return v0
  :L5
  .line 464
    invoke-virtual { p1 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/FileUtils;->createOrExistsDir(Ljava/io/File;)Z
    move-result p2
    if-nez p2, :L6
    return v0
  :L6
  .line 466
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/io/FileInputStream;
    invoke-direct { p2, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static { p1, p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;)Z
    move-result p1
    if-eqz p1, :L9
    if-eqz p3, :L8
  .line 467
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteFile(Ljava/io/File;)Z
    move-result p0
  :L7
    if-eqz p0, :L9
  :L8
    return v2
  :L9
    return v0
  :L10
    move-exception p0
  .line 469
    invoke-virtual { p0 }, Ljava/io/FileNotFoundException;->printStackTrace()V
  :L11
    return v0
.end method

.method public static createFileByDeleteOldFile(Ljava/io/File;)Z
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .registers 3
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 243
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { p0 }, Ljava/io/File;->delete()Z
    move-result v1
    if-nez v1, :L1
    return v0
  :L1
  .line 244
    invoke-virtual { p0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/FileUtils;->createOrExistsDir(Ljava/io/File;)Z
    move-result v1
    if-nez v1, :L2
    return v0
  :L2
  .line 246
    invoke-virtual { p0 }, Ljava/io/File;->createNewFile()Z
    move-result p0
  :L3
    return p0
  :L4
    move-exception p0
  .line 248
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return v0
.end method

.method public static createFileByDeleteOldFile(Ljava/lang/String;)Z
  .registers 1
  .line 231
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->createFileByDeleteOldFile(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static createOrExistsDir(Ljava/io/File;)Z
  .registers 2
    if-eqz p0, :L2
  .line 193
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result p0
    if-eqz p0, :L2
    goto :L1
  :L0
    invoke-virtual { p0 }, Ljava/io/File;->mkdirs()Z
    move-result p0
    if-eqz p0, :L2
  :L1
    const/4 p0, 1
    return p0
  :L2
    const/4 p0, 0
    return p0
.end method

.method public static createOrExistsDir(Ljava/lang/String;)Z
  .registers 1
  .line 183
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->createOrExistsDir(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static createOrExistsFile(Ljava/io/File;)Z
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .registers 3
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 214
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { p0 }, Ljava/io/File;->isFile()Z
    move-result p0
    return p0
  :L1
  .line 215
    invoke-virtual { p0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/FileUtils;->createOrExistsDir(Ljava/io/File;)Z
    move-result v1
    if-nez v1, :L2
    return v0
  :L2
  .line 217
    invoke-virtual { p0 }, Ljava/io/File;->createNewFile()Z
    move-result p0
  :L3
    return p0
  :L4
    move-exception p0
  .line 219
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return v0
.end method

.method public static createOrExistsFile(Ljava/lang/String;)Z
  .registers 1
  .line 203
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->createOrExistsFile(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static delete(Ljava/io/File;)Z
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 492
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :L1
  .line 493
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteDir(Ljava/io/File;)Z
    move-result p0
    return p0
  :L1
  .line 495
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteFile(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static delete(Ljava/lang/String;)Z
  .registers 1
  .line 481
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->delete(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static deleteAllInDir(Ljava/io/File;)Z
  .registers 2
  .line 550
    new-instance v0, Lcom/blankj/utilcode/util/FileUtils$1;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/FileUtils$1;-><init>()V
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;)Z
    move-result p0
    return p0
.end method

.method public static deleteAllInDir(Ljava/lang/String;)Z
  .registers 1
  .line 540
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteAllInDir(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method private static deleteDir(Ljava/io/File;)Z
  .registers 7
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 507
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :L1
    const/4 p0, 1
    return p0
  :L1
  .line 509
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-nez v1, :L2
    return v0
  :L2
  .line 510
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :L6
  .line 511
    array-length v2, v1
    if-lez v2, :L6
  .line 512
    array-length v2, v1
    move v3, v0
  :L3
    if-ge v3, v2, :L6
    aget-object v4, v1, v3
  .line 513
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :L4
  .line 514
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
    move-result v4
    if-nez v4, :L5
    return v0
  :L4
  .line 515
    invoke-virtual { v4 }, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-eqz v5, :L5
  .line 516
    invoke-static { v4 }, Lcom/blankj/utilcode/util/FileUtils;->deleteDir(Ljava/io/File;)Z
    move-result v4
    if-nez v4, :L5
    return v0
  :L5
    add-int/lit8 v3, v3, 1
    goto :L3
  :L6
  .line 520
    invoke-virtual { p0 }, Ljava/io/File;->delete()Z
    move-result p0
    return p0
.end method

.method private static deleteFile(Ljava/io/File;)Z
  .registers 2
    if-eqz p0, :L1
  .line 530
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Ljava/io/File;->isFile()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Ljava/io/File;->delete()Z
    move-result p0
    if-eqz p0, :L1
  :L0
    const/4 p0, 1
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method public static deleteFilesInDir(Ljava/io/File;)Z
  .registers 2
  .line 575
    new-instance v0, Lcom/blankj/utilcode/util/FileUtils$2;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/FileUtils$2;-><init>()V
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;)Z
    move-result p0
    return p0
.end method

.method public static deleteFilesInDir(Ljava/lang/String;)Z
  .registers 1
  .line 565
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteFilesInDir(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static deleteFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;)Z
  .registers 8
    const/4 v0, 0
    if-eqz p0, :L7
    if-nez p1, :L0
    goto :L7
  :L0
  .line 605
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    const/4 v2, 1
    if-nez v1, :L1
    return v2
  :L1
  .line 607
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-nez v1, :L2
    return v0
  :L2
  .line 608
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L6
  .line 609
    array-length v1, p0
    if-eqz v1, :L6
  .line 610
    array-length v1, p0
    move v3, v0
  :L3
    if-ge v3, v1, :L6
    aget-object v4, p0, v3
  .line 611
    invoke-interface { p1, v4 }, Ljava/io/FileFilter;->accept(Ljava/io/File;)Z
    move-result v5
    if-eqz v5, :L5
  .line 612
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :L4
  .line 613
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
    move-result v4
    if-nez v4, :L5
    return v0
  :L4
  .line 614
    invoke-virtual { v4 }, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-eqz v5, :L5
  .line 615
    invoke-static { v4 }, Lcom/blankj/utilcode/util/FileUtils;->deleteDir(Ljava/io/File;)Z
    move-result v4
    if-nez v4, :L5
    return v0
  :L5
    add-int/lit8 v3, v3, 1
    goto :L3
  :L6
    return v2
  :L7
    return v0
.end method

.method public static deleteFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FileFilter;)Z
  .registers 2
  .line 592
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileUtils;->deleteFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;)Z
    move-result p0
    return p0
.end method

.method private static getDirLength(Ljava/io/File;)J
  .registers 7
  .line 1171
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isDir(Ljava/io/File;)Z
    move-result v0
    const-wide/16 v1, 0
    if-nez v0, :L0
    return-wide v1
  :L0
  .line 1173
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L4
  .line 1174
    array-length v0, p0
    if-lez v0, :L4
  .line 1175
    array-length v0, p0
    const/4 v3, 0
  :L1
    if-ge v3, v0, :L4
    aget-object v4, p0, v3
  .line 1176
    invoke-virtual { v4 }, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-eqz v5, :L2
  .line 1177
    invoke-static { v4 }, Lcom/blankj/utilcode/util/FileUtils;->getDirLength(Ljava/io/File;)J
    move-result-wide v4
    goto :L3
  :L2
  .line 1179
    invoke-virtual { v4 }, Ljava/io/File;->length()J
    move-result-wide v4
  :L3
    add-long/2addr v1, v4
    add-int/lit8 v3, v3, 1
    goto :L1
  :L4
    return-wide v1
.end method

.method public static getDirName(Ljava/io/File;)Ljava/lang/String;
  .registers 1
    if-nez p0, :L0
  .line 1292
    const-string p0, ""
    return-object p0
  :L0
  .line 1293
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getDirName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getDirName(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 1303
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 1304
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v2, -1
    if-ne v0, v2, :L1
    return-object v1
  :L1
    add-int/lit8 v0, v0, 1
    const/4 v1, 0
  .line 1305
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getDirSize(Ljava/io/File;)Ljava/lang/String;
  .registers 5
  .line 1125
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getDirLength(Ljava/io/File;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long p0, v0, v2
    if-nez p0, :L0
  .line 1126
    const-string p0, ""
    return-object p0
  :L0
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->byte2FitMemorySize(J)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileByPath(Ljava/lang/String;)Ljava/io/File;
  .registers 2
  .line 52
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object v0
.end method

.method public static getFileCharsetSimple(Ljava/io/File;)Ljava/lang/String;
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L11
  .catchall { :L2 .. :L3 } :L10
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L9
  .catchall { :L3 .. :L4 } :L8
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catchall { :L12 .. :L13 } :L10
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .catch Ljava/io/IOException; { :L22 .. :L23 } :L24
  .registers 4
    if-nez p0, :L0
  .line 903
    const-string p0, ""
    return-object p0
  :L0
  .line 904
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isUtf8(Ljava/io/File;)Z
    move-result v0
    if-eqz v0, :L1
    const-string p0, "UTF-8"
    return-object p0
  :L1
    const/4 v0, 0
  :L2
  .line 908
    new-instance v1, Ljava/io/BufferedInputStream;
    new-instance v2, Ljava/io/FileInputStream;
    invoke-direct { v2, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v1, v2 }, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
  :L3
  .line 909
    invoke-virtual { v1 }, Ljava/io/InputStream;->read()I
    move-result p0
    shl-int/lit8 p0, p0, 8
    invoke-virtual { v1 }, Ljava/io/InputStream;->read()I
    move-result v0
  :L4
    add-int/2addr p0, v0
  :L5
  .line 915
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L6
    goto :L18
  :L7
    move-exception v0
  .line 918
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
    goto :L18
  :L8
    move-exception p0
    move-object v0, v1
    goto :L21
  :L9
    move-exception p0
    move-object v0, v1
    goto :L12
  :L10
    move-exception p0
    goto :L21
  :L11
    move-exception p0
  :L12
  .line 911
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    if-eqz v0, :L17
  :L14
  .line 915
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L15
    goto :L17
  :L16
    move-exception p0
  .line 918
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    const/4 p0, 0
  :L18
    const v0, 65279
    if-eq p0, v0, :L20
    const v0, 65534
    if-eq p0, v0, :L19
  .line 927
    const-string p0, "GBK"
    return-object p0
  :L19
  .line 923
    const-string p0, "Unicode"
    return-object p0
  :L20
  .line 925
    const-string p0, "UTF-16BE"
    return-object p0
  :L21
    if-eqz v0, :L25
  :L22
  .line 915
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L23
    goto :L25
  :L24
    move-exception v0
  .line 918
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L25
  .line 920
    throw p0
.end method

.method public static getFileCharsetSimple(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 893
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileCharsetSimple(Ljava/io/File;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileExtension(Ljava/io/File;)Ljava/lang/String;
  .registers 1
    if-nez p0, :L0
  .line 1368
    const-string p0, ""
    return-object p0
  :L0
  .line 1369
    invoke-virtual { p0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileExtension(Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 1379
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
    const/16 v0, 46
  .line 1380
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(I)I
    move-result v0
  .line 1381
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { p0, v2 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v2
    const/4 v3, -1
    if-eq v0, v3, :L2
    if-lt v2, v0, :L1
    goto :L2
  :L1
    add-int/lit8 v0, v0, 1
  .line 1383
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    return-object v1
.end method

.method public static getFileLastModified(Ljava/io/File;)J
  .registers 3
    if-nez p0, :L0
    const-wide/16 v0, -1
    return-wide v0
  :L0
  .line 883
    invoke-virtual { p0 }, Ljava/io/File;->lastModified()J
    move-result-wide v0
    return-wide v0
.end method

.method public static getFileLastModified(Ljava/lang/String;)J
  .registers 3
  .line 872
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileLastModified(Ljava/io/File;)J
    move-result-wide v0
    return-wide v0
.end method

.method private static getFileLength(Ljava/io/File;)J
  .registers 3
  .line 1217
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isFile(Ljava/io/File;)Z
    move-result v0
    if-nez v0, :L0
    const-wide/16 v0, -1
    return-wide v0
  :L0
  .line 1218
    invoke-virtual { p0 }, Ljava/io/File;->length()J
    move-result-wide v0
    return-wide v0
.end method

.method public static getFileLength(Ljava/lang/String;)J
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L3
  .registers 4
  .line 1193
    const-string v0, "[a-zA-z]+://[^\\s]*"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L4
  :L0
  .line 1196
    new-instance v0, Ljava/net/URL;
    invoke-direct { v0, p0 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;
  .line 1197
    const-string v1, "Accept-Encoding"
    const-string v2, "identity"
    invoke-virtual { v0, v1, v2 }, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1198
    invoke-virtual { v0 }, Ljavax/net/ssl/HttpsURLConnection;->connect()V
  .line 1199
    invoke-virtual { v0 }, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I
    move-result v1
    const/16 v2, 200
    if-ne v1, v2, :L2
  .line 1200
    invoke-virtual { v0 }, Ljavax/net/ssl/HttpsURLConnection;->getContentLength()I
    move-result p0
  :L1
    int-to-long v0, p0
    return-wide v0
  :L2
    const-wide/16 v0, -1
    return-wide v0
  :L3
    move-exception v0
  .line 1204
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L4
  .line 1207
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileLength(Ljava/io/File;)J
    move-result-wide v0
    return-wide v0
.end method

.method public static getFileLines(Ljava/io/File;)I
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L16
  .catchall { :L0 .. :L1 } :L15
  .catch Ljava/io/IOException; { :L2 .. :L8 } :L14
  .catchall { :L2 .. :L8 } :L13
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L12
  .catchall { :L17 .. :L18 } :L15
  .catch Ljava/io/IOException; { :L19 .. :L20 } :L12
  .catch Ljava/io/IOException; { :L22 .. :L23 } :L24
  .registers 10
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 1064
    new-instance v2, Ljava/io/BufferedInputStream;
    new-instance v3, Ljava/io/FileInputStream;
    invoke-direct { v3, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v2, v3 }, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
    const/16 p0, 1024
  :L2
  .line 1065
    new-array v1, p0, [B
  .line 1067
    sget-object v3, Lcom/blankj/utilcode/util/FileUtils;->LINE_SEP:Ljava/lang/String;
    const-string v4, "\n"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v3
    const/4 v4, -1
    const/4 v5, 0
    if-eqz v3, :L6
  :L3
  .line 1068
    invoke-virtual { v2, v1, v5, p0 }, Ljava/io/InputStream;->read([BII)I
    move-result v3
    if-eq v3, v4, :L10
    move v6, v5
  :L4
    if-ge v6, v3, :L3
  .line 1070
    aget-byte v7, v1, v6
    const/16 v8, 10
    if-ne v7, v8, :L5
    add-int/lit8 v0, v0, 1
  :L5
    add-int/lit8 v6, v6, 1
    goto :L4
  :L6
  .line 1074
    invoke-virtual { v2, v1, v5, p0 }, Ljava/io/InputStream;->read([BII)I
    move-result v3
    if-eq v3, v4, :L10
    move v6, v5
  :L7
    if-ge v6, v3, :L6
  .line 1076
    aget-byte v7, v1, v6
  :L8
    const/16 v8, 13
    if-ne v7, v8, :L9
    add-int/lit8 v0, v0, 1
  :L9
    add-int/lit8 v6, v6, 1
    goto :L7
  :L10
  .line 1085
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L11
    goto :L20
  :L12
    move-exception p0
  .line 1088
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    goto :L20
  :L13
    move-exception p0
    move-object v1, v2
    goto :L21
  :L14
    move-exception p0
    move-object v1, v2
    goto :L17
  :L15
    move-exception p0
    goto :L21
  :L16
    move-exception p0
  :L17
  .line 1081
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L18
    if-eqz v1, :L20
  :L19
  .line 1085
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L20
    return v0
  :L21
    if-eqz v1, :L25
  :L22
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L23
    goto :L25
  :L24
    move-exception v0
  .line 1088
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L25
  .line 1090
    throw p0
.end method

.method public static getFileLines(Ljava/lang/String;)I
  .registers 1
  .line 1051
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileLines(Ljava/io/File;)I
    move-result p0
    return p0
.end method

.method public static getFileMD5(Ljava/io/File;)[B
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L11
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L10
  .catchall { :L0 .. :L1 } :L9
  .catch Ljava/security/NoSuchAlgorithmException; { :L2 .. :L4 } :L8
  .catch Ljava/io/IOException; { :L2 .. :L4 } :L7
  .catchall { :L2 .. :L4 } :L19
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catchall { :L13 .. :L14 } :L19
  .catch Ljava/io/IOException; { :L15 .. :L16 } :L17
  .catch Ljava/io/IOException; { :L21 .. :L22 } :L23
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 1262
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct { v1, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  .line 1263
    const-string p0, "MD5"
    invoke-static { p0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object p0
  .line 1264
    new-instance v2, Ljava/security/DigestInputStream;
    invoke-direct { v2, v1, p0 }, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V
  :L1
    const/high16 p0, 4
  :L2
  .line 1265
    new-array p0, p0, [B
  :L3
  .line 1267
    invoke-virtual { v2, p0 }, Ljava/security/DigestInputStream;->read([B)I
    move-result v1
    if-gtz v1, :L3
  .line 1269
    invoke-virtual { v2 }, Ljava/security/DigestInputStream;->getMessageDigest()Ljava/security/MessageDigest;
    move-result-object p0
  .line 1270
    invoke-virtual { p0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object p0
  :L4
  .line 1276
    invoke-virtual { v2 }, Ljava/security/DigestInputStream;->close()V
  :L5
    return-object p0
  :L6
    move-exception v0
  .line 1279
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
    return-object p0
  :L7
    move-exception p0
    goto :L13
  :L8
    move-exception p0
    goto :L13
  :L9
    move-exception p0
    goto :L20
  :L10
    move-exception p0
    goto :L12
  :L11
    move-exception p0
  :L12
    move-object v2, v0
  :L13
  .line 1272
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L14
    if-eqz v2, :L18
  :L15
  .line 1276
    invoke-virtual { v2 }, Ljava/security/DigestInputStream;->close()V
  :L16
    goto :L18
  :L17
    move-exception p0
  .line 1279
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L18
    return-object v0
  :L19
    move-exception p0
    move-object v0, v2
  :L20
    if-eqz v0, :L24
  :L21
  .line 1276
    invoke-virtual { v0 }, Ljava/security/DigestInputStream;->close()V
  :L22
    goto :L24
  :L23
    move-exception v0
  .line 1279
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L24
  .line 1281
    throw p0
.end method

.method public static getFileMD5(Ljava/lang/String;)[B
  .registers 1
  .line 1249
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileMD5(Ljava/io/File;)[B
    move-result-object p0
    return-object p0
.end method

.method public static getFileMD5ToString(Ljava/io/File;)Ljava/lang/String;
  .registers 1
  .line 1239
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileMD5(Ljava/io/File;)[B
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->bytes2HexString([B)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileMD5ToString(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 1228
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    move-object p0, v0
  :L1
  .line 1229
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileMD5ToString(Ljava/io/File;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileName(Ljava/io/File;)Ljava/lang/String;
  .registers 1
    if-nez p0, :L0
  .line 1315
    const-string p0, ""
    return-object p0
  :L0
  .line 1316
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileName(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 1326
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const-string p0, ""
    return-object p0
  :L0
  .line 1327
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L1
    return-object p0
  :L1
    add-int/lit8 v0, v0, 1
  .line 1328
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;
  .registers 1
    if-nez p0, :L0
  .line 1338
    const-string p0, ""
    return-object p0
  :L0
  .line 1339
    invoke-virtual { p0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 1349
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const-string p0, ""
    return-object p0
  :L0
    const/16 v0, 46
  .line 1350
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(I)I
    move-result v0
  .line 1351
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { p0, v1 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v1
    const/4 v2, -1
    if-ne v1, v2, :L2
    if-ne v0, v2, :L1
    return-object p0
  :L1
    const/4 v1, 0
  .line 1353
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    if-eq v0, v2, :L4
    if-le v1, v0, :L3
    goto :L4
  :L3
    add-int/lit8 v1, v1, 1
  .line 1358
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L4
    add-int/lit8 v1, v1, 1
  .line 1356
    invoke-virtual { p0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getFileSize(Ljava/io/File;)Ljava/lang/String;
  .registers 5
  .line 1136
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileLength(Ljava/io/File;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long p0, v0, v2
    if-nez p0, :L0
  .line 1137
    const-string p0, ""
    return-object p0
  :L0
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->byte2FitMemorySize(J)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getFsAvailableSize(Ljava/lang/String;)J
  .registers 6
  .line 1435
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const-wide/16 v0, 0
    return-wide v0
  :L0
  .line 1436
    new-instance v0, Landroid/os/StatFs;
    invoke-direct { v0, p0 }, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V
  .line 1440
    invoke-virtual { v0 }, Landroid/os/StatFs;->getBlockSizeLong()J
    move-result-wide v1
  .line 1441
    invoke-virtual { v0 }, Landroid/os/StatFs;->getAvailableBlocksLong()J
    move-result-wide v3
    mul-long/2addr v1, v3
    return-wide v1
.end method

.method public static getFsTotalSize(Ljava/lang/String;)J
  .registers 6
  .line 1414
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const-wide/16 v0, 0
    return-wide v0
  :L0
  .line 1415
    new-instance v0, Landroid/os/StatFs;
    invoke-direct { v0, p0 }, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V
  .line 1419
    invoke-virtual { v0 }, Landroid/os/StatFs;->getBlockSizeLong()J
    move-result-wide v1
  .line 1420
    invoke-virtual { v0 }, Landroid/os/StatFs;->getBlockCountLong()J
    move-result-wide v3
    mul-long/2addr v1, v3
    return-wide v1
.end method

.method public static getLength(Ljava/io/File;)J
  .registers 3
    if-nez p0, :L0
    const-wide/16 v0, 0
    return-wide v0
  :L0
  .line 1158
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :L1
  .line 1159
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getDirLength(Ljava/io/File;)J
    move-result-wide v0
    return-wide v0
  :L1
  .line 1161
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileLength(Ljava/io/File;)J
    move-result-wide v0
    return-wide v0
.end method

.method public static getLength(Ljava/lang/String;)J
  .registers 3
  .line 1147
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getLength(Ljava/io/File;)J
    move-result-wide v0
    return-wide v0
.end method

.method public static getSize(Ljava/io/File;)Ljava/lang/String;
  .registers 2
    if-nez p0, :L0
  .line 1111
    const-string p0, ""
    return-object p0
  :L0
  .line 1112
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :L1
  .line 1113
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getDirSize(Ljava/io/File;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 1115
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileSize(Ljava/io/File;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getSize(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 1101
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getSize(Ljava/io/File;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isDir(Ljava/io/File;)Z
  .registers 2
    if-eqz p0, :L0
  .line 153
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isDir(Ljava/lang/String;)Z
  .registers 1
  .line 143
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isDir(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static isFile(Ljava/io/File;)Z
  .registers 2
    if-eqz p0, :L0
  .line 173
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Ljava/io/File;->isFile()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isFile(Ljava/lang/String;)Z
  .registers 1
  .line 163
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isFile(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static isFileExists(Ljava/io/File;)Z
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 63
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L1
    const/4 p0, 1
    return p0
  :L1
  .line 66
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isFileExists(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isFileExists(Ljava/lang/String;)Z
  .registers 2
  .line 76
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-nez v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 78
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L1
    const/4 p0, 1
    return p0
  :L1
  .line 81
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isFileExistsApi29(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method private static isFileExistsApi29(Ljava/lang/String;)Z
  .catch Ljava/io/FileNotFoundException; { :L0 .. :L1 } :L4
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L3
  .catch Ljava/io/FileNotFoundException; { :L2 .. :L3 } :L4
  .registers 4
  .line 85
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    const/4 v2, 0
    if-lt v0, v1, :L4
  :L0
  .line 87
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
  .line 88
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
  .line 89
    const-string v1, "r"
    invoke-virtual { v0, p0, v1 }, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    move-result-object p0
  :L1
    if-nez p0, :L2
    return v2
  :L2
  .line 92
    invoke-virtual { p0 }, Landroid/content/res/AssetFileDescriptor;->close()V
  :L3
    const/4 p0, 1
    return p0
  :L4
    return v2
.end method

.method private static isUtf8([B)I
  .registers 15
  .line 986
    array-length v0, p0
    const/4 v1, 3
    const/16 v2, 100
    const/4 v3, 1
    const/4 v4, 0
    if-le v0, v1, :L0
  .line 987
    aget-byte v0, p0, v4
    const/16 v1, -17
    if-ne v0, v1, :L0
    aget-byte v0, p0, v3
    const/16 v1, -69
    if-ne v0, v1, :L0
    const/4 v0, 2
    aget-byte v0, p0, v0
    const/16 v1, -65
    if-ne v0, v1, :L0
    return v2
  :L0
  .line 991
    array-length v0, p0
    move v1, v4
    move v5, v1
    move v6, v5
    move v7, v6
  :L1
    if-ge v1, v0, :L17
  .line 995
    aget-byte v8, p0, v1
    const/4 v9, -1
    if-eq v8, v9, :L16
    and-int/lit8 v9, v8, -2
    const/4 v10, -2
    if-ne v9, v10, :L2
    goto/16 :L16
  :L2
    if-nez v7, :L7
    and-int/lit8 v9, v8, 127
    if-ne v9, v8, :L3
    if-eqz v8, :L3
    add-int/lit8 v5, v5, 1
    goto :L6
  :L3
    and-int/lit8 v8, v8, -64
    const/16 v9, -64
    if-ne v8, v9, :L6
    move v8, v7
    move v7, v4
  :L4
    const/16 v9, 8
    if-ge v7, v9, :L5
    const/16 v9, 128
    shr-int/2addr v9, v7
    int-to-byte v9, v9
  .line 1005
    aget-byte v10, p0, v1
    and-int/2addr v10, v9
    if-ne v10, v9, :L5
    add-int/lit8 v8, v7, 1
    move v13, v8
    move v8, v7
    move v7, v13
    goto :L4
  :L5
    add-int/lit8 v6, v6, 1
    move v7, v8
  :L6
    add-int/lit8 v1, v1, 1
    goto :L1
  :L7
  .line 1015
    array-length v8, p0
    sub-int/2addr v8, v1
    if-le v8, v7, :L8
    goto :L9
  :L8
    array-length v7, p0
    sub-int/2addr v7, v1
  :L9
    move v8, v4
    move v9, v8
  :L10
    if-ge v8, v7, :L13
    add-int v10, v1, v8
  .line 1019
    aget-byte v10, p0, v10
    and-int/lit8 v11, v10, -128
    const/16 v12, -128
    if-eq v11, v12, :L12
    and-int/lit8 v9, v10, 127
    if-ne v9, v10, :L11
  .line 1020
    aget-byte v9, p0, v1
    if-eqz v9, :L11
    add-int/lit8 v5, v5, 1
  :L11
    move v9, v3
  :L12
    add-int/lit8 v8, v8, 1
    goto :L10
  :L13
    if-eqz v9, :L14
    add-int/lit8 v6, v6, -1
    add-int/lit8 v1, v1, 1
    goto :L15
  :L14
    add-int/2addr v6, v7
    add-int/2addr v1, v7
  :L15
    move v7, v4
    goto :L1
  :L16
    return v4
  :L17
    if-ne v5, v0, :L18
    return v2
  :L18
    add-int/2addr v6, v5
    int-to-float p0, v6
    int-to-float v0, v0
    div-float/2addr p0, v0
    const/high16 v0, 17096
    mul-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method

.method public static isUtf8(Ljava/io/File;)Z
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L13
  .catchall { :L1 .. :L2 } :L12
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L11
  .catchall { :L2 .. :L3 } :L10
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L7 .. :L8 } :L9
  .catchall { :L14 .. :L15 } :L12
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L18
  .catch Ljava/io/IOException; { :L21 .. :L22 } :L23
  .registers 6
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    const/16 v1, 24
    const/4 v2, 0
  :L1
  .line 951
    new-array v1, v1, [B
  .line 952
    new-instance v3, Ljava/io/BufferedInputStream;
    new-instance v4, Ljava/io/FileInputStream;
    invoke-direct { v4, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v3, v4 }, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
  :L2
  .line 953
    invoke-virtual { v3, v1 }, Ljava/io/InputStream;->read([B)I
    move-result p0
    const/4 v2, -1
    if-eq p0, v2, :L7
  .line 955
    new-array v2, p0, [B
  .line 956
    invoke-static { v1, v0, v2, v0, p0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 957
    invoke-static { v2 }, Lcom/blankj/utilcode/util/FileUtils;->isUtf8([B)I
    move-result p0
  :L3
    const/16 v1, 100
    if-ne p0, v1, :L4
    const/4 v0, 1
  :L4
  .line 966
    invoke-virtual { v3 }, Ljava/io/InputStream;->close()V
  :L5
    return v0
  :L6
    move-exception p0
  .line 969
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return v0
  :L7
  .line 966
    invoke-virtual { v3 }, Ljava/io/InputStream;->close()V
  :L8
    return v0
  :L9
    move-exception p0
  .line 969
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return v0
  :L10
    move-exception p0
    move-object v2, v3
    goto :L20
  :L11
    move-exception p0
    move-object v2, v3
    goto :L14
  :L12
    move-exception p0
    goto :L20
  :L13
    move-exception p0
  :L14
  .line 962
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L15
    if-eqz v2, :L19
  :L16
  .line 966
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L17
    goto :L19
  :L18
    move-exception p0
  .line 969
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L19
    return v0
  :L20
    if-eqz v2, :L24
  :L21
  .line 966
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L22
    goto :L24
  :L23
    move-exception v0
  .line 969
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L24
  .line 971
    throw p0
.end method

.method public static isUtf8(Ljava/lang/String;)Z
  .registers 1
  .line 938
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isUtf8(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method public static listFilesInDir(Ljava/io/File;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      ")",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 642
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/io/File;Ljava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/io/File;Ljava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 666
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/io/File;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/io/File;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Z)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 688
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/io/File;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/io/File;ZLjava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Z",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 716
    new-instance v0, Lcom/blankj/utilcode/util/FileUtils$3;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/FileUtils$3;-><init>()V
    invoke-static { p0, v0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 631
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/lang/String;Ljava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/lang/String;Ljava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 654
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/io/File;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/lang/String;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Z)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 677
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/io/File;Z)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDir(Ljava/lang/String;ZLjava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Z",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 702
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDir(Ljava/io/File;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/io/FileFilter;",
      ")",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 747
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;Ljava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/io/FileFilter;",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 777
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/io/FileFilter;",
      "Z)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 805
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/io/FileFilter;",
      "Z",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 838
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilterInner(Ljava/io/File;Ljava/io/FileFilter;Z)Ljava/util/List;
    move-result-object p0
    if-eqz p3, :L0
  .line 840
    invoke-static { p0, p3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  :L0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FileFilter;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/io/FileFilter;",
      ")",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 734
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FileFilter;Ljava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/io/FileFilter;",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 762
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;Ljava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FileFilter;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/io/FileFilter;",
      "Z)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 791
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;Z)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/io/FileFilter;",
      "Z",
      "Ljava/util/Comparator<",
      "Ljava/io/File;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 822
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/Comparator;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method private static listFilesInDirWithFilterInner(Ljava/io/File;Ljava/io/FileFilter;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/io/FileFilter;",
      "Z)",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;"
    }
  .end annotation
  .registers 8
  .line 848
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 849
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->isDir(Ljava/io/File;)Z
    move-result v1
    if-nez v1, :L0
    goto :L4
  :L0
  .line 850
    invoke-virtual { p0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L4
  .line 851
    array-length v1, p0
    if-lez v1, :L4
  .line 852
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, p0, v2
  .line 853
    invoke-interface { p1, v3 }, Ljava/io/FileFilter;->accept(Ljava/io/File;)Z
    move-result v4
    if-eqz v4, :L2
  .line 854
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    if-eqz p2, :L3
  .line 856
    invoke-virtual { v3 }, Ljava/io/File;->isDirectory()Z
    move-result v4
    if-eqz v4, :L3
    const/4 v4, 1
  .line 857
    invoke-static { v3, p1, v4 }, Lcom/blankj/utilcode/util/FileUtils;->listFilesInDirWithFilterInner(Ljava/io/File;Ljava/io/FileFilter;Z)Ljava/util/List;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v0
.end method

.method public static move(Ljava/io/File;Ljava/io/File;)Z
  .registers 3
    const/4 v0, 0
  .line 372
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileUtils;->move(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static move(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 4
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 387
    invoke-virtual { p0 }, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :L1
  .line 388
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->moveDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
  :L1
  .line 390
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->moveFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static move(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 3
  .line 346
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    const/4 v0, 0
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileUtils;->move(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static move(Ljava/lang/String;Ljava/lang/String;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 3
  .line 360
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileUtils;->move(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
    move-result p0
    return p0
.end method

.method public static moveDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 4
    const/4 v0, 1
  .line 404
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileUtils;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
    move-result p0
    return p0
.end method

.method public static moveFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;)Z
  .registers 4
    const/4 v0, 1
  .line 418
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileUtils;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Lcom/blankj/utilcode/util/FileUtils$OnReplaceListener;Z)Z
    move-result p0
    return p0
.end method

.method public static notifySystemToScan(Ljava/io/File;)V
  .registers 4
    if-eqz p0, :L1
  .line 1401
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 1402
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 1403
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "file://"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
  .line 1404
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/app/Application;->sendBroadcast(Landroid/content/Intent;)V
  :L1
    return-void
.end method

.method public static notifySystemToScan(Ljava/lang/String;)V
  .registers 1
  .line 1392
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->notifySystemToScan(Ljava/io/File;)V
    return-void
.end method

.method public static rename(Ljava/io/File;Ljava/lang/String;)Z
  .registers 7
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 125
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :L1
    return v0
  :L1
  .line 127
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L2
    return v0
  :L2
  .line 129
    invoke-virtual { p0 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L3
    return v2
  :L3
  .line 130
    new-instance v1, Ljava/io/File;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/io/File;->getParent()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 132
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result p1
    if-nez p1, :L4
  .line 133
    invoke-virtual { p0, v1 }, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result p0
    if-eqz p0, :L4
    return v2
  :L4
    return v0
.end method

.method public static rename(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 2
  .line 111
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileUtils;->rename(Ljava/io/File;Ljava/lang/String;)Z
    move-result p0
    return p0
.end method
