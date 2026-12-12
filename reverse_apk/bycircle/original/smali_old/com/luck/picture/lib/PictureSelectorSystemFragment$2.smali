.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$2;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnRequestPermissionListener;
.source "PictureSelectorSystemFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorSystemFragment;->onApplyPermissionsEvent(I[Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
  .registers 2
  .line 98
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCall([Ljava/lang/String;Z)V
  .registers 3
    if-eqz p2, :L0
  .line 102
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$000(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
    goto :L1
  :L0
  .line 104
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$2;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-virtual { p2, p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->handlePermissionDenied([Ljava/lang/String;)V
  :L1
    return-void
.end method
