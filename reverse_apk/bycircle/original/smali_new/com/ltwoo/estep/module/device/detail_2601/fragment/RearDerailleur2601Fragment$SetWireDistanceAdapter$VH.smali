.class public final Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "RearDerailleur2601Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "VH"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "parent",
    "Landroid/view/ViewGroup;",
    "binding",
    "Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;)V",
    "getBinding",
    "()Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;",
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

.field private final binding:Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/ViewGroup;",
      "Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;",
      ")V"
    }
  .end annotation
  .registers 5
    const-string v0, "parent"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "binding"
    invoke-static { p3, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 531
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;
  .line 533
    invoke-virtual { p3 }, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object p1
    check-cast p1, Landroid/view/View;
  .line 531
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;->binding:Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;
    return-void
.end method

.method public synthetic constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    and-int/lit8 p4, p4, 2
    if-eqz p4, :L0
  .line 532
    invoke-virtual { p2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object p3
    invoke-static { p3 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p3
    const/4 p4, 0
  .line 531
    invoke-static { p3, p2, p4 }, Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;
    move-result-object p3
    const-string p4, "inflate(...)"
    invoke-static { p3, p4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
    invoke-direct { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;)V
    return-void
.end method

.method public final getBinding()Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;
  .registers 2
  .line 531
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter$VH;->binding:Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;
    return-object v0
.end method
