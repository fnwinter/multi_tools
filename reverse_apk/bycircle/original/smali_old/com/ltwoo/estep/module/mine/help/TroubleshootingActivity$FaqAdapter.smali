.class public final Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "TroubleshootingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "FaqAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;",
    "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Ljava/util/List;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;

.method public static synthetic $r8$lambda$\u002dIu0g0h50DRecphzSJk0YF7zLg0(Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;ILandroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;ILandroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 56
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;
  .line 57
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;ILandroid/view/View;)V
  .registers 4
  .line 74
    iget-boolean p3, p0, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;->isShow:Z
    xor-int/lit8 p3, p3, 1
    iput-boolean p3, p0, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;->isShow:Z
  .line 75
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;->notifyItemChanged(I)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 56
    check-cast p1, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;ILcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;ILcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;)V
  .registers 12
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 65
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemFaqBinding;
    move-result-object v0
  .line 66
    iget-object v1, v0, Lcom/ltwoo/estep/databinding/ItemFaqBinding;->tvQuestion:Landroid/widget/TextView;
    add-int/lit8 v2, p2, 1
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v3, p3, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;->question:Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, ". "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 67
    iget-object v1, v0, Lcom/ltwoo/estep/databinding/ItemFaqBinding;->tvAnswer:Landroid/widget/TextView;
    iget-object v2, p3, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;->answer:Ljava/lang/String;
    const-string v3, "answer"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v6, 4
    const/4 v7, 0
    const-string v3, "<br/>"
    const-string v4, "\n"
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 68
    iget-boolean v1, p3, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;->isShow:Z
    if-eqz v1, :L0
  .line 69
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ItemFaqBinding;->tvAnswer:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L1
  :L0
  .line 71
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ItemFaqBinding;->tvAnswer:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 73
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;->itemView:Landroid/view/View;
    new-instance v0, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p3, p0, p2 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;I)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 56
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 81
    new-instance p1, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFaqBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
