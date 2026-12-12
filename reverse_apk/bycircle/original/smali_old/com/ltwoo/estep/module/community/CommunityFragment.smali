.class public final Lcom/ltwoo/estep/module/community/CommunityFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "CommunityFragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragCommunityBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\rH\u0002J\u0010\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0008\u0010\u0011\u001a\u00020\nH\u0016J\u0008\u0010\u0012\u001a\u00020\nH\u0016J\u001a\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0014R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/community/CommunityFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragCommunityBinding;",
    "<init>",
    "()V",
    "mTab0",
    "Landroidx/fragment/app/Fragment;",
    "mTab1",
    "mTab2",
    "initView",
    "",
    "setSelect",
    "i",
    "",
    "hideFragment",
    "transaction",
    "Landroidx/fragment/app/FragmentTransaction;",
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
    1,
    0
  }
  xi = 48
.end annotation

.field private mTab0:Landroidx/fragment/app/Fragment;

.field private mTab1:Landroidx/fragment/app/Fragment;

.field private mTab2:Landroidx/fragment/app/Fragment;

.method public static synthetic $r8$lambda$99UwXTLH1i32pDGIMwZH_D7eMcc(Lcom/ltwoo/estep/module/community/CommunityFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->initListener$lambda$1(Lcom/ltwoo/estep/module/community/CommunityFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$HP9tzWa9o\u002dQKQs8YGU6G0Jfgru8(Lcom/ltwoo/estep/module/community/CommunityFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/community/CommunityFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$SnEJYI4roR5UZpDXv3t9hln4ZwY(Lcom/ltwoo/estep/module/community/CommunityFragment;IIZZ)Lkotlin/Unit;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->initListener$lambda$2(Lcom/ltwoo/estep/module/community/CommunityFragment;IIZZ)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final hideFragment(Landroidx/fragment/app/FragmentTransaction;)V
  .registers 3
  .line 70
    iget-object v0, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab0:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L0
  .line 71
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L0
  .line 73
    iget-object v0, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab1:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L1
  .line 74
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L1
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab2:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L2
  .line 77
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L2
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/community/CommunityFragment;Landroid/view/View;)V
  .registers 4
  .line 83
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/community/CommunityFragment;Landroid/view/View;)V
  .registers 4
  .line 87
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 88
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_comm_menu:I
    new-instance v1, Lcom/ltwoo/estep/module/community/CommunityFragment$initListener$2$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/community/CommunityFragment$initListener$2$1;-><init>(Lcom/ltwoo/estep/module/community/CommunityFragment;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 105
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->ivCommMenu:Landroid/widget/ImageView;
    check-cast p0, Landroid/view/View;
    const/16 v0, 80
    invoke-virtual { p1, p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 106
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/community/CommunityFragment;IIZZ)Lkotlin/Unit;
  .registers 5
    const/4 p3, -1
    if-eq p1, p3, :L0
  .line 111
    invoke-direct { p0, p2 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->setSelect(I)V
  :L0
  .line 113
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final setSelect(I)V
  .registers 5
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object v0
    const-string v1, "beginTransaction(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 35
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->hideFragment(Landroidx/fragment/app/FragmentTransaction;)V
    if-eqz p1, :L4
    const/4 v1, 1
    if-eq p1, v1, :L2
    const/4 v1, 2
    if-eq p1, v1, :L0
    goto/16 :L6
  :L0
  .line 57
    iget-object p1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab2:Landroidx/fragment/app/Fragment;
    if-nez p1, :L1
  .line 58
    new-instance p1, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;
    invoke-direct { p1 }, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;-><init>()V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab2:Landroidx/fragment/app/Fragment;
  .line 59
    sget p1, Lcom/ltwoo/estep/R$id;->fl_comm_content:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab2:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/community/message/CommMsgFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L6
  :L1
  .line 61
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
    goto :L6
  :L2
  .line 47
    iget-object p1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab1:Landroidx/fragment/app/Fragment;
    if-nez p1, :L3
  .line 48
    new-instance p1, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
    const-string v1, "2"
    invoke-direct { p1, v1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;-><init>(Ljava/lang/String;)V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab1:Landroidx/fragment/app/Fragment;
  .line 49
    sget p1, Lcom/ltwoo/estep/R$id;->fl_comm_content:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab1:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L6
  :L3
  .line 52
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
    goto :L6
  :L4
  .line 38
    iget-object p1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab0:Landroidx/fragment/app/Fragment;
    if-nez p1, :L5
  .line 39
    new-instance p1, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
    const-string v1, "1"
    invoke-direct { p1, v1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;-><init>(Ljava/lang/String;)V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab0:Landroidx/fragment/app/Fragment;
  .line 40
    sget p1, Lcom/ltwoo/estep/R$id;->fl_comm_content:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/community/CommunityFragment;->mTab0:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L6
  :L5
  .line 42
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L6
  .line 66
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 82
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->ivCommPost:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/community/CommunityFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/community/CommunityFragment;)V
    const-wide/16 v2, 300
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 85
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->ivCommMenu:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/community/CommunityFragment$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/community/CommunityFragment;)V
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 109
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v0, :L0
    new-instance v1, Lcom/ltwoo/estep/module/community/CommunityFragment$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/CommunityFragment$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/community/CommunityFragment;)V
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v1, v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange$default(Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V
  :L0
    return-void
.end method

.method public initView()V
  .registers 2
    const/4 v0, 0
  .line 30
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->setSelect(I)V
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 23
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/community/CommunityFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 124
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
