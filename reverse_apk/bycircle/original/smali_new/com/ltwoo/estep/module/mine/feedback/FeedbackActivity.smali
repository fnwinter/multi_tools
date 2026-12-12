.class public final Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "FeedbackActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActFeedbackBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nFeedbackActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FeedbackActivity.kt\ncom/ltwoo/estep/module/mine/feedback/FeedbackActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,123:1\n1915#2,2:124\n*S KotlinDebug\n*F\n+ 1 FeedbackActivity.kt\ncom/ltwoo/estep/module/mine/feedback/FeedbackActivity\n*L\n54#1:124,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\n\u001a\u00020\u000bH\u0016J\u0008\u0010\u000c\u001a\u00020\u000bH\u0016J\u0016\u0010\r\u001a\u00020\u000b2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0002J\u0010\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0008\u0010\u0012\u001a\u00020\u000bH\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActFeedbackBinding;",
    "<init>",
    "()V",
    "mAdapter",
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;",
    "mLocalMedia",
    "",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    "initData",
    "",
    "initView",
    "uploadPic",
    "list",
    "feedback",
    "picUrls",
    "",
    "initListener",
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

.field private mAdapter:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;

.field private mLocalMedia:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$Cxw41Ci6XwOFKH4QJFJOy\u002dXoSwc(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$RGMHZ5JIhRRDywAv9oLTw4q6HY0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$wgpKV3etsWDnzsaCZ8VyxQlbfjQ(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 23
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 25
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->mLocalMedia:Ljava/util/List;
    return-void
.end method

.method public final static synthetic access$feedback(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Ljava/lang/String;)V
  .registers 2
  .line 23
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->feedback(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$getMLocalMedia$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)Ljava/util/List;
  .registers 1
  .line 23
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->mLocalMedia:Ljava/util/List;
    return-object p0
.end method

.method private final feedback(Ljava/lang/String;)V
  .registers 6
  .line 73
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 74
    const-string v1, ""
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
  .line 75
    move-object v2, v0
    check-cast v2, Ljava/util/Map;
    const-string v3, "img"
    invoke-interface { v2, v3, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 77
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->etPhone:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
  .line 78
    move-object p1, v0
    check-cast p1, Ljava/util/Map;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->etPhone:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "mobile"
    invoke-interface { p1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 80
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->etFeedbackContent:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
  .line 81
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->enter_feedback_content_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L2
  .line 84
    move-object p1, v0
    check-cast p1, Ljava/util/Map;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->etFeedbackContent:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/text/StringsKt;->encodeToByteArray(Ljava/lang/String;)[B
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/EncodeUtils;->base64Encode2String([B)Ljava/lang/String;
    move-result-object v1
    const-string v2, "content"
    invoke-interface { p1, v2, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 86
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->feedback(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 87
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 88
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 89
    new-instance v0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$feedback$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$feedback$1;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
  .registers 2
  .line 111
    check-cast p0, Landroid/content/Context;
    const-class p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
  .registers 2
  .line 113
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;Landroid/view/View;)V
  .registers 2
  .line 115
    iget-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->mLocalMedia:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
  .line 116
    const-string p1, ""
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->feedback(Ljava/lang/String;)V
    return-void
  :L0
  .line 118
    iget-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->mLocalMedia:Ljava/util/List;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->uploadPic(Ljava/util/List;)V
    return-void
.end method

.method private final uploadPic(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 53
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
  .line 54
    check-cast p1, Ljava/lang/Iterable;
  .line 124
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 55
    new-instance v2, Ljava/io/File;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCompressPath()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v2, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 57
    sget-object p1, Lcom/ltwoo/estep/utils/UploadUtils;->INSTANCE:Lcom/ltwoo/estep/utils/UploadUtils;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$uploadPic$2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$uploadPic$2;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)V
    check-cast v1, Lcom/ltwoo/estep/base/RxSubscriber;
    const-string v2, "3"
    invoke-virtual { p1, v0, v2, v1 }, Lcom/ltwoo/estep/utils/UploadUtils;->uploadMultipleFile(Ljava/util/List;Ljava/lang/String;Lcom/ltwoo/estep/base/RxSubscriber;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 110
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->historicalFeedback:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 113
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->include6:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 114
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->feedbackSubmit:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 5
  .line 32
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->include6:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->feedback:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    const/4 v3, 3
    invoke-direct { v1, v2, v3 }, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 34
    new-instance v0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    const/4 v1, 1
  .line 35
    new-array v1, v1, [Lcom/luck/picture/lib/entity/LocalMedia;
    new-instance v2, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-direct { v2 }, Lcom/luck/picture/lib/entity/LocalMedia;-><init>()V
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v1
    check-cast v1, Ljava/util/List;
  .line 36
    move-object v2, p0
    check-cast v2, Landroid/app/Activity;
  .line 37
    new-instance v3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$initView$1;
    invoke-direct { v3, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity$initView$1;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;)V
    check-cast v3, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
  .line 34
    invoke-direct { v0, v1, v2, v3 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;-><init>(Ljava/util/List;Landroid/app/Activity;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    if-nez v1, :L0
    const-string v1, "mAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method
