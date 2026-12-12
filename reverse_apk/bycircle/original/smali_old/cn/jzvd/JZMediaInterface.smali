.class public abstract Lcn/jzvd/JZMediaInterface;
.super Ljava/lang/Object;
.implements Landroid/view/TextureView$SurfaceTextureListener;
.source "JZMediaInterface.java"

.field public static SAVED_SURFACE:Landroid/graphics/SurfaceTexture;

.field public handler:Landroid/os/Handler;

.field public jzvd:Lcn/jzvd/Jzvd;

.field public mMediaHandler:Landroid/os/Handler;

.field public mMediaHandlerThread:Landroid/os/HandlerThread;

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
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput-object p1, p0, Lcn/jzvd/JZMediaInterface;->jzvd:Lcn/jzvd/Jzvd;
    return-void
.end method

.method public abstract getCurrentPosition()J
.end method

.method public abstract getDuration()J
.end method

.method public abstract isPlaying()Z
.end method

.method public abstract pause()V
.end method

.method public abstract prepare()V
.end method

.method public abstract release()V
.end method

.method public abstract seekTo(J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "time"
    }
  .end annotation
.end method

.method public abstract setSpeed(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "speed"
    }
  .end annotation
.end method

.method public abstract setSurface(Landroid/view/Surface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "surface"
    }
  .end annotation
.end method

.method public abstract setVolume(FF)V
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
.end method

.method public abstract start()V
.end method
