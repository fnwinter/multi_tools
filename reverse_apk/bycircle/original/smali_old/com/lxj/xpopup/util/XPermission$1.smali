.class Lcom/lxj/xpopup/util/XPermission$1;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/util/XPermission$OnRationaleListener$ShouldRequest;
.source "XPermission.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/XPermission;->rationale(Landroid/app/Activity;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/util/XPermission;

.method constructor <init>(Lcom/lxj/xpopup/util/XPermission;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 290
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission$1;->this$0:Lcom/lxj/xpopup/util/XPermission;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public again(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "again"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 294
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission$1;->this$0:Lcom/lxj/xpopup/util/XPermission;
    invoke-static { p1 }, Lcom/lxj/xpopup/util/XPermission;->access$000(Lcom/lxj/xpopup/util/XPermission;)V
    goto :L1
  :L0
  .line 296
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission$1;->this$0:Lcom/lxj/xpopup/util/XPermission;
    invoke-static { p1 }, Lcom/lxj/xpopup/util/XPermission;->access$100(Lcom/lxj/xpopup/util/XPermission;)V
  :L1
    return-void
.end method
