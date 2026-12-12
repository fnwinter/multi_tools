.class public final Lcom/chad/library/adapter4/util/ItemClickUtilsKt$addOnDebouncedChildClick$1;
.super Lcom/chad/library/adapter4/util/DebouncedClickListener;
.source "ItemClickUtils.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/chad/library/adapter4/util/ItemClickUtilsKt;->addOnDebouncedChildClick(Lcom/chad/library/adapter4/BaseQuickAdapter;IJLcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;)Lcom/chad/library/adapter4/BaseQuickAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/util/DebouncedClickListener<",
    "TT;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001J*\u0010\u0002\u001a\u00020\u00032\u0010\u0010\u0004\u001a\u000c\u0012\u0004\u0012\u00028\u0000\u0012\u0002\u0008\u00030\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0014\u00a8\u0006\n"
  }
  d2 = {
    "com/chad/library/adapter4/util/ItemClickUtilsKt$addOnDebouncedChildClick$1",
    "Lcom/chad/library/adapter4/util/DebouncedClickListener;",
    "onSingleClick",
    "",
    "adapter",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "view",
    "Landroid/view/View;",
    "position",
    "",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $block:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener<",
      "TT;>;"
    }
  .end annotation
.end field

.method constructor <init>(JLcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener<",
      "TT;>;)V"
    }
  .end annotation
  .registers 4
    iput-object p3, p0, Lcom/chad/library/adapter4/util/ItemClickUtilsKt$addOnDebouncedChildClick$1;->$block:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;
  .line 68
    invoke-direct { p0, p1, p2 }, Lcom/chad/library/adapter4/util/DebouncedClickListener;-><init>(J)V
    return-void
.end method

.method protected onSingleClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;*>;",
      "Landroid/view/View;",
      "I)V"
    }
  .end annotation
  .registers 5
    const-string v0, "adapter"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "view"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 70
    iget-object v0, p0, Lcom/chad/library/adapter4/util/ItemClickUtilsKt$addOnDebouncedChildClick$1;->$block:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;
    invoke-interface { v0, p1, p2, p3 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;->onItemClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
    return-void
.end method
