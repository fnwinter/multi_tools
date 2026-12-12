.class public final Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "UpdateDeviceInfo2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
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
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "parent",
    "Landroid/view/ViewGroup;",
    "binding",
    "Lcom/ltwoo/estep/databinding/ItemMenuBinding;",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V",
    "getBinding",
    "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;",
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

.field private final binding:Lcom/ltwoo/estep/databinding/ItemMenuBinding;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/ViewGroup;",
      "Lcom/ltwoo/estep/databinding/ItemMenuBinding;",
      ")V"
    }
  .end annotation
  .registers 5
    const-string v0, "parent"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "binding"
    invoke-static { p3, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 60
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
  .line 62
    invoke-virtual { p3 }, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object p1
    check-cast p1, Landroid/view/View;
  .line 60
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;->binding:Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    return-void
.end method

.method public synthetic constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    and-int/lit8 p4, p4, 2
    if-eqz p4, :L0
  .line 61
    invoke-virtual { p2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object p3
    invoke-static { p3 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p3
    const/4 p4, 0
  .line 60
    invoke-static { p3, p2, p4 }, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    move-result-object p3
    const-string p4, "inflate(...)"
    invoke-static { p3, p4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
    invoke-direct { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V
    return-void
.end method

.method public final getBinding()Lcom/ltwoo/estep/databinding/ItemMenuBinding;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;->binding:Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    return-object v0
.end method
