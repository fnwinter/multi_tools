.class final Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SwitchButton.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kyleduo/switchbutton/SwitchButton;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "UnsetPressedState"
.end annotation

.field final synthetic this$0:Lcom/kyleduo/switchbutton/SwitchButton;

.method private constructor <init>(Lcom/kyleduo/switchbutton/SwitchButton;)V
  .registers 2
  .line 1194
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;->this$0:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/kyleduo/switchbutton/SwitchButton;Lcom/kyleduo/switchbutton/SwitchButton$1;)V
  .registers 3
  .line 1194
    invoke-direct { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;-><init>(Lcom/kyleduo/switchbutton/SwitchButton;)V
    return-void
.end method

.method public run()V
  .registers 3
  .line 1197
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;->this$0:Lcom/kyleduo/switchbutton/SwitchButton;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setPressed(Z)V
    return-void
.end method
