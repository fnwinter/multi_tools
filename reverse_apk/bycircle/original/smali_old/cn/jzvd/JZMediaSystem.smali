.class public Lcn/jzvd/JZMediaSystem;
.super Lcn/jzvd/JZMediaInterface;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;
.implements Landroid/media/MediaPlayer$OnSeekCompleteListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnInfoListener;
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;
.source "JZMediaSystem.java"

.field public mediaPlayer:Landroid/media/MediaPlayer;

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
  .line 23
    invoke-direct { p0, p1 }, Lcn/jzvd/JZMediaInterface;-><init>(Lcn/jzvd/Jzvd;)V
    return-void
.end method

.method static synthetic lambda$release$4(Landroid/media/MediaPlayer;Landroid/os/HandlerThread;)V
  .registers 3
    const/4 v0, 0
  .line 93
    invoke-virtual { p0, v0 }, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
  .line 94
    invoke-virtual { p0 }, Landroid/media/MediaPlayer;->release()V
  .line 95
    invoke-virtual { p1 }, Landroid/os/HandlerThread;->quit()Z
    return-void
.end method

.method public getCurrentPosition()J
  .registers 3
  .line 104
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 105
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
  .line 113
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 114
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
  .line 71
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->isPlaying()Z
    move-result v0
    return v0
.end method

.method synthetic lambda$onBufferingUpdate$8$cn\u002djzvd\u002dJZMediaSystem(I)V
  .registers 3
  .line 149
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1 }, Lcn/jzvd/Jzvd;->setBufferProgress(I)V
    return-void
.end method

.method synthetic lambda$onCompletion$7$cn\u002djzvd\u002dJZMediaSystem()V
  .registers 2
  .line 144
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onCompletion()V
    return-void
.end method

.method synthetic lambda$onError$10$cn\u002djzvd\u002dJZMediaSystem(II)V
  .registers 4
  .line 159
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/Jzvd;->onError(II)V
    return-void
.end method

.method synthetic lambda$onInfo$11$cn\u002djzvd\u002dJZMediaSystem(II)V
  .registers 4
  .line 165
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/Jzvd;->onInfo(II)V
    return-void
.end method

.method synthetic lambda$onPrepared$6$cn\u002djzvd\u002dJZMediaSystem()V
  .registers 2
  .line 139
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onPrepared()V
    return-void
.end method

.method synthetic lambda$onSeekComplete$9$cn\u002djzvd\u002dJZMediaSystem()V
  .registers 2
  .line 154
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onSeekComplete()V
    return-void
.end method

.method synthetic lambda$onVideoSizeChanged$12$cn\u002djzvd\u002dJZMediaSystem(II)V
  .registers 4
  .line 171
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/Jzvd;->onVideoSizeChanged(II)V
    return-void
.end method

.method synthetic lambda$pause$2$cn\u002djzvd\u002dJZMediaSystem()V
  .registers 2
  .line 66
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->pause()V
    return-void
.end method

.method synthetic lambda$prepare$0$cn\u002djzvd\u002dJZMediaSystem()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  :L0
  .line 36
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct { v0 }, Landroid/media/MediaPlayer;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v1, 3
  .line 37
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setAudioStreamType(I)V
  .line 38
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    iget-object v1, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    iget-object v1, v1, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-boolean v1, v1, Lcn/jzvd/JZDataSource;->looping:Z
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setLooping(Z)V
  .line 39
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
  .line 40
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
  .line 41
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V
  .line 42
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V
  .line 43
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V
  .line 44
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
  .line 45
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V
  .line 46
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p0 }, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
  .line 47
    const-class v0, Landroid/media/MediaPlayer;
  .line 49
    const-string v2, "setDataSource"
    const/4 v3, 2
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/lang/String;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-class v4, Ljava/util/Map;
    aput-object v4, v3, v1
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 50
    iget-object v1, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    iget-object v2, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    iget-object v2, v2, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v2 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    iget-object v3, v3, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-object v3, v3, Lcn/jzvd/JZDataSource;->headerMap:Ljava/util/HashMap;
    filled-new-array { v2, v3 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 51
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->prepareAsync()V
  .line 52
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    new-instance v1, Landroid/view/Surface;
    sget-object v2, Lcn/jzvd/JZMediaSystem;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
    invoke-direct { v1, v2 }, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 54
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method synthetic lambda$seekTo$3$cn\u002djzvd\u002dJZMediaSystem(J)V
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 78
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    long-to-int p1, p1
    invoke-virtual { v0, p1 }, Landroid/media/MediaPlayer;->seekTo(I)V
  :L1
    goto :L3
  :L2
    move-exception p1
  .line 80
    invoke-virtual { p1 }, Ljava/lang/IllegalStateException;->printStackTrace()V
  :L3
    return-void
.end method

.method synthetic lambda$setVolume$5$cn\u002djzvd\u002dJZMediaSystem(FF)V
  .registers 4
  .line 124
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
    invoke-virtual { v0, p1, p2 }, Landroid/media/MediaPlayer;->setVolume(FF)V
  :L0
    return-void
.end method

.method synthetic lambda$start$1$cn\u002djzvd\u002dJZMediaSystem()V
  .registers 2
  .line 61
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->start()V
    return-void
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
  .line 149
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;
    invoke-direct { v0, p0, p2 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda2;-><init>(Lcn/jzvd/JZMediaSystem;I)V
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
  .line 144
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda11;
    invoke-direct { v0, p0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda11;-><init>(Lcn/jzvd/JZMediaSystem;)V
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
  .line 159
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda3;
    invoke-direct { v0, p0, p2, p3 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda3;-><init>(Lcn/jzvd/JZMediaSystem;II)V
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
  .line 165
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda8;
    invoke-direct { v0, p0, p2, p3 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda8;-><init>(Lcn/jzvd/JZMediaSystem;II)V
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
  .line 139
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda0;-><init>(Lcn/jzvd/JZMediaSystem;)V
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
  .line 154
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda12;
    invoke-direct { v0, p0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda12;-><init>(Lcn/jzvd/JZMediaSystem;)V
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
  .line 181
    sget-object p2, Lcn/jzvd/JZMediaSystem;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
    if-nez p2, :L0
  .line 182
    sput-object p1, Lcn/jzvd/JZMediaSystem;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
  .line 183
    invoke-virtual { p0 }, Lcn/jzvd/JZMediaSystem;->prepare()V
    goto :L1
  :L0
  .line 185
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->jzvd:Lcn/jzvd/Jzvd;
    iget-object p1, p1, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    sget-object p2, Lcn/jzvd/JZMediaSystem;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
    invoke-virtual { p1, p2 }, Lcn/jzvd/JZTextureView;->setSurfaceTexture(Landroid/graphics/SurfaceTexture;)V
  :L1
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
  .line 171
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
    new-instance v0, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda6;
    invoke-direct { v0, p0, p2, p3 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda6;-><init>(Lcn/jzvd/JZMediaSystem;II)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public pause()V
  .registers 3
  .line 66
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda7;
    invoke-direct { v1, p0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda7;-><init>(Lcn/jzvd/JZMediaSystem;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public prepare()V
  .registers 3
  .line 28
    invoke-virtual { p0 }, Lcn/jzvd/JZMediaSystem;->release()V
  .line 29
    new-instance v0, Landroid/os/HandlerThread;
    const-string v1, "JZVD"
    invoke-direct { v0, v1 }, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandlerThread:Landroid/os/HandlerThread;
  .line 30
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandlerThread:Landroid/os/HandlerThread;
    invoke-virtual { v0 }, Landroid/os/HandlerThread;->start()V
  .line 31
    new-instance v0, Landroid/os/Handler;
    iget-object v1, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandlerThread:Landroid/os/HandlerThread;
    invoke-virtual { v1 }, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
  .line 32
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZMediaSystem;->handler:Landroid/os/Handler;
  .line 34
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda4;-><init>(Lcn/jzvd/JZMediaSystem;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public release()V
  .registers 6
  .line 87
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    if-eqz v0, :L0
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandlerThread:Landroid/os/HandlerThread;
    if-eqz v0, :L0
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 88
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandlerThread:Landroid/os/HandlerThread;
  .line 89
    iget-object v1, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v2, 0
  .line 90
    sput-object v2, Lcn/jzvd/JZMediaInterface;->SAVED_SURFACE:Landroid/graphics/SurfaceTexture;
  .line 92
    iget-object v3, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    new-instance v4, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;
    invoke-direct { v4, v1, v0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda9;-><init>(Landroid/media/MediaPlayer;Landroid/os/HandlerThread;)V
    invoke-virtual { v3, v4 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 97
    iput-object v2, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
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
  .line 76
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0, p1, p2 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda5;-><init>(Lcn/jzvd/JZMediaSystem;J)V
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
  .line 131
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;
    move-result-object v0
  .line 132
    invoke-virtual { v0, p1 }, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;
  .line 133
    iget-object p1, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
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
  .line 176
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mediaPlayer:Landroid/media/MediaPlayer;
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
  .line 122
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    if-nez v0, :L0
    return-void
  :L0
  .line 123
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0, p1, p2 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda1;-><init>(Lcn/jzvd/JZMediaSystem;FF)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public start()V
  .registers 3
  .line 61
    iget-object v0, p0, Lcn/jzvd/JZMediaSystem;->mMediaHandler:Landroid/os/Handler;
    new-instance v1, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda10;
    invoke-direct { v1, p0 }, Lcn/jzvd/JZMediaSystem$$ExternalSyntheticLambda10;-><init>(Lcn/jzvd/JZMediaSystem;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
