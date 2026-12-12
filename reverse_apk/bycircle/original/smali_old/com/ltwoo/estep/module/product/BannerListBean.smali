.class public Lcom/ltwoo/estep/module/product/BannerListBean;
.super Ljava/lang/Object;
.source "BannerListBean.java"

.field public imageUrl:Ljava/lang/String;

.field public operateType:I

.field public operateUrl:Ljava/lang/String;

.field public productId:I

.method public constructor <init>()V
  .registers 2
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 11
    iput v0, p0, Lcom/ltwoo/estep/module/product/BannerListBean;->operateType:I
    return-void
.end method
