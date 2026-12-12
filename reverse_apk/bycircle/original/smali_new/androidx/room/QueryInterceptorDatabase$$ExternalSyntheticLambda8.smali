.class public final synthetic Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/room/QueryInterceptorDatabase;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;

.method public synthetic constructor <init>(Landroidx/room/QueryInterceptorDatabase;Ljava/lang/String;Ljava/util/List;)V
  .registers 4
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;->f$0:Landroidx/room/QueryInterceptorDatabase;
    iput-object p2, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;
    iput-object p3, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;->f$2:Ljava/util/List;
    return-void
.end method

.method public final run()V
  .registers 4
  .line 0
    iget-object v0, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;->f$0:Landroidx/room/QueryInterceptorDatabase;
    iget-object v1, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;
    iget-object v2, p0, Landroidx/room/QueryInterceptorDatabase$$ExternalSyntheticLambda8;->f$2:Ljava/util/List;
    invoke-virtual { v0, v1, v2 }, Landroidx/room/QueryInterceptorDatabase;->lambda$execSQL$11$androidx\u002droom\u002dQueryInterceptorDatabase(Ljava/lang/String;Ljava/util/List;)V
    return-void
.end method
