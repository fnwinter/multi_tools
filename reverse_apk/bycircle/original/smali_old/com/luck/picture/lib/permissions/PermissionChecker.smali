.class public Lcom/luck/picture/lib/permissions/PermissionChecker;
.super Ljava/lang/Object;
.source "PermissionChecker.java"

.field private final static REQUEST_CODE:I = 10086

.field private static mInstance:Lcom/luck/picture/lib/permissions/PermissionChecker;

.method private constructor <init>()V
  .registers 1
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
  .registers 7
    if-eqz p1, :L2
  .line 116
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
    aget-object v3, p1, v2
  .line 117
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4, v3 }, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :L1
    goto :L3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    const/4 v1, 1
  :L3
    return v1
.end method

.method public static getInstance()Lcom/luck/picture/lib/permissions/PermissionChecker;
  .catchall { :L0 .. :L3 } :L2
  .registers 2
  .line 39
    sget-object v0, Lcom/luck/picture/lib/permissions/PermissionChecker;->mInstance:Lcom/luck/picture/lib/permissions/PermissionChecker;
    if-nez v0, :L4
  .line 40
    const-class v0, Lcom/luck/picture/lib/permissions/PermissionChecker;
    monitor-enter v0
  :L0
  .line 41
    sget-object v1, Lcom/luck/picture/lib/permissions/PermissionChecker;->mInstance:Lcom/luck/picture/lib/permissions/PermissionChecker;
    if-nez v1, :L1
  .line 42
    new-instance v1, Lcom/luck/picture/lib/permissions/PermissionChecker;
    invoke-direct { v1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;-><init>()V
    sput-object v1, Lcom/luck/picture/lib/permissions/PermissionChecker;->mInstance:Lcom/luck/picture/lib/permissions/PermissionChecker;
  :L1
  .line 44
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
  .line 46
    sget-object v0, Lcom/luck/picture/lib/permissions/PermissionChecker;->mInstance:Lcom/luck/picture/lib/permissions/PermissionChecker;
    return-object v0
.end method

.method public static isCheckCamera(Landroid/content/Context;)Z
  .registers 4
    const/4 v0, 1
  .line 195
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.CAMERA"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isCheckReadAudio(Landroid/content/Context;)Z
  .registers 4
    const/4 v0, 1
  .line 170
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.READ_MEDIA_AUDIO"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isCheckReadExternalStorage(Landroid/content/Context;)Z
  .registers 4
    const/4 v0, 1
  .line 186
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isCheckReadImages(Landroid/content/Context;)Z
  .registers 4
    const/4 v0, 1
  .line 152
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.READ_MEDIA_IMAGES"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isCheckReadStorage(ILandroid/content/Context;)Z
  .registers 3
  .line 131
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isTIRAMISU()Z
    move-result v0
    if-eqz v0, :L5
  .line 132
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v0
    if-ne p0, v0, :L0
  .line 133
    invoke-static { p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadImages(Landroid/content/Context;)Z
    move-result p0
    return p0
  :L0
  .line 134
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofVideo()I
    move-result v0
    if-ne p0, v0, :L1
  .line 135
    invoke-static { p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadVideo(Landroid/content/Context;)Z
    move-result p0
    return p0
  :L1
  .line 136
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v0
    if-ne p0, v0, :L2
  .line 137
    invoke-static { p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadAudio(Landroid/content/Context;)Z
    move-result p0
    return p0
  :L2
  .line 139
    invoke-static { p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadImages(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :L3
    invoke-static { p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadVideo(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :L3
    const/4 p0, 1
    goto :L4
  :L3
    const/4 p0, 0
  :L4
    return p0
  :L5
  .line 142
    invoke-static { p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadExternalStorage(Landroid/content/Context;)Z
    move-result p0
    return p0
.end method

.method public static isCheckReadVideo(Landroid/content/Context;)Z
  .registers 4
    const/4 v0, 1
  .line 161
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.READ_MEDIA_VIDEO"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isCheckSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
  .registers 2
  .line 202
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isCheckWriteExternalStorage(Landroid/content/Context;)Z
  .registers 4
    const/4 v0, 1
  .line 178
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method private requestPermissions(Landroidx/fragment/app/Fragment;Ljava/util/List;ILcom/luck/picture/lib/permissions/PermissionResultCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/fragment/app/Fragment;",
      "Ljava/util/List<",
      "[",
      "Ljava/lang/String;",
      ">;I",
      "Lcom/luck/picture/lib/permissions/PermissionResultCallback;",
      ")V"
    }
  .end annotation
  .registers 12
  .line 61
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 64
    instance-of v0, p1, Lcom/luck/picture/lib/basic/PictureCommonFragment;
    if-eqz v0, :L6
  .line 71
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
  .line 72
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 73
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/String;
  .line 74
    array-length v3, v2
    const/4 v4, 0
  :L2
    if-ge v4, v3, :L1
    aget-object v5, v2, v4
  .line 75
    invoke-static { v0, v5 }, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result v6
    if-eqz v6, :L3
  .line 76
    invoke-interface { v1, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
  .line 80
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result p2
    if-lez p2, :L5
  .line 81
    move-object p2, p1
    check-cast p2, Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { p2, p4 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->setPermissionsResultAction(Lcom/luck/picture/lib/permissions/PermissionResultCallback;)V
  .line 82
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result p2
    new-array p2, p2, [Ljava/lang/String;
  .line 83
    invoke-interface { v1, p2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
  .line 84
    invoke-virtual { p1, p2, p3 }, Landroidx/fragment/app/Fragment;->requestPermissions([Ljava/lang/String;I)V
  .line 85
    invoke-static { v0, p2, p3 }, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    goto :L6
  :L5
    if-eqz p4, :L6
  .line 88
    invoke-interface { p4 }, Lcom/luck/picture/lib/permissions/PermissionResultCallback;->onGranted()V
  :L6
    return-void
.end method

.method public onRequestPermissionsResult(Landroid/content/Context;[Ljava/lang/String;[ILcom/luck/picture/lib/permissions/PermissionResultCallback;)V
  .registers 10
  .line 95
    move-object v0, p1
    check-cast v0, Landroid/app/Activity;
  .line 96
    array-length v1, p2
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, p2, v2
  .line 97
    invoke-static { v0, v3 }, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z
    move-result v4
  .line 98
    invoke-static { p1, v3, v4 }, Lcom/luck/picture/lib/utils/SpUtils;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 100
    invoke-static { p1, p2, p3 }, Lcom/luck/picture/lib/permissions/PermissionUtil;->isAllGranted(Landroid/content/Context;[Ljava/lang/String;[I)Z
    move-result p1
    if-eqz p1, :L2
  .line 101
    invoke-interface { p4 }, Lcom/luck/picture/lib/permissions/PermissionResultCallback;->onGranted()V
    goto :L3
  :L2
  .line 103
    invoke-interface { p4 }, Lcom/luck/picture/lib/permissions/PermissionResultCallback;->onDenied()V
  :L3
    return-void
.end method

.method public requestPermissions(Landroidx/fragment/app/Fragment;Ljava/util/List;Lcom/luck/picture/lib/permissions/PermissionResultCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/fragment/app/Fragment;",
      "Ljava/util/List<",
      "[",
      "Ljava/lang/String;",
      ">;",
      "Lcom/luck/picture/lib/permissions/PermissionResultCallback;",
      ")V"
    }
  .end annotation
  .registers 5
    const/16 v0, 10086
  .line 57
    invoke-direct { p0, p1, p2, v0, p3 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->requestPermissions(Landroidx/fragment/app/Fragment;Ljava/util/List;ILcom/luck/picture/lib/permissions/PermissionResultCallback;)V
    return-void
.end method

.method public requestPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;Lcom/luck/picture/lib/permissions/PermissionResultCallback;)V
  .registers 5
  .line 51
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 52
    invoke-interface { v0, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/16 p2, 10086
  .line 53
    invoke-direct { p0, p1, v0, p2, p3 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->requestPermissions(Landroidx/fragment/app/Fragment;Ljava/util/List;ILcom/luck/picture/lib/permissions/PermissionResultCallback;)V
    return-void
.end method
