.class public final Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;
.super Ljava/lang/Object;
.implements Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;
.source "BaseActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/base/BaseActivity;-><init>()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/ltwoo/estep/base/BaseActivity$networkListener$1",
    "Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;",
    "onDisconnected",
    "",
    "onConnected",
    "networkType",
    "Lcom/blankj/utilcode/util/NetworkUtils$NetworkType;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/base/BaseActivity;

.method constructor <init>(Lcom/ltwoo/estep/base/BaseActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;->this$0:Lcom/ltwoo/estep/base/BaseActivity;
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onConnected(Lcom/blankj/utilcode/util/NetworkUtils$NetworkType;)V
  .registers 4
  .line 42
    iget-object p1, p0, Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;->this$0:Lcom/ltwoo/estep/base/BaseActivity;
    move-object v0, p1
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->network_connect:I
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/base/BaseActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v1, "getString(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method public onDisconnected()V
  .registers 4
  .line 38
    iget-object v0, p0, Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;->this$0:Lcom/ltwoo/estep/base/BaseActivity;
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$string;->network_disconnect:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/base/BaseActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v2, "getString(...)"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
