.class public final synthetic Landroidx/savedstate/serialization/SavedStateConfig_androidKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function1;
.source "D8$$SyntheticClass"

.method public synthetic constructor <init>()V
  .registers 1
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 0
    check-cast p1, Ljava/util/List;
    invoke-static { p1 }, Landroidx/savedstate/serialization/SavedStateConfig_androidKt;->$r8$lambda$orfFsZZdVWSKUh60gLG7SsK1BYg(Ljava/util/List;)Lkotlinx/serialization/KSerializer;
    move-result-object p1
    return-object p1
.end method
