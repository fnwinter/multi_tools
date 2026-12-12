.class Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BaseRecyclerMediaHolder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;)V
  .registers 2
  .line 148
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 151
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->performClick()Z
    return-void
.end method
