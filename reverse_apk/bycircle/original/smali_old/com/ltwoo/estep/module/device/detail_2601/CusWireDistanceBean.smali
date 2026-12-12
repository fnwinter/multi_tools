.class public Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;
.super Ljava/lang/Object;
.source "CusWireDistanceBean.java"

.field public distance:Ljava/lang/String;

.field public title:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "distance"
    }
  .end annotation
  .registers 3
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 8
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;->title:Ljava/lang/String;
  .line 9
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;->distance:Ljava/lang/String;
    return-void
.end method
