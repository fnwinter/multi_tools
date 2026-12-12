.class public interface abstract annotation Landroidx/room/DeleteTable;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "DeleteTable.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/DeleteTable$Entries;
  }
.end annotation
.annotation runtime Ljava/lang/annotation/Repeatable;
  value = Landroidx/room/DeleteTable$Entries;
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
  }
.end annotation

.method public abstract tableName()Ljava/lang/String;
.end method
