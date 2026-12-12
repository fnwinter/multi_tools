.class public final Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnResultCallbackListener;
.source "SelectPictureAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;ILcom/luck/picture/lib/entity/LocalMedia;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnResultCallbackListener<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nSelectPictureAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SelectPictureAdapter.kt\ncom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,151:1\n1915#2,2:152\n*S KotlinDebug\n*F\n+ 1 SelectPictureAdapter.kt\ncom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2\n*L\n97#1:152,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J$\u0010\u0003\u001a\u00020\u00042\u001a\u0010\u0005\u001a\u0016\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0006j\n\u0012\u0004\u0012\u00020\u0002\u0018\u0001`\u0007H\u0016J\u0008\u0010\u0008\u001a\u00020\u0004H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2",
    "Lcom/luck/picture/lib/interfaces/OnResultCallbackListener;",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    "onResult",
    "",
    "result",
    "Ljava/util/ArrayList;",
    "Lkotlin/collections/ArrayList;",
    "onCancel",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
  .line 89
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCancel()V
  .registers 1
    return-void
.end method

.method public onResult(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 91
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v0, p1
    check-cast v0, Ljava/util/Collection;
    invoke-interface { v0 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
  .line 92
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->getData()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L0
  .line 93
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->getData()Ljava/util/List;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->access$getMDefault$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v1
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 94
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->getData()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->removeAt(I)V
  :L0
  .line 97
    move-object v0, p1
    check-cast v0, Ljava/lang/Iterable;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
  .line 152
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 98
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->add(Ljava/lang/Object;)V
    goto :L1
  :L2
  .line 100
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->getData()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->access$setMSelectNum$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;I)V
  .line 101
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->access$getMSelectNum$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)I
    move-result v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->getMMaxSelect()I
    move-result v1
    if-eq v0, v1, :L3
  .line 102
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->access$getMDefault$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->add(Ljava/lang/Object;)V
  :L3
  .line 104
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->access$getMOnAddDataListener$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
    move-result-object v0
    check-cast p1, Ljava/util/List;
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;->onAddData(Ljava/util/List;)V
  :L4
    return-void
.end method
