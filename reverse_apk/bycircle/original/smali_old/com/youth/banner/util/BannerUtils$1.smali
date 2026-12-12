.class Lcom/youth/banner/util/BannerUtils$1;
.super Landroid/view/ViewOutlineProvider;
.source "BannerUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/youth/banner/util/BannerUtils;->setBannerRound(Landroid/view/View;F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$radius:F

.method constructor <init>(F)V
  .registers 2
  .line 72
    iput p1, p0, Lcom/youth/banner/util/BannerUtils$1;->val$radius:F
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 9
  .line 75
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v4
    iget v5, p0, Lcom/youth/banner/util/BannerUtils$1;->val$radius:F
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p2
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Outline;->setRoundRect(IIIIF)V
    return-void
.end method
