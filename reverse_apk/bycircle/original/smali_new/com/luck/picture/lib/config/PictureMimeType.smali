.class public final Lcom/luck/picture/lib/config/PictureMimeType;
.super Ljava/lang/Object;
.source "PictureMimeType.java"

.field public final static AMR:Ljava/lang/String; = ".amr"

.field public final static AMR_Q:Ljava/lang/String; = "audio/amr"

.field public final static AVI:Ljava/lang/String; = ".avi"

.field public final static AVI_Q:Ljava/lang/String; = "video/avi"

.field public final static BMP:Ljava/lang/String; = ".bmp"

.field public final static CAMERA:Ljava/lang/String; = "Camera"

.field public final static DCIM:Ljava/lang/String; = "DCIM/Camera"

.field public final static GIF:Ljava/lang/String; = ".gif"

.field public final static JPEG:Ljava/lang/String; = ".jpeg"

.field public final static JPEG_Q:Ljava/lang/String; = "image/jpeg"

.field public final static JPG:Ljava/lang/String; = ".jpg"

.field private final static MIME_TYPE_3GP:Ljava/lang/String; = "video/3gp"

.field public final static MIME_TYPE_AUDIO:Ljava/lang/String; = "audio/mpeg"

.field public final static MIME_TYPE_AUDIO_AMR:Ljava/lang/String; = "audio/amr"

.field private final static MIME_TYPE_AVI:Ljava/lang/String; = "video/avi"

.field private final static MIME_TYPE_BMP:Ljava/lang/String; = "image/bmp"

.field private final static MIME_TYPE_GIF:Ljava/lang/String; = "image/gif"

.field private final static MIME_TYPE_HEIC:Ljava/lang/String; = "image/heic"

.field public final static MIME_TYPE_IMAGE:Ljava/lang/String; = "image/jpeg"

.field public final static MIME_TYPE_JPEG:Ljava/lang/String; = "image/jpeg"

.field private final static MIME_TYPE_JPG:Ljava/lang/String; = "image/jpg"

.field private final static MIME_TYPE_MP4:Ljava/lang/String; = "video/mp4"

.field private final static MIME_TYPE_MPEG:Ljava/lang/String; = "video/mpeg"

.field private final static MIME_TYPE_PNG:Ljava/lang/String; = "image/png"

.field public final static MIME_TYPE_PREFIX_AUDIO:Ljava/lang/String; = "audio"

.field public final static MIME_TYPE_PREFIX_IMAGE:Ljava/lang/String; = "image"

.field public final static MIME_TYPE_PREFIX_VIDEO:Ljava/lang/String; = "video"

.field public final static MIME_TYPE_VIDEO:Ljava/lang/String; = "video/mp4"

.field private final static MIME_TYPE_WAP_BMP:Ljava/lang/String; = "image/vnd.wap.wbmp"

.field private final static MIME_TYPE_WEBP:Ljava/lang/String; = "image/webp"

.field private final static MIME_TYPE_XMS_BMP:Ljava/lang/String; = "image/x-ms-bmp"

.field public final static MP3:Ljava/lang/String; = ".mp3"

.field public final static MP3_Q:Ljava/lang/String; = "audio/mpeg"

.field public final static MP4:Ljava/lang/String; = ".mp4"

.field public final static MP4_Q:Ljava/lang/String; = "video/mp4"

.field public final static PNG:Ljava/lang/String; = ".png"

.field public final static PNG_Q:Ljava/lang/String; = "image/png"

.field public final static WAV:Ljava/lang/String; = ".wav"

.field public final static WAV_Q:Ljava/lang/String; = "audio/x-wav"

.field public final static WEBP:Ljava/lang/String; = ".webp"

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getLastSourceSuffix(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  .line 223
    const-string v0, "/"
  :L0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    const-string v1, "."
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 225
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 226
    const-string p0, ".jpg"
    return-object p0
.end method

.method public static getMimeType(Ljava/lang/String;)I
  .registers 3
  .line 203
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 206
    const-string/jumbo v0, "video"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 p0, 2
    return p0
  :L1
  .line 208
    const-string v0, "audio"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L2
    const/4 p0, 3
    return p0
  :L2
    return v1
.end method

.method public static getUrlToFileName(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 239
    const-string v0, "/"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L3
    add-int/lit8 v0, v0, 1
  .line 241
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 244
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
  .line 246
    const-string p0, ""
    return-object p0
.end method

.method public static isContent(Ljava/lang/String;)Z
  .registers 2
  .line 256
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 259
    const-string v0, "content://"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isHasAudio(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 94
    const-string v0, "audio"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isHasBmp(Ljava/lang/String;)Z
  .registers 3
  .line 124
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 127
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofBMP()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
  .line 128
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofXmsBMP()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
  .line 129
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofWapBMP()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
    goto :L2
  :L1
    return v1
  :L2
    const/4 p0, 1
    return p0
.end method

.method public static isHasGif(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L1
  .line 21
    const-string v0, "image/gif"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "image/GIF"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
  :L0
    const/4 p0, 1
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method public static isHasHeic(Ljava/lang/String;)Z
  .registers 2
  .line 139
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 142
    invoke-static { }, Lcom/luck/picture/lib/config/PictureMimeType;->ofHeic()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isHasHttp(Ljava/lang/String;)Z
  .registers 3
  .line 177
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 180
    const-string v0, "http"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "https"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
    goto :L2
  :L1
    return v1
  :L2
    const/4 p0, 1
    return p0
.end method

.method public static isHasImage(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 114
    const-string v0, "image"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isHasVideo(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 74
    const-string/jumbo v0, "video"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isHasWebp(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 54
    const-string v0, "image/webp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isJPEG(Ljava/lang/String;)Z
  .registers 3
  .line 151
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 154
    const-string v0, "image/jpeg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "image/jpg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
    goto :L2
  :L1
    return v1
  :L2
    const/4 p0, 1
    return p0
.end method

.method public static isJPG(Ljava/lang/String;)Z
  .registers 2
  .line 163
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 166
    const-string v0, "image/jpg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isMimeTypeSame(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 4
  .line 191
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 194
    invoke-static { p0 }, Lcom/luck/picture/lib/config/PictureMimeType;->getMimeType(Ljava/lang/String;)I
    move-result p0
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->getMimeType(Ljava/lang/String;)I
    move-result p1
    if-ne p0, p1, :L1
    return v1
  :L1
    const/4 p0, 0
    return p0
.end method

.method public static isUrlHasAudio(Ljava/lang/String;)Z
  .registers 3
  .line 104
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".amr"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    const-string v0, ".mp3"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method public static isUrlHasGif(Ljava/lang/String;)Z
  .registers 2
  .line 31
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    const-string v0, ".gif"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isUrlHasImage(Ljava/lang/String;)Z
  .registers 3
  .line 41
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".jpg"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 42
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".jpeg"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 43
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".png"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 44
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    const-string v0, ".heic"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method public static isUrlHasVideo(Ljava/lang/String;)Z
  .registers 2
  .line 84
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    const-string v0, ".mp4"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isUrlHasWebp(Ljava/lang/String;)Z
  .registers 2
  .line 64
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    const-string v0, ".webp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static of3GP()Ljava/lang/String;
  .registers 1
  .line 297
    const-string/jumbo v0, "video/3gp"
    return-object v0
.end method

.method public static ofAVI()Ljava/lang/String;
  .registers 1
  .line 309
    const-string/jumbo v0, "video/avi"
    return-object v0
.end method

.method public static ofBMP()Ljava/lang/String;
  .registers 1
  .line 272
    const-string v0, "image/bmp"
    return-object v0
.end method

.method public static ofGIF()Ljava/lang/String;
  .registers 1
  .line 289
    const-string v0, "image/gif"
    return-object v0
.end method

.method public static ofHeic()Ljava/lang/String;
  .registers 1
  .line 285
    const-string v0, "image/heic"
    return-object v0
.end method

.method public static ofJPEG()Ljava/lang/String;
  .registers 1
  .line 268
    const-string v0, "image/jpeg"
    return-object v0
.end method

.method public static ofMP4()Ljava/lang/String;
  .registers 1
  .line 301
    const-string/jumbo v0, "video/mp4"
    return-object v0
.end method

.method public static ofMPEG()Ljava/lang/String;
  .registers 1
  .line 305
    const-string/jumbo v0, "video/mpeg"
    return-object v0
.end method

.method public static ofPNG()Ljava/lang/String;
  .registers 1
  .line 264
    const-string v0, "image/png"
    return-object v0
.end method

.method public static ofWEBP()Ljava/lang/String;
  .registers 1
  .line 293
    const-string v0, "image/webp"
    return-object v0
.end method

.method public static ofWapBMP()Ljava/lang/String;
  .registers 1
  .line 281
    const-string v0, "image/vnd.wap.wbmp"
    return-object v0
.end method

.method public static ofXmsBMP()Ljava/lang/String;
  .registers 1
  .line 277
    const-string v0, "image/x-ms-bmp"
    return-object v0
.end method
