.class public abstract Lcom/ltwoo/estep/base/BaseFragment;
.super Landroidx/fragment/app/Fragment;
.implements Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;
.source "BaseFragment.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u00012\u00020\u0002B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J&\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u000cH\u0016J\u001a\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u001a\u001a\u00020\u000f2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016J\u0008\u0010\u001b\u001a\u00020\u0017H\u0002J\u0008\u0010\u001c\u001a\u00020\u001dH'J\u0008\u0010\u001e\u001a\u00020\u0017H&J\u0008\u0010\u001f\u001a\u00020\u0017H&J\u0008\u0010 \u001a\u00020\u0017H&J/\u0010!\u001a\u00020\u00172\u0006\u0010\"\u001a\u00020\u001d2\u000e\u0008\u0001\u0010#\u001a\u0008\u0012\u0004\u0012\u00020%0$2\u0008\u0008\u0001\u0010&\u001a\u00020'H\u0016\u00a2\u0006\u0002\u0010(J\u001e\u0010)\u001a\u00020\u00172\u0006\u0010\"\u001a\u00020\u001d2\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020%0+H\u0016J\u001e\u0010,\u001a\u00020\u00172\u0006\u0010\"\u001a\u00020\u001d2\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020%0+H\u0016R\u001a\u0010\u0005\u001a\u00020\u0006X\u0084.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006-"
  }
  d2 = {
    "Lcom/ltwoo/estep/base/BaseFragment;",
    "Landroidx/fragment/app/Fragment;",
    "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;",
    "<init>",
    "()V",
    "mAppDatabase",
    "Lcom/ltwoo/estep/db/AppDatabase;",
    "getMAppDatabase",
    "()Lcom/ltwoo/estep/db/AppDatabase;",
    "setMAppDatabase",
    "(Lcom/ltwoo/estep/db/AppDatabase;)V",
    "isViewPrepare",
    "",
    "hasLoadData",
    "onCreateView",
    "Landroid/view/View;",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "container",
    "Landroid/view/ViewGroup;",
    "savedInstanceState",
    "Landroid/os/Bundle;",
    "setUserVisibleHint",
    "",
    "isVisibleToUser",
    "onViewCreated",
    "view",
    "lazyLoadDataIfPrepared",
    "getLayoutId",
    "",
    "initView",
    "lazyLoad",
    "initListener",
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

.field private hasLoadData:Z

.field private isViewPrepare:Z

.field protected mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Landroidx/fragment/app/Fragment;-><init>()V
    return-void
.end method

.method private final lazyLoadDataIfPrepared()V
  .registers 2
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->getUserVisibleHint()Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/BaseFragment;->isViewPrepare:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/BaseFragment;->hasLoadData:Z
    if-nez v0, :L0
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->lazyLoad()V
    const/4 v0, 1
  .line 62
    iput-boolean v0, p0, Lcom/ltwoo/estep/base/BaseFragment;->hasLoadData:Z
  :L0
    return-void
.end method

.method public abstract getLayoutId()I
.end method

.method protected final getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
  .registers 2
  .line 23
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseFragment;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    if-eqz v0, :L0
    return-object v0
  :L0
    const-string v0, "mAppDatabase"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
    return-object v0
.end method

.method public abstract initListener()V
.end method

.method public abstract initView()V
.end method

.method public abstract lazyLoad()V
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
  .registers 4
    const-string p2, "inflater"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->getLayoutId()I
    move-result p2
    const/4 p3, 0
    invoke-virtual { p1, p2, p3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p1
    return-object p1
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
  .registers 3
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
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
  .line 105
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
  .line 94
    invoke-super { p0, p1, p2, p3 }, Landroidx/fragment/app/Fragment;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
  .line 95
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { p1, p2, p3, v0 }, Lpub/devrel/easypermissions/EasyPermissions;->onRequestPermissionsResult(I[Ljava/lang/String;[I[Ljava/lang/Object;)V
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
  .registers 4
    const-string/jumbo v0, "view"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 49
    invoke-super { p0, p1, p2 }, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    const/4 p1, 1
  .line 50
    iput-boolean p1, p0, Lcom/ltwoo/estep/base/BaseFragment;->isViewPrepare:Z
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;
    move-result-object p1
    const-string p2, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/app/MyApplication;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseFragment;->setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->initView()V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->initListener()V
  .line 54
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->lazyLoadDataIfPrepared()V
    return-void
.end method

.method protected final setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 23
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseFragment;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    return-void
.end method

.method public setUserVisibleHint(Z)V
  .registers 2
  .line 42
    invoke-super { p0, p1 }, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V
    if-eqz p1, :L0
  .line 44
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseFragment;->lazyLoadDataIfPrepared()V
  :L0
    return-void
.end method
