.class public final synthetic Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.field public final synthetic f$1:Lcom/chad/library/adapter4/BaseQuickAdapter;

.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;->f$0:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iput-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;->f$1:Lcom/chad/library/adapter4/BaseQuickAdapter;
    return-void
.end method

.method public final onLongClick(Landroid/view/View;)Z
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;->f$0:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget-object v1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;->f$1:Lcom/chad/library/adapter4/BaseQuickAdapter;
    invoke-static { v0, v1, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->$r8$lambda$R8jlG3N6MkbbvNR83aHTj4ddOMc(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
    move-result p1
    return p1
.end method
