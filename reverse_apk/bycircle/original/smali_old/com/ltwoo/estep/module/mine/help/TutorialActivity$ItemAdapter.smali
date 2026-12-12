.class public final Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "TutorialActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/help/TutorialActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "ItemAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nTutorialActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TutorialActivity.kt\ncom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter\n+ 2 Uri.kt\nandroidx/core/net/UriKt\n*L\n1#1,119:1\n29#2:120\n*S KotlinDebug\n*F\n+ 1 TutorialActivity.kt\ncom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter\n*L\n96#1:120\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;",
    "Lcom/ltwoo/estep/module/mine/help/TutorialActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Ljava/util/List;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/help/TutorialActivity;

.method public static synthetic $r8$lambda$92u4JNUqgBXcPBkibqHeeuhsbnQ(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 67
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/TutorialActivity;
  .line 68
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;Landroid/view/View;)V
  .registers 5
  .line 92
    invoke-static { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->access$getProductCategoryType$p(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;)I
    move-result p3
    const/4 v0, 1
    if-eq p3, v0, :L1
    const/4 v0, 2
    if-eq p3, v0, :L0
    goto :L2
  :L0
  .line 102
    new-instance p3, Landroid/content/Intent;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->getContext()Landroid/content/Context;
    move-result-object p2
    const-class v0, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p3, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 103
    const-string p2, "title"
    iget-object v0, p1, Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;->itemName:Ljava/lang/String;
    invoke-virtual { p3, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 104
    const-string p3, "url"
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;->itemUrl:Ljava/lang/String;
    invoke-virtual { p2, p3, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 102
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->startActivity(Landroid/content/Intent;)V
    goto :L2
  :L1
  .line 95
    new-instance p2, Landroid/content/Intent;
    const-string p3, "android.intent.action.VIEW"
    invoke-direct { p2, p3 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 96
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;->itemUrl:Ljava/lang/String;
    const-string p3, "itemUrl"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 120
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
  .line 96
    invoke-virtual { p2, p1 }, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;
    move-result-object p1
    if-eqz p1, :L2
  .line 98
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->startActivity(Landroid/content/Intent;)V
  :L2
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 67
    check-cast p1, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;ILcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;ILcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 76
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemTutorialBinding;
    move-result-object p2
  .line 77
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemTutorialBinding;->itemTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p3, Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;->itemName:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 79
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/TutorialActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->access$getProductCategoryType$p(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;)I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
  .line 87
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemTutorialBinding;->ivPlay:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_play:I
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L2
  :L0
  .line 84
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemTutorialBinding;->ivPlay:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_next:I
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L2
  :L1
  .line 81
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemTutorialBinding;->ivPlay:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_play:I
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L2
  .line 91
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->this$0:Lcom/ltwoo/estep/module/mine/help/TutorialActivity;
    new-instance v0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p2, p3, p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 67
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 112
    new-instance p1, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemTutorialBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
