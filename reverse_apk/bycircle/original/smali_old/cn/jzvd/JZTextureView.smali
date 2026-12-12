.class public Lcn/jzvd/JZTextureView;
.super Landroid/view/TextureView;
.source "JZTextureView.java"

.field protected final static TAG:Ljava/lang/String; = "JZResizeTextureView"

.field public currentVideoHeight:I

.field public currentVideoWidth:I

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 24
    invoke-direct { p0, p1 }, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 25
    iput p1, p0, Lcn/jzvd/JZTextureView;->currentVideoWidth:I
  .line 26
    iput p1, p0, Lcn/jzvd/JZTextureView;->currentVideoHeight:I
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
  .registers 3
  .line 30
    invoke-direct { p0, p1, p2 }, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 31
    iput p1, p0, Lcn/jzvd/JZTextureView;->currentVideoWidth:I
  .line 32
    iput p1, p0, Lcn/jzvd/JZTextureView;->currentVideoHeight:I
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
  .registers 20
    move-object/from16 v0, p0
  .line 53
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "onMeasure  ["
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual/range { p0 .. p0 }, Ljava/lang/Object;->hashCode()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "] "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "JZResizeTextureView"
    invoke-static { v2, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 54
    invoke-virtual/range { p0 .. p0 }, Lcn/jzvd/JZTextureView;->getRotation()F
    move-result v1
    float-to-int v1, v1
  .line 55
    iget v3, v0, Lcn/jzvd/JZTextureView;->currentVideoWidth:I
  .line 56
    iget v4, v0, Lcn/jzvd/JZTextureView;->currentVideoHeight:I
  .line 59
    invoke-virtual/range { p0 .. p0 }, Lcn/jzvd/JZTextureView;->getParent()Landroid/view/ViewParent;
    move-result-object v5
    check-cast v5, Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
  .line 60
    invoke-virtual/range { p0 .. p0 }, Lcn/jzvd/JZTextureView;->getParent()Landroid/view/ViewParent;
    move-result-object v6
    check-cast v6, Landroid/view/View;
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    const/16 v7, 270
    const/16 v8, 90
    if-eqz v6, :L2
    if-eqz v5, :L2
    if-eqz v3, :L2
    if-eqz v4, :L2
  .line 62
    sget v9, Lcn/jzvd/Jzvd;->VIDEO_IMAGE_DISPLAY_TYPE:I
    const/4 v10, 1
    if-ne v9, v10, :L2
    if-eq v1, v8, :L0
    if-ne v1, v7, :L1
  :L0
    move/from16 v16, v6
    move v6, v5
    move/from16 v5, v16
  :L1
    mul-int v4, v3, v5
  .line 69
    div-int/2addr v4, v6
  :L2
    if-eq v1, v8, :L4
    if-ne v1, v7, :L3
    goto :L4
  :L3
    move/from16 v9, p1
    move/from16 v10, p2
    goto :L5
  :L4
    move/from16 v10, p1
    move/from16 v9, p2
  :L5
  .line 80
    invoke-static { v3, v9 }, Lcn/jzvd/JZTextureView;->getDefaultSize(II)I
    move-result v11
  .line 81
    invoke-static { v4, v10 }, Lcn/jzvd/JZTextureView;->getDefaultSize(II)I
    move-result v12
    if-lez v3, :L16
    if-lez v4, :L16
  .line 84
    invoke-static { v9 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v11
  .line 85
    invoke-static { v9 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v12
  .line 86
    invoke-static { v10 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v13
  .line 87
    invoke-static { v10 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v14
  .line 89
    new-instance v15, Ljava/lang/StringBuilder;
    const-string v7, "widthMeasureSpec  ["
    invoke-direct { v15, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { v9 }, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v15, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "]"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-static { v2, v7 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 90
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v15, "heightMeasureSpec ["
    invoke-direct { v7, v15 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { v10 }, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v7, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-static { v2, v7 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/high16 v2, 16384
    if-ne v11, v2, :L8
    if-ne v13, v2, :L8
    mul-int v2, v3, v14
    mul-int v7, v12, v4
    if-ge v2, v7, :L6
  .line 98
    div-int v11, v2, v4
    goto :L12
  :L6
    if-le v2, v7, :L7
  .line 100
    div-int v2, v7, v3
    goto :L9
  :L7
    move v11, v12
    goto :L12
  :L8
    const/high16 v7, -32768
    if-ne v11, v2, :L10
    mul-int v2, v12, v4
  .line 105
    div-int/2addr v2, v3
    if-ne v13, v7, :L9
    if-le v2, v14, :L9
    mul-int v2, v14, v3
  .line 109
    div-int v11, v2, v4
    goto :L12
  :L9
    move v11, v12
    move v12, v2
    goto :L16
  :L10
    if-ne v13, v2, :L13
    mul-int v2, v14, v3
  .line 114
    div-int/2addr v2, v4
    if-ne v11, v7, :L11
    if-le v2, v12, :L11
    mul-int v2, v12, v4
  .line 118
    div-int/2addr v2, v3
    goto :L9
  :L11
    move v11, v2
  :L12
    move v12, v14
    goto :L16
  :L13
    if-ne v13, v7, :L14
    if-le v4, v14, :L14
    mul-int v2, v14, v3
  .line 127
    div-int/2addr v2, v4
    goto :L15
  :L14
    move v2, v3
    move v14, v4
  :L15
    if-ne v11, v7, :L11
    if-le v2, v12, :L11
    mul-int v2, v12, v4
  .line 132
    div-int/2addr v2, v3
    goto :L9
  :L16
    if-eqz v6, :L21
    if-eqz v5, :L21
    if-eqz v3, :L21
    if-eqz v4, :L21
  .line 139
    sget v2, Lcn/jzvd/Jzvd;->VIDEO_IMAGE_DISPLAY_TYPE:I
    const/4 v7, 3
    if-ne v2, v7, :L17
    goto :L22
  :L17
  .line 143
    sget v2, Lcn/jzvd/Jzvd;->VIDEO_IMAGE_DISPLAY_TYPE:I
    const/4 v7, 2
    if-ne v2, v7, :L21
    if-eq v1, v8, :L18
    const/16 v2, 270
    if-ne v1, v2, :L19
  :L18
    move/from16 v16, v6
    move v6, v5
    move/from16 v5, v16
  :L19
    int-to-double v1, v4
    int-to-double v3, v3
    div-double/2addr v1, v3
    int-to-double v3, v5
    int-to-double v7, v6
    div-double v9, v3, v7
    cmpl-double v13, v1, v9
    if-lez v13, :L20
    int-to-double v1, v11
    div-double/2addr v7, v1
    int-to-double v1, v12
    mul-double/2addr v7, v1
    double-to-int v4, v7
    move v3, v6
    goto :L22
  :L20
    cmpg-double v1, v1, v9
    if-gez v1, :L21
    int-to-double v1, v12
    div-double/2addr v3, v1
    int-to-double v1, v11
    mul-double/2addr v3, v1
    double-to-int v3, v3
    move v4, v5
    goto :L22
  :L21
    move v3, v11
    move v4, v12
  :L22
  .line 159
    invoke-virtual { v0, v3, v4 }, Lcn/jzvd/JZTextureView;->setMeasuredDimension(II)V
    return-void
.end method

.method public setRotation(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rotation"
    }
  .end annotation
  .registers 3
  .line 45
    invoke-virtual { p0 }, Lcn/jzvd/JZTextureView;->getRotation()F
    move-result v0
    cmpl-float v0, p1, v0
    if-eqz v0, :L0
  .line 46
    invoke-super { p0, p1 }, Landroid/view/TextureView;->setRotation(F)V
  .line 47
    invoke-virtual { p0 }, Lcn/jzvd/JZTextureView;->requestLayout()V
  :L0
    return-void
.end method

.method public setVideoSize(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "currentVideoWidth",
      "currentVideoHeight"
    }
  .end annotation
  .registers 4
  .line 36
    iget v0, p0, Lcn/jzvd/JZTextureView;->currentVideoWidth:I
    if-ne v0, p1, :L0
    iget v0, p0, Lcn/jzvd/JZTextureView;->currentVideoHeight:I
    if-eq v0, p2, :L1
  :L0
  .line 37
    iput p1, p0, Lcn/jzvd/JZTextureView;->currentVideoWidth:I
  .line 38
    iput p2, p0, Lcn/jzvd/JZTextureView;->currentVideoHeight:I
  .line 39
    invoke-virtual { p0 }, Lcn/jzvd/JZTextureView;->requestLayout()V
  :L1
    return-void
.end method
