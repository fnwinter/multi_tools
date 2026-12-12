.class public final Lcom/ltwoo/estep/utils/ExtensionsKt$compressImage$1;
.super Ljava/lang/Object;
.implements Ltop/zibin/luban/OnNewCompressListener;
.source "Extensions.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/ExtensionsKt;->compressImage(Ljava/io/File;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u001c\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u001c\u0010\t\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/utils/ExtensionsKt$compressImage$1",
    "Ltop/zibin/luban/OnNewCompressListener;",
    "onStart",
    "",
    "onSuccess",
    "source",
    "",
    "compressFile",
    "Ljava/io/File;",
    "onError",
    "e",
    "",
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

.field final synthetic $onError:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Ljava/lang/Throwable;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Ljava/io/File;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Ljava/io/File;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Ljava/lang/Throwable;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/utils/ExtensionsKt$compressImage$1;->$onSuccess:Lkotlin/jvm/functions/Function1;
    iput-object p2, p0, Lcom/ltwoo/estep/utils/ExtensionsKt$compressImage$1;->$onError:Lkotlin/jvm/functions/Function1;
  .line 268
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onError(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 277
    iget-object p1, p0, Lcom/ltwoo/estep/utils/ExtensionsKt$compressImage$1;->$onError:Lkotlin/jvm/functions/Function1;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { p1, p2 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onStart()V
  .registers 1
    return-void
.end method

.method public onSuccess(Ljava/lang/String;Ljava/io/File;)V
  .registers 3
  .line 273
    iget-object p1, p0, Lcom/ltwoo/estep/utils/ExtensionsKt$compressImage$1;->$onSuccess:Lkotlin/jvm/functions/Function1;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { p1, p2 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
