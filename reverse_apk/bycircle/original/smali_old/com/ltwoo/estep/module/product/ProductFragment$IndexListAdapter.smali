.class public final Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "ProductFragment.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/product/ProductFragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "IndexListAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/product/BannerListBean;",
    "Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/product/BannerListBean;",
    "Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;",
    "Lcom/ltwoo/estep/module/product/ProductFragment;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/util/List;)V",
    "onBindViewHolder",
    "",
    "holder",
    "position",
    "",
    "item",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "VH",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductFragment;

.method public static synthetic $r8$lambda$Pw8Z1N\u002d1L3NAggbEBswnXExzp2Y(Lcom/ltwoo/estep/module/product/BannerListBean;Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Lcom/ltwoo/estep/module/product/ProductFragment;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/product/BannerListBean;Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Lcom/ltwoo/estep/module/product/ProductFragment;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/BannerListBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 148
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->this$0:Lcom/ltwoo/estep/module/product/ProductFragment;
  .line 149
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/product/BannerListBean;Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Lcom/ltwoo/estep/module/product/ProductFragment;Landroid/view/View;)V
  .registers 5
  .line 162
    iget p3, p0, Lcom/ltwoo/estep/module/product/BannerListBean;->operateType:I
    const/4 v0, 1
    if-ne p3, v0, :L0
  .line 163
    new-instance p3, Landroid/content/Intent;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->getContext()Landroid/content/Context;
    move-result-object p1
    const-class v0, Lcom/ltwoo/estep/module/product/ProductDetailActivity;
    invoke-direct { p3, p1, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 164
    const-string p1, "productId"
    iget p0, p0, Lcom/ltwoo/estep/module/product/BannerListBean;->productId:I
    invoke-virtual { p3, p1, p0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 165
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/module/product/ProductFragment;->startActivity(Landroid/content/Intent;)V
    goto :L1
  :L0
  .line 166
    iget p1, p0, Lcom/ltwoo/estep/module/product/BannerListBean;->operateType:I
    const/4 p3, 2
    if-ne p1, p3, :L1
  .line 168
    new-instance p1, Landroid/content/Intent;
    iget-object p0, p0, Lcom/ltwoo/estep/module/product/BannerListBean;->operateUrl:Ljava/lang/String;
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    const-string p3, "android.intent.action.VIEW"
    invoke-direct { p1, p3, p0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 169
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/product/ProductFragment;->startActivity(Landroid/content/Intent;)V
  :L1
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 148
    check-cast p1, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/product/BannerListBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;ILcom/ltwoo/estep/module/product/BannerListBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;ILcom/ltwoo/estep/module/product/BannerListBean;)V
  .registers 7
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 156
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemProductListBinding;
    move-result-object p2
  .line 157
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 158
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p3, Lcom/ltwoo/estep/module/product/BannerListBean;->imageUrl:Ljava/lang/String;
    const-string v2, "imageUrl"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 159
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemProductListBinding;->ivIndexProduct:Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 160
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->this$0:Lcom/ltwoo/estep/module/product/ProductFragment;
    new-instance v0, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p3, p0, p2 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/product/BannerListBean;Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Lcom/ltwoo/estep/module/product/ProductFragment;)V
    const-wide/16 p2, 500
    invoke-static { p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 148
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 175
    new-instance p1, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;-><init>(Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductListBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
