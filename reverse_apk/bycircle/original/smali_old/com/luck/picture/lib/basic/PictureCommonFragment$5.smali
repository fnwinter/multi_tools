.class Lcom/luck/picture/lib/basic/PictureCommonFragment$5;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/dialog/PhotoItemSelectedDialog$OnDismissListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->onSelectedOnlyCamera()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;)V
  .registers 2
  .line 867
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$5;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(ZLandroid/content/DialogInterface;)V
  .registers 3
  .line 870
    iget-object p2, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$5;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object p2, p2, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p2, p2, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlyCamera:Z
    if-eqz p2, :L0
    if-eqz p1, :L0
  .line 871
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$5;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onKeyBackFragmentFinish()V
  :L0
    return-void
.end method
