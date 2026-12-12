.class public final Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "HelpActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/help/HelpActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "CateAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;",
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

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 66
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/HelpActivity;
  .line 67
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 66
    check-cast p1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;ILcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;ILcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 75
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemHelpListBinding;
    move-result-object p1
  .line 76
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemHelpListBinding;->tvTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;->categoryName:Ljava/lang/String;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 77
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ItemHelpListBinding;->rvItem:Landroidx/recyclerview/widget/RecyclerView;
    new-instance p2, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/HelpActivity;
    iget-object p3, p3, Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;->list:Ljava/util/List;
    const-string v1, "list"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p2, v0, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V
    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 66
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 81
    new-instance p1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemHelpListBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
