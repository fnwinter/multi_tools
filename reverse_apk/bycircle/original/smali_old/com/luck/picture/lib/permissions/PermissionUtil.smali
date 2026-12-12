.class public Lcom/luck/picture/lib/permissions/PermissionUtil;
.super Ljava/lang/Object;
.source "PermissionUtil.java"

.field public final static ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION:Ljava/lang/String; = "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

.field public final static DEFAULT:I = 0

.field public final static REFUSE:I = 2

.field public final static REFUSE_PERMANENT:I = 3

.field public final static SUCCESS:I = 1

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getPermissionStatus(Landroid/app/Activity;Ljava/lang/String;)I
  .registers 4
  .line 73
    invoke-static { p0, p1 }, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
  .line 74
    invoke-static { p0, p1 }, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 p0, 2
    return p0
  :L0
    if-nez v0, :L1
    const/4 p0, 1
    return p0
  :L1
  .line 81
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/SpUtils;->contains(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p0
    if-nez p0, :L2
    const/4 p0, 0
    return p0
  :L2
    const/4 p0, 3
    return p0
.end method

.method public static goIntentSetting(Landroidx/fragment/app/Fragment;I)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 121
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 122
    const-string v1, "package"
    invoke-virtual { p0 }, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v2
    invoke-virtual { v2 }, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    invoke-static { v1, v2, v3 }, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
  .line 123
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
  .line 124
    invoke-virtual { p0, v0, p1 }, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 126
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public static varargs hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
  .registers 6
  .line 64
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
    aget-object v3, p1, v2
  .line 65
    invoke-static { p0, v3 }, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :L1
    return v1
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    const/4 p0, 1
    return p0
.end method

.method public static isAllGranted(Landroid/content/Context;[Ljava/lang/String;[I)Z
  .registers 7
  .line 90
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v0
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
    const/16 v1, 34
    const/4 v2, 1
    const/4 v3, 0
    if-lt v0, v1, :L0
  .line 92
    const-string v0, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L0
    move p0, v2
    goto :L1
  :L0
    move p0, v3
  :L1
  .line 96
    array-length v0, p2
    if-lez v0, :L6
    move v0, v3
  :L2
  .line 97
    array-length v1, p2
    if-ge v0, v1, :L5
  .line 98
    aget v1, p2, v0
    if-eqz v1, :L4
    if-eqz p0, :L3
  .line 100
    aget-object p0, p1, v0
    const-string p2, "android.permission.READ_MEDIA_IMAGES"
    invoke-virtual { p0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
    aget-object p0, p1, v0
    const-string p1, "android.permission.READ_MEDIA_VIDEO"
  .line 101
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L3
    goto :L5
  :L3
    move v2, v3
    goto :L5
  :L4
    add-int/lit8 v0, v0, 1
    goto :L2
  :L5
    move v3, v2
  :L6
    return v3
.end method
