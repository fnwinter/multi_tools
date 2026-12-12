.class public interface abstract annotation Lcom/google/gson/annotations/Expose;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "Expose.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Lcom/google/gson/annotations/Expose;
    deserialize = true
    serialize = true
  .end subannotation
.end annotation
.annotation runtime Ljava/lang/annotation/Documented;
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;
  }
.end annotation

.method public abstract deserialize()Z
.end method

.method public abstract serialize()Z
.end method
