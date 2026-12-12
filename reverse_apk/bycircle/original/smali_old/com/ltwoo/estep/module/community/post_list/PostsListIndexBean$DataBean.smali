.class public Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean$DataBean;
.super Ljava/lang/Object;
.source "PostsListIndexBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public comments:I

.field public content:Ljava/lang/String;

.field public createTime:I

.field public id:I

.field public isLiked:I

.field public isSelf:I

.field public latitude:D

.field public longitude:D

.field public mediaUrl:Ljava/lang/String;

.field public model:Ljava/lang/String;

.field public nickName:Ljava/lang/String;

.field public place:Ljava/lang/String;

.field public toToken:Ljava/lang/String;

.field public type:I

.field public userImg:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
