.class public Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;
.super Ljava/lang/Object;
.source "AllProductCateListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;
  }
.end annotation

.field public categoryName:Ljava/lang/String;

.field public list:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
