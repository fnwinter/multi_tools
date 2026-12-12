.class public Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
.super Ljava/lang/Object;
.source "LimitMenuBean.java"

.field public imageRes:I

.field public title:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "imageRes"
    }
  .end annotation
  .registers 3
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;->title:Ljava/lang/String;
  .line 13
    iput p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;->imageRes:I
    return-void
.end method
