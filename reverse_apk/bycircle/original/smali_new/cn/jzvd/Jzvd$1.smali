.class Lcn/jzvd/Jzvd$1;
.super Ljava/lang/Object;
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;
.source "Jzvd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcn/jzvd/Jzvd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAudioFocusChange(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "focusChange"
    }
  .end annotation
  .catch Ljava/lang/IllegalStateException; { :L1 .. :L2 } :L3
  .registers 6
    const/4 v0, -2
  .line 73
    const-string v1, "]"
    const-string v2, "JZVD"
    if-eq p1, v0, :L1
    const/4 v0, -1
    if-eq p1, v0, :L0
    goto :L5
  :L0
  .line 77
    invoke-static { }, Lcn/jzvd/Jzvd;->releaseAllVideos()V
  .line 78
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "AUDIOFOCUS_LOSS ["
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
  .line 82
    sget-object p1, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz p1, :L4
  .line 83
    iget v0, p1, Lcn/jzvd/Jzvd;->state:I
    const/4 v3, 5
    if-ne v0, v3, :L4
  .line 84
    iget-object p1, p1, Lcn/jzvd/Jzvd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->performClick()Z
  :L2
    goto :L4
  :L3
    move-exception p1
  .line 87
    invoke-virtual { p1 }, Ljava/lang/IllegalStateException;->printStackTrace()V
  :L4
  .line 89
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "AUDIOFOCUS_LOSS_TRANSIENT ["
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L5
    return-void
.end method
