.class Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PreviewGalleryAdapter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;->onBindViewHolder(Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;

.field final synthetic val$holder:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;

.field final synthetic val$item:Lcom/luck/picture/lib/entity/LocalMedia;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;Lcom/luck/picture/lib/entity/LocalMedia;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .line 184
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;
    iput-object p2, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->val$holder:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;
    iput-object p3, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->val$item:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .line 187
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;
    invoke-static { v0 }, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;->access$000(Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;)Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$OnItemClickListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 188
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;
    invoke-static { v0 }, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;->access$000(Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter;)Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$OnItemClickListener;
    move-result-object v0
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->val$holder:Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$ViewHolder;->getAbsoluteAdapterPosition()I
    move-result v1
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$1;->val$item:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-interface { v0, v1, v2, p1 }, Lcom/luck/picture/lib/adapter/holder/PreviewGalleryAdapter$OnItemClickListener;->onItemClick(ILcom/luck/picture/lib/entity/LocalMedia;Landroid/view/View;)V
  :L0
    return-void
.end method
