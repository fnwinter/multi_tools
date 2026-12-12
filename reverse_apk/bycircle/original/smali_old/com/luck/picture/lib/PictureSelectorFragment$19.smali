.class Lcom/luck/picture/lib/PictureSelectorFragment$19;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/widget/SlideSelectionHandler$ISelectionHandler;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->addRecyclerAction()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.field final synthetic val$selectedPosition:Ljava/util/HashSet;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/HashSet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 907
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->val$selectedPosition:Ljava/util/HashSet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public changeSelection(IIZZ)V
  .registers 5
  .line 919
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object p2
  .line 920
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result p3
    if-eqz p3, :L3
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result p3
    if-le p1, p3, :L0
    goto :L3
  :L0
  .line 923
    invoke-virtual { p2, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 924
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$5400(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p3
    invoke-virtual { p3 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object p3
    invoke-virtual { p3, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result p3
    invoke-virtual { p2, p1, p3 }, Lcom/luck/picture/lib/PictureSelectorFragment;->confirmSelect(Lcom/luck/picture/lib/entity/LocalMedia;Z)I
    move-result p1
  .line 925
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$3000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
    move-result-object p2
    const/4 p3, -1
    if-eq p1, p3, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    invoke-virtual { p2, p1 }, Lcom/luck/picture/lib/widget/SlideSelectTouchListener;->setActive(Z)V
  :L3
    return-void
.end method

.method public getSelection()Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/HashSet<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  :L0
  .line 910
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$5200(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v1
    if-ge v0, v1, :L1
  .line 911
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$5300(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 912
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->val$selectedPosition:Ljava/util/HashSet;
    iget v1, v1, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 914
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$19;->val$selectedPosition:Ljava/util/HashSet;
    return-object v0
.end method

.method public bridge synthetic getSelection()Ljava/util/Set;
  .registers 2
  .line 907
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$19;->getSelection()Ljava/util/HashSet;
    move-result-object v0
    return-object v0
.end method
