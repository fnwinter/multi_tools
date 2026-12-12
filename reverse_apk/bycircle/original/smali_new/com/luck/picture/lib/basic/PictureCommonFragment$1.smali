.class Lcom/luck/picture/lib/basic/PictureCommonFragment$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnCallbackListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->handlePermissionDenied([Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
    "Ljava/lang/Boolean;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;)V
  .registers 2
  .line 262
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$1;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCall(Ljava/lang/Boolean;)V
  .registers 3
  .line 265
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
  .line 266
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$1;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    sget-object v0, Lcom/luck/picture/lib/permissions/PermissionConfig;->CURRENT_REQUEST_PERMISSION:[Ljava/lang/String;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->handlePermissionSettingResult([Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public bridge synthetic onCall(Ljava/lang/Object;)V
  .registers 2
  .line 262
    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment$1;->onCall(Ljava/lang/Boolean;)V
    return-void
.end method
