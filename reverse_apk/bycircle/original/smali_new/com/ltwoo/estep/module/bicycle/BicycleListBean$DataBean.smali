.class public Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
.super Ljava/lang/Object;
.source "BicycleListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/bicycle/BicycleListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public bicycleImg:Ljava/lang/String;

.field public id:I

.field public isUpgrade:I

.field public name:Ljava/lang/String;

.field public updateType:I

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
