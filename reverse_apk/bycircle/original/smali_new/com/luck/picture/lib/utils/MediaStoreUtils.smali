.class public Lcom/luck/picture/lib/utils/MediaStoreUtils;
.super Ljava/lang/Object;
.source "MediaStoreUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static buildImageContentValues(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;
  .registers 9
  .line 114
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 116
    new-instance v1, Landroid/content/ContentValues;
    const/4 v2, 3
    invoke-direct { v1, v2 }, Landroid/content/ContentValues;-><init>(I)V
  .line 117
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    const-string v3, "IMG_"
    const-string v4, "_display_name"
    if-eqz v2, :L0
  .line 118
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, v4, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L0
  .line 120
    const-string v2, "."
    invoke-virtual { p0, v2 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v5
    const/4 v6, -1
    if-ne v5, v6, :L1
  .line 121
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, v4, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L1
  .line 123
    invoke-virtual { p0, v2 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { p0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
  .line 124
    const-string v3, ""
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 125
    invoke-virtual { v1, v4, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 128
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-nez p0, :L3
    const-string/jumbo p0, "video"
    invoke-virtual { p1, p0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L4
  :L3
    const-string p1, "image/jpeg"
  :L4
    const-string p0, "mime_type"
    invoke-virtual { v1, p0, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 129
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result p0
    if-eqz p0, :L5
  .line 130
    const-string p0, "datetaken"
    invoke-virtual { v1, p0, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 131
    const-string p0, "relative_path"
    const-string p1, "DCIM/Camera"
    invoke-virtual { v1, p0, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L5
    return-object v1
.end method

.method public static buildVideoContentValues(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;
  .registers 9
  .line 170
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 172
    new-instance v1, Landroid/content/ContentValues;
    const/4 v2, 3
    invoke-direct { v1, v2 }, Landroid/content/ContentValues;-><init>(I)V
  .line 173
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    const-string v3, "VID_"
    const-string v4, "_display_name"
    if-eqz v2, :L0
  .line 174
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, v4, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L0
  .line 176
    const-string v2, "."
    invoke-virtual { p0, v2 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v5
    const/4 v6, -1
    if-ne v5, v6, :L1
  .line 177
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, v4, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L1
  .line 179
    invoke-virtual { p0, v2 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { p0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
  .line 180
    const-string v3, ""
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 181
    invoke-virtual { v1, v4, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 184
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-nez p0, :L3
    const-string p0, "image"
    invoke-virtual { p1, p0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L4
  :L3
    const-string/jumbo p1, "video/mp4"
  :L4
    const-string p0, "mime_type"
    invoke-virtual { v1, p0, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 185
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result p0
    if-eqz p0, :L5
  .line 186
    const-string p0, "datetaken"
    invoke-virtual { v1, p0, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 187
    const-string p0, "relative_path"
    sget-object p1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
    invoke-virtual { v1, p0, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L5
    return-object v1
.end method

.method public static createCameraOutImageUri(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)Landroid/net/Uri;
  .registers 6
  .line 33
    iget-object v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraImageFileName:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    move-object v0, v1
    goto :L2
  :L0
  .line 36
    iget-boolean v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlyCamera:Z
    if-eqz v0, :L1
  .line 37
    iget-object v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraImageFileName:Ljava/lang/String;
    goto :L2
  :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "_"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraImageFileName:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 39
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v2
    if-eqz v2, :L4
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraDir:Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L4
  .line 40
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraImageFormatForQ:Ljava/lang/String;
    invoke-static { p0, v0, v2 }, Lcom/luck/picture/lib/utils/MediaStoreUtils;->createImageUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    if-eqz p0, :L3
  .line 41
    invoke-virtual { p0 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
  :L3
    iput-object v1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
    return-object p0
  :L4
  .line 43
    iget-object v1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraImageFormat:Ljava/lang/String;
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraDir:Ljava/lang/String;
    const/4 v3, 1
    invoke-static { p0, v3, v0, v1, v2 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->createCameraFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
  .line 45
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    iput-object v1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
  .line 46
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->parUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    move-result-object p0
    return-object p0
.end method

.method public static createCameraOutVideoUri(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)Landroid/net/Uri;
  .registers 6
  .line 62
    iget-object v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraVideoFileName:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    move-object v0, v1
    goto :L2
  :L0
  .line 65
    iget-boolean v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlyCamera:Z
    if-eqz v0, :L1
  .line 66
    iget-object v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraVideoFileName:Ljava/lang/String;
    goto :L2
  :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "_"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraVideoFileName:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 68
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v2
    if-eqz v2, :L4
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraDir:Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L4
  .line 69
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraVideoFormatForQ:Ljava/lang/String;
    invoke-static { p0, v0, v2 }, Lcom/luck/picture/lib/utils/MediaStoreUtils;->createVideoUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    if-eqz p0, :L3
  .line 70
    invoke-virtual { p0 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
  :L3
    iput-object v1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
    return-object p0
  :L4
  .line 72
    iget-object v1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraVideoFormat:Ljava/lang/String;
    iget-object v2, p1, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraDir:Ljava/lang/String;
    const/4 v3, 2
    invoke-static { p0, v3, v0, v1, v2 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->createCameraFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
  .line 74
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    iput-object v1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
  .line 75
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->parUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    move-result-object p0
    return-object p0
.end method

.method public static createImageUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
  .registers 6
  .line 90
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    const/4 v0, 1
  .line 91
    new-array v0, v0, [Landroid/net/Uri;
    const/4 v1, 0
    const/4 v2, 0
    aput-object v1, v0, v2
  .line 92
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v1
  .line 93
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/utils/MediaStoreUtils;->buildImageContentValues(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;
    move-result-object p1
  .line 95
    const-string p2, "mounted"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
  .line 96
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
  .line 97
    invoke-virtual { p0, p2, p1 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object p0
    aput-object p0, v0, v2
    goto :L1
  :L0
  .line 99
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->INTERNAL_CONTENT_URI:Landroid/net/Uri;
  .line 100
    invoke-virtual { p0, p2, p1 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object p0
    aput-object p0, v0, v2
  :L1
  .line 102
    aget-object p0, v0, v2
    return-object p0
.end method

.method public static createVideoUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
  .registers 6
  .line 146
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    const/4 v0, 1
  .line 147
    new-array v0, v0, [Landroid/net/Uri;
    const/4 v1, 0
    const/4 v2, 0
    aput-object v1, v0, v2
  .line 148
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v1
  .line 150
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/utils/MediaStoreUtils;->buildVideoContentValues(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;
    move-result-object p1
  .line 152
    const-string p2, "mounted"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
  .line 153
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
  .line 154
    invoke-virtual { p0, p2, p1 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object p0
    aput-object p0, v0, v2
    goto :L1
  :L0
  .line 156
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->INTERNAL_CONTENT_URI:Landroid/net/Uri;
  .line 157
    invoke-virtual { p0, p2, p1 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object p0
    aput-object p0, v0, v2
  :L1
  .line 159
    aget-object p0, v0, v2
    return-object p0
.end method
