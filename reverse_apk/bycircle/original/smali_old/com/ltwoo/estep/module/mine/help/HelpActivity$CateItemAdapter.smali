.class public final Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "HelpActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/help/HelpActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "CateItemAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;",
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;",
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;",
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/help/HelpActivity;

.method public static synthetic $r8$lambda$8z4nrrI3EEYYnoHbMgS4HEST\u002dgY(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$EAnJoTACjw5TcFcv8a3lKGP7cLw(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 84
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/HelpActivity;
  .line 85
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;Landroid/view/View;)V
  .registers 5
  .line 100
    new-instance p2, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;
    invoke-direct { p2, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 101
    const-string v0, "title"
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryName:Ljava/lang/String;
    invoke-virtual { p2, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 100
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;Landroid/view/View;)V
  .registers 5
  .line 106
    new-instance p2, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;
    invoke-direct { p2, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 107
    const-string v0, "title"
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryName:Ljava/lang/String;
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 108
    const-string v0, "type"
    iget v1, p1, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryType:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 109
    const-string v0, "cateId"
    iget p1, p1, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryId:I
    invoke-virtual { p2, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 106
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 84
    check-cast p1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;ILcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;ILcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;)V
  .registers 7
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 93
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;
    move-result-object p2
  .line 94
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;->tvTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryName:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 95
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 96
    iget-object v1, p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryImg:Ljava/lang/String;
    const-string v2, "productCategoryImg"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 97
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;->ivImg:Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 98
    iget p2, p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;->productCategoryType:I
    const/4 v0, 3
    if-ne p2, v0, :L0
  .line 99
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/HelpActivity;
    new-instance v0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L1
  :L0
  .line 105
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/HelpActivity;
    new-instance v0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v0, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L1
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 84
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 115
    new-instance p1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
