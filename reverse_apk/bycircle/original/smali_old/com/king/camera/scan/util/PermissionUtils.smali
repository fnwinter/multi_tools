.class public Lcom/king/camera/scan/util/PermissionUtils;
.super Ljava/lang/Object;
.source "PermissionUtils.java"

.method private constructor <init>()V
  .registers 2
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
.end method

.method public static checkPermission(Landroid/content/Context;Ljava/lang/String;)Z
  .registers 2
  .line 52
    invoke-static { p0, p1 }, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static requestPermission(Landroid/app/Activity;Ljava/lang/String;I)V
  .registers 5
    const/4 v0, 1
  .line 63
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p1, v0, v1
    invoke-static { p0, v0, p2 }, Lcom/king/camera/scan/util/PermissionUtils;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    return-void
.end method

.method public static requestPermission(Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V
  .registers 5
    const/4 v0, 1
  .line 74
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p1, v0, v1
    invoke-static { p0, v0, p2 }, Lcom/king/camera/scan/util/PermissionUtils;->requestPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;I)V
    return-void
.end method

.method public static requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
  .registers 5
  .line 85
    invoke-static { p1 }, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "requestPermissions: %s"
    invoke-static { v1, v0 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 86
    invoke-static { p0, p1, p2 }, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    return-void
.end method

.method public static requestPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;I)V
  .registers 5
  .line 97
    invoke-static { p1 }, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "requestPermissions: %s"
    invoke-static { v1, v0 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 98
    invoke-virtual { p0, p1, p2 }, Landroidx/fragment/app/Fragment;->requestPermissions([Ljava/lang/String;I)V
    return-void
.end method

.method public static requestPermissionsResult(Ljava/lang/String;[Ljava/lang/String;[I)Z
  .registers 7
  .line 110
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 112
    aget-object v3, p1, v2
    invoke-virtual { p0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L1
  .line 113
    aget v3, p2, v2
    if-nez v3, :L1
    const/4 p0, 1
    return p0
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v1
.end method

.method public static requestPermissionsResult([Ljava/lang/String;[Ljava/lang/String;[I)Z
  .registers 10
  .line 130
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L4
  .line 132
    array-length v3, p0
    move v4, v1
  :L1
    if-ge v4, v3, :L3
    aget-object v5, p0, v4
  .line 133
    aget-object v6, p1, v2
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
  .line 134
    aget v5, p2, v2
    if-eqz v5, :L2
    return v1
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L4
    const/4 p0, 1
    return p0
.end method
