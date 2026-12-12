.class public Lcom/flyco/tablayout/utils/UnreadMsgUtils;
.super Ljava/lang/Object;
.source "UnreadMsgUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static setSize(Lcom/flyco/tablayout/widget/MsgView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "rtv",
      "size"
    }
  .end annotation
  .registers 3
    if-nez p0, :L0
    return-void
  :L0
  .line 53
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 54
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 55
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 56
    invoke-virtual { p0, v0 }, Lcom/flyco/tablayout/widget/MsgView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public static show(Lcom/flyco/tablayout/widget/MsgView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "msgView",
      "num"
    }
  .end annotation
  .registers 9
    if-nez p0, :L0
    return-void
  :L0
  .line 21
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 22
    invoke-virtual { p0 }, Lcom/flyco/tablayout/widget/MsgView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    const/4 v2, 0
  .line 23
    invoke-virtual { p0, v2 }, Lcom/flyco/tablayout/widget/MsgView;->setVisibility(I)V
  .line 24
    const-string v3, ""
    if-gtz p1, :L1
  .line 25
    invoke-virtual { p0, v2 }, Lcom/flyco/tablayout/widget/MsgView;->setStrokeWidth(I)V
  .line 26
    invoke-virtual { p0, v3 }, Lcom/flyco/tablayout/widget/MsgView;->setText(Ljava/lang/CharSequence;)V
  .line 28
    iget p1, v1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v2, 16544
    mul-float/2addr p1, v2
    float-to-int p1, p1
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 29
    iget p1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, v2
    float-to-int p1, p1
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 30
    invoke-virtual { p0, v0 }, Lcom/flyco/tablayout/widget/MsgView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
  :L1
  .line 32
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v5, 16784
    mul-float/2addr v4, v5
    float-to-int v4, v4
    iput v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I
    if-lez p1, :L2
    const/16 v4, 10
    if-ge p1, v4, :L2
  .line 34
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v5
    float-to-int v1, v1
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 35
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/flyco/tablayout/widget/MsgView;->setText(Ljava/lang/CharSequence;)V
    goto :L4
  :L2
    const/16 v4, 9
    const/4 v5, -2
    const/high16 v6, 16576
    if-le p1, v4, :L3
    const/16 v4, 100
    if-ge p1, v4, :L3
  .line 37
    iput v5, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 38
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v4, v6
    float-to-int v4, v4
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v6
    float-to-int v1, v1
    invoke-virtual { p0, v4, v2, v1, v2 }, Lcom/flyco/tablayout/widget/MsgView;->setPadding(IIII)V
  .line 39
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/flyco/tablayout/widget/MsgView;->setText(Ljava/lang/CharSequence;)V
    goto :L4
  :L3
  .line 41
    iput v5, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 42
    iget p1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, v6
    float-to-int p1, p1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v6
    float-to-int v1, v1
    invoke-virtual { p0, p1, v2, v1, v2 }, Lcom/flyco/tablayout/widget/MsgView;->setPadding(IIII)V
  .line 43
    const-string p1, "99+"
    invoke-virtual { p0, p1 }, Lcom/flyco/tablayout/widget/MsgView;->setText(Ljava/lang/CharSequence;)V
  :L4
  .line 45
    invoke-virtual { p0, v0 }, Lcom/flyco/tablayout/widget/MsgView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method
