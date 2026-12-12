.class public interface abstract annotation Landroidx/room/RawQuery;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "RawQuery.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/room/RawQuery;
    observedEntities = {
    }
  .end subannotation
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
  }
.end annotation

.method public abstract observedEntities()[Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()[",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end method
