.class public final Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "ProductDetailActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/product/ProductDetailActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "SpecAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;",
    "Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;",
    "Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;",
    "Lcom/ltwoo/estep/module/product/ProductDetailActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Ljava/util/List;)V",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductDetailActivity;

.method public constructor <init>(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 83
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;->this$0:Lcom/ltwoo/estep/module/product/ProductDetailActivity;
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 83
    check-cast p1, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;ILcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;ILcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;)V
  .registers 5
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 99
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;
    move-result-object p1
  .line 100
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;->specTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p3, Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;->key:Ljava/lang/String;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 101
    iget-object p2, p3, Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;->value:Ljava/lang/String;
  .line 102
    const-string/jumbo p3, "true"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p3
    if-eqz p3, :L0
  .line 103
    const-string/jumbo p2, "\u2705\ufe0f"
    goto :L1
  :L0
  .line 104
    const-string p3, "false"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p3
    if-eqz p3, :L1
  .line 105
    const-string/jumbo p2, "\u274c\ufe0f"
  :L1
  .line 107
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;->specValue:Landroid/widget/TextView;
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 83
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 111
    new-instance v0, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;-><init>(Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v0
.end method
