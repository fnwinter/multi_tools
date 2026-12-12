.class Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BottomNavigationBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->selectTabInternal(IZZZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;

.field final synthetic val$clickedView:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;

.method constructor <init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
  .registers 3
  .line 541
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    iput-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->val$clickedView:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 545
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->val$clickedView:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    invoke-static { v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->access$100(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)Landroid/widget/FrameLayout;
    move-result-object v1
    iget-object v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    invoke-static { v2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->access$200(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)Landroid/widget/FrameLayout;
    move-result-object v2
    iget-object v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->val$clickedView:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    invoke-virtual { v3 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getActiveColor()I
    move-result v3
    iget-object v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    invoke-static { v4 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->access$300(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)I
    move-result v4
    invoke-static { v0, v1, v2, v3, v4 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper;->setBackgroundWithRipple(Landroid/view/View;Landroid/view/View;Landroid/view/View;II)V
    return-void
.end method
