.class public final Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "MultiConfigActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "MyPagerAdapter"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0007H\u0016\u00a8\u0006\u000b"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;",
    "Landroidx/fragment/app/FragmentPagerAdapter;",
    "fm",
    "Landroidx/fragment/app/FragmentManager;",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroidx/fragment/app/FragmentManager;)V",
    "getCount",
    "",
    "getItem",
    "Landroidx/fragment/app/Fragment;",
    "position",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;

.method public constructor <init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroidx/fragment/app/FragmentManager;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/fragment/app/FragmentManager;",
      ")V"
    }
  .end annotation
  .registers 4
    const-string v0, "fm"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 173
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    invoke-direct { p0, p2 }, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V
    return-void
.end method

.method public getCount()I
  .registers 2
  .line 175
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getMFragments$p(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
  .registers 3
  .line 179
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getMFragments$p(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    const-string v0, "get(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroidx/fragment/app/Fragment;
    return-object p1
.end method
