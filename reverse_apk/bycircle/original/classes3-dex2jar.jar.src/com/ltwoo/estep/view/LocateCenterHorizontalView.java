package com.ltwoo.estep.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Scroller;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

public class LocateCenterHorizontalView extends RecyclerView {
  private RecyclerView.Adapter adapter;
  
  private int deltaX;
  
  private int initPos = 0;
  
  private boolean isFirstPosChanged = false;
  
  private boolean isInit;
  
  private boolean isMoveFinished = true;
  
  private int itemCount = 3;
  
  private LinearLayoutManager linearLayoutManager;
  
  private OnSelectedPositionChangedListener listener;
  
  private Scroller mScroller;
  
  private int oldMoveX;
  
  private int oldSelectedPos = 0;
  
  private int selectPos = 0;
  
  private WrapperAdapter wrapAdapter;
  
  public LocateCenterHorizontalView(Context paramContext) {
    super(paramContext);
  }
  
  public LocateCenterHorizontalView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public LocateCenterHorizontalView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  private void calculateSelectedPos() {
    int j = this.wrapAdapter.getItemWidth();
    int i = this.deltaX;
    if (i > 0 && j > 0) {
      this.selectPos = i / j + this.initPos;
    } else if (j > 0) {
      this.selectPos = this.initPos + i / j;
    } 
  }
  
  private void correctDeltax(RecyclerView.Adapter paramAdapter) {
    if (paramAdapter.getItemCount() <= this.selectPos)
      this.deltaX -= this.wrapAdapter.getItemWidth() * (this.selectPos - paramAdapter.getItemCount() + 1); 
    calculateSelectedPos();
  }
  
  private void init() {
    this.mScroller = new Scroller(getContext());
    getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() {
          final LocateCenterHorizontalView this$0;
          
          public void onGlobalLayout() {
            if (LocateCenterHorizontalView.-$$Nest$fgetisInit(LocateCenterHorizontalView.this)) {
              if (LocateCenterHorizontalView.-$$Nest$fgetinitPos(LocateCenterHorizontalView.this) >= LocateCenterHorizontalView.-$$Nest$fgetadapter(LocateCenterHorizontalView.this).getItemCount()) {
                LocateCenterHorizontalView locateCenterHorizontalView = LocateCenterHorizontalView.this;
                LocateCenterHorizontalView.-$$Nest$fputinitPos(locateCenterHorizontalView, LocateCenterHorizontalView.-$$Nest$fgetadapter(locateCenterHorizontalView).getItemCount() - 1);
              } 
              if (LocateCenterHorizontalView.-$$Nest$fgetisFirstPosChanged(LocateCenterHorizontalView.this) && LocateCenterHorizontalView.-$$Nest$fgetlistener(LocateCenterHorizontalView.this) != null)
                LocateCenterHorizontalView.-$$Nest$fgetlistener(LocateCenterHorizontalView.this).selectedPositionChanged(LocateCenterHorizontalView.-$$Nest$fgetinitPos(LocateCenterHorizontalView.this)); 
              LocateCenterHorizontalView.-$$Nest$fgetlinearLayoutManager(LocateCenterHorizontalView.this).scrollToPositionWithOffset(0, -LocateCenterHorizontalView.-$$Nest$fgetinitPos(LocateCenterHorizontalView.this) * LocateCenterHorizontalView.-$$Nest$fgetwrapAdapter(LocateCenterHorizontalView.this).getItemWidth());
              LocateCenterHorizontalView.-$$Nest$fputisInit(LocateCenterHorizontalView.this, false);
            } 
          }
        });
  }
  
  private void reCallListenerWhenAdd(int paramInt) {
    int i = this.selectPos;
    if (paramInt <= i) {
      OnSelectedPositionChangedListener onSelectedPositionChangedListener = this.listener;
      if (onSelectedPositionChangedListener != null)
        onSelectedPositionChangedListener.selectedPositionChanged(i); 
    } 
  }
  
  private void reCallListenerWhenChanged() {
    OnSelectedPositionChangedListener onSelectedPositionChangedListener = this.listener;
    if (onSelectedPositionChangedListener != null)
      onSelectedPositionChangedListener.selectedPositionChanged(this.selectPos); 
  }
  
  private void reCallListenerWhenRemove(int paramInt) {
    if (paramInt <= this.selectPos && this.listener != null) {
      correctDeltax(this.adapter);
      this.listener.selectedPositionChanged(this.selectPos);
    } else {
      correctDeltax(this.adapter);
    } 
  }
  
  public void computeScroll() {
    super.computeScroll();
    if (this.mScroller.computeScrollOffset()) {
      int j = this.mScroller.getCurrX();
      int i = this.oldMoveX;
      j -= i;
      this.oldMoveX = i + j;
      scrollBy(j, 0);
    } else if (this.mScroller.isFinished()) {
      if (this.isMoveFinished)
        return; 
      this.wrapAdapter.notifyItemChanged(this.oldSelectedPos + 1);
      this.wrapAdapter.notifyItemChanged(this.selectPos + 1);
      int i = this.selectPos;
      this.oldSelectedPos = i;
      OnSelectedPositionChangedListener onSelectedPositionChangedListener = this.listener;
      if (onSelectedPositionChangedListener != null)
        onSelectedPositionChangedListener.selectedPositionChanged(i); 
      this.isMoveFinished = true;
    } 
  }
  
  public int getSelectPos() {
    return this.selectPos;
  }
  
  public boolean isFirstPosChanged() {
    return this.isFirstPosChanged;
  }
  
  public void moveToPosition(int paramInt) {
    if (paramInt >= 0 && paramInt <= this.adapter.getItemCount() - 1) {
      this.oldMoveX = 0;
      this.isMoveFinished = false;
      int i = this.wrapAdapter.getItemWidth();
      int j = this.selectPos;
      if (paramInt != j) {
        this.mScroller.startScroll(getScrollX(), getScrollY(), (paramInt - j) * i, 0);
        postInvalidate();
      } 
      return;
    } 
    throw new IllegalArgumentException("Your position should be from 0 to " + (this.adapter.getItemCount() - 1));
  }
  
  public void onScrollStateChanged(int paramInt) {
    super.onScrollStateChanged(paramInt);
    if (paramInt == 0) {
      WrapperAdapter wrapperAdapter = this.wrapAdapter;
      if (wrapperAdapter == null)
        return; 
      paramInt = wrapperAdapter.getItemWidth();
      int i = this.wrapAdapter.getHeaderFooterWidth();
      if (paramInt != 0 && i != 0) {
        i = this.deltaX % paramInt;
        if (i != 0)
          if (Math.abs(i) <= paramInt / 2) {
            scrollBy(-i, 0);
          } else if (i > 0) {
            scrollBy(paramInt - i, 0);
          } else {
            scrollBy(-(paramInt + i), 0);
          }  
        calculateSelectedPos();
        this.wrapAdapter.notifyItemChanged(this.oldSelectedPos + 1);
        this.wrapAdapter.notifyItemChanged(this.selectPos + 1);
        paramInt = this.selectPos;
        this.oldSelectedPos = paramInt;
        OnSelectedPositionChangedListener onSelectedPositionChangedListener = this.listener;
        if (onSelectedPositionChangedListener != null)
          onSelectedPositionChangedListener.selectedPositionChanged(paramInt); 
      } 
    } 
  }
  
  public void onScrolled(int paramInt1, int paramInt2) {
    super.onScrolled(paramInt1, paramInt2);
    this.deltaX += paramInt1;
    calculateSelectedPos();
  }
  
  public void setAdapter(RecyclerView.Adapter paramAdapter) {
    this.adapter = paramAdapter;
    this.wrapAdapter = new WrapperAdapter(paramAdapter, getContext(), this.itemCount);
    paramAdapter.registerAdapterDataObserver(new RecyclerView.AdapterDataObserver() {
          final LocateCenterHorizontalView this$0;
          
          public void onChanged() {
            super.onChanged();
            LocateCenterHorizontalView.-$$Nest$fgetwrapAdapter(LocateCenterHorizontalView.this).notifyDataSetChanged();
            LocateCenterHorizontalView.-$$Nest$mreCallListenerWhenChanged(LocateCenterHorizontalView.this);
          }
          
          public void onItemRangeInserted(int param1Int1, int param1Int2) {
            LocateCenterHorizontalView.-$$Nest$fgetwrapAdapter(LocateCenterHorizontalView.this).notifyDataSetChanged();
            LocateCenterHorizontalView.-$$Nest$mreCallListenerWhenAdd(LocateCenterHorizontalView.this, param1Int1);
          }
          
          public void onItemRangeRemoved(int param1Int1, int param1Int2) {
            LocateCenterHorizontalView.-$$Nest$fgetwrapAdapter(LocateCenterHorizontalView.this).notifyDataSetChanged();
            LocateCenterHorizontalView.-$$Nest$mreCallListenerWhenRemove(LocateCenterHorizontalView.this, param1Int1);
          }
        });
    this.deltaX = 0;
    if (this.linearLayoutManager == null)
      this.linearLayoutManager = new LinearLayoutManager(getContext()); 
    this.linearLayoutManager.setOrientation(0);
    super.setLayoutManager((RecyclerView.LayoutManager)this.linearLayoutManager);
    super.setAdapter(this.wrapAdapter);
    this.isInit = true;
  }
  
  public void setFirstPosChanged(boolean paramBoolean) {
    this.isFirstPosChanged = paramBoolean;
  }
  
  public void setInitPos(int paramInt) {
    if (this.adapter == null) {
      this.initPos = paramInt;
      this.selectPos = paramInt;
      this.oldSelectedPos = paramInt;
      return;
    } 
    throw new RuntimeException("This method should be called before setAdapter()!");
  }
  
  public void setItemCount(int paramInt) {
    if (this.adapter == null) {
      if (paramInt % 2 == 0) {
        this.itemCount = paramInt - 1;
      } else {
        this.itemCount = paramInt;
      } 
      return;
    } 
    throw new RuntimeException("This method should be called before setAdapter()!");
  }
  
  public void setLayoutManager(RecyclerView.LayoutManager paramLayoutManager) {
    if (paramLayoutManager instanceof LinearLayoutManager) {
      this.linearLayoutManager = (LinearLayoutManager)paramLayoutManager;
      return;
    } 
    throw new IllegalStateException("The LayoutManager here must be LinearLayoutManager!");
  }
  
  public void setOnSelectedPositionChangedListener(OnSelectedPositionChangedListener paramOnSelectedPositionChangedListener) {
    this.listener = paramOnSelectedPositionChangedListener;
  }
  
  public static interface IAutoLocateHorizontalView {
    View getItemView();
    
    void onViewSelected(boolean param1Boolean, int param1Int1, RecyclerView.ViewHolder param1ViewHolder, int param1Int2);
  }
  
  public static interface OnSelectedPositionChangedListener {
    void selectedPositionChanged(int param1Int);
  }
  
  class WrapperAdapter extends RecyclerView.Adapter {
    private static final int HEADER_FOOTER_TYPE = -1;
    
    private RecyclerView.Adapter adapter;
    
    private Context context;
    
    private int headerFooterWidth;
    
    private int itemCount;
    
    private View itemView;
    
    private int itemWidth;
    
    final LocateCenterHorizontalView this$0;
    
    public WrapperAdapter(RecyclerView.Adapter param1Adapter, Context param1Context, int param1Int) {
      this.adapter = param1Adapter;
      this.context = param1Context;
      this.itemCount = param1Int;
      if (param1Adapter instanceof LocateCenterHorizontalView.IAutoLocateHorizontalView) {
        this.itemView = ((LocateCenterHorizontalView.IAutoLocateHorizontalView)param1Adapter).getItemView();
        return;
      } 
      throw new RuntimeException(param1Adapter.getClass().getSimpleName() + " should implements com.jianglei.view.AutoLocateHorizontalView.IAutoLocateHorizontalView !");
    }
    
    private boolean isHeaderOrFooter(int param1Int) {
      return (param1Int == 0 || param1Int == getItemCount() - 1);
    }
    
    public int getHeaderFooterWidth() {
      return this.headerFooterWidth;
    }
    
    public int getItemCount() {
      return this.adapter.getItemCount() + 2;
    }
    
    public int getItemViewType(int param1Int) {
      return (param1Int == 0 || param1Int == getItemCount() - 1) ? -1 : this.adapter.getItemViewType(param1Int - 1);
    }
    
    public int getItemWidth() {
      return this.itemWidth;
    }
    
    public void onBindViewHolder(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      if (!isHeaderOrFooter(param1Int)) {
        RecyclerView.Adapter adapter = this.adapter;
        adapter.onBindViewHolder(param1ViewHolder, --param1Int);
        if (LocateCenterHorizontalView.-$$Nest$fgetselectPos(LocateCenterHorizontalView.this) == param1Int) {
          ((LocateCenterHorizontalView.IAutoLocateHorizontalView)this.adapter).onViewSelected(true, param1Int, param1ViewHolder, this.itemWidth);
        } else {
          ((LocateCenterHorizontalView.IAutoLocateHorizontalView)this.adapter).onViewSelected(false, param1Int, param1ViewHolder, this.itemWidth);
        } 
      } 
    }
    
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup param1ViewGroup, int param1Int) {
      if (param1Int == -1) {
        View view = new View(this.context);
        this.headerFooterWidth = param1ViewGroup.getMeasuredWidth() / 2 - param1ViewGroup.getMeasuredWidth() / this.itemCount / 2;
        view.setLayoutParams((ViewGroup.LayoutParams)new RecyclerView.LayoutParams(this.headerFooterWidth, -1));
        return new HeaderFooterViewHolder(view);
      } 
      RecyclerView.ViewHolder viewHolder = this.adapter.onCreateViewHolder(param1ViewGroup, param1Int);
      this.itemView = ((LocateCenterHorizontalView.IAutoLocateHorizontalView)this.adapter).getItemView();
      param1Int = param1ViewGroup.getMeasuredWidth() / this.itemCount;
      ViewGroup.LayoutParams layoutParams = this.itemView.getLayoutParams();
      if (layoutParams != null) {
        layoutParams.width = param1Int;
        this.itemWidth = param1Int;
        layoutParams.height = param1Int;
        this.itemView.setLayoutParams(layoutParams);
      } 
      return viewHolder;
    }
    
    class HeaderFooterViewHolder extends RecyclerView.ViewHolder {
      final LocateCenterHorizontalView.WrapperAdapter this$1;
      
      HeaderFooterViewHolder(View param2View) {
        super(param2View);
      }
    }
  }
  
  class HeaderFooterViewHolder extends RecyclerView.ViewHolder {
    final LocateCenterHorizontalView.WrapperAdapter this$1;
    
    HeaderFooterViewHolder(View param1View) {
      super(param1View);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\LocateCenterHorizontalView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */