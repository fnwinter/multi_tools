.class Lcom/luck/picture/lib/PictureSelectorFragment$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->initComplete()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 306
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 309
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isEmptyResultReturn:Z
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$200(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    if-nez p1, :L0
  .line 310
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$300(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    goto :L1
  :L0
  .line 312
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$400(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  :L1
    return-void
.end method
