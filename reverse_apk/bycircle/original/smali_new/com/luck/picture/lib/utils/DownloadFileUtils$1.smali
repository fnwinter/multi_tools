.class Lcom/luck/picture/lib/utils/DownloadFileUtils$1;
.super Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;
.source "DownloadFileUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/utils/DownloadFileUtils;->saveLocalFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask<",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$listener:Lcom/luck/picture/lib/interfaces/OnCallbackListener;

.field final synthetic val$mimeType:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .registers 5
  .line 39
    iput-object p1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    iput-object p2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    iput-object p3, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    iput-object p4, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$listener:Lcom/luck/picture/lib/interfaces/OnCallbackListener;
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;-><init>()V
    return-void
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 39
    invoke-virtual { p0 }, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->doInBackground()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public doInBackground()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L34
  .catch Ljava/lang/Exception; { :L2 .. :L11 } :L34
  .catch Ljava/lang/Exception; { :L12 .. :L33 } :L34
  .registers 15
  .line 45
    const-string v0, "VID_"
    const-string v1, "IMG_"
    const-string v2, "AUD_"
  :L0
    new-instance v3, Landroid/content/ContentValues;
    invoke-direct { v3 }, Landroid/content/ContentValues;-><init>()V
  .line 46
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    invoke-static { v4 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
  .line 47
    iget-object v5, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    invoke-static { v5 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result v5
  :L1
    const-string v6, "image"
    const-string/jumbo v7, "video"
    const-string v8, "_data"
    const-string v9, "relative_path"
    const-string v10, "mounted"
    const-string v11, "datetaken"
    const-string v12, "mime_type"
    const-string v13, "_display_name"
    if-eqz v5, :L10
  :L2
  .line 48
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v13, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 51
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 49
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L4
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 50
    invoke-virtual { v0, v7 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 51
    invoke-virtual { v0, v6 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    goto :L4
  :L3
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    goto :L5
  :L4
    const-string v0, "audio/mpeg"
  :L5
  .line 49
    invoke-virtual { v3, v12, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 52
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v0
    if-eqz v0, :L6
  .line 53
    invoke-virtual { v3, v11, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 54
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;
    invoke-virtual { v3, v9, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L9
  :L6
  .line 56
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v10 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L7
  .line 57
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;
    invoke-static { v0 }, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    goto :L8
  :L7
  .line 58
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    const/4 v4, 3
    invoke-static { v1, v4 }, Lcom/luck/picture/lib/utils/FileDirMap;->getFileDirPath(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L8
  .line 59
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 60
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".amr"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 59
    invoke-virtual { v3, v8, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L9
  .line 62
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-virtual { v0, v1, v3 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v0
    goto/16 :L29
  :L10
  .line 63
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    invoke-static { v2 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v2
  :L11
    const-string v5, "audio"
    if-eqz v2, :L20
  :L12
  .line 64
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v3, v13, v1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 67
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 65
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L14
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 66
    invoke-virtual { v1, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L14
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 67
    invoke-virtual { v1, v6 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L13
    goto :L14
  :L13
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    goto :L15
  :L14
    const-string/jumbo v1, "video/mp4"
  :L15
  .line 65
    invoke-virtual { v3, v12, v1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 68
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v1
    if-eqz v1, :L16
  .line 69
    invoke-virtual { v3, v11, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 70
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
    invoke-virtual { v3, v9, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L19
  :L16
  .line 72
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v10 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L17
  .line 73
    sget-object v1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
    invoke-static { v1 }, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
    goto :L18
  :L17
  .line 74
    new-instance v1, Ljava/io/File;
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    const/4 v4, 2
    invoke-static { v2, v4 }, Lcom/luck/picture/lib/utils/FileDirMap;->getFileDirPath(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L18
  .line 75
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 76
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".mp4"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 75
    invoke-virtual { v3, v8, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L19
  .line 78
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-virtual { v0, v1, v3 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v0
    goto/16 :L29
  :L20
  .line 80
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v13, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 83
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 81
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L22
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 82
    invoke-virtual { v0, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L22
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
  .line 83
    invoke-virtual { v0, v7 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L21
    goto :L22
  :L21
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    goto :L23
  :L22
    const-string v0, "image/jpeg"
  :L23
  .line 81
    invoke-virtual { v3, v12, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 84
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v0
    if-eqz v0, :L24
  .line 85
    invoke-virtual { v3, v11, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 86
    const-string v0, "DCIM/Camera"
    invoke-virtual { v3, v9, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L28
  :L24
  .line 88
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$mimeType:Ljava/lang/String;
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasGif(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L25
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isUrlHasGif(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L28
  :L25
  .line 89
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v10 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L26
  .line 90
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;
    invoke-static { v0 }, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    goto :L27
  :L26
  .line 91
    new-instance v0, Ljava/io/File;
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    const/4 v4, 1
    invoke-static { v2, v4 }, Lcom/luck/picture/lib/utils/FileDirMap;->getFileDirPath(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v2
    invoke-direct { v0, v2 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L27
  .line 92
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 93
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/DateUtils;->getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".gif"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 92
    invoke-virtual { v3, v8, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L28
  .line 96
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-virtual { v0, v1, v3 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v0
  :L29
    if-eqz v0, :L35
  .line 100
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    invoke-static { v1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasHttp(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L30
  .line 101
    new-instance v1, Ljava/net/URL;
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    invoke-direct { v1, v2 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/net/URL;->openStream()Ljava/io/InputStream;
    move-result-object v1
    goto :L32
  :L30
  .line 103
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    invoke-static { v1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L31
  .line 104
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    invoke-static { v2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-static { v1, v2 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openInputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v1
    goto :L32
  :L31
  .line 106
    new-instance v1, Ljava/io/FileInputStream;
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$path:Ljava/lang/String;
    invoke-direct { v1, v2 }, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
  :L32
  .line 109
    iget-object v2, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    invoke-static { v2, v0 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openOutputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v2
  .line 110
    invoke-static { v1, v2 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->writeFileFromIS(Ljava/io/InputStream;Ljava/io/OutputStream;)Z
    move-result v1
    if-eqz v1, :L35
  .line 111
    iget-object v1, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$context:Landroid/content/Context;
    invoke-static { v1, v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  :L33
    return-object v0
  :L34
    move-exception v0
  .line 115
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L35
    const/4 v0, 0
    return-object v0
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
  .registers 2
  .line 39
    check-cast p1, Ljava/lang/String;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->onSuccess(Ljava/lang/String;)V
    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
  .registers 3
  .line 122
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 123
    iget-object v0, p0, Lcom/luck/picture/lib/utils/DownloadFileUtils$1;->val$listener:Lcom/luck/picture/lib/interfaces/OnCallbackListener;
    if-eqz v0, :L0
  .line 124
    invoke-interface { v0, p1 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L0
    return-void
.end method
