.class public final synthetic Lcom/king/logx/logger/FileLogger$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/io/FileFilter;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/king/logx/logger/FileLogger;

.method public synthetic constructor <init>(Lcom/king/logx/logger/FileLogger;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger$$ExternalSyntheticLambda0;->f$0:Lcom/king/logx/logger/FileLogger;
    return-void
.end method

.method public final accept(Ljava/io/File;)Z
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger$$ExternalSyntheticLambda0;->f$0:Lcom/king/logx/logger/FileLogger;
    invoke-static { v0, p1 }, Lcom/king/logx/logger/FileLogger;->$r8$lambda$SlqMffzJJGX2QCMVSpLn4a8p7UQ(Lcom/king/logx/logger/FileLogger;Ljava/io/File;)Z
    move-result p1
    return p1
.end method
