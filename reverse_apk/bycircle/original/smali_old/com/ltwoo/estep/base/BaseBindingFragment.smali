.class public abstract Lcom/ltwoo/estep/base/BaseBindingFragment;
.super Landroidx/fragment/app/Fragment;
.source "BaseBindingFragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T::",
    "Landroidx/viewbinding/ViewBinding;",
    ">",
    "Landroidx/fragment/app/Fragment;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u000c\u0008&\u0018\u0000*\n\u0008\u0000\u0010\u0001*\u0004\u0018\u00010\u00022\u00020\u0003B\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J(\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\n\u0008\u0001\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\n\u0008\u0001\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u001a\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u00182\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0008\u0010\"\u001a\u00020 H&J\u0008\u0010#\u001a\u00020 H&J\u0008\u0010$\u001a\u00020 H\u0016J\u0010\u0010%\u001a\u00020 2\u0006\u0010&\u001a\u00020\u0015H\u0016J\u0008\u0010'\u001a\u00020 H\u0002J\u0008\u0010(\u001a\u00020 H&J!\u0010)\u001a\u00028\u00002\u0006\u0010\u0019\u001a\u00020\u001a2\n\u0008\u0001\u0010*\u001a\u0004\u0018\u00010\u001cH$\u00a2\u0006\u0002\u0010+R\u001e\u0010\u0006\u001a\u0004\u0018\u00018\u0000X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u000b\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u0018\u0010\u000c\u001a\u0006\u0008\u0002\u0018\u00018\u00008F\u00f8\u0001\u0000\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u0008R\u001a\u0010\u000e\u001a\u00020\u000fX\u0084.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u0082\u0002\u0004\n\u0002\u00089\u00a8\u0006,"
  }
  d2 = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "T",
    "Landroidx/viewbinding/ViewBinding;",
    "Landroidx/fragment/app/Fragment;",
    "<init>",
    "()V",
    "_binding",
    "get_binding",
    "()Landroidx/viewbinding/ViewBinding;",
    "set_binding",
    "(Landroidx/viewbinding/ViewBinding;)V",
    "Landroidx/viewbinding/ViewBinding;",
    "binding",
    "getBinding",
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
    "onViewCreated",
    "",
    "view",
    "initView",
    "initListener",
    "onDestroyView",
    "setUserVisibleHint",
    "isVisibleToUser",
    "lazyLoadDataIfPrepared",
    "lazyLoad",
    "onCreateViewBinding",
    "parent",
    "(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;",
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

.field private _binding:Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TT;"
    }
  .end annotation
.end field

.field private hasLoadData:Z

.field private isViewPrepare:Z

.field protected mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Landroidx/fragment/app/Fragment;-><init>()V
    return-void
.end method

.method private final lazyLoadDataIfPrepared()V
  .registers 2
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->getUserVisibleHint()Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->isViewPrepare:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->hasLoadData:Z
    if-nez v0, :L0
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->lazyLoad()V
    const/4 v0, 1
  .line 70
    iput-boolean v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->hasLoadData:Z
  :L0
    return-void
.end method

.method public final getBinding()Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 19
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->_binding:Landroidx/viewbinding/ViewBinding;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-object v0
.end method

.method protected final getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
  .registers 2
  .line 21
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    if-eqz v0, :L0
    return-object v0
  :L0
    const-string v0, "mAppDatabase"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
    return-object v0
.end method

.method public final get_binding()Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 17
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->_binding:Landroidx/viewbinding/ViewBinding;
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
    const-string p3, "inflater"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->_binding:Landroidx/viewbinding/ViewBinding;
  .line 35
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { p1 }, Landroidx/viewbinding/ViewBinding;->getRoot()Landroid/view/View;
    move-result-object p1
    const-string p2, "getRoot(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method protected abstract onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/LayoutInflater;",
      "Landroid/view/ViewGroup;",
      ")TT;"
    }
  .end annotation
.end method

.method public onDestroyView()V
  .registers 2
  .line 55
    invoke-super { p0 }, Landroidx/fragment/app/Fragment;->onDestroyView()V
    const/4 v0, 0
  .line 57
    iput-object v0, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->_binding:Landroidx/viewbinding/ViewBinding;
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
  .registers 4
    const-string v0, "view"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    invoke-super { p0, p1, p2 }, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    const/4 p1, 1
  .line 40
    iput-boolean p1, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->isViewPrepare:Z
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;
    move-result-object p1
    const-string p2, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/app/MyApplication;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->initView()V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->initListener()V
  .line 44
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->lazyLoadDataIfPrepared()V
    return-void
.end method

.method protected final setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 21
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    return-void
.end method

.method public setUserVisibleHint(Z)V
  .registers 2
  .line 61
    invoke-super { p0, p1 }, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V
    if-eqz p1, :L0
  .line 63
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->lazyLoadDataIfPrepared()V
  :L0
    return-void
.end method

.method public final set_binding(Landroidx/viewbinding/ViewBinding;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 2
  .line 17
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseBindingFragment;->_binding:Landroidx/viewbinding/ViewBinding;
    return-void
.end method
