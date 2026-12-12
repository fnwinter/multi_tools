.class public Lcom/youth/banner/holder/BannerImageHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BannerImageHolder.java"

.field public imageView:Landroid/widget/ImageView;

.method public constructor <init>(Landroid/view/View;)V
  .registers 2
  .line 14
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 15
    check-cast p1, Landroid/widget/ImageView;
    iput-object p1, p0, Lcom/youth/banner/holder/BannerImageHolder;->imageView:Landroid/widget/ImageView;
    return-void
.end method
