.class public abstract Lcn/jzvd/Jzvd;
.super Landroid/widget/FrameLayout;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnTouchListener;
.source "Jzvd.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcn/jzvd/Jzvd$ProgressTimerTask;,
    Lcn/jzvd/Jzvd$JZAutoFullscreenListener;
  }
.end annotation

.field public static CONTAINER_LIST:Ljava/util/LinkedList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedList<",
      "Landroid/view/ViewGroup;",
      ">;"
    }
  .end annotation
.end field

.field public static CURRENT_JZVD:Lcn/jzvd/Jzvd;

.field public static FULLSCREEN_ORIENTATION:I = 0

.field public static NORMAL_ORIENTATION:I = 0

.field public static ON_PLAY_PAUSE_TMP_STATE:I = 0

.field public static PROGRESS_DRAG_RATE:F = 0.0F

.field public static SAVE_PROGRESS:Z = false

.field public final static SCREEN_FULLSCREEN:I = 1

.field public final static SCREEN_NORMAL:I = 0

.field public final static SCREEN_TINY:I = 2

.field public final static STATE_AUTO_COMPLETE:I = 7

.field public final static STATE_ERROR:I = 8

.field public final static STATE_IDLE:I = -1

.field public final static STATE_NORMAL:I = 0

.field public final static STATE_PAUSE:I = 6

.field public final static STATE_PLAYING:I = 5

.field public final static STATE_PREPARED:I = 4

.field public final static STATE_PREPARING:I = 1

.field public final static STATE_PREPARING_CHANGE_URL:I = 2

.field public final static STATE_PREPARING_PLAYING:I = 3

.field public final static TAG:Ljava/lang/String; = "JZVD"

.field public final static THRESHOLD:I = 80

.field public static TOOL_BAR_EXIST:Z = false

.field public static VIDEO_IMAGE_DISPLAY_TYPE:I = 0

.field public final static VIDEO_IMAGE_DISPLAY_TYPE_ADAPTER:I = 0

.field public final static VIDEO_IMAGE_DISPLAY_TYPE_FILL_PARENT:I = 1

.field public final static VIDEO_IMAGE_DISPLAY_TYPE_FILL_SCROP:I = 2

.field public final static VIDEO_IMAGE_DISPLAY_TYPE_ORIGINAL:I = 3

.field public static WIFI_TIP_DIALOG_SHOWED:Z

.field public static backUpBufferState:I

.field public static lastAutoFullscreenTime:J

.field public static onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field protected UPDATE_PROGRESS_TIMER:Ljava/util/Timer;

.field protected blockHeight:I

.field protected blockIndex:I

.field protected blockLayoutParams:Landroid/view/ViewGroup$LayoutParams;

.field protected blockWidth:I

.field public bottomContainer:Landroid/view/ViewGroup;

.field public currentTimeTextView:Landroid/widget/TextView;

.field public fullscreenButton:Landroid/widget/ImageView;

.field protected gobakFullscreenTime:J

.field protected gotoFullscreenTime:J

.field public heightRatio:I

.field public jzDataSource:Lcn/jzvd/JZDataSource;

.field protected jzvdContext:Landroid/content/Context;

.field protected mAudioManager:Landroid/media/AudioManager;

.field protected mChangeBrightness:Z

.field protected mChangePosition:Z

.field protected mChangeVolume:Z

.field protected mCurrentPosition:J

.field protected mDownX:F

.field protected mDownY:F

.field protected mGestureDownBrightness:F

.field protected mGestureDownPosition:J

.field protected mGestureDownVolume:I

.field protected mProgressTimerTask:Lcn/jzvd/Jzvd$ProgressTimerTask;

.field protected mScreenHeight:I

.field protected mScreenWidth:I

.field protected mSeekTimePosition:J

.field protected mTouchingProgressBar:Z

.field public mediaInterface:Lcn/jzvd/JZMediaInterface;

.field public mediaInterfaceClass:Ljava/lang/Class;

.field public positionInList:I

.field public preloading:Z

.field public progressBar:Landroid/widget/SeekBar;

.field public screen:I

.field public seekToInAdvance:J

.field public seekToManulPosition:I

.field public startButton:Landroid/widget/ImageView;

.field public state:I

.field public textureView:Lcn/jzvd/JZTextureView;

.field public textureViewContainer:Landroid/view/ViewGroup;

.field public topContainer:Landroid/view/ViewGroup;

.field public totalTimeTextView:Landroid/widget/TextView;

.field public videoRotation:I

.field public widthRatio:I

.method static constructor <clinit>()V
  .registers 3
  .line 59
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    sput-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    const/4 v0, 1
  .line 60
    sput-boolean v0, Lcn/jzvd/Jzvd;->TOOL_BAR_EXIST:Z
    const/4 v1, 6
  .line 61
    sput v1, Lcn/jzvd/Jzvd;->FULLSCREEN_ORIENTATION:I
  .line 62
    sput v0, Lcn/jzvd/Jzvd;->NORMAL_ORIENTATION:I
  .line 63
    sput-boolean v0, Lcn/jzvd/Jzvd;->SAVE_PROGRESS:Z
    const/4 v0, 0
  .line 64
    sput-boolean v0, Lcn/jzvd/Jzvd;->WIFI_TIP_DIALOG_SHOWED:Z
  .line 65
    sput v0, Lcn/jzvd/Jzvd;->VIDEO_IMAGE_DISPLAY_TYPE:I
    const-wide/16 v1, 0
  .line 66
    sput-wide v1, Lcn/jzvd/Jzvd;->lastAutoFullscreenTime:J
  .line 67
    sput v0, Lcn/jzvd/Jzvd;->ON_PLAY_PAUSE_TMP_STATE:I
    const/4 v0, -1
  .line 68
    sput v0, Lcn/jzvd/Jzvd;->backUpBufferState:I
    const/high16 v0, 16256
  .line 69
    sput v0, Lcn/jzvd/Jzvd;->PROGRESS_DRAG_RATE:F
  .line 70
    new-instance v0, Lcn/jzvd/Jzvd$1;
    invoke-direct { v0 }, Lcn/jzvd/Jzvd$1;-><init>()V
    sput-object v0, Lcn/jzvd/Jzvd;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 6
  .line 144
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, -1
  .line 96
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 97
    iput v0, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v1, 0
  .line 99
    iput v1, p0, Lcn/jzvd/Jzvd;->widthRatio:I
  .line 100
    iput v1, p0, Lcn/jzvd/Jzvd;->heightRatio:I
  .line 103
    iput v0, p0, Lcn/jzvd/Jzvd;->positionInList:I
  .line 104
    iput v1, p0, Lcn/jzvd/Jzvd;->videoRotation:I
  .line 105
    iput v0, p0, Lcn/jzvd/Jzvd;->seekToManulPosition:I
    const-wide/16 v2, 0
  .line 106
    iput-wide v2, p0, Lcn/jzvd/Jzvd;->seekToInAdvance:J
  .line 115
    iput-boolean v1, p0, Lcn/jzvd/Jzvd;->preloading:Z
  .line 116
    iput-wide v2, p0, Lcn/jzvd/Jzvd;->gobakFullscreenTime:J
  .line 117
    iput-wide v2, p0, Lcn/jzvd/Jzvd;->gotoFullscreenTime:J
  .line 145
    invoke-virtual { p0, p1 }, Lcn/jzvd/Jzvd;->init(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 6
  .line 149
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p2, -1
  .line 96
    iput p2, p0, Lcn/jzvd/Jzvd;->state:I
  .line 97
    iput p2, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v0, 0
  .line 99
    iput v0, p0, Lcn/jzvd/Jzvd;->widthRatio:I
  .line 100
    iput v0, p0, Lcn/jzvd/Jzvd;->heightRatio:I
  .line 103
    iput p2, p0, Lcn/jzvd/Jzvd;->positionInList:I
  .line 104
    iput v0, p0, Lcn/jzvd/Jzvd;->videoRotation:I
  .line 105
    iput p2, p0, Lcn/jzvd/Jzvd;->seekToManulPosition:I
    const-wide/16 v1, 0
  .line 106
    iput-wide v1, p0, Lcn/jzvd/Jzvd;->seekToInAdvance:J
  .line 115
    iput-boolean v0, p0, Lcn/jzvd/Jzvd;->preloading:Z
  .line 116
    iput-wide v1, p0, Lcn/jzvd/Jzvd;->gobakFullscreenTime:J
  .line 117
    iput-wide v1, p0, Lcn/jzvd/Jzvd;->gotoFullscreenTime:J
  .line 150
    invoke-virtual { p0, p1 }, Lcn/jzvd/Jzvd;->init(Landroid/content/Context;)V
    return-void
.end method

.method public static backPress()Z
  .registers 3
  .line 234
    const-string v0, "JZVD"
    const-string v1, "backPress"
    invoke-static { v0, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 235
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->size()I
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L0
  .line 236
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->gotoNormalScreen()V
    return v1
  :L0
  .line 238
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->size()I
    move-result v0
    if-nez v0, :L1
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L1
    iget v2, v0, Lcn/jzvd/Jzvd;->screen:I
    if-eqz v2, :L1
  .line 239
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->clearFloatScreen()V
    return v1
  :L1
    const/4 v0, 0
    return v0
.end method

.method public static goOnPlayOnPause()V
  .registers 3
  .line 182
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L3
  .line 183
    iget v1, v0, Lcn/jzvd/Jzvd;->state:I
    const/4 v2, 7
    if-eq v1, v2, :L2
    if-eqz v1, :L2
    const/16 v2, 8
    if-ne v1, v2, :L0
    goto :L2
  :L0
    const/4 v2, 1
    if-ne v1, v2, :L1
  .line 189
    invoke-static { v0 }, Lcn/jzvd/Jzvd;->setCurrentJzvd(Lcn/jzvd/Jzvd;)V
  .line 190
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    iput v2, v0, Lcn/jzvd/Jzvd;->state:I
    return-void
  :L1
  .line 192
    sput v1, Lcn/jzvd/Jzvd;->ON_PLAY_PAUSE_TMP_STATE:I
  .line 193
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onStatePause()V
  .line 194
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    iget-object v0, v0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->pause()V
    return-void
  :L2
  .line 186
    invoke-static { }, Lcn/jzvd/Jzvd;->releaseAllVideos()V
  :L3
    return-void
.end method

.method public static goOnPlayOnResume()V
  .registers 4
  .line 157
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L4
  .line 158
    iget v1, v0, Lcn/jzvd/Jzvd;->state:I
    const/4 v2, 1
    const/4 v3, 6
    if-ne v1, v3, :L2
  .line 159
    sget v1, Lcn/jzvd/Jzvd;->ON_PLAY_PAUSE_TMP_STATE:I
    if-ne v1, v3, :L0
  .line 160
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onStatePause()V
  .line 161
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    iget-object v0, v0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->pause()V
    goto :L1
  :L0
  .line 163
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->onStatePlaying()V
  .line 164
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    iget-object v0, v0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->start()V
  :L1
    const/4 v0, 0
  .line 166
    sput v0, Lcn/jzvd/Jzvd;->ON_PLAY_PAUSE_TMP_STATE:I
    goto :L3
  :L2
    if-ne v1, v2, :L3
  .line 169
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->startVideo()V
  :L3
  .line 171
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    iget v1, v0, Lcn/jzvd/Jzvd;->screen:I
    if-ne v1, v2, :L4
  .line 172
    iget-object v0, v0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->hideStatusBar(Landroid/content/Context;)V
  .line 173
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    iget-object v0, v0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->hideSystemUI(Landroid/content/Context;)V
  :L4
    return-void
.end method

.method public static releaseAllVideos()V
  .registers 2
  .line 225
    const-string v0, "JZVD"
    const-string v1, "releaseAllVideos"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 226
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L0
  .line 227
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->reset()V
    const/4 v0, 0
  .line 228
    sput-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
  :L0
  .line 230
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->clear()V
    return-void
.end method

.method public static setCurrentJzvd(Lcn/jzvd/Jzvd;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "jzvd"
    }
  .end annotation
  .registers 2
  .line 246
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd;->reset()V
  :L0
  .line 247
    sput-object p0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    return-void
.end method

.method public static setTextureViewRotation(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rotation"
    }
  .end annotation
  .registers 2
  .line 251
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L0
    iget-object v0, v0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    if-eqz v0, :L0
    int-to-float p0, p0
  .line 252
    invoke-virtual { v0, p0 }, Lcn/jzvd/JZTextureView;->setRotation(F)V
  :L0
    return-void
.end method

.method public static setVideoImageDisplayType(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "type"
    }
  .end annotation
  .registers 1
  .line 257
    sput p0, Lcn/jzvd/Jzvd;->VIDEO_IMAGE_DISPLAY_TYPE:I
  .line 258
    sget-object p0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz p0, :L0
    iget-object p0, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    if-eqz p0, :L0
  .line 259
    invoke-virtual { p0 }, Lcn/jzvd/JZTextureView;->requestLayout()V
  :L0
    return-void
.end method

.method public static startFullscreenDirectly(Landroid/content/Context;Ljava/lang/Class;Lcn/jzvd/JZDataSource;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "_class",
      "jzDataSource"
    }
  .end annotation
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
  .line 204
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->hideStatusBar(Landroid/content/Context;)V
  .line 205
    sget v0, Lcn/jzvd/Jzvd;->FULLSCREEN_ORIENTATION:I
    invoke-static { p0, v0 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
  .line 206
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->hideSystemUI(Landroid/content/Context;)V
  .line 208
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    const/4 v1, 1
  :L0
  .line 210
    new-array v2, v1, [Ljava/lang/Class;
    const-class v3, Landroid/content/Context;
    const/4 v4, 0
    aput-object v3, v2, v4
    invoke-virtual { p1, v2 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object p1
  .line 211
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-virtual { p1, p0 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcn/jzvd/Jzvd;
  .line 212
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { p1, v2, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 214
    invoke-virtual { v0, p0, p1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 215
    invoke-virtual { p0, p2, v1 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;I)V
  .line 216
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
  :L1
    return-void
  :L2
    move-exception p0
  .line 220
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    goto :L4
  :L3
    move-exception p0
  .line 218
    invoke-virtual { p0 }, Ljava/lang/InstantiationException;->printStackTrace()V
  :L4
    return-void
.end method

.method public static startFullscreenDirectly(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "_class",
      "url",
      "title"
    }
  .end annotation
  .registers 5
  .line 200
    new-instance v0, Lcn/jzvd/JZDataSource;
    invoke-direct { v0, p2, p3 }, Lcn/jzvd/JZDataSource;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static { p0, p1, v0 }, Lcn/jzvd/Jzvd;->startFullscreenDirectly(Landroid/content/Context;Ljava/lang/Class;Lcn/jzvd/JZDataSource;)V
    return-void
.end method

.method public addTextureView()V
  .registers 4
  .line 816
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "addTextureView ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 817
    iget-object v0, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    if-eqz v0, :L0
    iget-object v1, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
  .line 818
    new-instance v0, Lcn/jzvd/JZTextureView;
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcn/jzvd/JZTextureView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
  .line 819
    iget-object v1, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0, v1 }, Lcn/jzvd/JZTextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V
  .line 821
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v1, 17
    const/4 v2, -1
    invoke-direct { v0, v2, v2, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 826
    iget-object v1, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    iget-object v2, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    invoke-virtual { v1, v2, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public autoFullscreen(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "x"
    }
  .end annotation
  .registers 4
  .line 1035
    sget-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz v0, :L3
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 5
    if-eq v0, v1, :L0
    const/4 v1, 6
    if-ne v0, v1, :L3
  :L0
    iget v0, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L3
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-lez p1, :L1
  .line 1040
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object p1
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
    goto :L2
  :L1
  .line 1042
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object p1
    const/16 v0, 8
    invoke-static { p1, v0 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
  :L2
  .line 1044
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->gotoFullscreen()V
  :L3
    return-void
.end method

.method public autoQuitFullscreen()V
  .registers 5
  .line 1049
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sget-wide v2, Lcn/jzvd/Jzvd;->lastAutoFullscreenTime:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 2000
    cmp-long v0, v0, v2
    if-lez v0, :L0
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 5
    if-ne v0, v1, :L0
    iget v0, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 1053
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sput-wide v0, Lcn/jzvd/Jzvd;->lastAutoFullscreenTime:J
  .line 1054
    invoke-static { }, Lcn/jzvd/Jzvd;->backPress()Z
  :L0
    return-void
.end method

.method public cancelProgressTimer()V
  .registers 2
  .line 859
    iget-object v0, p0, Lcn/jzvd/Jzvd;->UPDATE_PROGRESS_TIMER:Ljava/util/Timer;
    if-eqz v0, :L0
  .line 860
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
  :L0
  .line 862
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mProgressTimerTask:Lcn/jzvd/Jzvd$ProgressTimerTask;
    if-eqz v0, :L1
  .line 863
    invoke-virtual { v0 }, Lcn/jzvd/Jzvd$ProgressTimerTask;->cancel()Z
  :L1
    return-void
.end method

.method public changeUrl(Lcn/jzvd/JZDataSource;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "jzDataSource",
      "seekToInAdvance"
    }
  .end annotation
  .registers 4
  .line 560
    iput-object p1, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 561
    iput-wide p2, p0, Lcn/jzvd/Jzvd;->seekToInAdvance:J
  .line 562
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePreparingChangeUrl()V
    return-void
.end method

.method public clearFloatScreen()V
  .registers 3
  .line 830
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->showStatusBar(Landroid/content/Context;)V
  .line 831
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcn/jzvd/Jzvd;->NORMAL_ORIENTATION:I
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
  .line 832
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->showSystemUI(Landroid/content/Context;)V
  .line 834
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 835
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 836
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->release()V
  :L0
    const/4 v0, 0
  .line 837
    sput-object v0, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    return-void
.end method

.method protected clickFullscreen()V
  .registers 5
  .line 356
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onClick fullscreen ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "JZVD"
    invoke-static { v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 357
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v3, 7
    if-ne v0, v3, :L0
    return-void
  :L0
  .line 358
    iget v0, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v3, 1
    if-ne v0, v3, :L1
  .line 360
    invoke-static { }, Lcn/jzvd/Jzvd;->backPress()Z
    return-void
  :L1
  .line 362
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "toFullscreenActivity ["
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 363
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->gotoFullscreen()V
    return-void
.end method

.method protected clickStart()V
  .registers 5
  .line 368
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onClick start ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "JZVD"
    invoke-static { v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 369
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    if-eqz v0, :L6
    iget-object v0, v0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L6
  :L0
  .line 373
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    if-nez v0, :L2
  .line 374
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "file"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 375
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 376
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->isWifiConnected(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L1
    sget-boolean v0, Lcn/jzvd/Jzvd;->WIFI_TIP_DIALOG_SHOWED:Z
    if-nez v0, :L1
  .line 377
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->showWifiDialog()V
    return-void
  :L1
  .line 380
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
    return-void
  :L2
    const/4 v3, 5
    if-ne v0, v3, :L3
  .line 382
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v3, "pauseVideo ["
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 383
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->pause()V
  .line 384
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePause()V
    return-void
  :L3
    const/4 v1, 6
    if-ne v0, v1, :L4
  .line 386
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->start()V
  .line 387
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePlaying()V
    return-void
  :L4
    const/4 v1, 7
    if-ne v0, v1, :L5
  .line 389
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
  :L5
    return-void
  :L6
  .line 370
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcn/jzvd/R$string;->no_url:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public cloneAJzvd(Landroid/view/ViewGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "vg"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L5
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L4
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 960
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Class;
    const-class v2, Landroid/content/Context;
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-virtual { v0, v1 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  .line 961
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcn/jzvd/Jzvd;
  .line 962
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcn/jzvd/Jzvd;->setId(I)V
  .line 963
    iget v1, p0, Lcn/jzvd/Jzvd;->blockWidth:I
    invoke-virtual { v0, v1 }, Lcn/jzvd/Jzvd;->setMinimumWidth(I)V
  .line 964
    iget v1, p0, Lcn/jzvd/Jzvd;->blockHeight:I
    invoke-virtual { v0, v1 }, Lcn/jzvd/Jzvd;->setMinimumHeight(I)V
  .line 965
    iget v1, p0, Lcn/jzvd/Jzvd;->blockIndex:I
    iget-object v2, p0, Lcn/jzvd/Jzvd;->blockLayoutParams:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { p1, v0, v1, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 966
    iget-object p1, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { p1 }, Lcn/jzvd/JZDataSource;->cloneMe()Lcn/jzvd/JZDataSource;
    move-result-object p1
    iget-object v1, p0, Lcn/jzvd/Jzvd;->mediaInterfaceClass:Ljava/lang/Class;
    invoke-virtual { v0, p1, v3, v1 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;ILjava/lang/Class;)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 974
    invoke-virtual { p1 }, Ljava/lang/NoSuchMethodException;->printStackTrace()V
    goto :L6
  :L3
    move-exception p1
  .line 972
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V
    goto :L6
  :L4
    move-exception p1
  .line 970
    invoke-virtual { p1 }, Ljava/lang/InstantiationException;->printStackTrace()V
    goto :L6
  :L5
    move-exception p1
  .line 968
    invoke-virtual { p1 }, Ljava/lang/IllegalAccessException;->printStackTrace()V
  :L6
    return-void
.end method

.method public dismissBrightnessDialog()V
  .registers 1
    return-void
.end method

.method public dismissProgressDialog()V
  .registers 1
    return-void
.end method

.method public dismissVolumeDialog()V
  .registers 1
    return-void
.end method

.method public getApplicationContext()Landroid/content/Context;
  .registers 3
  .line 1091
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :L0
  .line 1093
    invoke-virtual { v0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :L0
    return-object v1
  :L0
    return-object v0
.end method

.method public getCurrentPositionWhenPlaying()J
  .catch Ljava/lang/IllegalStateException; { :L1 .. :L2 } :L3
  .registers 5
  .line 899
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 5
    const-wide/16 v2, 0
    if-eq v0, v1, :L1
    const/4 v1, 6
    if-eq v0, v1, :L1
    const/4 v1, 3
    if-ne v0, v1, :L0
    goto :L1
  :L0
    return-wide v2
  :L1
  .line 901
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->getCurrentPosition()J
    move-result-wide v0
  :L2
    return-wide v0
  :L3
    move-exception v0
  .line 903
    invoke-virtual { v0 }, Ljava/lang/IllegalStateException;->printStackTrace()V
    return-wide v2
.end method

.method public getDuration()J
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 913
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->getDuration()J
    move-result-wide v0
  :L1
    return-wide v0
  :L2
    move-exception v0
  .line 915
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public abstract getLayoutId()I
.end method

.method public gotoFullscreen()V
  .registers 4
  .line 982
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcn/jzvd/Jzvd;->gotoFullscreenTime:J
  .line 983
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 984
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v1
    iput-object v1, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
  .line 985
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    iput-object v1, p0, Lcn/jzvd/Jzvd;->blockLayoutParams:Landroid/view/ViewGroup$LayoutParams;
  .line 986
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v1
    iput v1, p0, Lcn/jzvd/Jzvd;->blockIndex:I
  .line 987
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getWidth()I
    move-result v1
    iput v1, p0, Lcn/jzvd/Jzvd;->blockWidth:I
  .line 988
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getHeight()I
    move-result v1
    iput v1, p0, Lcn/jzvd/Jzvd;->blockHeight:I
  .line 990
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 991
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->cloneAJzvd(Landroid/view/ViewGroup;)V
  .line 992
    sget-object v1, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v1, v0 }, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
  .line 993
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 995
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { v1, v2, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 997
    invoke-virtual { v0, p0, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 999
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->setScreenFullscreen()V
  .line 1000
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->hideStatusBar(Landroid/content/Context;)V
  .line 1001
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    sget v1, Lcn/jzvd/Jzvd;->FULLSCREEN_ORIENTATION:I
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
  .line 1002
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->hideSystemUI(Landroid/content/Context;)V
    return-void
.end method

.method public gotoNormalCompletion()V
  .registers 4
  .line 690
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcn/jzvd/Jzvd;->gobakFullscreenTime:J
  .line 691
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 692
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 693
    iget-object v0, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    iget-object v1, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 694
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget v1, p0, Lcn/jzvd/Jzvd;->blockIndex:I
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeViewAt(I)V
  .line 695
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget v1, p0, Lcn/jzvd/Jzvd;->blockIndex:I
    iget-object v2, p0, Lcn/jzvd/Jzvd;->blockLayoutParams:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, p0, v1, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 696
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->pop()Ljava/lang/Object;
  .line 697
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->setScreenNormal()V
  .line 698
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->showStatusBar(Landroid/content/Context;)V
  .line 699
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    sget v1, Lcn/jzvd/Jzvd;->NORMAL_ORIENTATION:I
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
  .line 700
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->showSystemUI(Landroid/content/Context;)V
    return-void
.end method

.method public gotoNormalScreen()V
  .registers 4
  .line 1007
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcn/jzvd/Jzvd;->gobakFullscreenTime:J
  .line 1008
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 1009
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 1011
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget v1, p0, Lcn/jzvd/Jzvd;->blockIndex:I
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeViewAt(I)V
  .line 1012
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget v1, p0, Lcn/jzvd/Jzvd;->blockIndex:I
    iget-object v2, p0, Lcn/jzvd/Jzvd;->blockLayoutParams:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, p0, v1, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 1013
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->pop()Ljava/lang/Object;
  .line 1015
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->setScreenNormal()V
  .line 1016
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->showStatusBar(Landroid/content/Context;)V
  .line 1017
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    sget v1, Lcn/jzvd/Jzvd;->NORMAL_ORIENTATION:I
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->setRequestedOrientation(Landroid/content/Context;I)V
  .line 1018
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->showSystemUI(Landroid/content/Context;)V
    return-void
.end method

.method public init(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 266
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getLayoutId()I
    move-result v0
    invoke-static { p1, v0, p0 }, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
  .line 267
    iput-object p1, p0, Lcn/jzvd/Jzvd;->jzvdContext:Landroid/content/Context;
  .line 268
    sget v0, Lcn/jzvd/R$id;->start:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->startButton:Landroid/widget/ImageView;
  .line 269
    sget v0, Lcn/jzvd/R$id;->fullscreen:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->fullscreenButton:Landroid/widget/ImageView;
  .line 270
    sget v0, Lcn/jzvd/R$id;->bottom_seek_progress:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/SeekBar;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
  .line 271
    sget v0, Lcn/jzvd/R$id;->current:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
  .line 272
    sget v0, Lcn/jzvd/R$id;->total:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->totalTimeTextView:Landroid/widget/TextView;
  .line 273
    sget v0, Lcn/jzvd/R$id;->layout_bottom:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->bottomContainer:Landroid/view/ViewGroup;
  .line 274
    sget v0, Lcn/jzvd/R$id;->surface_container:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
  .line 275
    sget v0, Lcn/jzvd/R$id;->layout_top:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->topContainer:Landroid/view/ViewGroup;
  .line 277
    iget-object v0, p0, Lcn/jzvd/Jzvd;->startButton:Landroid/widget/ImageView;
    if-nez v0, :L0
  .line 278
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->startButton:Landroid/widget/ImageView;
  :L0
  .line 280
    iget-object v0, p0, Lcn/jzvd/Jzvd;->fullscreenButton:Landroid/widget/ImageView;
    if-nez v0, :L1
  .line 281
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->fullscreenButton:Landroid/widget/ImageView;
  :L1
  .line 283
    iget-object v0, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    if-nez v0, :L2
  .line 284
    new-instance v0, Landroid/widget/SeekBar;
    invoke-direct { v0, p1 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
  :L2
  .line 286
    iget-object v0, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
    if-nez v0, :L3
  .line 287
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
  :L3
  .line 289
    iget-object v0, p0, Lcn/jzvd/Jzvd;->totalTimeTextView:Landroid/widget/TextView;
    if-nez v0, :L4
  .line 290
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->totalTimeTextView:Landroid/widget/TextView;
  :L4
  .line 292
    iget-object v0, p0, Lcn/jzvd/Jzvd;->bottomContainer:Landroid/view/ViewGroup;
    if-nez v0, :L5
  .line 293
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->bottomContainer:Landroid/view/ViewGroup;
  :L5
  .line 295
    iget-object v0, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    if-nez v0, :L6
  .line 296
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
  :L6
  .line 298
    iget-object v0, p0, Lcn/jzvd/Jzvd;->topContainer:Landroid/view/ViewGroup;
    if-nez v0, :L7
  .line 299
    new-instance v0, Landroid/widget/RelativeLayout;
    invoke-direct { v0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->topContainer:Landroid/view/ViewGroup;
  :L7
  .line 302
    iget-object p1, p0, Lcn/jzvd/Jzvd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 303
    iget-object p1, p0, Lcn/jzvd/Jzvd;->fullscreenButton:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 304
    iget-object p1, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    invoke-virtual { p1, p0 }, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 305
    iget-object p1, p0, Lcn/jzvd/Jzvd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 306
    iget-object p1, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 307
    iget-object p1, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 309
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I
    iput p1, p0, Lcn/jzvd/Jzvd;->mScreenWidth:I
  .line 310
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I
    iput p1, p0, Lcn/jzvd/Jzvd;->mScreenHeight:I
    const/4 p1, -1
  .line 312
    iput p1, p0, Lcn/jzvd/Jzvd;->state:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 347
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result p1
  .line 348
    sget v0, Lcn/jzvd/R$id;->start:I
    if-ne p1, v0, :L0
  .line 349
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->clickStart()V
    return-void
  :L0
  .line 350
    sget v0, Lcn/jzvd/R$id;->fullscreen:I
    if-ne p1, v0, :L1
  .line 351
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->clickFullscreen()V
  :L1
    return-void
.end method

.method public onCompletion()V
  .registers 5
  .line 669
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Runtime;->gc()V
  .line 670
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onAutoCompletion  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 671
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
  .line 672
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissBrightnessDialog()V
  .line 673
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissProgressDialog()V
  .line 674
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissVolumeDialog()V
  .line 675
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateAutoComplete()V
  .line 676
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->release()V
  .line 677
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 128
    invoke-virtual { v0, v1 }, Landroid/view/Window;->clearFlags(I)V
  .line 678
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v1 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v1
    const-wide/16 v2, 0
    invoke-static { v0, v1, v2, v3 }, Lcn/jzvd/JZUtils;->saveProgress(Landroid/content/Context;Ljava/lang/Object;J)V
  .line 680
    iget v0, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 681
    sget-object v0, Lcn/jzvd/Jzvd;->CONTAINER_LIST:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->size()I
    move-result v0
    if-nez v0, :L0
  .line 682
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->clearFloatScreen()V
    return-void
  :L0
  .line 684
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->gotoNormalCompletion()V
  :L1
    return-void
.end method

.method public onError(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "what",
      "extra"
    }
  .end annotation
  .registers 5
  .line 661
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onError "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " - "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " ["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    const/16 v0, 38
    if-eq p1, v0, :L0
    const/16 v1, -38
    if-eq p2, v1, :L0
    if-eq p1, v1, :L0
    if-eq p2, v0, :L0
    const/16 p1, -19
    if-eq p2, p1, :L0
  .line 663
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateError()V
  .line 664
    iget-object p1, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { p1 }, Lcn/jzvd/JZMediaInterface;->release()V
  :L0
    return-void
.end method

.method public onInfo(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "what",
      "extra"
    }
  .end annotation
  .registers 5
  .line 639
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onInfo what - "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " extra - "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    const-string v0, "JZVD"
    invoke-static { v0, p2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    const/4 p2, 3
    if-ne p1, p2, :L1
  .line 641
    const-string p1, "MEDIA_INFO_VIDEO_RENDERING_START"
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 642
    iget p1, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v0, 4
    if-eq p1, v0, :L0
    const/4 v0, 2
    if-eq p1, v0, :L0
    if-ne p1, p2, :L3
  :L0
  .line 645
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePlaying()V
    return-void
  :L1
    const/16 v1, 701
    if-ne p1, v1, :L2
  .line 648
    const-string p1, "MEDIA_INFO_BUFFERING_START"
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 649
    iget p1, p0, Lcn/jzvd/Jzvd;->state:I
    sput p1, Lcn/jzvd/Jzvd;->backUpBufferState:I
  .line 650
    invoke-virtual { p0, p2 }, Lcn/jzvd/Jzvd;->setState(I)V
    return-void
  :L2
    const/16 p2, 702
    if-ne p1, p2, :L3
  .line 652
    const-string p1, "MEDIA_INFO_BUFFERING_END"
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 653
    sget p1, Lcn/jzvd/Jzvd;->backUpBufferState:I
    const/4 p2, -1
    if-eq p1, p2, :L3
  .line 654
    invoke-virtual { p0, p1 }, Lcn/jzvd/Jzvd;->setState(I)V
  .line 655
    sput p2, Lcn/jzvd/Jzvd;->backUpBufferState:I
  :L3
    return-void
.end method

.method protected onMeasure(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "widthMeasureSpec",
      "heightMeasureSpec"
    }
  .end annotation
  .registers 5
  .line 797
    iget v0, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-ne v0, v1, :L0
    goto :L2
  :L0
  .line 801
    iget v0, p0, Lcn/jzvd/Jzvd;->widthRatio:I
    if-eqz v0, :L1
    iget v0, p0, Lcn/jzvd/Jzvd;->heightRatio:I
    if-eqz v0, :L1
  .line 802
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
    int-to-float p2, p1
  .line 803
    iget v0, p0, Lcn/jzvd/Jzvd;->heightRatio:I
    int-to-float v0, v0
    mul-float/2addr p2, v0
    iget v0, p0, Lcn/jzvd/Jzvd;->widthRatio:I
    int-to-float v0, v0
    div-float/2addr p2, v0
    float-to-int p2, p2
  .line 804
    invoke-virtual { p0, p1, p2 }, Lcn/jzvd/Jzvd;->setMeasuredDimension(II)V
    const/high16 v0, 16384
  .line 806
    invoke-static { p1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  .line 807
    invoke-static { p2, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
    const/4 v0, 0
  .line 808
    invoke-virtual { p0, v0 }, Lcn/jzvd/Jzvd;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroid/view/View;->measure(II)V
    return-void
  :L1
  .line 810
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
    return-void
  :L2
  .line 798
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
    return-void
.end method

.method public onPrepared()V
  .registers 3
  .line 566
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onPrepared  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 4
  .line 567
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 568
    iget-boolean v0, p0, Lcn/jzvd/Jzvd;->preloading:Z
    if-nez v0, :L0
  .line 569
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->start()V
    const/4 v0, 0
  .line 570
    iput-boolean v0, p0, Lcn/jzvd/Jzvd;->preloading:Z
  :L0
  .line 572
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, "mp3"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 573
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "wma"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 574
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, "aac"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 575
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, "m4a"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 576
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "wav"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    return-void
  :L2
  .line 577
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePlaying()V
    return-void
.end method

.method public onProgress(IJJ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "progress",
      "position",
      "duration"
    }
  .end annotation
  .registers 8
  .line 869
    iput-wide p2, p0, Lcn/jzvd/Jzvd;->mCurrentPosition:J
  .line 870
    iget-boolean v0, p0, Lcn/jzvd/Jzvd;->mTouchingProgressBar:Z
    if-nez v0, :L2
  .line 871
    iget v0, p0, Lcn/jzvd/Jzvd;->seekToManulPosition:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    if-le v0, p1, :L0
    return-void
  :L0
  .line 875
    iput v1, p0, Lcn/jzvd/Jzvd;->seekToManulPosition:I
    goto :L2
  :L1
  .line 878
    iget-object v0, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    invoke-virtual { v0, p1 }, Landroid/widget/SeekBar;->setProgress(I)V
  :L2
    const-wide/16 v0, 0
    cmp-long p1, p2, v0
    if-eqz p1, :L3
  .line 881
    iget-object p1, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
    invoke-static { p2, p3 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L3
  .line 882
    iget-object p1, p0, Lcn/jzvd/Jzvd;->totalTimeTextView:Landroid/widget/TextView;
    invoke-static { p4, p5 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "seekBar",
      "progress",
      "fromUser"
    }
  .end annotation
  .registers 6
    if-eqz p3, :L0
  .line 953
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getDuration()J
    move-result-wide v0
  .line 954
    iget-object p1, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
    int-to-long p2, p2
    mul-long/2addr p2, v0
    const-wide/16 v0, 100
    div-long/2addr p2, v0
    invoke-static { p2, p3 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method public onSeekComplete()V
  .registers 1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "seekBar"
    }
  .end annotation
  .registers 3
  .line 923
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "bottomProgress onStartTrackingTouch ["
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "] "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "JZVD"
    invoke-static { v0, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 924
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
  .line 925
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getParent()Landroid/view/ViewParent;
    move-result-object p1
  :L0
    if-eqz p1, :L1
    const/4 v0, 1
  .line 927
    invoke-interface { p1, v0 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 928
    invoke-interface { p1 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    goto :L0
  :L1
    return-void
.end method

.method public onStateAutoComplete()V
  .registers 3
  .line 631
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStateAutoComplete  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 7
  .line 632
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 633
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
  .line 634
    iget-object v0, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    const/16 v1, 100
    invoke-virtual { v0, v1 }, Landroid/widget/SeekBar;->setProgress(I)V
  .line 635
    iget-object v0, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
    iget-object v1, p0, Lcn/jzvd/Jzvd;->totalTimeTextView:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onStateError()V
  .registers 3
  .line 625
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStateError  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/16 v0, 8
  .line 626
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 627
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
    return-void
.end method

.method public onStateNormal()V
  .registers 3
  .line 532
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStateNormal  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0
  .line 533
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 534
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
  .line 535
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->release()V
  :L0
    return-void
.end method

.method public onStatePause()V
  .registers 3
  .line 619
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStatePause  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 6
  .line 620
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 621
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startProgressTimer()V
    return-void
.end method

.method public onStatePlaying()V
  .registers 6
  .line 599
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStatePlaying  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 600
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v2, 4
    if-ne v0, v2, :L1
  .line 601
    const-string v0, "onStatePlaying:STATE_PREPARED "
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 602
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "audio"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->mAudioManager:Landroid/media/AudioManager;
  .line 603
    sget-object v1, Lcn/jzvd/Jzvd;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;
    const/4 v2, 3
    const/4 v3, 2
    invoke-virtual { v0, v1, v2, v3 }, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I
  .line 604
    iget-wide v0, p0, Lcn/jzvd/Jzvd;->seekToInAdvance:J
    const-wide/16 v2, 0
    cmp-long v4, v0, v2
    if-eqz v4, :L0
  .line 605
    iget-object v4, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v4, v0, v1 }, Lcn/jzvd/JZMediaInterface;->seekTo(J)V
  .line 606
    iput-wide v2, p0, Lcn/jzvd/Jzvd;->seekToInAdvance:J
    goto :L1
  :L0
  .line 608
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v1 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v1
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->getSavedProgress(Landroid/content/Context;Ljava/lang/Object;)J
    move-result-wide v0
    cmp-long v2, v0, v2
    if-eqz v2, :L1
  .line 610
    iget-object v2, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v2, v0, v1 }, Lcn/jzvd/JZMediaInterface;->seekTo(J)V
  :L1
    const/4 v0, 5
  .line 614
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 615
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startProgressTimer()V
    return-void
.end method

.method public onStatePreparing()V
  .registers 3
  .line 539
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStatePreparing  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 1
  .line 540
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 541
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->resetProgressAndTime()V
    return-void
.end method

.method public onStatePreparingChangeUrl()V
  .registers 3
  .line 550
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStatePreparingChangeUrl  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 2
  .line 551
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
  .line 553
    invoke-static { }, Lcn/jzvd/Jzvd;->releaseAllVideos()V
  .line 554
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
    return-void
.end method

.method public onStatePreparingPlaying()V
  .registers 3
  .line 545
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onStatePreparingPlaying  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 3
  .line 546
    iput v0, p0, Lcn/jzvd/Jzvd;->state:I
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "seekBar"
    }
  .end annotation
  .registers 9
  .line 934
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "bottomProgress onStopTrackingTouch ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "JZVD"
    invoke-static { v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 935
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startProgressTimer()V
  .line 936
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
    if-eqz v0, :L1
    const/4 v3, 0
  .line 938
    invoke-interface { v0, v3 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 939
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L1
  .line 941
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v3, 5
    if-eq v0, v3, :L2
    const/4 v3, 6
    if-eq v0, v3, :L2
    return-void
  :L2
  .line 943
    invoke-virtual { p1 }, Landroid/widget/SeekBar;->getProgress()I
    move-result v0
    int-to-long v3, v0
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getDuration()J
    move-result-wide v5
    mul-long/2addr v3, v5
    const-wide/16 v5, 100
    div-long/2addr v3, v5
  .line 944
    invoke-virtual { p1 }, Landroid/widget/SeekBar;->getProgress()I
    move-result p1
    iput p1, p0, Lcn/jzvd/Jzvd;->seekToManulPosition:I
  .line 945
    iget-object p1, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { p1, v3, v4 }, Lcn/jzvd/JZMediaInterface;->seekTo(J)V
  .line 946
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "seekTo "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " ["
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 6
  .line 395
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 396
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 397
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result p1
  .line 398
    sget v2, Lcn/jzvd/R$id;->surface_container:I
    if-ne p1, v2, :L3
  .line 399
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-eqz p1, :L2
    const/4 p2, 1
    if-eq p1, p2, :L1
    const/4 p2, 2
    if-eq p1, p2, :L0
    goto :L3
  :L0
  .line 404
    invoke-virtual { p0, v0, v1 }, Lcn/jzvd/Jzvd;->touchActionMove(FF)V
    goto :L3
  :L1
  .line 407
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->touchActionUp()V
    goto :L3
  :L2
  .line 401
    invoke-virtual { p0, v0, v1 }, Lcn/jzvd/Jzvd;->touchActionDown(FF)V
  :L3
    const/4 p1, 0
    return p1
.end method

.method public onVideoSizeChanged(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "width",
      "height"
    }
  .end annotation
  .registers 5
  .line 841
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onVideoSizeChanged  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 842
    iget-object v0, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    if-eqz v0, :L1
  .line 843
    iget v1, p0, Lcn/jzvd/Jzvd;->videoRotation:I
    if-eqz v1, :L0
    int-to-float v1, v1
  .line 844
    invoke-virtual { v0, v1 }, Lcn/jzvd/JZTextureView;->setRotation(F)V
  :L0
  .line 846
    iget-object v0, p0, Lcn/jzvd/Jzvd;->textureView:Lcn/jzvd/JZTextureView;
    invoke-virtual { v0, p1, p2 }, Lcn/jzvd/JZTextureView;->setVideoSize(II)V
  :L1
    return-void
.end method

.method public reset()V
  .registers 5
  .line 707
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "reset  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 708
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 5
    if-eq v0, v1, :L0
    const/4 v1, 6
    if-ne v0, v1, :L1
  :L0
  .line 709
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getCurrentPositionWhenPlaying()J
    move-result-wide v0
  .line 710
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v3 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v3
    invoke-static { v2, v3, v0, v1 }, Lcn/jzvd/JZUtils;->saveProgress(Landroid/content/Context;Ljava/lang/Object;J)V
  :L1
  .line 712
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
  .line 713
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissBrightnessDialog()V
  .line 714
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissProgressDialog()V
  .line 715
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissVolumeDialog()V
  .line 716
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateNormal()V
  .line 717
    iget-object v0, p0, Lcn/jzvd/Jzvd;->textureViewContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->removeAllViews()V
  .line 719
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "audio"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
  .line 720
    sget-object v1, Lcn/jzvd/Jzvd;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
  .line 721
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 128
    invoke-virtual { v0, v1 }, Landroid/view/Window;->clearFlags(I)V
  .line 722
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->release()V
  :L2
    return-void
.end method

.method public resetProgressAndTime()V
  .registers 5
    const-wide/16 v0, 0
  .line 890
    iput-wide v0, p0, Lcn/jzvd/Jzvd;->mCurrentPosition:J
  .line 891
    iget-object v2, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Landroid/widget/SeekBar;->setProgress(I)V
  .line 892
    iget-object v2, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    invoke-virtual { v2, v3 }, Landroid/widget/SeekBar;->setSecondaryProgress(I)V
  .line 893
    iget-object v2, p0, Lcn/jzvd/Jzvd;->currentTimeTextView:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 894
    iget-object v2, p0, Lcn/jzvd/Jzvd;->totalTimeTextView:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setBufferProgress(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bufferProgress"
    }
  .end annotation
  .registers 3
  .line 886
    iget-object v0, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    invoke-virtual { v0, p1 }, Landroid/widget/SeekBar;->setSecondaryProgress(I)V
    return-void
.end method

.method public setMediaInterface(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mediaInterfaceClass"
    }
  .end annotation
  .registers 2
  .line 341
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->reset()V
  .line 342
    iput-object p1, p0, Lcn/jzvd/Jzvd;->mediaInterfaceClass:Ljava/lang/Class;
    return-void
.end method

.method public setScreen(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "screen"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L2
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v0, 2
    if-eq p1, v0, :L0
    return-void
  :L0
  .line 768
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->setScreenTiny()V
    return-void
  :L1
  .line 765
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->setScreenFullscreen()V
    return-void
  :L2
  .line 762
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->setScreenNormal()V
    return-void
.end method

.method public setScreenFullscreen()V
  .registers 2
    const/4 v0, 1
  .line 1026
    iput v0, p0, Lcn/jzvd/Jzvd;->screen:I
    return-void
.end method

.method public setScreenNormal()V
  .registers 2
    const/4 v0, 0
  .line 1022
    iput v0, p0, Lcn/jzvd/Jzvd;->screen:I
    return-void
.end method

.method public setScreenTiny()V
  .registers 2
    const/4 v0, 2
  .line 1030
    iput v0, p0, Lcn/jzvd/Jzvd;->screen:I
    return-void
.end method

.method public setState(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "state"
    }
  .end annotation
  .registers 2
    packed-switch p1, :L9
  :L0
    return-void
  :L1
  .line 751
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateError()V
    return-void
  :L2
  .line 754
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateAutoComplete()V
    return-void
  :L3
  .line 748
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePause()V
    return-void
  :L4
  .line 745
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePlaying()V
    return-void
  :L5
  .line 739
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePreparingPlaying()V
    return-void
  :L6
  .line 742
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePreparingChangeUrl()V
    return-void
  :L7
  .line 736
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePreparing()V
    return-void
  :L8
  .line 733
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateNormal()V
    return-void
  :L9
  .packed-switch 0
    :L8
    :L7
    :L6
    :L5
    :L0
    :L4
    :L3
    :L2
    :L1
  .end packed-switch
.end method

.method public setUp(Lcn/jzvd/JZDataSource;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "jzDataSource",
      "screen"
    }
  .end annotation
  .registers 4
  .line 324
    const-class v0, Lcn/jzvd/JZMediaSystem;
    invoke-virtual { p0, p1, p2, v0 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;ILjava/lang/Class;)V
    return-void
.end method

.method public setUp(Lcn/jzvd/JZDataSource;ILjava/lang/Class;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "jzDataSource",
      "screen",
      "mediaInterfaceClass"
    }
  .end annotation
  .registers 4
  .line 334
    iput-object p1, p0, Lcn/jzvd/Jzvd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 335
    iput p2, p0, Lcn/jzvd/Jzvd;->screen:I
  .line 336
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStateNormal()V
  .line 337
    iput-object p3, p0, Lcn/jzvd/Jzvd;->mediaInterfaceClass:Ljava/lang/Class;
    return-void
.end method

.method public setUp(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "url",
      "title"
    }
  .end annotation
  .registers 4
  .line 316
    new-instance v0, Lcn/jzvd/JZDataSource;
    invoke-direct { v0, p1, p2 }, Lcn/jzvd/JZDataSource;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    const/4 p1, 0
    invoke-virtual { p0, v0, p1 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;I)V
    return-void
.end method

.method public setUp(Ljava/lang/String;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "url",
      "title",
      "screen"
    }
  .end annotation
  .registers 5
  .line 320
    new-instance v0, Lcn/jzvd/JZDataSource;
    invoke-direct { v0, p1, p2 }, Lcn/jzvd/JZDataSource;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0, p3 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;I)V
    return-void
.end method

.method public setUp(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Class;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "url",
      "title",
      "screen",
      "mediaInterfaceClass"
    }
  .end annotation
  .registers 6
  .line 328
    new-instance v0, Lcn/jzvd/JZDataSource;
    invoke-direct { v0, p1, p2 }, Lcn/jzvd/JZDataSource;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0, p3, p4 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;ILjava/lang/Class;)V
    return-void
.end method

.method public showBrightnessDialog(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "brightnessPercent"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public showProgressDialog(FLjava/lang/String;JLjava/lang/String;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "deltaX",
      "seekTime",
      "seekTimePosition",
      "totalTime",
      "totalTimeDuration"
    }
  .end annotation
  .registers 8
    return-void
.end method

.method public showVolumeDialog(FI)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "deltaY",
      "volumePercent"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public showWifiDialog()V
  .registers 1
    return-void
.end method

.method public startPreloading()V
  .registers 2
    const/4 v0, 1
  .line 582
    iput-boolean v0, p0, Lcn/jzvd/Jzvd;->preloading:Z
  .line 583
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
    return-void
.end method

.method public startProgressTimer()V
  .registers 8
  .line 851
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "startProgressTimer:  ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 852
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
  .line 853
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcn/jzvd/Jzvd;->UPDATE_PROGRESS_TIMER:Ljava/util/Timer;
  .line 854
    new-instance v2, Lcn/jzvd/Jzvd$ProgressTimerTask;
    invoke-direct { v2, p0 }, Lcn/jzvd/Jzvd$ProgressTimerTask;-><init>(Lcn/jzvd/Jzvd;)V
    iput-object v2, p0, Lcn/jzvd/Jzvd;->mProgressTimerTask:Lcn/jzvd/Jzvd$ProgressTimerTask;
  .line 855
    iget-object v1, p0, Lcn/jzvd/Jzvd;->UPDATE_PROGRESS_TIMER:Ljava/util/Timer;
    const-wide/16 v3, 0
    const-wide/16 v5, 300
    invoke-virtual/range { v1 .. v6 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    return-void
.end method

.method public startVideo()V
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L5
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L4
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 5
  .line 774
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "startVideo ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 775
    invoke-static { p0 }, Lcn/jzvd/Jzvd;->setCurrentJzvd(Lcn/jzvd/Jzvd;)V
  :L0
  .line 777
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterfaceClass:Ljava/lang/Class;
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Class;
    const-class v2, Lcn/jzvd/Jzvd;
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-virtual { v0, v1 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  .line 778
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcn/jzvd/JZMediaInterface;
    iput-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
  :L1
    goto :L6
  :L2
    move-exception v0
  .line 786
    invoke-virtual { v0 }, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V
    goto :L6
  :L3
    move-exception v0
  .line 784
    invoke-virtual { v0 }, Ljava/lang/InstantiationException;->printStackTrace()V
    goto :L6
  :L4
    move-exception v0
  .line 782
    invoke-virtual { v0 }, Ljava/lang/IllegalAccessException;->printStackTrace()V
    goto :L6
  :L5
    move-exception v0
  .line 780
    invoke-virtual { v0 }, Ljava/lang/NoSuchMethodException;->printStackTrace()V
  :L6
  .line 788
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->addTextureView()V
  .line 789
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 128
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 791
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->onStatePreparing()V
    return-void
.end method

.method public startVideoAfterPreloading()V
  .registers 3
  .line 590
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/4 v1, 4
    if-ne v0, v1, :L0
  .line 591
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->start()V
    return-void
  :L0
    const/4 v0, 0
  .line 593
    iput-boolean v0, p0, Lcn/jzvd/Jzvd;->preloading:Z
  .line 594
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
    return-void
.end method

.method protected touchActionDown(FF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "x",
      "y"
    }
  .end annotation
  .registers 5
  .line 521
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onTouch surfaceContainer actionDown ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 1
  .line 522
    iput-boolean v0, p0, Lcn/jzvd/Jzvd;->mTouchingProgressBar:Z
  .line 524
    iput p1, p0, Lcn/jzvd/Jzvd;->mDownX:F
  .line 525
    iput p2, p0, Lcn/jzvd/Jzvd;->mDownY:F
    const/4 p1, 0
  .line 526
    iput-boolean p1, p0, Lcn/jzvd/Jzvd;->mChangeVolume:Z
  .line 527
    iput-boolean p1, p0, Lcn/jzvd/Jzvd;->mChangePosition:Z
  .line 528
    iput-boolean p1, p0, Lcn/jzvd/Jzvd;->mChangeBrightness:Z
    return-void
.end method

.method protected touchActionMove(FF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "x",
      "y"
    }
  .end annotation
  .catch Landroid/provider/Settings$SettingNotFoundException; { :L3 .. :L4 } :L5
  .registers 17
    const-string v0, "current system brightness: "
  .line 433
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "onTouch surfaceContainer actionMove ["
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "] "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "JZVD"
    invoke-static { v2, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 434
    iget v1, p0, Lcn/jzvd/Jzvd;->mDownX:F
    sub-float v4, p1, v1
  .line 435
    iget p1, p0, Lcn/jzvd/Jzvd;->mDownY:F
    sub-float p1, p2, p1
  .line 436
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v1
  .line 437
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v3
  .line 438
    iget v5, p0, Lcn/jzvd/Jzvd;->screen:I
    const/4 v11, 3
    const/4 v12, 0
    const/high16 v13, 17279
    const/4 v6, 1
    if-ne v5, v6, :L8
  .line 440
    iget v5, p0, Lcn/jzvd/Jzvd;->mDownX:F
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-static { v7 }, Lcn/jzvd/JZUtils;->getScreenWidth(Landroid/content/Context;)I
    move-result v7
    int-to-float v7, v7
    cmpl-float v5, v5, v7
    if-gtz v5, :L16
    iget v5, p0, Lcn/jzvd/Jzvd;->mDownY:F
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-static { v7 }, Lcn/jzvd/JZUtils;->getStatusBarHeight(Landroid/content/Context;)I
    move-result v7
    int-to-float v7, v7
    cmpg-float v5, v5, v7
    if-gez v5, :L0
    goto/16 :L16
  :L0
  .line 443
    iget-boolean v5, p0, Lcn/jzvd/Jzvd;->mChangePosition:Z
    if-nez v5, :L8
    iget-boolean v5, p0, Lcn/jzvd/Jzvd;->mChangeVolume:Z
    if-nez v5, :L8
    iget-boolean v5, p0, Lcn/jzvd/Jzvd;->mChangeBrightness:Z
    if-nez v5, :L8
    const/high16 v5, 17056
    cmpl-float v1, v1, v5
    if-gtz v1, :L1
    cmpl-float v3, v3, v5
    if-lez v3, :L8
  :L1
  .line 445
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->cancelProgressTimer()V
    if-ltz v1, :L2
  .line 449
    iget v0, p0, Lcn/jzvd/Jzvd;->state:I
    const/16 v1, 8
    if-eq v0, v1, :L8
  .line 450
    iput-boolean v6, p0, Lcn/jzvd/Jzvd;->mChangePosition:Z
  .line 451
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getCurrentPositionWhenPlaying()J
    move-result-wide v0
    iput-wide v0, p0, Lcn/jzvd/Jzvd;->mGestureDownPosition:J
    goto :L8
  :L2
  .line 455
    iget v1, p0, Lcn/jzvd/Jzvd;->mDownX:F
    iget v3, p0, Lcn/jzvd/Jzvd;->mScreenHeight:I
    int-to-float v3, v3
    const/high16 v5, 16128
    mul-float/2addr v3, v5
    cmpg-float v1, v1, v3
    if-gez v1, :L7
  .line 456
    iput-boolean v6, p0, Lcn/jzvd/Jzvd;->mChangeBrightness:Z
  .line 457
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
  .line 458
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    cmpg-float v3, v3, v12
    if-gez v3, :L6
  :L3
  .line 460
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v3, "screen_brightness"
    invoke-static { v1, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcn/jzvd/Jzvd;->mGestureDownBrightness:F
  .line 461
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v0, p0, Lcn/jzvd/Jzvd;->mGestureDownBrightness:F
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    goto :L8
  :L5
    move-exception v0
  .line 463
    invoke-virtual { v0 }, Landroid/provider/Settings$SettingNotFoundException;->printStackTrace()V
    goto :L8
  :L6
  .line 466
    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    mul-float/2addr v0, v13
    iput v0, p0, Lcn/jzvd/Jzvd;->mGestureDownBrightness:F
  .line 467
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "current activity brightness: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcn/jzvd/Jzvd;->mGestureDownBrightness:F
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    goto :L8
  :L7
  .line 470
    iput-boolean v6, p0, Lcn/jzvd/Jzvd;->mChangeVolume:Z
  .line 471
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mAudioManager:Landroid/media/AudioManager;
    invoke-virtual { v0, v11 }, Landroid/media/AudioManager;->getStreamVolume(I)I
    move-result v0
    iput v0, p0, Lcn/jzvd/Jzvd;->mGestureDownVolume:I
  :L8
  .line 477
    iget-boolean v0, p0, Lcn/jzvd/Jzvd;->mChangePosition:Z
    const/high16 v1, 16256
    if-eqz v0, :L11
  .line 478
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getDuration()J
    move-result-wide v9
  .line 479
    sget v0, Lcn/jzvd/Jzvd;->PROGRESS_DRAG_RATE:F
    cmpg-float v0, v0, v12
    if-gtz v0, :L9
  .line 480
    const-string v0, "error PROGRESS_DRAG_RATE value"
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 481
    sput v1, Lcn/jzvd/Jzvd;->PROGRESS_DRAG_RATE:F
  :L9
  .line 483
    iget-wide v2, p0, Lcn/jzvd/Jzvd;->mGestureDownPosition:J
    long-to-float v0, v2
    long-to-float v2, v9
    mul-float/2addr v2, v4
    iget v3, p0, Lcn/jzvd/Jzvd;->mScreenWidth:I
    int-to-float v3, v3
    sget v5, Lcn/jzvd/Jzvd;->PROGRESS_DRAG_RATE:F
    mul-float/2addr v3, v5
    div-float/2addr v2, v3
    add-float/2addr v0, v2
    float-to-int v0, v0
    int-to-long v2, v0
    iput-wide v2, p0, Lcn/jzvd/Jzvd;->mSeekTimePosition:J
    cmp-long v0, v2, v9
    if-lez v0, :L10
  .line 485
    iput-wide v9, p0, Lcn/jzvd/Jzvd;->mSeekTimePosition:J
  :L10
  .line 486
    iget-wide v2, p0, Lcn/jzvd/Jzvd;->mSeekTimePosition:J
    invoke-static { v2, v3 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object v5
  .line 487
    invoke-static { v9, v10 }, Lcn/jzvd/JZUtils;->stringForTime(J)Ljava/lang/String;
    move-result-object v8
  .line 489
    iget-wide v6, p0, Lcn/jzvd/Jzvd;->mSeekTimePosition:J
    move-object v3, p0
    invoke-virtual/range { v3 .. v10 }, Lcn/jzvd/Jzvd;->showProgressDialog(FLjava/lang/String;JLjava/lang/String;J)V
  :L11
  .line 491
    iget-boolean v0, p0, Lcn/jzvd/Jzvd;->mChangeVolume:Z
    const/high16 v2, 17096
    const/high16 v4, 16448
    if-eqz v0, :L12
    neg-float p1, p1
  .line 493
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mAudioManager:Landroid/media/AudioManager;
    invoke-virtual { v0, v11 }, Landroid/media/AudioManager;->getStreamMaxVolume(I)I
    move-result v0
    int-to-float v5, v0
    mul-float/2addr v5, p1
    mul-float/2addr v5, v4
  .line 494
    iget v6, p0, Lcn/jzvd/Jzvd;->mScreenHeight:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    float-to-int v5, v5
  .line 495
    iget-object v6, p0, Lcn/jzvd/Jzvd;->mAudioManager:Landroid/media/AudioManager;
    iget v7, p0, Lcn/jzvd/Jzvd;->mGestureDownVolume:I
    add-int/2addr v7, v5
    const/4 v5, 0
    invoke-virtual { v6, v11, v7, v5 }, Landroid/media/AudioManager;->setStreamVolume(III)V
  .line 497
    iget v5, p0, Lcn/jzvd/Jzvd;->mGestureDownVolume:I
    mul-int/lit8 v5, v5, 100
    div-int/2addr v5, v0
    int-to-float v0, v5
    mul-float v5, p1, v4
    mul-float/2addr v5, v2
    iget v6, p0, Lcn/jzvd/Jzvd;->mScreenHeight:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    add-float/2addr v0, v5
    float-to-int v0, v0
    neg-float v5, p1
  .line 498
    invoke-virtual { p0, v5, v0 }, Lcn/jzvd/Jzvd;->showVolumeDialog(FI)V
  :L12
  .line 501
    iget-boolean v0, p0, Lcn/jzvd/Jzvd;->mChangeBrightness:Z
    if-eqz v0, :L16
    neg-float p1, p1
    mul-float v0, p1, v13
    mul-float/2addr v0, v4
  .line 503
    iget v5, p0, Lcn/jzvd/Jzvd;->mScreenHeight:I
    int-to-float v5, v5
    div-float/2addr v0, v5
    float-to-int v0, v0
  .line 504
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-static { v5 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v5
  .line 505
    iget v6, p0, Lcn/jzvd/Jzvd;->mGestureDownBrightness:F
    int-to-float v0, v0
    add-float v7, v6, v0
    div-float/2addr v7, v13
    cmpl-float v7, v7, v1
    if-ltz v7, :L13
  .line 506
    iput v1, v5, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    goto :L15
  :L13
    add-float v1, v6, v0
    div-float/2addr v1, v13
    cmpg-float v1, v1, v12
    if-gtz v1, :L14
    const v0, 1008981770
  .line 508
    iput v0, v5, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    goto :L15
  :L14
    add-float/2addr v6, v0
    div-float/2addr v6, v13
  .line 510
    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
  :L15
  .line 512
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
  .line 514
    iget v0, p0, Lcn/jzvd/Jzvd;->mGestureDownBrightness:F
    mul-float/2addr v0, v2
    div-float/2addr v0, v13
    mul-float/2addr p1, v4
    mul-float/2addr p1, v2
    iget v1, p0, Lcn/jzvd/Jzvd;->mScreenHeight:I
    int-to-float v1, v1
    div-float/2addr p1, v1
    add-float/2addr v0, p1
    float-to-int p1, v0
  .line 515
    invoke-virtual { p0, p1 }, Lcn/jzvd/Jzvd;->showBrightnessDialog(I)V
  :L16
    return-void
.end method

.method protected touchActionUp()V
  .registers 7
  .line 415
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "onTouch surfaceContainer actionUp ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0
  .line 416
    iput-boolean v0, p0, Lcn/jzvd/Jzvd;->mTouchingProgressBar:Z
  .line 417
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissProgressDialog()V
  .line 418
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissVolumeDialog()V
  .line 419
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->dismissBrightnessDialog()V
  .line 420
    iget-boolean v0, p0, Lcn/jzvd/Jzvd;->mChangePosition:Z
    if-eqz v0, :L1
  .line 421
    iget-object v0, p0, Lcn/jzvd/Jzvd;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    iget-wide v1, p0, Lcn/jzvd/Jzvd;->mSeekTimePosition:J
    invoke-virtual { v0, v1, v2 }, Lcn/jzvd/JZMediaInterface;->seekTo(J)V
  .line 422
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->getDuration()J
    move-result-wide v0
  .line 423
    iget-wide v2, p0, Lcn/jzvd/Jzvd;->mSeekTimePosition:J
    const-wide/16 v4, 100
    mul-long/2addr v2, v4
    const-wide/16 v4, 0
    cmp-long v4, v0, v4
    if-nez v4, :L0
    const-wide/16 v0, 1
  :L0
    div-long/2addr v2, v0
    long-to-int v0, v2
  .line 424
    iget-object v1, p0, Lcn/jzvd/Jzvd;->progressBar:Landroid/widget/SeekBar;
    invoke-virtual { v1, v0 }, Landroid/widget/SeekBar;->setProgress(I)V
  :L1
  .line 429
    invoke-virtual { p0 }, Lcn/jzvd/Jzvd;->startProgressTimer()V
    return-void
.end method
