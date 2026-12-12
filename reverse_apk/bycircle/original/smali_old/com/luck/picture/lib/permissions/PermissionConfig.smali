.class public Lcom/luck/picture/lib/permissions/PermissionConfig;
.super Ljava/lang/Object;
.source "PermissionConfig.java"

.field public final static CAMERA:[Ljava/lang/String;

.field public static CURRENT_REQUEST_PERMISSION:[Ljava/lang/String;

.field public final static READ_EXTERNAL_STORAGE:Ljava/lang/String; = "android.permission.READ_EXTERNAL_STORAGE"

.field public final static READ_MEDIA_AUDIO:Ljava/lang/String; = "android.permission.READ_MEDIA_AUDIO"

.field public final static READ_MEDIA_IMAGES:Ljava/lang/String; = "android.permission.READ_MEDIA_IMAGES"

.field public final static READ_MEDIA_VIDEO:Ljava/lang/String; = "android.permission.READ_MEDIA_VIDEO"

.field public final static READ_MEDIA_VISUAL_USER_SELECTED:Ljava/lang/String; = "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

.field public final static WRITE_EXTERNAL_STORAGE:Ljava/lang/String; = "android.permission.WRITE_EXTERNAL_STORAGE"

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 0
  .line 33
    new-array v1, v0, [Ljava/lang/String;
    sput-object v1, Lcom/luck/picture/lib/permissions/PermissionConfig;->CURRENT_REQUEST_PERMISSION:[Ljava/lang/String;
    const/4 v1, 1
  .line 38
    new-array v1, v1, [Ljava/lang/String;
    const-string v2, "android.permission.CAMERA"
    aput-object v2, v1, v0
    sput-object v1, Lcom/luck/picture/lib/permissions/PermissionConfig;->CAMERA:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getReadPermissionArray(Landroid/content/Context;I)[Ljava/lang/String;
  .registers 13
  .line 44
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isUPSIDE_DOWN_CAKE()Z
    move-result v0
    const-string v1, "android.permission.READ_MEDIA_AUDIO"
    const-string v2, "android.permission.READ_MEDIA_VIDEO"
    const-string v3, "android.permission.READ_MEDIA_IMAGES"
    const/4 v4, 2
    const/16 v5, 33
    const-string v6, "android.permission.READ_EXTERNAL_STORAGE"
    const/4 v7, 1
    const/4 v8, 0
    if-eqz v0, :L11
  .line 45
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object p0
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
  .line 46
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v0
    const-string v9, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"
    const/16 v10, 34
    if-ne p1, v0, :L2
    if-lt p0, v10, :L0
  .line 48
    new-array p0, v4, [Ljava/lang/String;
    aput-object v9, p0, v8
    aput-object v3, p0, v7
    return-object p0
  :L0
    if-ne p0, v5, :L1
  .line 50
    new-array p0, v7, [Ljava/lang/String;
    aput-object v3, p0, v8
    return-object p0
  :L1
  .line 52
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
    return-object p0
  :L2
  .line 54
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofVideo()I
    move-result v0
    if-ne p1, v0, :L5
    if-lt p0, v10, :L3
  .line 56
    new-array p0, v4, [Ljava/lang/String;
    aput-object v9, p0, v8
    aput-object v2, p0, v7
    return-object p0
  :L3
    if-ne p0, v5, :L4
  .line 58
    new-array p0, v7, [Ljava/lang/String;
    aput-object v2, p0, v8
    return-object p0
  :L4
  .line 60
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
    return-object p0
  :L5
  .line 62
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v0
    if-ne p1, v0, :L8
    if-lt p0, v5, :L6
  .line 64
    new-array p0, v7, [Ljava/lang/String;
    aput-object v1, p0, v8
    goto :L7
  :L6
  .line 65
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
  :L7
    return-object p0
  :L8
    if-lt p0, v10, :L9
    const/4 p0, 3
  .line 68
    new-array p0, p0, [Ljava/lang/String;
    aput-object v9, p0, v8
    aput-object v3, p0, v7
    aput-object v2, p0, v4
    return-object p0
  :L9
    if-ne p0, v5, :L10
  .line 70
    new-array p0, v4, [Ljava/lang/String;
    aput-object v3, p0, v8
    aput-object v2, p0, v7
    return-object p0
  :L10
  .line 72
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
    return-object p0
  :L11
  .line 75
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isTIRAMISU()Z
    move-result v0
    if-eqz v0, :L23
  .line 76
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object p0
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
  .line 77
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v0
    if-ne p1, v0, :L14
    if-lt p0, v5, :L12
  .line 79
    new-array p0, v7, [Ljava/lang/String;
    aput-object v3, p0, v8
    goto :L13
  :L12
  .line 80
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
  :L13
    return-object p0
  :L14
  .line 81
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofVideo()I
    move-result v0
    if-ne p1, v0, :L17
    if-lt p0, v5, :L15
  .line 83
    new-array p0, v7, [Ljava/lang/String;
    aput-object v2, p0, v8
    goto :L16
  :L15
  .line 84
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
  :L16
    return-object p0
  :L17
  .line 85
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v0
    if-ne p1, v0, :L20
    if-lt p0, v5, :L18
  .line 87
    new-array p0, v7, [Ljava/lang/String;
    aput-object v1, p0, v8
    goto :L19
  :L18
  .line 88
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
  :L19
    return-object p0
  :L20
    if-lt p0, v5, :L21
  .line 91
    new-array p0, v4, [Ljava/lang/String;
    aput-object v3, p0, v8
    aput-object v2, p0, v7
    goto :L22
  :L21
  .line 92
    new-array p0, v7, [Ljava/lang/String;
    aput-object v6, p0, v8
  :L22
    return-object p0
  :L23
  .line 95
    new-array p0, v4, [Ljava/lang/String;
    aput-object v6, p0, v8
    const-string p1, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object p1, p0, v7
    return-object p0
.end method
