.class public final Lcom/ltwoo/estep/utils/UploadUtils;
.super Ljava/lang/Object;
.source "UploadUtils.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J2\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0012\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00050\rJ*\u0010\u000f\u001a\u00020\u00052\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00112\u0006\u0010\n\u001a\u00020\u000b2\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/UploadUtils;",
    "",
    "<init>",
    "()V",
    "uploadFile",
    "",
    "context",
    "Landroid/content/Context;",
    "file",
    "Ljava/io/File;",
    "type",
    "",
    "onSuccess",
    "Lkotlin/Function1;",
    "Lcom/ltwoo/estep/base/UploadBean;",
    "uploadMultipleFile",
    "files",
    "",
    "callback",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/base/UploadMultipleFileBean;",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/utils/UploadUtils;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/utils/UploadUtils;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/UploadUtils;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/utils/UploadUtils;->INSTANCE:Lcom/ltwoo/estep/utils/UploadUtils;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final uploadFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/io/File;",
      "Ljava/lang/String;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/ltwoo/estep/base/UploadBean;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 11
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "file"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v1, "type"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "onSuccess"
    invoke-static { p4, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 22
    new-instance v2, Lokhttp3/MultipartBody$Builder;
    const/4 v3, 0
    const/4 v4, 1
    invoke-direct { v2, v3, v4, v3 }, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 23
    sget-object v3, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;
    invoke-virtual { v2, v3 }, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;
  .line 24
    invoke-virtual { v2, v1, p3 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  .line 27
    sget-object p3, Lokhttp3/MultipartBody$Part;->Companion:Lokhttp3/MultipartBody$Part$Companion;
    invoke-virtual { p2 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v1
    sget-object v3, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;
    sget-object v4, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;
    const-string v5, "multipart/form-data"
    invoke-virtual { v4, v5 }, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;
    move-result-object v4
    invoke-virtual { v3, p2, v4 }, Lokhttp3/RequestBody$Companion;->create(Ljava/io/File;Lokhttp3/MediaType;)Lokhttp3/RequestBody;
    move-result-object p2
    invoke-virtual { p3, v0, v1, p2 }, Lokhttp3/MultipartBody$Part$Companion;->createFormData(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Part;
    move-result-object p2
    invoke-virtual { v2, p2 }, Lokhttp3/MultipartBody$Builder;->addPart(Lokhttp3/MultipartBody$Part;)Lokhttp3/MultipartBody$Builder;
  .line 29
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object p2
    const-string p3, "defaultMMKV(...)"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 30
    const-string/jumbo p3, "token"
    invoke-virtual { p2, p3 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 31
    invoke-virtual { p2, p3 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2, p3, v0 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  :L0
  .line 33
    const-string p3, "channel"
    const-string v0, "1"
    invoke-virtual { v2, p3, v0 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  .line 34
    const-string p3, "login_code"
    invoke-virtual { p2, p3 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  .line 35
    invoke-virtual { p2, p3 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-string p3, "loginCode"
    invoke-virtual { v2, p3, p2 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  :L1
  .line 37
    sget-object p2, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p2
    invoke-virtual { v2 }, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;
    move-result-object p3
    invoke-virtual { p3 }, Lokhttp3/MultipartBody;->parts()Ljava/util/List;
    move-result-object p3
    invoke-interface { p2, p3 }, Lcom/ltwoo/estep/api/ApiService;->upload(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
  .line 38
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
  .line 39
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
  .line 40
    new-instance p3, Lcom/ltwoo/estep/utils/UploadUtils$uploadFile$1;
    invoke-direct { p3, p1, p4 }, Lcom/ltwoo/estep/utils/UploadUtils$uploadFile$1;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    check-cast p3, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final uploadMultipleFile(Ljava/util/List;Ljava/lang/String;Lcom/ltwoo/estep/base/RxSubscriber;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/io/File;",
      ">;",
      "Ljava/lang/String;",
      "Lcom/ltwoo/estep/base/RxSubscriber<",
      "Lcom/ltwoo/estep/base/UploadMultipleFileBean;",
      ">;)V"
    }
  .end annotation
  .registers 10
    const-string v0, "files"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v1, "type"
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "callback"
    invoke-static { p3, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 58
    new-instance v2, Lokhttp3/MultipartBody$Builder;
    const/4 v3, 0
    const/4 v4, 1
    invoke-direct { v2, v3, v4, v3 }, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 59
    sget-object v3, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;
    invoke-virtual { v2, v3 }, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;
  .line 60
    invoke-virtual { v2, v1, p2 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  .line 62
    move-object p2, p1
    check-cast p2, Ljava/util/Collection;
    invoke-interface { p2 }, Ljava/util/Collection;->size()I
    move-result p2
    const/4 v1, 0
  :L0
    if-ge v1, p2, :L1
  .line 64
    sget-object v3, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;
    sget-object v4, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;
    const-string v5, "multipart/form-data"
    invoke-virtual { v4, v5 }, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;
    move-result-object v4
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/io/File;
    invoke-virtual { v3, v4, v5 }, Lokhttp3/RequestBody$Companion;->create(Lokhttp3/MediaType;Ljava/io/File;)Lokhttp3/RequestBody;
    move-result-object v3
  .line 65
    sget-object v4, Lokhttp3/MultipartBody$Part;->Companion:Lokhttp3/MultipartBody$Part$Companion;
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/io/File;
    invoke-virtual { v5 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v0, v5, v3 }, Lokhttp3/MultipartBody$Part$Companion;->createFormData(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Part;
    move-result-object v3
    invoke-virtual { v2, v3 }, Lokhttp3/MultipartBody$Builder;->addPart(Lokhttp3/MultipartBody$Part;)Lokhttp3/MultipartBody$Builder;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 67
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    const-string p2, "defaultMMKV(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 68
    const-string/jumbo p2, "token"
    invoke-virtual { p1, p2 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
  .line 69
    invoke-virtual { p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2, p2, v0 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  :L2
  .line 71
    const-string p2, "channel"
    const-string v0, "1"
    invoke-virtual { v2, p2, v0 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  .line 72
    const-string p2, "login_code"
    invoke-virtual { p1, p2 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
  .line 73
    invoke-virtual { p1, p2 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-string p2, "loginCode"
    invoke-virtual { v2, p2, p1 }, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;
  :L3
  .line 75
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-virtual { v2 }, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;
    move-result-object p2
    invoke-virtual { p2 }, Lokhttp3/MultipartBody;->parts()Ljava/util/List;
    move-result-object p2
    invoke-interface { p1, p2 }, Lcom/ltwoo/estep/api/ApiService;->multipleUploads(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 76
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 77
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 78
    check-cast p3, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, p3 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
