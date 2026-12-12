.class Lcom/luck/picture/lib/PictureSelectorFragment$5;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/permissions/PermissionResultCallback;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->requestLoadData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.field final synthetic val$readPermissionArray:[Ljava/lang/String;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 437
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$5;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$5;->val$readPermissionArray:[Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDenied()V
  .registers 3
  .line 445
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$5;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$5;->val$readPermissionArray:[Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handlePermissionDenied([Ljava/lang/String;)V
    return-void
.end method

.method public onGranted()V
  .registers 2
  .line 440
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$5;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$1200(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    return-void
.end method
