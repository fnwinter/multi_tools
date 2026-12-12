.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$OnItemClickListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->initPreviewSelectGallery(Landroid/view/ViewGroup;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
  .registers 2
  .line 835
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(ILcom/luck/picture/lib/entity/LocalMedia;Landroid/view/View;)V
  .registers 8
    const/4 p3, -1
    if-ne p1, p3, :L0
    return-void
  :L0
  .line 841
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p3 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$1400(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p3
    iget-object p3, p3, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p3
    if-eqz p3, :L1
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    sget v0, Lcom/luck/picture/lib/R$string;->ps_camera_roll:I
    invoke-virtual { p3, v0 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->getString(I)Ljava/lang/String;
    move-result-object p3
    goto :L2
  :L1
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p3 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$1500(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p3
    iget-object p3, p3, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
  :L2
  .line 842
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-boolean v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->isInternalBottomPreview:Z
    if-nez v0, :L3
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->currentAlbum:Ljava/lang/String;
    invoke-static { v0, p3 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p3
    if-nez p3, :L3
  .line 843
    invoke-virtual { p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object p3
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->currentAlbum:Ljava/lang/String;
    invoke-static { p3, v0 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p3
    if-eqz p3, :L11
  :L3
  .line 844
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-boolean p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->isInternalBottomPreview:Z
    if-eqz p3, :L4
    goto :L6
  :L4
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-boolean p1, p1, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->isShowCamera:Z
    if-eqz p1, :L5
    iget p1, p2, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
    add-int/lit8 p1, p1, -1
    goto :L6
  :L5
    iget p1, p2, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
  :L6
  .line 845
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p3 }, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I
    move-result p3
    if-ne p1, p3, :L7
    invoke-virtual { p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->isChecked()Z
    move-result p3
    if-eqz p3, :L7
    return-void
  :L7
  .line 848
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPageAdapter:Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;
    invoke-virtual { p3, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getItem(I)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object p3
    if-eqz p3, :L9
  .line 849
    invoke-virtual { p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p3 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L8
    invoke-virtual { p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->getId()J
    move-result-wide v0
    invoke-virtual { p3 }, Lcom/luck/picture/lib/entity/LocalMedia;->getId()J
    move-result-wide v2
    cmp-long p3, v0, v2
    if-eqz p3, :L9
  :L8
    return-void
  :L9
  .line 852
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p3 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object p3
    if-eqz p3, :L10
  .line 854
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    const/4 v0, 0
    invoke-virtual { p3, v0 }, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 855
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPageAdapter:Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;
    invoke-virtual { p3, v0 }, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L10
  .line 857
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p3, p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    const/4 v0, 0
    invoke-virtual { p3, p1, v0 }, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(IZ)V
  .line 858
    iget-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { p3, p2 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$1600(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;Lcom/luck/picture/lib/entity/LocalMedia;)V
  .line 859
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p2, p2, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    new-instance p3, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12$1;
    invoke-direct { p3, p0, p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12$1;-><init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment$12;I)V
    invoke-virtual { p2, p3 }, Landroidx/viewpager2/widget/ViewPager2;->post(Ljava/lang/Runnable;)Z
  :L11
    return-void
.end method
