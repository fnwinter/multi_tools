.class public abstract Lcom/ltwoo/estep/base/BaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.implements Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;
.source "BaseActivity.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0004*\u0001\u0010\u0008&\u0018\u00002\u00020\u00012\u00020\u0002B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0012\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0014J\u0008\u0010\u0016\u001a\u00020\u0017H&J\u0008\u0010\u0018\u001a\u00020\u0013H&J\u0008\u0010\u0019\u001a\u00020\u0013H&J\u0008\u0010\u001a\u001a\u00020\u0013H&J\u0008\u0010\u001b\u001a\u00020\u0013H&J\u0016\u0010\u001c\u001a\u00020\u00132\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 J\u0016\u0010!\u001a\u00020\u00132\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 J\u0008\u0010\"\u001a\u00020\u0013H\u0014J/\u0010#\u001a\u00020\u00132\u0006\u0010$\u001a\u00020\u00172\u000e\u0008\u0001\u0010%\u001a\u0008\u0012\u0004\u0012\u00020'0&2\u0008\u0008\u0001\u0010(\u001a\u00020)H\u0016\u00a2\u0006\u0002\u0010*J\u001e\u0010+\u001a\u00020\u00132\u0006\u0010$\u001a\u00020\u00172\u000c\u0010,\u001a\u0008\u0012\u0004\u0012\u00020'0-H\u0016J\u001e\u0010.\u001a\u00020\u00132\u0006\u0010$\u001a\u00020\u00172\u000c\u0010,\u001a\u0008\u0012\u0004\u0012\u00020'0-H\u0016J\u0010\u0010/\u001a\u00020\u00132\u0006\u00100\u001a\u00020 H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0084.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0010\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0011\u00a8\u00061"
  }
  d2 = {
    "Lcom/ltwoo/estep/base/BaseActivity;",
    "Landroidx/appcompat/app/AppCompatActivity;",
    "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;",
    "<init>",
    "()V",
    "mAppDatabase",
    "Lcom/ltwoo/estep/db/AppDatabase;",
    "getMAppDatabase",
    "()Lcom/ltwoo/estep/db/AppDatabase;",
    "setMAppDatabase",
    "(Lcom/ltwoo/estep/db/AppDatabase;)V",
    "cd",
    "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
    "getCd",
    "()Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
    "networkListener",
    "com/ltwoo/estep/base/BaseActivity$networkListener$1",
    "Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;",
    "onCreate",
    "",
    "savedInstanceState",
    "Landroid/os/Bundle;",
    "layoutId",
    "",
    "initData",
    "initView",
    "initListener",
    "start",
    "openKeyBord",
    "mEditText",
    "Landroid/widget/EditText;",
    "mContext",
    "Landroid/content/Context;",
    "closeKeyBord",
    "onDestroy",
    "onRequestPermissionsResult",
    "requestCode",
    "permissions",
    "",
    "",
    "grantResults",
    "",
    "(I[Ljava/lang/String;[I)V",
    "onPermissionsGranted",
    "perms",
    "",
    "onPermissionsDenied",
    "attachBaseContext",
    "newBase",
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

.field private final cd:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field protected mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;

.field private final networkListener:Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;

.method public constructor <init>()V
  .registers 2
  .line 28
    invoke-direct { p0 }, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
  .line 35
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity;->cd:Lio/reactivex/rxjava3/disposables/CompositeDisposable;
  .line 36
    new-instance v0, Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;-><init>(Lcom/ltwoo/estep/base/BaseActivity;)V
    iput-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity;->networkListener:Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;
    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
  .registers 3
    const-string v0, "newBase"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 162
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->attach(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method public final closeKeyBord(Landroid/widget/EditText;Landroid/content/Context;)V
  .registers 4
    const-string v0, "mEditText"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "mContext"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 98
    const-string v0, "input_method"
    invoke-virtual { p2, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p2
    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/view/inputmethod/InputMethodManager;
  .line 99
    invoke-virtual { p1 }, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p2, p1, v0 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    return-void
.end method

.method public final getCd()Lio/reactivex/rxjava3/disposables/CompositeDisposable;
  .registers 2
  .line 35
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity;->cd:Lio/reactivex/rxjava3/disposables/CompositeDisposable;
    return-object v0
.end method

.method protected final getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
  .registers 2
  .line 30
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    if-eqz v0, :L0
    return-object v0
  :L0
    const-string v0, "mAppDatabase"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
    return-object v0
.end method

.method public abstract initData()V
.end method

.method public abstract initListener()V
.end method

.method public abstract initView()V
.end method

.method public abstract layoutId()I
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 4
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, -32768
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->colorPrimary:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/base/BaseActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->statusBarColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/base/BaseActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 51
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ScreenUtils;->setPortrait(Landroid/app/Activity;)V
  .line 52
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->layoutId()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseActivity;->setContentView(I)V
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->getApplication()Landroid/app/Application;
    move-result-object p1
    const-string v0, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/app/MyApplication;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseActivity;->setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->start()V
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->initData()V
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->initView()V
  .line 59
    iget-object p1, p0, Lcom/ltwoo/estep/base/BaseActivity;->networkListener:Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;
    check-cast p1, Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/NetworkUtils;->registerNetworkStatusChangedListener(Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;)V
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseActivity;->initListener()V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 104
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V
  .line 105
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity;->cd:Lio/reactivex/rxjava3/disposables/CompositeDisposable;
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V
  .line 107
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity;->networkListener:Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;
    check-cast v0, Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/NetworkUtils;->unregisterNetworkStatusChangedListener(Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;)V
    return-void
.end method

.method public onPermissionsDenied(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 142
    new-instance p1, Ljava/lang/StringBuffer;
    invoke-direct { p1 }, Ljava/lang/StringBuffer;-><init>()V
  .line 143
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 144
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 145
    const-string v1, "\n"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L1
  .line 147
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->length()I
    move-result v0
    add-int/lit8 v0, v0, -2
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->length()I
    move-result v1
    const-string v2, ""
    invoke-virtual { p1, v0, v1, v2 }, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;
  .line 149
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0, p2 }, Lpub/devrel/easypermissions/EasyPermissions;->somePermissionPermanentlyDenied(Landroid/app/Activity;Ljava/util/List;)Z
    move-result p2
    if-eqz p2, :L2
  .line 150
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "\u5df2\u62d2\u7d55\u6b0a\u9650"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string/jumbo v2, "\u4e26\u4e0d\u518d\u8a62\u554f"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    invoke-static { p2, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/widget/Toast;->show()V
  .line 151
    new-instance p2, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    invoke-direct { p2, v0 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;-><init>(Landroid/app/Activity;)V
  .line 152
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "\u6b64\u529f\u80fd\u9700\u8981"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string/jumbo v0, "\u6b0a\u9650\uff0c\u5426\u5247\u7121\u6cd5\u6b63\u5e38\u4f7f\u7528\uff0c\u662f\u5426\u6253\u958b\u8a2d\u7f6e"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->setRationale(Ljava/lang/String;)Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    move-result-object p1
  .line 153
    const-string/jumbo p2, "\u597d"
    invoke-virtual { p1, p2 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->setPositiveButton(Ljava/lang/String;)Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    move-result-object p1
  .line 154
    const-string/jumbo p2, "\u4e0d\u884c"
    invoke-virtual { p1, p2 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->setNegativeButton(Ljava/lang/String;)Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    move-result-object p1
  .line 155
    invoke-virtual { p1 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->build()Lpub/devrel/easypermissions/AppSettingsDialog;
    move-result-object p1
  .line 156
    invoke-virtual { p1 }, Lpub/devrel/easypermissions/AppSettingsDialog;->show()V
  :L2
    return-void
.end method

.method public onPermissionsGranted(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 131
    new-instance p1, Ljava/lang/StringBuilder;
    const-string/jumbo v0, "\u83b7\u53d6\u6210\u529f\u7684\u6743\u9650"
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "EasyPermissions"
    invoke-static { p2, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
  .registers 5
    const-string v0, "permissions"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "grantResults"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 120
    invoke-super { p0, p1, p2, p3 }, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
  .line 121
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { p1, p2, p3, v0 }, Lpub/devrel/easypermissions/EasyPermissions;->onRequestPermissionsResult(I[Ljava/lang/String;[I[Ljava/lang/Object;)V
    return-void
.end method

.method public final openKeyBord(Landroid/widget/EditText;Landroid/content/Context;)V
  .registers 4
    const-string v0, "mEditText"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "mContext"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 89
    const-string v0, "input_method"
    invoke-virtual { p2, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p2
    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/view/inputmethod/InputMethodManager;
  .line 90
    check-cast p1, Landroid/view/View;
    const/4 v0, 2
    invoke-virtual { p2, p1, v0 }, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    const/4 p1, 1
  .line 91
    invoke-virtual { p2, v0, p1 }, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V
    return-void
.end method

.method protected final setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 30
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseActivity;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    return-void
.end method

.method public abstract start()V
.end method
