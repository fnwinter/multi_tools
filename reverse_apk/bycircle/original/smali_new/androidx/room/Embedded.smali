.class public interface abstract annotation Landroidx/room/Embedded;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "Embedded.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/room/Embedded;
    prefix = ""
  .end subannotation
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;,
    .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
  }
.end annotation

.method public abstract prefix()Ljava/lang/String;
.end method
