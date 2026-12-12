.class public final Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "Shifter2501Fragment2.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragShifterBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u001a\u0010\u0008\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014J\u0008\u0010\r\u001a\u00020\u0006H\u0016\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragShifterBinding;",
    "<init>",
    "()V",
    "initView",
    "",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "initListener",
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

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method public initListener()V
  .registers 1
    return-void
.end method

.method public initView()V
  .registers 3
  .line 18
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragShifterBinding;->iv2601Anim:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->shifter_2601_anim:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragShifterBinding;->iv2601Anim:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 14
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragShifterBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragShifterBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 34
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragShifterBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
