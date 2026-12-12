.class public final Lcom/ltwoo/estep/module/mine/MineActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "MineActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/FragMineBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\rB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0012\u0010\u0008\u001a\u00020\u00062\n\u0010\t\u001a\u0006\u0012\u0002\u0008\u00030\nJ\u0008\u0010\u000b\u001a\u00020\u0006H\u0014J\u0008\u0010\u000c\u001a\u00020\u0006H\u0016\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/MineActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/FragMineBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "isLoginAndStartActivity",
    "className",
    "Ljava/lang/Class;",
    "onResume",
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

.method public static synthetic $r8$lambda$L8YR\u002dEw1wiZhBok16L\u002dHeiLXIVo(Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$VMje8hijzgYnNmyfKE\u002d44\u002dLgYoM(Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
  .registers 2
  .line 136
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
  .registers 4
  .line 140
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 135
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/MineActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/MineActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 138
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-nez v0, :L0
  .line 139
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->clGoLogin:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/mine/MineActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/MineActivity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
    return-void
.end method

.method public initView()V
  .registers 15
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->tab_mine:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;
    const/4 v2, 6
  .line 44
    new-array v2, v2, [Lcom/ltwoo/estep/module/mine/MenuBean;
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$drawable;->ic_mine_1:I
    sget v5, Lcom/ltwoo/estep/R$string;->menu_my_info:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 1
    invoke-direct { v3, v6, v4, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    const/4 v4, 0
    aput-object v3, v2, v4
  .line 45
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$drawable;->ic_mine_2:I
    sget v5, Lcom/ltwoo/estep/R$string;->menu_setting:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v7, 2
    invoke-direct { v3, v7, v4, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v3, v2, v6
  .line 46
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$drawable;->ic_mine_3:I
    sget v5, Lcom/ltwoo/estep/R$string;->devices_list:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 3
    invoke-direct { v3, v6, v4, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v3, v2, v7
  .line 47
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$drawable;->ic_mine_4:I
    sget v5, Lcom/ltwoo/estep/R$string;->tutorial:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v7, 4
    invoke-direct { v3, v7, v4, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v3, v2, v6
  .line 48
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$drawable;->ic_mine_5:I
    sget v5, Lcom/ltwoo/estep/R$string;->menu_about:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 5
    invoke-direct { v3, v6, v4, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v3, v2, v7
  .line 49
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v10, Lcom/ltwoo/estep/R$drawable;->ic_mine_6:I
    sget v4, Lcom/ltwoo/estep/R$string;->anti_counterfeiting_scanning:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v11
    const-string v12, ""
    sget v13, Lcom/ltwoo/estep/R$drawable;->ic_mine_7:I
    const/4 v9, 6
    move-object v8, v3
    invoke-direct/range { v8 .. v13 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;Ljava/lang/String;I)V
    aput-object v3, v2, v6
  .line 43
    invoke-static { v2 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v2
    check-cast v2, Ljava/util/List;
  .line 42
    invoke-direct { v1, p0, v2 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;-><init>(Lcom/ltwoo/estep/module/mine/MineActivity;Ljava/util/List;)V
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
  .registers 3
    const-string v0, "className"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 110
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-eqz v0, :L0
  .line 111
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    goto :L1
  :L0
  .line 113
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L1
    return-void
.end method

.method protected onResume()V
  .registers 6
  .line 118
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onResume()V
  .line 119
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 120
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
  .line 121
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 122
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v1 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragMineBinding;->ivHead:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 125
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-eqz v0, :L0
  .line 126
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUsername:Landroid/widget/TextView;
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "nickName"
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 127
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUserAccount:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->menu_account:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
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
  .line 129
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUsername:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->guide_button_txt:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 130
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUserAccount:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->more_actions_after_login:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/MineActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method
