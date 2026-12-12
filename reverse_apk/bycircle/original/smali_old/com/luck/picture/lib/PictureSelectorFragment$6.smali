.class Lcom/luck/picture/lib/PictureSelectorFragment$6;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnRequestPermissionListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->onApplyPermissionsEvent(I[Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 457
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCall([Ljava/lang/String;Z)V
  .registers 3
    if-eqz p2, :L0
  .line 461
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$1200(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    goto :L1
  :L0
  .line 463
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$6;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-virtual { p2, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handlePermissionDenied([Ljava/lang/String;)V
  :L1
    return-void
.end method
