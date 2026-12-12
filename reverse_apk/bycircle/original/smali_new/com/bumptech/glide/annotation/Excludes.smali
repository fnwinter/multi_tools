.class public interface abstract annotation Lcom/bumptech/glide/annotation/Excludes;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "Excludes.java"

.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
  }
.end annotation

.method public abstract value()[Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()[",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end method
