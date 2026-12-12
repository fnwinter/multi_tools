.class public interface abstract annotation Landroidx/room/OnConflictStrategy;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "OnConflictStrategy.java"

.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.field public final static ABORT:I = 3

.field public final static FAIL:I = 4
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public final static IGNORE:I = 5

.field public final static REPLACE:I = 1

.field public final static ROLLBACK:I = 2
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field
