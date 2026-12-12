package com.luck.picture.lib.widget;

import android.content.Context;
import android.util.AttributeSet;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.interfaces.OnRecyclerViewPreloadMoreListener;
import com.luck.picture.lib.interfaces.OnRecyclerViewScrollListener;
import com.luck.picture.lib.interfaces.OnRecyclerViewScrollStateListener;

public class RecyclerPreloadView extends RecyclerView {
  private static final int BOTTOM_DEFAULT = 1;
  
  public static final int BOTTOM_PRELOAD = 2;
  
  private static final int LIMIT = 150;
  
  private static final String TAG = "RecyclerPreloadView";
  
  private boolean isEnabledLoadMore = false;
  
  private boolean isInTheBottom = false;
  
  private int mFirstVisiblePosition;
  
  private int mLastVisiblePosition;
  
  private OnRecyclerViewPreloadMoreListener onRecyclerViewPreloadListener;
  
  private OnRecyclerViewScrollListener onRecyclerViewScrollListener;
  
  private OnRecyclerViewScrollStateListener onRecyclerViewScrollStateListener;
  
  private int reachBottomRow = 1;
  
  public RecyclerPreloadView(Context paramContext) {
    super(paramContext);
  }
  
  public RecyclerPreloadView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public RecyclerPreloadView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  private void setLayoutManagerPosition(RecyclerView.LayoutManager paramLayoutManager) {
    GridLayoutManager gridLayoutManager;
    if (paramLayoutManager instanceof GridLayoutManager) {
      gridLayoutManager = (GridLayoutManager)paramLayoutManager;
      this.mFirstVisiblePosition = gridLayoutManager.findFirstVisibleItemPosition();
      this.mLastVisiblePosition = gridLayoutManager.findLastVisibleItemPosition();
    } else if (gridLayoutManager instanceof LinearLayoutManager) {
      LinearLayoutManager linearLayoutManager = (LinearLayoutManager)gridLayoutManager;
      this.mFirstVisiblePosition = linearLayoutManager.findFirstVisibleItemPosition();
      this.mLastVisiblePosition = linearLayoutManager.findLastVisibleItemPosition();
    } 
  }
  
  public int getFirstVisiblePosition() {
    return this.mFirstVisiblePosition;
  }
  
  public int getLastVisiblePosition() {
    return this.mLastVisiblePosition;
  }
  
  public boolean isEnabledLoadMore() {
    return this.isEnabledLoadMore;
  }
  
  public void onScrollStateChanged(int paramInt) {
    super.onScrollStateChanged(paramInt);
    if (paramInt == 0 || paramInt == 1)
      setLayoutManagerPosition(getLayoutManager()); 
    OnRecyclerViewScrollListener onRecyclerViewScrollListener = this.onRecyclerViewScrollListener;
    if (onRecyclerViewScrollListener != null)
      onRecyclerViewScrollListener.onScrollStateChanged(paramInt); 
    if (paramInt == 0) {
      OnRecyclerViewScrollStateListener onRecyclerViewScrollStateListener = this.onRecyclerViewScrollStateListener;
      if (onRecyclerViewScrollStateListener != null)
        onRecyclerViewScrollStateListener.onScrollSlow(); 
    } 
  }
  
  public void onScrolled(int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: iload_1
    //   2: iload_2
    //   3: invokespecial onScrolled : (II)V
    //   6: aload_0
    //   7: invokevirtual getLayoutManager : ()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    //   10: astore #5
    //   12: aload #5
    //   14: ifnull -> 212
    //   17: aload_0
    //   18: aload #5
    //   20: invokespecial setLayoutManagerPosition : (Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
    //   23: aload_0
    //   24: getfield onRecyclerViewPreloadListener : Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;
    //   27: ifnull -> 153
    //   30: aload_0
    //   31: getfield isEnabledLoadMore : Z
    //   34: ifeq -> 153
    //   37: aload_0
    //   38: invokevirtual getAdapter : ()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    //   41: astore #4
    //   43: aload #4
    //   45: ifnull -> 143
    //   48: aload #5
    //   50: instanceof androidx/recyclerview/widget/GridLayoutManager
    //   53: ifeq -> 135
    //   56: aload #5
    //   58: checkcast androidx/recyclerview/widget/GridLayoutManager
    //   61: astore #5
    //   63: aload #4
    //   65: invokevirtual getItemCount : ()I
    //   68: aload #5
    //   70: invokevirtual getSpanCount : ()I
    //   73: idiv
    //   74: istore_3
    //   75: aload #5
    //   77: invokevirtual findLastVisibleItemPosition : ()I
    //   80: aload #5
    //   82: invokevirtual getSpanCount : ()I
    //   85: idiv
    //   86: iload_3
    //   87: aload_0
    //   88: getfield reachBottomRow : I
    //   91: isub
    //   92: if_icmplt -> 135
    //   95: aload_0
    //   96: getfield isInTheBottom : Z
    //   99: ifne -> 123
    //   102: aload_0
    //   103: getfield onRecyclerViewPreloadListener : Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;
    //   106: invokeinterface onRecyclerViewPreloadMore : ()V
    //   111: iload_2
    //   112: ifle -> 153
    //   115: aload_0
    //   116: iconst_1
    //   117: putfield isInTheBottom : Z
    //   120: goto -> 153
    //   123: iload_2
    //   124: ifne -> 153
    //   127: aload_0
    //   128: iconst_0
    //   129: putfield isInTheBottom : Z
    //   132: goto -> 153
    //   135: aload_0
    //   136: iconst_0
    //   137: putfield isInTheBottom : Z
    //   140: goto -> 153
    //   143: new java/lang/RuntimeException
    //   146: dup
    //   147: ldc 'Adapter is null,Please check it!'
    //   149: invokespecial <init> : (Ljava/lang/String;)V
    //   152: athrow
    //   153: aload_0
    //   154: getfield onRecyclerViewScrollListener : Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;
    //   157: astore #4
    //   159: aload #4
    //   161: ifnull -> 173
    //   164: aload #4
    //   166: iload_1
    //   167: iload_2
    //   168: invokeinterface onScrolled : (II)V
    //   173: aload_0
    //   174: getfield onRecyclerViewScrollStateListener : Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    //   177: ifnull -> 211
    //   180: iload_2
    //   181: invokestatic abs : (I)I
    //   184: sipush #150
    //   187: if_icmpge -> 202
    //   190: aload_0
    //   191: getfield onRecyclerViewScrollStateListener : Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    //   194: invokeinterface onScrollSlow : ()V
    //   199: goto -> 211
    //   202: aload_0
    //   203: getfield onRecyclerViewScrollStateListener : Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    //   206: invokeinterface onScrollFast : ()V
    //   211: return
    //   212: new java/lang/RuntimeException
    //   215: dup
    //   216: ldc 'LayoutManager is null,Please check it!'
    //   218: invokespecial <init> : (Ljava/lang/String;)V
    //   221: athrow
  }
  
  public void setEnabledLoadMore(boolean paramBoolean) {
    this.isEnabledLoadMore = paramBoolean;
  }
  
  public void setLastVisiblePosition(int paramInt) {
    this.mLastVisiblePosition = paramInt;
  }
  
  public void setOnRecyclerViewPreloadListener(OnRecyclerViewPreloadMoreListener paramOnRecyclerViewPreloadMoreListener) {
    this.onRecyclerViewPreloadListener = paramOnRecyclerViewPreloadMoreListener;
  }
  
  public void setOnRecyclerViewScrollListener(OnRecyclerViewScrollListener paramOnRecyclerViewScrollListener) {
    this.onRecyclerViewScrollListener = paramOnRecyclerViewScrollListener;
  }
  
  public void setOnRecyclerViewScrollStateListener(OnRecyclerViewScrollStateListener paramOnRecyclerViewScrollStateListener) {
    this.onRecyclerViewScrollStateListener = paramOnRecyclerViewScrollStateListener;
  }
  
  public void setReachBottomRow(int paramInt) {
    int i = paramInt;
    if (paramInt < 1)
      i = 1; 
    this.reachBottomRow = i;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\RecyclerPreloadView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */