.class public final Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
.source "AddPostActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0016\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1",
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;",
    "onAddData",
    "",
    "list",
    "",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    "onDeleteData",
    "pos",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAddData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "list"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    iget-object v0, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->access$getMLocalMedia$p(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)Ljava/util/List;
    move-result-object v0
    check-cast p1, Ljava/util/Collection;
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    return-void
.end method

.method public onDeleteData(I)V
  .registers 3
  .line 38
    iget-object v0, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->access$getMLocalMedia$p(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    return-void
.end method
