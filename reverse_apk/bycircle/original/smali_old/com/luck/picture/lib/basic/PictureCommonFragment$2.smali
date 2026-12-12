.class Lcom/luck/picture/lib/basic/PictureCommonFragment$2;
.super Landroidx/activity/OnBackPressedCallback;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->setRootViewKeyListener(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;Z)V
  .registers 3
  .line 333
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$2;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-direct { p0, p2 }, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V
    return-void
.end method

.method public handleOnBackPressed()V
  .registers 2
  .line 336
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$2;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onKeyBackFragmentFinish()V
    return-void
.end method
