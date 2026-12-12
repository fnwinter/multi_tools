.class public final synthetic Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/room/QueryInterceptorDatabase;

.field public final synthetic f$1:Ljava/lang/String;

.method public synthetic constructor <init>(Landroidx/room/QueryInterceptorDatabase;Ljava/lang/String;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda4;->f$0:Landroidx/room/QueryInterceptorDatabase;
    iput-object p2, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;
    return-void
.end method

.method public final run()V
  .registers 3
  .line 0
    iget-object v0, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda4;->f$0:Landroidx/room/QueryInterceptorDatabase;
    iget-object v1, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroidx/room/QueryInterceptorDatabase;->lambda$execSQL$10$androidx\u002droom\u002dQueryInterceptorDatabase(Ljava/lang/String;)V
    return-void
.end method
