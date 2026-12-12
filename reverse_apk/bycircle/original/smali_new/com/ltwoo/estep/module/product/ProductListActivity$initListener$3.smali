.class public final Lcom/ltwoo/estep/module/product/ProductListActivity$initListener$3;
.super Ljava/lang/Object;
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
.source "ProductListActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/product/ProductListActivity;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0005H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/product/ProductListActivity$initListener$3",
    "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;",
    "onPageScrolled",
    "",
    "position",
    "",
    "positionOffset",
    "",
    "positionOffsetPixels",
    "onPageSelected",
    "onPageScrollStateChanged",
    "state",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductListActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/product/ProductListActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductListActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/product/ProductListActivity;
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPageScrollStateChanged(I)V
  .registers 2
    return-void
.end method

.method public onPageScrolled(IFI)V
  .registers 4
    return-void
.end method

.method public onPageSelected(I)V
  .registers 3
  .line 77
    iget-object v0, p0, Lcom/ltwoo/estep/module/product/ProductListActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/product/ProductListActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductListActivity;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0, p1 }, Lcom/angcyo/tablayout/DslTabLayout;->onPageSelected(I)V
    return-void
.end method
