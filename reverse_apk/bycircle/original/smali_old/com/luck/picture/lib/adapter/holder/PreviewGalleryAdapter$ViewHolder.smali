.class public Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "PreviewGalleryAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "ViewHolder"
.end annotation

.field ivEditor:Landroid/widget/ImageView;

.field ivImage:Landroid/widget/ImageView;

.field ivPlay:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;

.field viewBorder:Landroid/view/View;

.method public constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;Landroid/view/View;)V
  .registers 5
  .line 211
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;
  .line 212
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 213
    sget v0, Lcom/luck/picture/lib/R$id;->ivImage:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->ivImage:Landroid/widget/ImageView;
  .line 214
    sget v0, Lcom/luck/picture/lib/R$id;->ivPlay:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->ivPlay:Landroid/widget/ImageView;
  .line 215
    sget v0, Lcom/luck/picture/lib/R$id;->ivEditor:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->ivEditor:Landroid/widget/ImageView;
  .line 216
    sget v0, Lcom/luck/picture/lib/R$id;->viewBorder:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->viewBorder:Landroid/view/View;
  .line 217
    invoke-static { p1 }, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;->access$200(Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object p1
  .line 218
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterImageEditorResources()I
    move-result v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 219
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->ivEditor:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterImageEditorResources()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L0
  .line 221
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterPreviewGalleryFrameResource()I
    move-result v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 222
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->viewBorder:Landroid/view/View;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterPreviewGalleryFrameResource()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundResource(I)V
  :L1
  .line 225
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterPreviewGalleryItemSize()I
    move-result p1
  .line 226
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v0
    if-eqz v0, :L2
  .line 227
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v0, p1, p1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 229
    invoke-virtual { p2, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L2
    return-void
.end method
