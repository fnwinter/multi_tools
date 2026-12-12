.class public interface abstract annotation Landroidx/room/MapInfo;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "MapInfo.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/room/MapInfo;
    keyColumn = ""
    valueColumn = ""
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

.method public abstract keyColumn()Ljava/lang/String;
.end method

.method public abstract valueColumn()Ljava/lang/String;
.end method
