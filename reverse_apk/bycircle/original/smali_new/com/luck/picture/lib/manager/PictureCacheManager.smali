.class public Lcom/luck/picture/lib/manager/PictureCacheManager;
.super Ljava/lang/Object;
.source "PictureCacheManager.java"

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static deleteAllCacheDirFile(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 118
    invoke-static { p0, v0, v1 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteAllCacheDirFile(Landroid/content/Context;ZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method

.method public static deleteAllCacheDirFile(Landroid/content/Context;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 127
    invoke-static { p0, v0, p1 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteAllCacheDirFile(Landroid/content/Context;ZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method

.method private static deleteAllCacheDirFile(Landroid/content/Context;ZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Z",
      "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 146
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L3
  .line 148
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L3
  .line 150
    array-length v2, v0
    move v3, v1
  :L0
    if-ge v3, v2, :L3
    aget-object v4, v0, v3
  .line 151
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :L2
  .line 152
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
    move-result v5
    if-eqz v5, :L2
    if-eqz p1, :L1
  .line 155
    new-instance v5, Lcom/luck/picture/lib/manager/PictureCacheManager$2;
    invoke-direct { v5, p0, v4 }, Lcom/luck/picture/lib/manager/PictureCacheManager$2;-><init>(Landroid/content/Context;Ljava/io/File;)V
    invoke-static { v5 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    goto :L2
  :L1
    if-eqz p2, :L2
  .line 163
    invoke-virtual { v4 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v4
    invoke-interface { p2, v4 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
  .line 172
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L7
  .line 174
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L7
  .line 176
    array-length v2, v0
    move v3, v1
  :L4
    if-ge v3, v2, :L7
    aget-object v4, v0, v3
  .line 177
    invoke-virtual { v4 }, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :L6
  .line 178
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
    move-result v5
    if-eqz v5, :L6
    if-eqz p1, :L5
  .line 181
    new-instance v5, Lcom/luck/picture/lib/manager/PictureCacheManager$3;
    invoke-direct { v5, p0, v4 }, Lcom/luck/picture/lib/manager/PictureCacheManager$3;-><init>(Landroid/content/Context;Ljava/io/File;)V
    invoke-static { v5 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    goto :L6
  :L5
    if-eqz p2, :L6
  .line 189
    invoke-virtual { v4 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v4
    invoke-interface { p2, v4 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L6
    add-int/lit8 v3, v3, 1
    goto :L4
  :L7
  .line 198
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L11
  .line 200
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L11
  .line 202
    array-length v2, v0
  :L8
    if-ge v1, v2, :L11
    aget-object v3, v0, v1
  .line 203
    invoke-virtual { v3 }, Ljava/io/File;->isFile()Z
    move-result v4
    if-eqz v4, :L10
  .line 204
    invoke-virtual { v3 }, Ljava/io/File;->delete()Z
    move-result v4
    if-eqz v4, :L10
    if-eqz p1, :L9
  .line 207
    new-instance v4, Lcom/luck/picture/lib/manager/PictureCacheManager$4;
    invoke-direct { v4, p0, v3 }, Lcom/luck/picture/lib/manager/PictureCacheManager$4;-><init>(Landroid/content/Context;Ljava/io/File;)V
    invoke-static { v4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    goto :L10
  :L9
    if-eqz p2, :L10
  .line 215
    invoke-virtual { v3 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v3
    invoke-interface { p2, v3 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L10
    add-int/lit8 v1, v1, 1
    goto :L8
  :L11
    return-void
.end method

.method public static deleteAllCacheDirRefreshFile(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 1
    const/4 v1, 0
  .line 136
    invoke-static { p0, v0, v1 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteAllCacheDirFile(Landroid/content/Context;ZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method

.method public static deleteCacheDirFile(Landroid/content/Context;I)V
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 64
    invoke-static { p0, p1, v0, v1 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteCacheDirFile(Landroid/content/Context;IZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method

.method public static deleteCacheDirFile(Landroid/content/Context;ILcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "I",
      "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 74
    invoke-static { p0, p1, v0, p2 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteCacheDirFile(Landroid/content/Context;IZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method

.method private static deleteCacheDirFile(Landroid/content/Context;IZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "IZ",
      "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 84
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v0
    if-ne p1, v0, :L0
  .line 85
    sget-object p1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;
    goto :L1
  :L0
    sget-object p1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;
  :L1
  .line 84
    invoke-virtual { p0, p1 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    if-eqz p1, :L5
  .line 87
    invoke-virtual { p1 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p1
    if-eqz p1, :L5
  .line 89
    array-length v0, p1
    const/4 v1, 0
  :L2
    if-ge v1, v0, :L5
    aget-object v2, p1, v1
  .line 90
    invoke-virtual { v2 }, Ljava/io/File;->isFile()Z
    move-result v3
    if-eqz v3, :L4
  .line 91
    invoke-virtual { v2 }, Ljava/io/File;->delete()Z
    move-result v3
    if-eqz v3, :L4
    if-eqz p2, :L3
  .line 94
    new-instance v3, Lcom/luck/picture/lib/manager/PictureCacheManager$1;
    invoke-direct { v3, p0, v2 }, Lcom/luck/picture/lib/manager/PictureCacheManager$1;-><init>(Landroid/content/Context;Ljava/io/File;)V
    invoke-static { v3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    goto :L4
  :L3
    if-eqz p3, :L4
  .line 102
    invoke-virtual { v2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-interface { p3, v2 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L4
    add-int/lit8 v1, v1, 1
    goto :L2
  :L5
    return-void
.end method

.method public static deleteCacheDirFile(Ljava/lang/String;)V
  .registers 2
    const/4 v0, 0
  .line 24
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteCacheDirFile(Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method

.method public static deleteCacheDirFile(Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 31
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 32
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L2
  .line 34
    array-length v0, p0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
    aget-object v2, p0, v1
  .line 35
    invoke-virtual { v2 }, Ljava/io/File;->isFile()Z
    move-result v3
    if-eqz v3, :L1
  .line 36
    invoke-virtual { v2 }, Ljava/io/File;->delete()Z
    move-result v3
    if-eqz v3, :L1
    if-eqz p1, :L1
  .line 39
    invoke-virtual { v2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-interface { p1, v2 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-void
.end method

.method public static deleteCacheRefreshDirFile(Landroid/content/Context;I)V
  .registers 4
    const/4 v0, 1
    const/4 v1, 0
  .line 54
    invoke-static { p0, p1, v0, v1 }, Lcom/luck/picture/lib/manager/PictureCacheManager;->deleteCacheDirFile(Landroid/content/Context;IZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    return-void
.end method
