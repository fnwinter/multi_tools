.class public Lcom/ltwoo/estep/module/community/post_list/CommentListBean$DataBean;
.super Ljava/lang/Object;
.source "CommentListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/community/post_list/CommentListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/community/post_list/CommentListBean$DataBean$ReplyListBean;
  }
.end annotation

.field public content:Ljava/lang/String;

.field public createTime:I

.field public id:I

.field public isSelf:I

.field public nickName:Ljava/lang/String;

.field public replyList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/community/post_list/CommentListBean$DataBean$ReplyListBean;",
      ">;"
    }
  .end annotation
.end field

.field public toToken:Ljava/lang/String;

.field public userImg:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
