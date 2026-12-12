.class public final Lcom/blankj/utilcode/util/AppUtils;
.super Ljava/lang/Object;
.source "AppUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/AppUtils$AppInfo;
  }
.end annotation

.method private constructor <init>()V
  .registers 3
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static exitApp()V
  .registers 1
  .line 328
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->finishAllActivities()V
    const/4 v0, 0
  .line 329
    invoke-static { v0 }, Ljava/lang/System;->exit(I)V
    return-void
.end method

.method public static getApkInfo(Ljava/io/File;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
  .registers 2
    if-eqz p0, :L1
  .line 850
    invoke-virtual { p0 }, Ljava/io/File;->isFile()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 851
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/AppUtils;->getApkInfo(Ljava/lang/String;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method public static getApkInfo(Ljava/lang/String;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
  .registers 4
  .line 861
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 862
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    if-nez v0, :L1
    return-object v1
  :L1
    const/4 v2, 0
  .line 864
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v2
    if-nez v2, :L2
    return-object v1
  :L2
  .line 866
    iget-object v1, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
  .line 867
    iput-object p0, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
  .line 868
    iput-object p0, v1, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;
  .line 869
    invoke-static { v0, v2 }, Lcom/blankj/utilcode/util/AppUtils;->getBean(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    move-result-object p0
    return-object p0
.end method

.method public static getAppIcon()Landroid/graphics/drawable/Drawable;
  .registers 1
  .line 339
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public static getAppIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 4
  .line 350
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 352
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 353
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 354
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    invoke-virtual { p0, v0 }, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  :L2
    return-object v1
  :L3
    move-exception p0
  .line 356
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method public static getAppIconId()I
  .registers 1
  .line 367
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppIconId(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getAppIconId(Ljava/lang/String;)I
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 3
  .line 377
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 379
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  .line 380
    invoke-virtual { v0, p0, v1 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 381
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget v1, p0, Landroid/content/pm/ApplicationInfo;->icon:I
  :L2
    return v1
  :L3
    move-exception p0
  .line 383
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v1
.end method

.method public static getAppInfo()Lcom/blankj/utilcode/util/AppUtils$AppInfo;
  .registers 1
  .line 792
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppInfo(Ljava/lang/String;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    move-result-object v0
    return-object v0
.end method

.method public static getAppInfo(Ljava/lang/String;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 4
    const/4 v0, 0
  :L0
  .line 815
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    if-nez v1, :L1
    return-object v0
  :L1
    const/4 v2, 0
  .line 817
    invoke-virtual { v1, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    invoke-static { v1, p0 }, Lcom/blankj/utilcode/util/AppUtils;->getBean(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    move-result-object p0
  :L2
    return-object p0
  :L3
    move-exception p0
  .line 819
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v0
.end method

.method public static getAppMinSdkVersion()I
  .registers 1
  .line 550
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppMinSdkVersion(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getAppMinSdkVersion(Ljava/lang/String;)I
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L3 } :L4
  .registers 4
  .line 560
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, -1
    if-eqz v0, :L0
    return v1
  :L0
  .line 563
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 564
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    return v1
  :L1
  .line 566
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    if-nez p0, :L2
    goto :L3
  :L2
  .line 567
    iget v1, p0, Landroid/content/pm/ApplicationInfo;->minSdkVersion:I
  :L3
    return v1
  :L4
    move-exception p0
  .line 569
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v1
.end method

.method public static getAppName()Ljava/lang/String;
  .registers 1
  .line 437
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getAppName(Ljava/lang/String;)Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 4
  .line 448
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 450
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 451
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 452
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    invoke-virtual { p0, v0 }, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
  :L2
    return-object v1
  :L3
    move-exception p0
  .line 454
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method public static getAppPackageName()Ljava/lang/String;
  .registers 1
  .line 427
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getAppPath()Ljava/lang/String;
  .registers 1
  .line 466
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppPath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getAppPath(Ljava/lang/String;)Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 4
  .line 477
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 479
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 480
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 481
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
  :L2
    return-object v1
  :L3
    move-exception p0
  .line 483
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method public static getAppSignatures()[Landroid/content/pm/Signature;
  .registers 1
  .line 610
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignatures(Ljava/lang/String;)[Landroid/content/pm/Signature;
    move-result-object v0
    return-object v0
.end method

.method public static getAppSignatures(Ljava/io/File;)[Landroid/content/pm/Signature;
  .registers 5
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 655
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 656
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 28
    if-lt v2, v3, :L3
  .line 657
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    const/high16 v2, 2048
    invoke-virtual { v1, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    return-object v0
  :L1
  .line 660
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
  .line 661
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z
    move-result v0
    if-eqz v0, :L2
  .line 662
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;
    move-result-object p0
    return-object p0
  :L2
  .line 664
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;
    move-result-object p0
    return-object p0
  :L3
  .line 667
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    const/16 v2, 64
    invoke-virtual { v1, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L4
    return-object v0
  :L4
  .line 670
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;
    return-object p0
.end method

.method public static getAppSignatures(Ljava/lang/String;)[Landroid/content/pm/Signature;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L5 } :L6
  .registers 5
  .line 621
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 623
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  .line 624
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 28
    if-lt v2, v3, :L3
    const/high16 v2, 2048
  .line 625
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    return-object v1
  :L1
  .line 628
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
  .line 629
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z
    move-result v0
    if-eqz v0, :L2
  .line 630
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;
    move-result-object p0
    return-object p0
  :L2
  .line 632
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;
    move-result-object p0
    return-object p0
  :L3
    const/16 v2, 64
  .line 635
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L4
    return-object v1
  :L4
  .line 638
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;
  :L5
    return-object p0
  :L6
    move-exception p0
  .line 641
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method private static getAppSignaturesHash(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 8
  .line 762
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 763
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    return-object v0
  :L0
  .line 764
    invoke-static { p0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignatures(Ljava/lang/String;)[Landroid/content/pm/Signature;
    move-result-object p0
    if-eqz p0, :L3
  .line 765
    array-length v1, p0
    if-gtz v1, :L1
    goto :L3
  :L1
  .line 766
    array-length v1, p0
    const/4 v2, 0
  :L2
    if-ge v2, v1, :L3
    aget-object v3, p0, v2
  .line 767
    invoke-virtual { v3 }, Landroid/content/pm/Signature;->toByteArray()[B
    move-result-object v3
    invoke-static { v3, p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->hashTemplate([BLjava/lang/String;)[B
    move-result-object v3
    invoke-static { v3 }, Lcom/blankj/utilcode/util/UtilsBridge;->bytes2HexString([B)Ljava/lang/String;
    move-result-object v3
    const-string v4, "(?<=[0-9A-F]{2})[0-9A-F]{2}"
    const-string v5, ":$0"
  .line 768
    invoke-virtual { v3, v4, v5 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
  .line 769
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
    return-object v0
.end method

.method public static getAppSignaturesMD5()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 723
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignaturesMD5(Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static getAppSignaturesMD5(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 734
    const-string v0, "MD5"
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignaturesHash(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static getAppSignaturesSHA1()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 681
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignaturesSHA1(Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static getAppSignaturesSHA1(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 692
    const-string v0, "SHA1"
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignaturesHash(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static getAppSignaturesSHA256()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 702
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignaturesSHA256(Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static getAppSignaturesSHA256(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 713
    const-string v0, "SHA256"
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppSignaturesHash(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static getAppTargetSdkVersion()I
  .registers 1
  .line 580
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppTargetSdkVersion(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getAppTargetSdkVersion(Ljava/lang/String;)I
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L3 } :L4
  .registers 4
  .line 590
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, -1
    if-eqz v0, :L0
    return v1
  :L0
  .line 592
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 593
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    return v1
  :L1
  .line 595
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    if-nez p0, :L2
    goto :L3
  :L2
  .line 596
    iget v1, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
  :L3
    return v1
  :L4
    move-exception p0
  .line 598
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v1
.end method

.method public static getAppUid()I
  .registers 1
  .line 743
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppUid(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getAppUid(Ljava/lang/String;)I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 754
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, p0, v1 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object p0
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I
  :L1
    return p0
  :L2
    move-exception p0
  .line 756
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, -1
    return p0
.end method

.method public static getAppVersionCode()I
  .registers 1
  .line 523
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppVersionCode(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getAppVersionCode(Ljava/lang/String;)I
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 4
  .line 533
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, -1
    if-eqz v0, :L0
    return v1
  :L0
  .line 535
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 536
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 537
    iget v1, p0, Landroid/content/pm/PackageInfo;->versionCode:I
  :L2
    return v1
  :L3
    move-exception p0
  .line 539
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v1
.end method

.method public static getAppVersionName()Ljava/lang/String;
  .registers 1
  .line 495
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->getAppVersionName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getAppVersionName(Ljava/lang/String;)Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L2 } :L3
  .registers 4
  .line 506
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 508
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v2, 0
  .line 509
    invoke-virtual { v0, p0, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 510
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
  :L2
    return-object v1
  :L3
    move-exception p0
  .line 512
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method public static getAppsInfo()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/AppUtils$AppInfo;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 831
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 832
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    if-nez v1, :L0
    return-object v0
  :L0
    const/4 v2, 0
  .line 834
    invoke-virtual { v1, v2 }, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;
    move-result-object v2
  .line 835
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/content/pm/PackageInfo;
  .line 836
    invoke-static { v1, v3 }, Lcom/blankj/utilcode/util/AppUtils;->getBean(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    move-result-object v3
    if-nez v3, :L2
    goto :L1
  :L2
  .line 838
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L3
    return-object v0
.end method

.method private static getBean(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Lcom/blankj/utilcode/util/AppUtils$AppInfo;
  .registers 12
    if-nez p1, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 890
    iget-object v5, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
  .line 891
    iget v6, p1, Landroid/content/pm/PackageInfo;->versionCode:I
  .line 892
    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;
  .line 893
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    if-nez p1, :L1
  .line 895
    new-instance p0, Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    const/4 v8, -1
    const/4 v9, 0
    const-string v2, ""
    const/4 v3, 0
    const-string v4, ""
    const/4 v7, -1
    move-object v0, p0
    invoke-direct/range { v0 .. v9 }, Lcom/blankj/utilcode/util/AppUtils$AppInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;IIIZ)V
    return-object p0
  :L1
  .line 897
    invoke-virtual { p1, p0 }, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
  .line 898
    invoke-virtual { p1, p0 }, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 899
    iget-object v4, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
  .line 902
    iget v7, p1, Landroid/content/pm/ApplicationInfo;->minSdkVersion:I
  .line 904
    iget v8, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
  .line 905
    iget p0, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    const/4 p1, 1
    and-int/2addr p0, p1
    if-eqz p0, :L2
    move v9, p1
    goto :L3
  :L2
    const/4 p0, 0
    move v9, p0
  :L3
  .line 906
    new-instance p0, Lcom/blankj/utilcode/util/AppUtils$AppInfo;
    move-object v0, p0
    invoke-direct/range { v0 .. v9 }, Lcom/blankj/utilcode/util/AppUtils$AppInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;IIIZ)V
    return-object p0
.end method

.method public static installApp(Landroid/net/Uri;)V
  .registers 2
  .line 88
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getInstallAppIntent(Landroid/net/Uri;)Landroid/content/Intent;
    move-result-object p0
    if-nez p0, :L0
    return-void
  :L0
  .line 90
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static installApp(Ljava/io/File;)V
  .registers 2
  .line 75
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getInstallAppIntent(Ljava/io/File;)Landroid/content/Intent;
    move-result-object p0
    if-nez p0, :L0
    return-void
  :L0
  .line 77
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static installApp(Ljava/lang/String;)V
  .registers 1
  .line 64
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/AppUtils;->installApp(Ljava/io/File;)V
    return-void
.end method

.method public static isAppDebug()Z
  .registers 1
  .line 137
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->isAppDebug(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public static isAppDebug(Ljava/lang/String;)Z
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L3
  .registers 3
  .line 147
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 149
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  .line 150
    invoke-virtual { v0, p0, v1 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object p0
  .line 151
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
  :L1
    and-int/lit8 p0, p0, 2
    if-eqz p0, :L2
    const/4 v1, 1
  :L2
    return v1
  :L3
    move-exception p0
  .line 153
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v1
.end method

.method public static isAppForeground()Z
  .registers 1
  .line 191
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->isAppForeground()Z
    move-result v0
    return v0
.end method

.method public static isAppForeground(Ljava/lang/String;)Z
  .registers 2
  .line 203
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getForegroundProcessName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isAppInstalled(Ljava/lang/String;)Z
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L1 .. :L2 } :L3
  .registers 3
  .line 112
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 113
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  :L1
  .line 115
    invoke-virtual { v0, p0, v1 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object p0
    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z
  :L2
    return p0
  :L3
    return v1
.end method

.method public static isAppRoot()Z
  .registers 2
  .line 127
    const-string v0, "echo root"
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->execCmd(Ljava/lang/String;Z)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object v0
  .line 128
    iget v0, v0, Lcom/blankj/utilcode/util/ShellUtils$CommandResult;->result:I
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method public static isAppRunning(Ljava/lang/String;)Z
  .registers 8
  .line 213
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 214
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v2, "activity"
    invoke-virtual { v0, v2 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
    if-eqz v0, :L4
    const v2, 2147483647
  .line 216
    invoke-virtual { v0, v2 }, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;
    move-result-object v3
    const/4 v4, 1
    if-eqz v3, :L2
  .line 217
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v5
    if-lez v5, :L2
  .line 218
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/app/ActivityManager$RunningTaskInfo;
  .line 219
    iget-object v6, v5, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;
    if-eqz v6, :L1
  .line 220
    iget-object v5, v5, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;
    invoke-virtual { v5 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L1
    return v4
  :L2
  .line 226
    invoke-virtual { v0, v2 }, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L4
  .line 227
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    if-lez v2, :L4
  .line 228
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/ActivityManager$RunningServiceInfo;
  .line 229
    iget-object v2, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
    return v4
  :L4
    return v1
.end method

.method public static isAppSystem()Z
  .registers 1
  .line 164
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->isAppSystem(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public static isAppSystem(Ljava/lang/String;)Z
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L3
  .registers 3
  .line 174
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 176
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  .line 177
    invoke-virtual { v0, p0, v1 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object p0
  .line 178
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
  :L1
    const/4 v0, 1
    and-int/2addr p0, v0
    if-eqz p0, :L2
    move v1, v0
  :L2
    return v1
  :L3
    move-exception p0
  .line 180
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v1
.end method

.method public static isAppUpgraded()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
    const/4 v0, 0
  :L0
  .line 411
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2, v0 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v1
    iget-wide v1, v1, Landroid/content/pm/PackageInfo;->firstInstallTime:J
  .line 412
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4, v0 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v3
    iget-wide v3, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
  :L1
    cmp-long v1, v1, v3
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
    return v0
.end method

.method public static isFirstTimeInstall()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
    const/4 v0, 0
  :L0
  .line 396
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2, v0 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v1
    iget-wide v1, v1, Landroid/content/pm/PackageInfo;->firstInstallTime:J
  .line 397
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4, v0 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v3
    iget-wide v3, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
  :L1
    cmp-long v1, v1, v3
    if-nez v1, :L2
    const/4 v0, 1
  :L2
    return v0
.end method

.method public static isFirstTimeInstalled()Z
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L4
  .registers 6
    const/4 v0, 1
  :L0
  .line 880
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v1
  .line 881
    iget-wide v4, v1, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    iget-wide v1, v1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
  :L1
    cmp-long v1, v4, v1
    if-nez v1, :L2
    goto :L3
  :L2
    move v0, v3
  :L3
    return v0
  :L4
    move-exception v1
  .line 883
    invoke-virtual { v1 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return v0
.end method

.method public static launchApp(Ljava/lang/String;)V
  .registers 2
  .line 244
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 245
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getLaunchAppIntent(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p0
    if-nez p0, :L1
  .line 247
    const-string p0, "AppUtils"
    const-string v0, "Didn't exist launcher activity."
    invoke-static { p0, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
  .line 250
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static launchAppDetailsSettings()V
  .registers 1
  .line 285
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->launchAppDetailsSettings(Ljava/lang/String;)V
    return-void
.end method

.method public static launchAppDetailsSettings(Landroid/app/Activity;I)V
  .registers 3
  .line 307
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/AppUtils;->launchAppDetailsSettings(Landroid/app/Activity;ILjava/lang/String;)V
    return-void
.end method

.method public static launchAppDetailsSettings(Landroid/app/Activity;ILjava/lang/String;)V
  .registers 4
    if-eqz p0, :L2
  .line 318
    invoke-static { p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
    const/4 v0, 0
  .line 319
    invoke-static { p2, v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getLaunchAppDetailsSettingsIntent(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 320
    invoke-static { p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->isIntentAvailable(Landroid/content/Intent;)Z
    move-result v0
    if-nez v0, :L1
    return-void
  :L1
  .line 321
    invoke-virtual { p0, p2, p1 }, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
  :L2
    return-void
.end method

.method public static launchAppDetailsSettings(Ljava/lang/String;)V
  .registers 2
  .line 294
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
  .line 295
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getLaunchAppDetailsSettingsIntent(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p0
  .line 296
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isIntentAvailable(Landroid/content/Intent;)Z
    move-result v0
    if-nez v0, :L1
    return-void
  :L1
  .line 297
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static registerAppStatusChangedListener(Lcom/blankj/utilcode/util/Utils$OnAppStatusChangedListener;)V
  .registers 1
  .line 44
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->addOnAppStatusChangedListener(Lcom/blankj/utilcode/util/Utils$OnAppStatusChangedListener;)V
    return-void
.end method

.method public static relaunchApp()V
  .registers 1
    const/4 v0, 0
  .line 257
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AppUtils;->relaunchApp(Z)V
    return-void
.end method

.method public static relaunchApp(Z)V
  .registers 3
  .line 266
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getLaunchAppIntent(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    if-nez v0, :L0
  .line 268
    const-string p0, "AppUtils"
    const-string v0, "Didn't exist launcher activity."
    invoke-static { p0, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
    const v1, 335577088
  .line 271
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 275
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    if-nez p0, :L1
    return-void
  :L1
  .line 277
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result p0
    invoke-static { p0 }, Landroid/os/Process;->killProcess(I)V
    const/4 p0, 0
  .line 278
    invoke-static { p0 }, Ljava/lang/System;->exit(I)V
    return-void
.end method

.method public static uninstallApp(Ljava/lang/String;)V
  .registers 2
  .line 101
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 102
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getUninstallAppIntent(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static unregisterAppStatusChangedListener(Lcom/blankj/utilcode/util/Utils$OnAppStatusChangedListener;)V
  .registers 1
  .line 53
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->removeOnAppStatusChangedListener(Lcom/blankj/utilcode/util/Utils$OnAppStatusChangedListener;)V
    return-void
.end method
