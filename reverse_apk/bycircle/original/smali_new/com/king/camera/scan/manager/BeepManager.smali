.class public final Lcom/king/camera/scan/manager/BeepManager;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Ljava/io/Closeable;
.source "BeepManager.java"

.field private final static VIBRATE_DURATION:J = 100L

.field private final context:Landroid/content/Context;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private playBeep:Z

.field private vibrate:Z

.field private vibrator:Landroid/os/Vibrator;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 49
    iput-object p1, p0, Lcom/king/camera/scan/manager/BeepManager;->context:Landroid/content/Context;
    const/4 p1, 0
  .line 50
    iput-object p1, p0, Lcom/king/camera/scan/manager/BeepManager;->mediaPlayer:Landroid/media/MediaPlayer;
  .line 51
    invoke-direct { p0 }, Lcom/king/camera/scan/manager/BeepManager;->updatePrefs()V
    return-void
.end method

.method private buildMediaPlayer(Landroid/content/Context;)Landroid/media/MediaPlayer;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 9
  .line 89
    new-instance v1, Landroid/media/MediaPlayer;
    invoke-direct { v1 }, Landroid/media/MediaPlayer;-><init>()V
  :L0
  .line 91
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget v0, Lcom/king/camera/scan/R$raw;->camera_scan_beep:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;
    move-result-object p1
  .line 92
    invoke-virtual { p1 }, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object v2
    invoke-virtual { p1 }, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J
    move-result-wide v3
    invoke-virtual { p1 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v5
    invoke-virtual/range { v1 .. v6 }, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
  .line 93
    invoke-virtual { v1, p0 }, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
    const/4 p1, 0
  .line 94
    invoke-virtual { v1, p1 }, Landroid/media/MediaPlayer;->setLooping(Z)V
  .line 95
    invoke-virtual { v1 }, Landroid/media/MediaPlayer;->prepare()V
  :L1
    return-object v1
  :L2
    move-exception v0
    move-object p1, v0
  .line 98
    invoke-static { p1 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
  .line 99
    invoke-virtual { v1 }, Landroid/media/MediaPlayer;->release()V
    const/4 p1, 0
    return-object p1
.end method

.method private declared-synchronized updatePrefs()V
  .catchall { :L0 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
    monitor-enter p0
  :L0
  .line 63
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->mediaPlayer:Landroid/media/MediaPlayer;
    if-nez v0, :L1
  .line 64
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->context:Landroid/content/Context;
    invoke-direct { p0, v0 }, Lcom/king/camera/scan/manager/BeepManager;->buildMediaPlayer(Landroid/content/Context;)Landroid/media/MediaPlayer;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->mediaPlayer:Landroid/media/MediaPlayer;
  :L1
  .line 66
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrator:Landroid/os/Vibrator;
    if-nez v0, :L3
  .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 31
    if-lt v0, v1, :L2
  .line 68
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->context:Landroid/content/Context;
    const-string/jumbo v1, "vibrator_manager"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/VibratorManager;
    invoke-virtual { v0 }, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrator:Landroid/os/Vibrator;
    goto :L3
  :L2
  .line 70
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->context:Landroid/content/Context;
    const-string/jumbo v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrator:Landroid/os/Vibrator;
  :L3
  .line 73
    monitor-exit p0
    return-void
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public declared-synchronized close()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L5 } :L2
  .catchall { :L6 .. :L7 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 114
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L5
  .line 115
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->release()V
    const/4 v0, 0
  .line 116
    iput-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->mediaPlayer:Landroid/media/MediaPlayer;
  :L1
    goto :L5
  :L2
    move-exception v0
    goto :L6
  :L3
    move-exception v0
  :L4
  .line 119
    invoke-static { v0 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
  :L5
  .line 121
    monitor-exit p0
    return-void
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method public declared-synchronized onError(Landroid/media/MediaPlayer;II)Z
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 106
    invoke-virtual { p0 }, Lcom/king/camera/scan/manager/BeepManager;->close()V
  .line 107
    invoke-direct { p0 }, Lcom/king/camera/scan/manager/BeepManager;->updatePrefs()V
  :L1
  .line 108
    monitor-exit p0
    const/4 p1, 1
    return p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized playBeepSoundAndVibrate()V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
    monitor-enter p0
  :L0
  .line 76
    iget-boolean v0, p0, Lcom/king/camera/scan/manager/BeepManager;->playBeep:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->mediaPlayer:Landroid/media/MediaPlayer;
    if-eqz v0, :L1
  .line 77
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->start()V
  :L1
  .line 79
    iget-boolean v0, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrate:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrator:Landroid/os/Vibrator;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/os/Vibrator;->hasVibrator()Z
    move-result v0
    if-eqz v0, :L2
  .line 81
    iget-object v0, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrator:Landroid/os/Vibrator;
    const-wide/16 v1, 100
    const/4 v3, -1
    invoke-static { v1, v2, v3 }, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
  :L2
  .line 86
    monitor-exit p0
    return-void
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method public setPlayBeep(Z)V
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/king/camera/scan/manager/BeepManager;->playBeep:Z
    return-void
.end method

.method public setVibrate(Z)V
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/king/camera/scan/manager/BeepManager;->vibrate:Z
    return-void
.end method
