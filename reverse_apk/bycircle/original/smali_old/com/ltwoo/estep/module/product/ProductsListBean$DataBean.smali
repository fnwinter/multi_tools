.class public Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;
.super Ljava/lang/Object;
.source "ProductsListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/product/ProductsListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public createdAt:J

.field public id:I

.field public imageUrl:Ljava/lang/String;

.field public productCategoryId:I

.field public productCategoryName:Ljava/lang/String;

.field public productName:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
