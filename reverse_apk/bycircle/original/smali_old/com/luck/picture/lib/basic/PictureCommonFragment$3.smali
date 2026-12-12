.class Lcom/luck/picture/lib/basic/PictureCommonFragment$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnKeyListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->setRootViewKeyListener(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;)V
  .registers 2
  .line 342
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$3;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
  .registers 4
    const/4 p1, 4
    if-ne p2, p1, :L0
  .line 345
    invoke-virtual { p3 }, Landroid/view/KeyEvent;->getAction()I
    move-result p1
    const/4 p2, 1
    if-ne p1, p2, :L0
  .line 346
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$3;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onKeyBackFragmentFinish()V
    return p2
  :L0
    const/4 p1, 0
    return p1
.end method
