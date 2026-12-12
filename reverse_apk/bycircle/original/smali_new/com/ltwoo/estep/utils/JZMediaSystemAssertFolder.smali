.class public Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;
.super Lcn/jzvd/JZMediaInterface;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;
.implements Landroid/media/MediaPlayer$OnSeekCompleteListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnInfoListener;
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;
.source "JZMediaSystemAssertFolder.java"

.field public mediaPlayer:Landroid/media/MediaPlayer;

.method public static synthetic $r8$lambda$5t0S1Im3VqudvHIgM7f4ZvEScK0(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onCompletion$7()V
    return-void
.end method

.method public static synthetic $r8$lambda$8ximWjWjlC2xTNkWcLq2ejCLhmE(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;FF)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$setVolume$5(FF)V
    return-void
.end method

.method public static synthetic $r8$lambda$CVps2CCGk9UD4v0U_1TWMrbx2Vk(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$prepare$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$C_oZPsVIjnGgNnug5t122Vgl52A(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onPrepared$6()V
    return-void
.end method

.method public static synthetic $r8$lambda$ERvsdG3OhFjxH7IAvPOLnGbgsvg(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;II)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onInfo$11(II)V
    return-void
.end method

.method public static synthetic $r8$lambda$HS2Ro1jWnzFtBrnwuD_m9kWGkks(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$start$1()V
    return-void
.end method

.method public static synthetic $r8$lambda$SZhFtMNVcxgCskJFnaVqiPMTcow(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;J)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$seekTo$3(J)V
    return-void
.end method

.method public static synthetic $r8$lambda$UxKOLA2Oi7bYjaMqmwDlJNM91N4(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$pause$2()V
    return-void
.end method

.method public static synthetic $r8$lambda$nPACVDaigjUJEUMZCcPlSiqGfVY(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;I)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onBufferingUpdate$8(I)V
    return-void
.end method

.method public static synthetic $r8$lambda$q871wR4PwU5BM5\u002dmQwqQ2zV3JFU(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;II)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onVideoSizeChanged$12(II)V
    return-void
.end method

.method public static synthetic $r8$lambda$v5yhmVPIYFIqFq6ri9_OHJRBpRg(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;II)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onError$10(II)V
    return-void
.end method

.method public static synthetic $r8$lambda$zjDckEsROj2ChwRY4tZsn12qc70(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->lambda$onSeekComplete$9()V
    return-void
.end method

.method public constructor <init>(Lcn/jzvd/Jzvd;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "jzvd"
    }
  .end annotation
  .registers 2
  .line 28
    invoke-direct { p0, p1 }, Lcn/jzvd/JZMediaInterface;-><init>(Lcn/jzvd/Jzvd;)V
    return-void
.end method

.method private synthetic lambda$onBufferingUpdate$8(I)V
  .registers 3
  .line 153
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1 }, Lcn/jzvd/Jzvd;->setBufferProgress(I)V
    return-void
.end method

.method private synthetic lambda$onCompletion$7()V
  .registers 2
  .line 148
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onCompletion()V
    return-void
.end method

.method private synthetic lambda$onError$10(II)V
  .registers 4
  .line 163
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/Jzvd;->onError(II)V
    return-void
.end method

.method private synthetic lambda$onInfo$11(II)V
  .registers 4
    const/4 v0, 3
    if-ne p1, v0, :L2
  .line 171
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    iget p1, p1, Lcn/jzvd/Jzvd;->state:I
    const/4 p2, 1
    if-eq p1, p2, :L1
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    iget p1, p1, Lcn/jzvd/Jzvd;->state:I
    const/4 p2, 2
    if-ne p1, p2, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 173
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { p1 }, Lcn/jzvd/Jzvd;->onPrepared()V
    return-void
  :L2
  .line 176
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/Jzvd;->onInfo(II)V
    return-void
.end method

.method private synthetic lambda$onPrepared$6()V
  .registers 2
  .line 143
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onPrepared()V
    return-void
.end method

.method private synthetic lambda$onSeekComplete$9()V
  .registers 2
  .line 158
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onSeekComplete()V
    return-void
.end method

.method private synthetic lambda$onVideoSizeChanged$12(II)V
  .registers 4
  .line 184
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/Jzvd;->onVideoSizeChanged(II)V
    return-void
.end method

.method private synthetic lambda$pause$2()V
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->pause()V
    return-void
.end method

.method private synthetic lambda$prepare$0()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
  :L0
  .line 41
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct { v0 }, Landroid/media/MediaPlayer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v1, 3
  .line 42
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setAudioStreamType(I)V
  .line 43
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    iget-object v1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    iget-object v1, v1, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-boolean v1, v1, Lcn/jzvd/JZDataSource;->looping:Z
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setLooping(Z)V
  .line 44
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
  .line 45
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
  .line 46
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V
  .line 47
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V
  .line 48
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V
  .line 49
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
  .line 50
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V
  .line 51
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
  .line 54
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    iget-object v1, v1, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v1 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    move-result-object v0
  .line 55
    iget-object v1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object v2
    invoke-virtual { v0 }, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J
    move-result-wide v3
    invoke-virtual { v0 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v5
    invoke-virtual/range { v1 .. v6 }, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
  .line 57
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->prepareAsync()V
  .line 58
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    new-instance v1, Landroid/view/Surface;
    iget-object v2, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    iget-object v2, v2, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    invoke-virtual { v2 }, Lcn/jzvd/JZTextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
  :L1
    return-void
  :L2
    move-exception v0
  .line 60
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    return-void
.end method

.method static synthetic lambda$release$4(Landroid/media/MediaPlayer;Landroid/os/HandlerThread;)V
  .registers 2
  .line 99
    invoke-virtual { p0 }, Landroid/media/MediaPlayer;->release()V
  .line 100
    invoke-virtual { p1 }, Landroid/os/HandlerThread;->quit()Z
    return-void
.end method

.method private synthetic lambda$seekTo$3(J)V
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 84
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    long-to-int p1, p1
    invoke-virtual { v0, p1 }, Landroid/media/MediaPlayer;->seekTo(I)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 86
    invoke-virtual { p1 }, Ljava/lang/IllegalStateException;->printStackTrace()V
    return-void
.end method

.method private synthetic lambda$setVolume$5(FF)V
  .registers 4
  .line 129
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
    invoke-virtual { v0, p1, p2 }, Landroid/media/MediaPlayer;->setVolume(FF)V
  :L0
    return-void
.end method

.method private synthetic lambda$start$1()V
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->start()V
    return-void
.end method

.method public getCurrentPosition()J
  .registers 3
  .line 109
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 110
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->getCurrentPosition()I
    move-result v0
    int-to-long v0, v0
    return-wide v0
  :L0
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public getDuration()J
  .registers 3
  .line 118
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 119
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->getDuration()I
    move-result v0
    int-to-long v0, v0
    return-wide v0
  :L0
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public isPlaying()Z
  .registers 2
  .line 77
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->isPlaying()Z
    move-result v0
    return v0
.end method

.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16
    }
    names = {
      "mediaPlayer",
      "percent"
    }
  .end annotation
  .registers 4
  .line 153
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda3;
    invoke-direct { v0, p0, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;I)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mediaPlayer"
    }
  .end annotation
  .registers 3
  .line 148
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda12;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda12;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16,
      16
    }
    names = {
      "mediaPlayer",
      "what",
      "extra"
    }
  .end annotation
  .registers 5
  .line 163
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda10;
    invoke-direct { v0, p0, p2, p3 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda10;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;II)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    const/4 p1, 1
    return p1
.end method

.method public onInfo(Landroid/media/MediaPlayer;II)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16,
      16
    }
    names = {
      "mediaPlayer",
      "what",
      "extra"
    }
  .end annotation
  .registers 5
  .line 169
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0, p2, p3 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;II)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    const/4 p1, 0
    return p1
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mediaPlayer"
    }
  .end annotation
  .registers 3
  .line 143
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda9;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda9;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public onSeekComplete(Landroid/media/MediaPlayer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mediaPlayer"
    }
  .end annotation
  .registers 3
  .line 158
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda6;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda6;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "surface",
      "width",
      "height"
    }
  .end annotation
  .registers 4
  .line 194
    const-string p2, "GD"
    const-string p3, "======= onSurfaceTextureAvailable ======="
    invoke-static { p2, p3 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 195
    sget-object p2, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
    if-nez p2, :L0
  .line 196
    sput-object p1, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
  .line 197
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->prepare()V
    return-void
  :L0
  .line 199
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->jzvd:Lcn/jzvd/Jzvd;
    iget-object p1, p1, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    sget-object p2, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
    invoke-virtual { p1, p2 }, Lcn/jzvd/JZTextureView;->setSurfaceTexture(Landroid/graphics/SurfaceTexture;)V
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "surface"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "surface",
      "width",
      "height"
    }
  .end annotation
  .registers 4
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "surface"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mediaPlayer",
      "width",
      "height"
    }
  .end annotation
  .registers 5
  .line 184
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
    new-instance v0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda2;
    invoke-direct { v0, p0, p2, p3 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;II)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public pause()V
  .registers 3
  .line 72
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public prepare()V
  .registers 3
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->release()V
  .line 34
    new-instance v0, Landroid/os/HandlerThread;
    const-string v1, "JZVD"
    invoke-direct { v0, v1 }, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandlerThread:Landroid/os/HandlerThread;
  .line 35
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandlerThread:Landroid/os/HandlerThread;
    invoke-virtual { v0 }, Landroid/os/HandlerThread;->start()V
  .line 36
    new-instance v0, Landroid/os/Handler;
    iget-object v1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandlerThread:Landroid/os/HandlerThread;
    invoke-virtual { v1 }, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
  .line 37
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->handler:Landroid/os/Handler;
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda8;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public release()V
  .registers 6
  .line 93
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandlerThread:Landroid/os/HandlerThread;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 94
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandlerThread:Landroid/os/HandlerThread;
  .line 95
    iget-object v1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v2, 0
  .line 96
    sput-object v2, Lcn/jzvd/JZMediaInterface;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
  .line 98
    iget-object v3, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    new-instance v4, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda11;
    invoke-direct { v4, v1, v0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda11;-><init>(Landroid/media/MediaPlayer;Landroid/os/HandlerThread;)V
    invoke-virtual { v3, v4 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 102
    iput-object v2, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
  :L0
    return-void
.end method

.method public seekTo(J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "time"
    }
  .end annotation
  .registers 5
  .line 82
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;J)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public setSpeed(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "speed"
    }
  .end annotation
  .registers 3
  .line 136
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;
    move-result-object v0
  .line 137
    invoke-virtual { v0, p1 }, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;
  .line 138
    iget-object p1, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { p1, v0 }, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    return-void
.end method

.method public setSurface(Landroid/view/Surface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "surface"
    }
  .end annotation
  .registers 3
  .line 189
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p1 }, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    return-void
.end method

.method public setVolume(FF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "leftVolume",
      "rightVolume"
    }
  .end annotation
  .registers 5
  .line 127
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    if-nez v0, :L0
    return-void
  :L0
  .line 128
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda7;
    invoke-direct { v1, p0, p1, p2 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;FF)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public start()V
  .registers 3
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
