.class public Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;
.super Ljava/lang/Object;
.source "ProductIndexBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/product/ProductIndexBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean$CategoryListBean;
  }
.end annotation

.field public categoryList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean$CategoryListBean;",
      ">;"
    }
  .end annotation
.end field

.field public firstBannerList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/BannerListBean;",
      ">;"
    }
  .end annotation
.end field

.field public secondBannerList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/BannerListBean;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
