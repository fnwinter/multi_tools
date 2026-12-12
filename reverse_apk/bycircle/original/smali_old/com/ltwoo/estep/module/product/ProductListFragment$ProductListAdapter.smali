.class public final Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "ProductListFragment.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/product/ProductListFragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "ProductListAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;",
    "Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;",
    "Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;",
    "Lcom/ltwoo/estep/module/product/ProductListFragment;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/product/ProductListFragment;Ljava/util/List;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductListFragment;

.method public static synthetic $r8$lambda$qPI4adYJRMIGwmR8a0G9aLFXirM(Lcom/ltwoo/estep/module/product/ProductListFragment;Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/product/ProductListFragment;Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/product/ProductListFragment;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 78
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;->this$0:Lcom/ltwoo/estep/module/product/ProductListFragment;
  .line 79
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/product/ProductListFragment;Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;Landroid/view/View;)V
  .registers 5
  .line 94
    new-instance p2, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/product/ProductDetailActivity;
    invoke-direct { p2, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 95
    const-string v0, "productId"
    iget p1, p1, Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;->id:I
    invoke-virtual { p2, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 94
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/product/ProductListFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 78
    check-cast p1, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;ILcom/ltwoo/estep/module/product/ProductsListBean$DataBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;ILcom/ltwoo/estep/module/product/ProductsListBean$DataBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 87
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemProductBinding;
    move-result-object p1
  .line 88
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemProductBinding;->tvProduct:Landroid/widget/TextView;
    if-eqz p3, :L0
    iget-object v0, p3, Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;->productName:Ljava/lang/String;
    if-eqz v0, :L0
    goto :L1
  :L0
    const-string v0, ""
  :L1
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 89
    iget-object p2, p0, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;->this$0:Lcom/ltwoo/estep/module/product/ProductListFragment;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/product/ProductListFragment;->requireContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p2
  .line 90
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p3, Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;->imageUrl:Ljava/lang/String;
    const-string v1, "imageUrl"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p2
  .line 91
    iget-object v0, p1, Lcom/ltwoo/estep/databinding/ItemProductBinding;->ivProduct:Landroid/widget/ImageView;
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 92
    invoke-virtual { p1 }, Lcom/ltwoo/estep/databinding/ItemProductBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object p1
    iget-object p2, p0, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;->this$0:Lcom/ltwoo/estep/module/product/ProductListFragment;
    new-instance v0, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/product/ProductListFragment;Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;)V
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 78
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 100
    new-instance p1, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;-><init>(Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
