.class public final Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$onCharacteristicChanged$1$3;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "Detail2502Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2;->onCharacteristicChanged([B)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$onCharacteristicChanged$1$3",
    "Landroidx/fragment/app/FragmentStatePagerAdapter;",
    "getItem",
    "Landroidx/fragment/app/Fragment;",
    "position",
    "",
    "getCount",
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

.field final synthetic $fragmentList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/util/List;Landroidx/fragment/app/FragmentManager;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;",
      ">;",
      "Landroidx/fragment/app/FragmentManager;",
      ")V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$onCharacteristicChanged$1$3;->$fragmentList:Ljava/util/List;
  .line 281
    invoke-direct { p0, p2 }, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V
    return-void
.end method

.method public getCount()I
  .registers 2
  .line 287
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$onCharacteristicChanged$1$3;->$fragmentList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
  .registers 3
  .line 283
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$onCharacteristicChanged$1$3;->$fragmentList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/fragment/app/Fragment;
    return-object p1
.end method
