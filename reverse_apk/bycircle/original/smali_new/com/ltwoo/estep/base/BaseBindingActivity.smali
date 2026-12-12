.class public abstract Lcom/ltwoo/estep/base/BaseBindingActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.implements Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;
.source "BaseBindingActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T::",
    "Landroidx/viewbinding/ViewBinding;",
    ">",
    "Landroidx/appcompat/app/AppCompatActivity;",
    "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0004\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u00020\u00032\u00020\u0004B\u0007\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0012\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0014J\r\u0010\u0017\u001a\u00028\u0000H\u0002\u00a2\u0006\u0002\u0010\tJ\u000e\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0019H\u0002J\u0008\u0010\u001a\u001a\u00020\u0014H&J\u0008\u0010\u001b\u001a\u00020\u0014H&J\u0008\u0010\u001c\u001a\u00020\u0014H&J\u0016\u0010\u001d\u001a\u00020\u00142\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!J\u0016\u0010\"\u001a\u00020\u00142\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!J/\u0010#\u001a\u00020\u00142\u0006\u0010$\u001a\u00020%2\u000e\u0008\u0001\u0010&\u001a\u0008\u0012\u0004\u0012\u00020(0'2\u0008\u0008\u0001\u0010)\u001a\u00020*H\u0016\u00a2\u0006\u0002\u0010+J\u001e\u0010,\u001a\u00020\u00142\u0006\u0010$\u001a\u00020%2\u000c\u0010-\u001a\u0008\u0012\u0004\u0012\u00020(0.H\u0016J\u001e\u0010/\u001a\u00020\u00142\u0006\u0010$\u001a\u00020%2\u000c\u0010-\u001a\u0008\u0012\u0004\u0012\u00020(0.H\u0016J\u0010\u00100\u001a\u00020\u00142\u0006\u00101\u001a\u00020!H\u0014R\u001c\u0010\u0007\u001a\u00028\u0000X\u0084.\u00a2\u0006\u0010\n\u0002\u0010\u000c\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\r\u001a\u00020\u000eX\u0084.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012\u00a8\u00062"
  }
  d2 = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "T",
    "Landroidx/viewbinding/ViewBinding;",
    "Landroidx/appcompat/app/AppCompatActivity;",
    "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;",
    "<init>",
    "()V",
    "binding",
    "getBinding",
    "()Landroidx/viewbinding/ViewBinding;",
    "setBinding",
    "(Landroidx/viewbinding/ViewBinding;)V",
    "Landroidx/viewbinding/ViewBinding;",
    "mAppDatabase",
    "Lcom/ltwoo/estep/db/AppDatabase;",
    "getMAppDatabase",
    "()Lcom/ltwoo/estep/db/AppDatabase;",
    "setMAppDatabase",
    "(Lcom/ltwoo/estep/db/AppDatabase;)V",
    "onCreate",
    "",
    "savedInstanceState",
    "Landroid/os/Bundle;",
    "createBinding",
    "getVBClass",
    "Ljava/lang/Class;",
    "initData",
    "initView",
    "initListener",
    "openKeyBord",
    "mEditText",
    "Landroid/widget/EditText;",
    "mContext",
    "Landroid/content/Context;",
    "closeKeyBord",
    "onRequestPermissionsResult",
    "requestCode",
    "",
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

.field protected binding:Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TT;"
    }
  .end annotation
.end field

.field protected mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
    return-void
.end method

.method private final createBinding()Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 5
  .line 59
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getVBClass()Ljava/lang/Class;
    move-result-object v0
    const/4 v1, 1
  .line 60
    new-array v1, v1, [Ljava/lang/Class;
    const/4 v2, 0
    const-class v3, Landroid/view/LayoutInflater;
    aput-object v3, v1, v2
    const-string v2, "inflate"
    invoke-virtual { v0, v2, v1 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, v2, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type T of com.ltwoo.estep.base.BaseBindingActivity"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Landroidx/viewbinding/ViewBinding;
    return-object v0
.end method

.method private final getVBClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 67
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type java.lang.reflect.ParameterizedType"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/reflect/ParameterizedType;
  .line 68
    invoke-interface { v0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object v0
    const/4 v1, 0
    aget-object v0, v0, v1
    const-string v1, "null cannot be cast to non-null type java.lang.Class<T of com.ltwoo.estep.base.BaseBindingActivity>"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Class;
    return-object v0
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
  .registers 3
    const-string v0, "newBase"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 156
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
  .line 99
    const-string v0, "input_method"
    invoke-virtual { p2, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p2
    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/view/inputmethod/InputMethodManager;
  .line 100
    invoke-virtual { p1 }, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p2, p1, v0 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    return-void
.end method

.method protected final getBinding()Landroidx/viewbinding/ViewBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 31
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseBindingActivity;->binding:Landroidx/viewbinding/ViewBinding;
    if-eqz v0, :L0
    return-object v0
  :L0
    const-string v0, "binding"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
    return-object v0
.end method

.method protected final getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseBindingActivity;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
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

.method protected onCreate(Landroid/os/Bundle;)V
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L4
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 4
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, -32768
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->colorPrimary:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->statusBarColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 39
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ScreenUtils;->setPortrait(Landroid/app/Activity;)V
  .line 40
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V
  :L0
  .line 42
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->createBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->setBinding(Landroidx/viewbinding/ViewBinding;)V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-interface { p1 }, Landroidx/viewbinding/ViewBinding;->getRoot()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->setContentView(Landroid/view/View;)V
  :L1
    goto :L5
  :L2
    move-exception p1
  .line 49
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V
    goto :L5
  :L3
    move-exception p1
  .line 47
    invoke-virtual { p1 }, Ljava/lang/IllegalAccessException;->printStackTrace()V
    goto :L5
  :L4
    move-exception p1
  .line 45
    invoke-virtual { p1 }, Ljava/lang/NoSuchMethodException;->printStackTrace()V
  :L5
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->getApplication()Landroid/app/Application;
    move-result-object p1
    const-string v0, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/app/MyApplication;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->initData()V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->initView()V
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->initListener()V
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
  .line 136
    new-instance p1, Ljava/lang/StringBuffer;
    invoke-direct { p1 }, Ljava/lang/StringBuffer;-><init>()V
  .line 137
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 138
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 139
    const-string v1, "\n"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L1
  .line 141
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->length()I
    move-result v0
    add-int/lit8 v0, v0, -2
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->length()I
    move-result v1
    const-string v2, ""
    invoke-virtual { p1, v0, v1, v2 }, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;
  .line 143
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0, p2 }, Lpub/devrel/easypermissions/EasyPermissions;->somePermissionPermanentlyDenied(Landroid/app/Activity;Ljava/util/List;)Z
    move-result p2
    if-eqz p2, :L2
  .line 144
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
  .line 145
    new-instance p2, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    invoke-direct { p2, v0 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;-><init>(Landroid/app/Activity;)V
  .line 146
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
  .line 147
    const-string/jumbo p2, "\u597d"
    invoke-virtual { p1, p2 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->setPositiveButton(Ljava/lang/String;)Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    move-result-object p1
  .line 148
    const-string/jumbo p2, "\u4e0d\u884c"
    invoke-virtual { p1, p2 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->setNegativeButton(Ljava/lang/String;)Lpub/devrel/easypermissions/AppSettingsDialog$Builder;
    move-result-object p1
  .line 149
    invoke-virtual { p1 }, Lpub/devrel/easypermissions/AppSettingsDialog$Builder;->build()Lpub/devrel/easypermissions/AppSettingsDialog;
    move-result-object p1
  .line 150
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
  .line 125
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
  .line 114
    invoke-super { p0, p1, p2, p3 }, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
  .line 115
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
  .line 90
    const-string v0, "input_method"
    invoke-virtual { p2, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p2
    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/view/inputmethod/InputMethodManager;
  .line 91
    check-cast p1, Landroid/view/View;
    const/4 v0, 2
    invoke-virtual { p2, p1, v0 }, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    const/4 p1, 1
  .line 92
    invoke-virtual { p2, v0, p1 }, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V
    return-void
.end method

.method protected final setBinding(Landroidx/viewbinding/ViewBinding;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseBindingActivity;->binding:Landroidx/viewbinding/ViewBinding;
    return-void
.end method

.method protected final setMAppDatabase(Lcom/ltwoo/estep/db/AppDatabase;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseBindingActivity;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    return-void
.end method
