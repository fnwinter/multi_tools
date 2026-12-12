.class final Lcom/ltwoo/estep/app/MyApplication$onCreate$2;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/functions/Consumer;
.source "MyApplication.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/app/MyApplication;->onCreate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/functions/Consumer;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/app/MyApplication$onCreate$2;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/ltwoo/estep/app/MyApplication$onCreate$2<",
      "TT;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/app/MyApplication$onCreate$2;
    invoke-direct { v0 }, Lcom/ltwoo/estep/app/MyApplication$onCreate$2;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/app/MyApplication$onCreate$2;->INSTANCE:Lcom/ltwoo/estep/app/MyApplication$onCreate$2;
    return-void
.end method

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
  .registers 2
  .line 116
    check-cast p1, Ljava/lang/Throwable;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/app/MyApplication$onCreate$2;->accept(Ljava/lang/Throwable;)V
    return-void
.end method

.method public final accept(Ljava/lang/Throwable;)V
  .registers 3
    const-string v0, "t"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 117
    invoke-virtual { p1 }, Ljava/lang/Throwable;->printStackTrace()V
    return-void
.end method
