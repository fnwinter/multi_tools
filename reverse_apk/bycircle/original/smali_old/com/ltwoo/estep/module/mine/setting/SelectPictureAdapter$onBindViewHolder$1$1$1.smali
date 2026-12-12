.class public final Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1;
.super Ljava/lang/Object;
.implements Ltop/zibin/luban/OnNewCompressListener;
.source "SelectPictureAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;ILcom/luck/picture/lib/entity/LocalMedia;)V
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
    "com/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1",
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

.field final synthetic $call:Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;

.method constructor <init>(Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1;->$call:Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onError(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 4
  .line 81
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1;->$call:Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;
    if-eqz p2, :L0
    const-string v0, ""
    invoke-interface { p2, p1, v0 }, Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;->onCallback(Ljava/lang/String;Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public onStart()V
  .registers 1
    return-void
.end method

.method public onSuccess(Ljava/lang/String;Ljava/io/File;)V
  .registers 4
  .line 77
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1;->$call:Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;
    if-eqz v0, :L0
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p2
    invoke-interface { v0, p1, p2 }, Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;->onCallback(Ljava/lang/String;Ljava/lang/String;)V
  :L0
    return-void
.end method
