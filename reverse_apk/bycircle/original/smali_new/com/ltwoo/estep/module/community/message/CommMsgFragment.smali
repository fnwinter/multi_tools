.class public final Lcom/ltwoo/estep/module/community/message/CommMsgFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "CommMsgFragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragCommMsgBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u001a\u0010\t\u001a\u00020\u00022\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0014\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/community/message/CommMsgFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragCommMsgBinding;",
    "<init>",
    "()V",
    "initView",
    "",
    "initListener",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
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

.method public static synthetic $r8$lambda$HedG0OS62v99qodh1Njbvp\u002dQFts(Lcom/ltwoo/estep/module/community/message/CommMsgFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->initListener$lambda$2(Lcom/ltwoo/estep/module/community/message/CommMsgFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$LJRzPWhCbe0nkrutlsu88jJQCi4(Landroid/view/View;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->initListener$lambda$0(Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$WpG5kCh5JNQMymzV0Yvv9OXsH\u002d8(Landroid/view/View;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->initListener$lambda$1(Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Landroid/view/View;)V
  .registers 1
    return-void
.end method

.method private final static initListener$lambda$1(Landroid/view/View;)V
  .registers 1
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/community/message/CommMsgFragment;Landroid/view/View;)V
  .registers 4
  .line 18
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/community/message/ReplyActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 15
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;->clNotify:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/community/message/CommMsgFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment$$ExternalSyntheticLambda0;-><init>()V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 16
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;->clZan:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/community/message/CommMsgFragment$$ExternalSyntheticLambda1;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment$$ExternalSyntheticLambda1;-><init>()V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 17
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;->clReply:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/community/message/CommMsgFragment$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/community/message/CommMsgFragment;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 9
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragCommMsgBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragCommMsgBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 30
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragCommMsgBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragCommMsgBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
