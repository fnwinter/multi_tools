.class public final Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "LimitSettingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "VH"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "parent",
    "Landroid/view/ViewGroup;",
    "binding",
    "Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;",
    "<init>",
    "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;)V",
    "getBinding",
    "()Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;",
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

.field private final binding:Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;

.method public constructor <init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;)V
  .registers 4
    const-string v0, "parent"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "binding"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 61
    invoke-virtual { p2 }, Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object p1
    check-cast p1, Landroid/view/View;
  .line 59
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;->binding:Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;
    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
  .line 60
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p2
    const/4 p3, 0
  .line 59
    invoke-static { p2, p1, p3 }, Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;
    move-result-object p2
    const-string p3, "inflate(...)"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;-><init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;)V
    return-void
.end method

.method public final getBinding()Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;
  .registers 2
  .line 59
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;->binding:Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;
    return-object v0
.end method
