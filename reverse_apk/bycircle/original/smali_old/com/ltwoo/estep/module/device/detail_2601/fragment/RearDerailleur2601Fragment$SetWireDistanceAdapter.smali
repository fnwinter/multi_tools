.class public final Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "RearDerailleur2601Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "SetWireDistanceAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;",
    "Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0016B\u001f\u0012\u0016\u0010\u0005\u001a\u0012\u0012\u0004\u0012\u00020\u00020\u0006j\u0008\u0012\u0004\u0012\u00020\u0002`\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ*\u0010\n\u001a\u00020\u000b2\u000e\u0010\u000c\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u0010\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000eH\u0014\u00a8\u0006\u0017"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;",
    "Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;",
    "Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;",
    "data",
    "Ljava/util/ArrayList;",
    "Lkotlin/collections/ArrayList;",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Ljava/util/ArrayList;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 528
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
  .line 529
    check-cast p2, Ljava/util/List;
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 528
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;)V
  .registers 13
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 537
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;
    move-result-object p2
  .line 538
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->tvGear:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p3, Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;->title:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 539
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v0, v0, Landroid/text/TextWatcher;
    if-eqz v0, :L0
  .line 540
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    iget-object v1, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getTag()Ljava/lang/Object;
    move-result-object v1
    const-string v2, "null cannot be cast to non-null type android.text.TextWatcher"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Landroid/text/TextWatcher;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V
  :L0
  .line 542
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    iget-object v1, p3, Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;->distance:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 543
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;->getAdapterPosition()I
    move-result v1
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;->getItems()Ljava/util/List;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 1
    sub-int/2addr v2, v3
    if-eq v1, v2, :L1
    goto :L2
  :L1
    const/4 v3, 0
  :L2
    invoke-virtual { v0, v3 }, Landroid/widget/EditText;->setEnabled(Z)V
  .line 547
    new-instance v8, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1;
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
    const/16 v3, 50
    const/4 v5, 0
    move-object v0, v8
    move-object v1, p2
    move-object v2, p3
    move-object v6, p1
    move-object v7, p0
    invoke-direct/range { v0 .. v7 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1;-><init>(Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;ILcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;ILcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;)V
    check-cast v8, Landroid/text/TextWatcher;
  .line 599
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    invoke-virtual { p1, v8 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 600
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->etDistance:Landroid/widget/EditText;
    invoke-virtual { p1, v8 }, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 528
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 604
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
