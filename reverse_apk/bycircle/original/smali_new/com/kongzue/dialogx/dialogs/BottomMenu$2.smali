.class Lcom/kongzue/dialogx/dialogs/BottomMenu$2;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu;->onDialogShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 518
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "parent",
      "view",
      "position",
      "id"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView<",
      "*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 8
  .line 521
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide p1
  .line 522
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$100(Lcom/kongzue/dialogx/dialogs/BottomMenu;)J
    move-result-wide p4
    sub-long p4, p1, p4
    const-wide/16 v0, 100
    cmp-long p4, p4, v0
    if-lez p4, :L15
  .line 523
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$102(Lcom/kongzue/dialogx/dialogs/BottomMenu;J)J
  .line 524
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$000(Lcom/kongzue/dialogx/dialogs/BottomMenu;)F
    move-result p1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object p2
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p2
    sub-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
  .line 525
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    const/high16 p4, 16752
    invoke-virtual { p2, p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dip2px(F)I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L0
    goto/16 :L15
  :L0
  .line 528
    sget-object p1, Lcom/kongzue/dialogx/dialogs/BottomMenu$5;->$SwitchMap$com$kongzue$dialogx$dialogs$BottomMenu$SELECT_MODE:[I
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->ordinal()I
    move-result p2
    aget p1, p1, p2
    const/4 p2, 1
    if-eq p1, p2, :L13
    const/4 p4, 2
    if-eq p1, p4, :L9
    const/4 p2, 3
    if-eq p1, p2, :L1
    goto/16 :L15
  :L1
  .line 559
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    instance-of p1, p1, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;
    if-eqz p1, :L7
  .line 560
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    check-cast p1, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;
  .line 561
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p4
    invoke-interface { p4, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2, p4, p3 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;->onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
    move-result p2
    if-nez p2, :L2
  .line 562
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L2
  .line 564
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p2, p4 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L3
  .line 565
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    new-instance p4, Ljava/lang/Integer;
    invoke-direct { p4, p3 }, Ljava/lang/Integer;-><init>(I)V
    invoke-virtual { p2, p4 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto :L4
  :L3
  .line 567
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L4
  .line 569
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$300(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Landroid/widget/BaseAdapter;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/widget/BaseAdapter;->notifyDataSetInvalidated()V
  .line 570
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result p2
    new-array p2, p2, [I
  .line 571
    iget-object p3, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p3, p3, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-virtual { p3 }, Ljava/util/ArrayList;->size()I
    move-result p3
    new-array p3, p3, [Ljava/lang/CharSequence;
    const/4 p4, 0
  :L5
  .line 572
    iget-object p5, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p5, p5, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-virtual { p5 }, Ljava/util/ArrayList;->size()I
    move-result p5
    if-ge p4, p5, :L6
  .line 573
    iget-object p5, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p5, p5, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-virtual { p5, p4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/Integer;
    invoke-virtual { p5 }, Ljava/lang/Integer;->intValue()I
    move-result p5
    aput p5, p2, p4
  .line 574
    iget-object p5, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p5
    aget v0, p2, p4
    invoke-interface { p5, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/CharSequence;
    aput-object p5, p3, p4
    add-int/lit8 p4, p4, 1
    goto :L5
  :L6
  .line 576
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p4, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1, p4, p3, p2 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;->onMultiItemSelect(Ljava/lang/Object;[Ljava/lang/CharSequence;[I)V
    return-void
  :L7
  .line 579
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    if-eqz p1, :L8
  .line 580
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p4
    invoke-interface { p4, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/CharSequence;
    invoke-interface { p1, p2, p4, p3 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;->onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
    move-result p1
    if-nez p1, :L15
  .line 581
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L8
  .line 584
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L9
  .line 539
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    instance-of p1, p1, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;
    if-eqz p1, :L11
  .line 540
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    check-cast p1, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;
  .line 541
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p4, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p5, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p5
    invoke-interface { p5, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/CharSequence;
    invoke-virtual { p1, p4, p5, p3 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;->onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
    move-result p4
    if-nez p4, :L10
  .line 542
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L10
  .line 544
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iput p3, p4, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
  .line 545
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$300(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Landroid/widget/BaseAdapter;
    move-result-object p4
    invoke-virtual { p4 }, Landroid/widget/BaseAdapter;->notifyDataSetInvalidated()V
  .line 546
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p4, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p5, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p5
    invoke-interface { p5, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/CharSequence;
    invoke-virtual { p1, p4, p5, p3, p2 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;->onOneItemSelect(Ljava/lang/Object;Ljava/lang/CharSequence;IZ)V
    return-void
  :L11
  .line 549
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    if-eqz p1, :L12
  .line 550
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p4
    invoke-interface { p4, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/CharSequence;
    invoke-interface { p1, p2, p4, p3 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;->onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
    move-result p1
    if-nez p1, :L15
  .line 551
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L12
  .line 554
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L13
  .line 530
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    if-eqz p1, :L14
  .line 531
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { p4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
    move-result-object p4
    invoke-interface { p4, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/CharSequence;
    invoke-interface { p1, p2, p4, p3 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;->onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
    move-result p1
    if-nez p1, :L15
  .line 532
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
  :L14
  .line 535
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
  :L15
    return-void
.end method
