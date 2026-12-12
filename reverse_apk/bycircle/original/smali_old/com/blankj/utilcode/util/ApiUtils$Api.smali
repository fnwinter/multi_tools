.class public interface abstract annotation Lcom/blankj/utilcode/util/ApiUtils$Api;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "ApiUtils.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Lcom/blankj/utilcode/util/ApiUtils$Api;
    isMock = false
  .end subannotation
.end annotation
.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ApiUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9737
  name = "Api"
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
  }
.end annotation

.method public abstract isMock()Z
.end method
