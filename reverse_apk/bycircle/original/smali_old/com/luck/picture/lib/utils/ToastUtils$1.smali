.class Lcom/luck/picture/lib/utils/ToastUtils$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/utils/ToastUtils;->showToast(Landroid/content/Context;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$text:Ljava/lang/String;

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 34
    iput-object p1, p0, Lcom/luck/picture/lib/utils/ToastUtils$1;->val$context:Landroid/content/Context;
    iput-object p2, p0, Lcom/luck/picture/lib/utils/ToastUtils$1;->val$text:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 37
    invoke-static { }, Lcom/luck/picture/lib/app/PictureAppMaster;->getInstance()Lcom/luck/picture/lib/app/PictureAppMaster;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/app/PictureAppMaster;->getAppContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L0
  .line 39
    iget-object v0, p0, Lcom/luck/picture/lib/utils/ToastUtils$1;->val$context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
  :L0
  .line 41
    iget-object v1, p0, Lcom/luck/picture/lib/utils/ToastUtils$1;->val$text:Ljava/lang/String;
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  .line 42
    iget-object v0, p0, Lcom/luck/picture/lib/utils/ToastUtils$1;->val$text:Ljava/lang/String;
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ToastUtils;->access$002(Ljava/lang/String;)Ljava/lang/String;
    return-void
.end method
