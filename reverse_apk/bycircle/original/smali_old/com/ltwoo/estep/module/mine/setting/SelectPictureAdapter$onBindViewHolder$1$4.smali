.class public final Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnExternalPreviewEventListener;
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
    "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4",
    "Lcom/luck/picture/lib/interfaces/OnExternalPreviewEventListener;",
    "onPreviewDelete",
    "",
    "position",
    "",
    "onLongPressDownload",
    "",
    "context",
    "Landroid/content/Context;",
    "media",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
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

.field final synthetic $holder:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    iput-object p2, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;->$holder:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
  .line 121
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongPressDownload(Landroid/content/Context;Lcom/luck/picture/lib/entity/LocalMedia;)Z
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "media"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
    return p1
.end method

.method public onPreviewDelete(I)V
  .registers 4
  .line 123
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->access$getMOnAddDataListener$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;->$holder:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;->getBindingAdapterPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;->onDeleteData(I)V
  .line 124
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->deletePos(I)V
    return-void
.end method
