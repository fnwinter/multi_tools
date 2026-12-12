.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/permissions/PermissionResultCallback;
.source "PictureSelectorSystemFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorSystemFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;

.field final synthetic val$readPermissionArray:[Ljava/lang/String;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorSystemFragment;[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 79
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$1;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$1;->val$readPermissionArray:[Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDenied()V
  .registers 3
  .line 87
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$1;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$1;->val$readPermissionArray:[Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->handlePermissionDenied([Ljava/lang/String;)V
    return-void
.end method

.method public onGranted()V
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$1;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$000(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
    return-void
.end method
