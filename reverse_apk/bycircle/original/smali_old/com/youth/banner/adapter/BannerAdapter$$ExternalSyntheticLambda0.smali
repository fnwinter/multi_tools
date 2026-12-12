.class public final synthetic Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/youth/banner/adapter/BannerAdapter;

.field public final synthetic f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public synthetic constructor <init>(Lcom/youth/banner/adapter/BannerAdapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/youth/banner/adapter/BannerAdapter;
    iput-object p2, p0, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/youth/banner/adapter/BannerAdapter;
    iget-object v1, p0, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0, v1, p1 }, Lcom/youth/banner/adapter/BannerAdapter;->lambda$onCreateViewHolder$1$com\u002dyouth\u002dbanner\u002dadapter\u002dBannerAdapter(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    return-void
.end method
