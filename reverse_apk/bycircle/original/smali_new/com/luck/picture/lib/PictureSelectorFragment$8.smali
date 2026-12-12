.class Lcom/luck/picture/lib/PictureSelectorFragment$8;
.super Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->initBottomNavBar()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 593
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$8;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;-><init>()V
    return-void
.end method

.method public onCheckOriginalChange()V
  .registers 2
  .line 601
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$8;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->sendSelectedOriginalChangeEvent()V
    return-void
.end method

.method public onPreview()V
  .registers 4
  .line 596
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$8;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    const/4 v1, 0
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$3200(Lcom/luck/picture/lib/PictureSelectorFragment;IZ)V
    return-void
.end method
