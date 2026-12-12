.class Lcom/yalantis/ucrop/UCropFragment$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "UCropFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/yalantis/ucrop/UCropFragment;->setupRotateWidget(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/UCropFragment;

.method constructor <init>(Lcom/yalantis/ucrop/UCropFragment;)V
  .registers 2
  .line 428
    iput-object p1, p0, Lcom/yalantis/ucrop/UCropFragment$5;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .line 431
    iget-object p1, p0, Lcom/yalantis/ucrop/UCropFragment$5;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    const/16 v0, 90
    invoke-static { p1, v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$800(Lcom/yalantis/ucrop/UCropFragment;I)V
    return-void
.end method
