.class public final Lcom/ltwoo/estep/module/mine/MineFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "MineFragment.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragMineBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0012B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00062\n\u0010\u0008\u001a\u0006\u0012\u0002\u0008\u00030\tJ\u0008\u0010\n\u001a\u00020\u0006H\u0016J\u0008\u0010\u000b\u001a\u00020\u0006H\u0016J\u001a\u0010\u000c\u001a\u00020\u00022\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0014J\u0008\u0010\u0011\u001a\u00020\u0006H\u0016\u00a8\u0006\u0013"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/MineFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragMineBinding;",
    "<init>",
    "()V",
    "initView",
    "",
    "isLoginAndStartActivity",
    "className",
    "Ljava/lang/Class;",
    "onResume",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "initListener",
    "ProfileAdapter",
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

.method public static synthetic $r8$lambda$Nl7he5cpDtdfxS32i0XeZgv32Co(Lcom/ltwoo/estep/module/mine/MineFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/MineFragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/MineFragment;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/MineFragment;Landroid/view/View;)V
  .registers 4
  .line 135
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/MineFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 133
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-nez v0, :L0
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->clGoLogin:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/mine/MineFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/MineFragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/MineFragment;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
    return-void
.end method

.method public initView()V
  .registers 11
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->tab_mine:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 38
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter;
    const/4 v2, 5
  .line 40
    new-array v3, v2, [Lcom/ltwoo/estep/module/mine/MenuBean;
    new-instance v4, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v5, Lcom/ltwoo/estep/R$drawable;->ic_mine_1:I
    sget v6, Lcom/ltwoo/estep/R$string;->menu_my_info:I
    invoke-virtual { p0, v6 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v6
    const/4 v7, 1
    invoke-direct { v4, v7, v5, v6 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    const/4 v5, 0
    aput-object v4, v3, v5
  .line 41
    new-instance v4, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_mine_2:I
    sget v8, Lcom/ltwoo/estep/R$string;->menu_setting:I
    invoke-virtual { p0, v8 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v8
    const/4 v9, 2
    invoke-direct { v4, v9, v6, v8 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v4, v3, v7
  .line 42
    new-instance v4, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_mine_3:I
    sget v7, Lcom/ltwoo/estep/R$string;->devices_list:I
    invoke-virtual { p0, v7 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v7
    const/4 v8, 3
    invoke-direct { v4, v8, v6, v7 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v4, v3, v9
  .line 43
    new-instance v4, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_mine_4:I
    sget v7, Lcom/ltwoo/estep/R$string;->menu_help:I
    invoke-virtual { p0, v7 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v7
    const/4 v9, 4
    invoke-direct { v4, v9, v6, v7 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v4, v3, v8
  .line 44
    new-instance v4, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_mine_5:I
    sget v7, Lcom/ltwoo/estep/R$string;->menu_about:I
    invoke-virtual { p0, v7 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v7
    invoke-direct { v4, v2, v6, v7, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;Z)V
    aput-object v4, v3, v9
  .line 39
    invoke-static { v3 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v2
    check-cast v2, Ljava/util/List;
  .line 38
    invoke-direct { v1, p0, v2 }, Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter;-><init>(Lcom/ltwoo/estep/module/mine/MineFragment;Ljava/util/List;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public final isLoginAndStartActivity(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "className"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 98
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    const-string v1, "requireContext(...)"
    if-eqz v0, :L0
  .line 99
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    goto :L1
  :L0
  .line 101
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->requireContext()Landroid/content/Context;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-class v0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L1
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 32
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/MineFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragMineBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragMineBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 129
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragMineBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMineBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onResume()V
  .registers 6
  .line 106
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onResume()V
  .line 107
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 108
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "avatar"
    const-string v3, ""
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 109
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 110
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v1 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 111
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragMineBinding;->ivHead:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 113
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-eqz v0, :L0
  .line 114
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUsername:Landroid/widget/TextView;
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "nickName"
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 115
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUserAccount:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->menu_account:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v2
    const-string v4, "account"
    invoke-virtual { v2, v4, v3 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string/jumbo v3, "\uff1a"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L1
  :L0
  .line 117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUsername:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->guide_button_txt:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 118
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUserAccount:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->more_actions_after_login:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method
