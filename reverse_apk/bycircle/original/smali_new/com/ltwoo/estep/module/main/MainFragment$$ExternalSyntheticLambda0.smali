.class public final synthetic Lcom/ltwoo/estep/module/main/MainFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function4;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/ltwoo/estep/module/main/MainFragment;

.method public synthetic constructor <init>(Lcom/ltwoo/estep/module/main/MainFragment;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainFragment$$ExternalSyntheticLambda0;->f$0:Lcom/ltwoo/estep/module/main/MainFragment;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 6
  .line 0
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MainFragment$$ExternalSyntheticLambda0;->f$0:Lcom/ltwoo/estep/module/main/MainFragment;
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    check-cast p3, Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    check-cast p4, Ljava/lang/Boolean;
    invoke-virtual { p4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p4
    invoke-static { v0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/main/MainFragment;->$r8$lambda$utHO_ogTTAOmDlXn2y8IKVfxNus(Lcom/ltwoo/estep/module/main/MainFragment;IIZZ)Lkotlin/Unit;
    move-result-object p1
    return-object p1
.end method
