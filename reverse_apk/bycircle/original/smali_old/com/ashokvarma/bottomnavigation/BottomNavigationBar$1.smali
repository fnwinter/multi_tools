.class Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BottomNavigationBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setUpTab(ZLcom/ashokvarma/bottomnavigation/BottomNavigationTab;Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;

.method constructor <init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)V
  .registers 2
  .line 498
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$1;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .line 501
    check-cast p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
  .line 502
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$1;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    invoke-virtual { p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getPosition()I
    move-result p1
    const/4 v1, 0
    const/4 v2, 1
    invoke-static { v0, p1, v1, v2, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->access$000(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;IZZZ)V
    return-void
.end method
