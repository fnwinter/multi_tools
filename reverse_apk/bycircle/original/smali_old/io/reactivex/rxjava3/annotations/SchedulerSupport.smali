.class public interface abstract annotation Lio/reactivex/rxjava3/annotations/SchedulerSupport;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "SchedulerSupport.java"

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->CONSTRUCTOR:Ljava/lang/annotation/ElementType;,
    .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;,
    .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
  }
.end annotation

.field public final static COMPUTATION:Ljava/lang/String; = "io.reactivex:computation"

.field public final static CUSTOM:Ljava/lang/String; = "custom"

.field public final static IO:Ljava/lang/String; = "io.reactivex:io"

.field public final static NEW_THREAD:Ljava/lang/String; = "io.reactivex:new-thread"

.field public final static NONE:Ljava/lang/String; = "none"

.field public final static SINGLE:Ljava/lang/String; = "io.reactivex:single"

.field public final static TRAMPOLINE:Ljava/lang/String; = "io.reactivex:trampoline"

.method public abstract value()Ljava/lang/String;
.end method
