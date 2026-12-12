.class public Lcom/luck/picture/lib/widget/MediaPlayerView;
.super Landroid/widget/FrameLayout;
.implements Landroid/view/SurfaceHolder$Callback;
.source "MediaPlayerView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
  }
.end annotation

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 31
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 32
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 36
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 37
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 41
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 42
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/widget/MediaPlayerView;)Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
  .registers 1
  .line 26
    iget-object p0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    return-object p0
.end method

.method private init()V
  .registers 4
  .line 46
    new-instance v0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
  .line 47
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/16 v1, 17
  .line 48
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 49
    iget-object v1, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    invoke-virtual { v1, v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 51
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView;->addView(Landroid/view/View;)V
  .line 52
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->getHolder()Landroid/view/SurfaceHolder;
    move-result-object v0
  .line 53
    invoke-interface { v0, v2 }, Landroid/view/SurfaceHolder;->setFormat(I)V
  .line 54
    invoke-interface { v0, p0 }, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V
    return-void
.end method

.method public clearCanvas()V
  .registers 3
  .line 108
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->getHolder()Landroid/view/SurfaceHolder;
    move-result-object v0
    const/4 v1, -1
    invoke-interface { v0, v1 }, Landroid/view/SurfaceHolder;->setFormat(I)V
  .line 109
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->getHolder()Landroid/view/SurfaceHolder;
    move-result-object v0
    const/4 v1, -2
    invoke-interface { v0, v1 }, Landroid/view/SurfaceHolder;->setFormat(I)V
    return-void
.end method

.method public getMediaPlayer()Landroid/media/MediaPlayer;
  .registers 2
  .line 71
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    return-object v0
.end method

.method public getSurfaceView()Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
  .registers 2
  .line 75
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->surfaceView:Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
    return-object v0
.end method

.method public initMediaPlayer()Landroid/media/MediaPlayer;
  .registers 3
  .line 58
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    if-nez v0, :L0
  .line 59
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct { v0 }, Landroid/media/MediaPlayer;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
  :L0
  .line 61
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    new-instance v1, Lcom/luck/picture/lib/widget/MediaPlayerView$1;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$1;-><init>(Lcom/luck/picture/lib/widget/MediaPlayerView;)V
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
  .line 67
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    return-object v0
.end method

.method public release()V
  .registers 3
  .line 193
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L0
  .line 194
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->release()V
  .line 195
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
  .line 196
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
  .line 197
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
  .line 198
    iput-object v1, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
  :L0
    return-void
.end method

.method public start(Ljava/lang/String;)V
  .catch Ljava/io/IOException; { :L0 .. :L3 } :L4
  .registers 4
  :L0
  .line 80
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  .line 81
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    goto :L2
  :L1
  .line 83
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p1 }, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V
  :L2
  .line 85
    iget-object p1, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { p1 }, Landroid/media/MediaPlayer;->prepareAsync()V
  :L3
    goto :L5
  :L4
    move-exception p1
  .line 87
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L5
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
  .registers 5
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
  .registers 4
  .line 93
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setAudioStreamType(I)V
  .line 94
    iget-object v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-virtual { v0, p1 }, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
  .registers 2
    return-void
.end method
