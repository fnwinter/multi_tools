.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->initComplete()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.field final synthetic val$selectMainStyle:Lcom/luck/picture/lib/style/SelectMainStyle;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;Lcom/luck/picture/lib/style/SelectMainStyle;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 705
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->val$selectMainStyle:Lcom/luck/picture/lib/style/SelectMainStyle;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 6
  .line 709
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->val$selectMainStyle:Lcom/luck/picture/lib/style/SelectMainStyle;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isCompleteSelectRelativeTop()Z
    move-result p1
    const/4 v0, 1
    const/4 v1, 0
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$200(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    if-nez p1, :L1
  .line 710
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v2, p1, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->mData:Ljava/util/ArrayList;
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v3, v3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v3 }, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p1, v2, v1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->confirmSelect(Lcom/luck/picture/lib/entity/LocalMedia;Z)I
    move-result p1
    if-nez p1, :L0
    goto :L2
  :L0
    move v0, v1
    goto :L2
  :L1
  .line 713
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$300(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    if-lez p1, :L0
  :L2
  .line 715
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$400(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isEmptyResultReturn:Z
    if-eqz p1, :L3
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$500(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    if-nez p1, :L3
  .line 716
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->onExitPictureSelector()V
    return-void
  :L3
    if-eqz v0, :L4
  .line 719
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$600(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
  :L4
    return-void
.end method
