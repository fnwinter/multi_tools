.class public final Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "PostListFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getPostList()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nPostListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PostListFragment.kt\ncom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,150:1\n1915#2,2:151\n*S KotlinDebug\n*F\n+ 1 PostListFragment.kt\ncom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1\n*L\n86#1:151,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;",
    "_onError",
    "",
    "message",
    "",
    "onSubscribe",
    "d",
    "Lio/reactivex/rxjava3/disposables/Disposable;",
    "_onNext",
    "t",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/community/post_list/PostListFragment;

.method constructor <init>(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;->this$0:Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
    const/4 p1, 0
  .line 67
    invoke-direct { p0, p2, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 3
  .line 69
    iget-object p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;->this$0:Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/FragPostListBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragPostListBinding;->postSrl:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;)V
  .registers 5
    if-eqz p1, :L2
  .line 78
    iget-object v0, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;->this$0:Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
  .line 79
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragPostListBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragPostListBinding;->postSrl:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 80
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragPostListBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragPostListBinding;->postSrl:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 81
    iget v1, p1, Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L2
  .line 82
    iget-object v1, p1, Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  .line 83
    invoke-static { v0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->access$getPage$p(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;)I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L2
  .line 86
    iget-object p1, p1, Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;->data:Ljava/util/List;
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 151
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean$DataBean;
    goto :L0
  :L1
  .line 91
    invoke-static { v0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->access$getPage$p(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;)I
    move-result p1
    add-int/lit8 p1, p1, -1
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->access$setPage$p(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;I)V
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 67
    check-cast p1, Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;->_onNext(Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
