.class Lcom/luck/picture/lib/basic/PictureCommonFragment$8;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnRequestPermissionListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->onApplyPermissionsEvent(I[Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.field final synthetic val$event:I

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 1003
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$8;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iput p2, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$8;->val$event:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCall([Ljava/lang/String;Z)V
  .registers 3
    if-eqz p2, :L1
  .line 1007
    iget p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$8;->val$event:I
    sget p2, Lcom/luck/picture/lib/config/PermissionEvent;->EVENT_VIDEO_CAMERA:I
    if-ne p1, p2, :L0
  .line 1008
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$8;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->startCameraVideoCapture()V
    goto :L2
  :L0
  .line 1010
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$8;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->startCameraImageCapture()V
    goto :L2
  :L1
  .line 1013
    iget-object p2, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$8;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { p2, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->handlePermissionDenied([Ljava/lang/String;)V
  :L2
    return-void
.end method
