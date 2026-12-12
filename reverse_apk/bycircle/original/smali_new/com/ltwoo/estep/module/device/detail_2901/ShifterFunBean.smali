.class public Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
.super Ljava/lang/Object;
.source "ShifterFunBean.java"

.field public btn:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public filed:Ljava/lang/String;

.field public title:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "filed",
      "btn"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;->title:Ljava/lang/String;
  .line 17
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;->filed:Ljava/lang/String;
  .line 18
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;->btn:Ljava/util/List;
    return-void
.end method
