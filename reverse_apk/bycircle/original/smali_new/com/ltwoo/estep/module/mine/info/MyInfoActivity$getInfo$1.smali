.class public final Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "MyInfoActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getInfo()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
  .line 187
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/info/MyInfoBean;)V
  .registers 7
    if-eqz p1, :L8
  .line 197
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
  .line 198
    iget v1, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L8
  .line 199
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->tvAccount:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->account:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 200
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->etNickname:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->nickName:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->setText(Ljava/lang/CharSequence;)V
  .line 201
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->userImg:Ljava/lang/String;
    const-string v3, "avatar"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 202
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->account:Ljava/lang/String;
    const-string v3, "account"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 203
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->userImg:Ljava/lang/String;
    const-string/jumbo v2, "userImg"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$setHeadImg$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/lang/String;)V
  .line 204
    move-object v1, v0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 205
    iget-object v3, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->userImg:Ljava/lang/String;
    invoke-static { v3, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 206
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_un_login:I
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 207
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->ivHead:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 208
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;->data:Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;
    iget p1, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean$DataBean;->sex:I
    const/4 v1, 1
    const/4 v2, 0
    const-string v3, "mAdapter"
    const/4 v4, 0
    if-eq p1, v1, :L3
    const/4 v1, 2
    if-eq p1, v1, :L1
  .line 211
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getMAdapter$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    move-result-object p1
    if-nez p1, :L0
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v2
  :L0
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->getItems()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v1, Lcom/ltwoo/estep/R$string;->secrecy:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
    goto :L5
  :L1
  .line 210
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getMAdapter$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    move-result-object p1
    if-nez p1, :L2
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v2
  :L2
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->getItems()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v1, Lcom/ltwoo/estep/R$string;->woman:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
    goto :L5
  :L3
  .line 209
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getMAdapter$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    move-result-object p1
    if-nez p1, :L4
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v2
  :L4
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->getItems()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v1, Lcom/ltwoo/estep/R$string;->man:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
  :L5
  .line 213
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getMAdapter$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    move-result-object p1
    if-nez p1, :L6
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L7
  :L6
    move-object v2, p1
  :L7
    invoke-virtual { v2, v4 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->notifyItemChanged(I)V
  :L8
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 187
    check-cast p1, Lcom/ltwoo/estep/module/mine/info/MyInfoBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1;->_onNext(Lcom/ltwoo/estep/module/mine/info/MyInfoBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
