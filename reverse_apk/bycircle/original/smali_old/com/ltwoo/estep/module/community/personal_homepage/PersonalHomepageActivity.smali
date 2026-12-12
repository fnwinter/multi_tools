.class public final Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "PersonalHomepageActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\tB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "PostsAdapter",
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

.method public static synthetic $r8$lambda$pepMlNZy_\u002dt8axlGQKrjIr\u002duNPs(Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;Landroid/view/View;)V
  .registers 2
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 22
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/BarUtils;->transparentStatusBar(Landroid/app/Activity;)V
  .line 23
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 24
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 25
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->userHomeBg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 26
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->rvUserPosts:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 27
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->rvUserPosts:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;
    const/4 v2, 3
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    const-string v4, "1"
    aput-object v4, v2, v3
    const/4 v3, 1
    const-string v4, "2"
    aput-object v4, v2, v3
    const/4 v3, 2
    const-string v4, "3"
    aput-object v4, v2, v3
    invoke-static { v2 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;-><init>(Ljava/util/List;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method
