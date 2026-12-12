.class public final synthetic Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function1;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method public synthetic constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;->f$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;->f$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    check-cast p1, Lcom/clj/fastble/exception/BleException;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->$r8$lambda$_jiTogXV69N2hC7\u002d9NLcb\u002dddVuQ(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
    move-result-object p1
    return-object p1
.end method
