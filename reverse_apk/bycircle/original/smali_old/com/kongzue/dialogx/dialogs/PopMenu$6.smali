.class Lcom/kongzue/dialogx/dialogs/PopMenu$6;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu;->getOnMenuItemClickListener()Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
    "Lcom/kongzue/dialogx/dialogs/PopMenu;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 836
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$6;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Lcom/kongzue/dialogx/dialogs/PopMenu;Ljava/lang/CharSequence;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "dialog",
      "text",
      "index"
    }
  .end annotation
  .registers 4
    const/4 p1, 0
    return p1
.end method

.method public bridge synthetic onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      "dialog",
      "text",
      "index"
    }
  .end annotation
  .registers 4
  .line 836
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$6;->onClick(Lcom/kongzue/dialogx/dialogs/PopMenu;Ljava/lang/CharSequence;I)Z
    move-result p1
    return p1
.end method
