.class public final Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "FeedbackListActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->feedbackList()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nFeedbackListActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FeedbackListActivity.kt\ncom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,185:1\n1915#2,2:186\n*S KotlinDebug\n*F\n+ 1 FeedbackListActivity.kt\ncom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1\n*L\n99#1:186,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
  .line 79
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 3
  .line 82
    iget-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;)V
  .registers 8
    if-eqz p1, :L6
  .line 91
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
  .line 92
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$onRefreshComplete(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
  .line 93
    iget v1, p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L6
  .line 94
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    const/4 v3, 1
    if-nez v1, :L5
  .line 95
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$getMCurrentPage$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)I
    move-result v1
    const/4 v4, 0
    const-string v5, "listAdapter"
    if-ne v1, v3, :L2
  .line 96
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$getList$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  .line 97
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$getListAdapter$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
    move-result-object v0
    if-nez v0, :L0
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L1
  :L0
    move-object v4, v0
  :L1
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;->data:Ljava/util/List;
    invoke-virtual { v4, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->submitList(Ljava/util/List;)V
    return-void
  :L2
  .line 99
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;->data:Ljava/util/List;
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 186
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;
  .line 100
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$getListAdapter$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
    move-result-object v2
    if-nez v2, :L4
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v2, v4
  :L4
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->add(Ljava/lang/Object;)V
    goto :L3
  :L5
  .line 104
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$getMCurrentPage$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)I
    move-result p1
    sub-int/2addr p1, v3
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->access$setMCurrentPage$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;I)V
  :L6
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 79
    check-cast p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;->_onNext(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
