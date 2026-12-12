.class public Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;
.super Landroid/view/SurfaceView;
.source "MediaPlayerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/widget/MediaPlayerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "VideoSurfaceView"
.end annotation

.field private videoHeight:I

.field private videoWidth:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 123
    invoke-direct { p0, p1, v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 127
    invoke-direct { p0, p1, p2, v0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 131
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public adjustVideoSize(II)V
  .registers 4
    if-eqz p1, :L1
    if-nez p2, :L0
    goto :L1
  :L0
  .line 138
    iput p1, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
  .line 139
    iput p2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
  .line 140
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->getHolder()Landroid/view/SurfaceHolder;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Landroid/view/SurfaceHolder;->setFixedSize(II)V
  .line 141
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->requestLayout()V
  :L1
    return-void
.end method

.method protected onMeasure(II)V
  .registers 8
  .line 147
    iget v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->getDefaultSize(II)I
    move-result v0
  .line 148
    iget v1, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
    invoke-static { v1, p2 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->getDefaultSize(II)I
    move-result v1
  .line 149
    iget v2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
    if-lez v2, :L11
    iget v2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
    if-lez v2, :L11
  .line 150
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 151
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 152
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 153
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
    const/high16 v2, 16384
    if-ne v0, v2, :L1
    if-ne v1, v2, :L1
  .line 157
    iget v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
    mul-int v1, v0, p2
    iget v2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
    mul-int v3, p1, v2
    if-ge v1, v3, :L0
    mul-int/2addr v0, p2
  .line 158
    div-int/2addr v0, v2
    goto :L7
  :L0
    mul-int v1, v0, p2
    mul-int v3, p1, v2
    if-le v1, v3, :L5
    mul-int/2addr v2, p1
  .line 160
    div-int v1, v2, v0
    goto :L3
  :L1
    const/high16 v3, -32768
    if-ne v0, v2, :L4
  .line 164
    iget v0, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
    mul-int/2addr v0, p1
    iget v2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
    div-int/2addr v0, v2
    if-ne v1, v3, :L2
    if-le v0, p2, :L2
    goto :L5
  :L2
    move v1, v0
  :L3
    move v0, p1
    goto :L11
  :L4
    if-ne v1, v2, :L8
  .line 170
    iget v1, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
    mul-int/2addr v1, p2
    iget v2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
    div-int/2addr v1, v2
    if-ne v0, v3, :L6
    if-le v1, p1, :L6
  :L5
    move v0, p1
    goto :L7
  :L6
    move v0, v1
  :L7
    move v1, p2
    goto :L11
  :L8
  .line 175
    iget v2, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoWidth:I
  .line 176
    iget v4, p0, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->videoHeight:I
    if-ne v1, v3, :L9
    if-le v4, p2, :L9
    mul-int v1, p2, v2
  .line 179
    div-int/2addr v1, v4
    goto :L10
  :L9
    move v1, v2
    move p2, v4
  :L10
    if-ne v0, v3, :L6
    if-le v1, p1, :L6
    mul-int/2addr v4, p1
  .line 183
    div-int v1, v4, v2
    goto :L3
  :L11
  .line 187
    invoke-virtual { p0, v0, v1 }, Lcom/luck/picture/lib/widget/MediaPlayerView$VideoSurfaceView;->setMeasuredDimension(II)V
    return-void
.end method
