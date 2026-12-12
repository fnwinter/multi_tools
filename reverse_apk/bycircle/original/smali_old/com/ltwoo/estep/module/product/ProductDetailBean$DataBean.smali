.class public Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;
.super Ljava/lang/Object;
.source "ProductDetailBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/product/ProductDetailBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;
  }
.end annotation

.field public id:I

.field public imageUrl:Ljava/lang/String;

.field public productCategoryId:I

.field public productCategoryName:Ljava/lang/String;

.field public productName:Ljava/lang/String;

.field public specificationList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;",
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
