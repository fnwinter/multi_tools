package com.angcyo.tablayout;

import kotlin.Metadata;

@Metadata(d1 = {"\000 \n\002\030\002\n\002\020\000\n\000\n\002\020\b\n\000\n\002\020\002\n\002\b\003\n\002\020\013\n\002\b\003\bf\030\000 \0132\0020\001:\001\013J\b\020\002\032\0020\003H&J(\020\004\032\0020\0052\006\020\006\032\0020\0032\006\020\007\032\0020\0032\006\020\b\032\0020\t2\006\020\n\032\0020\tH&¨\006\f"}, d2 = {"Lcom/angcyo/tablayout/ViewPagerDelegate;", "", "onGetCurrentItem", "", "onSetCurrentItem", "", "fromIndex", "toIndex", "reselect", "", "fromUser", "Companion", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public interface ViewPagerDelegate {
  public static final Companion Companion = Companion.$$INSTANCE;
  
  public static final int SCROLL_STATE_DRAGGING = 1;
  
  public static final int SCROLL_STATE_IDLE = 0;
  
  public static final int SCROLL_STATE_SETTLING = 2;
  
  int onGetCurrentItem();
  
  void onSetCurrentItem(int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2);
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\003\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000R\016\020\006\032\0020\004XT¢\006\002\n\000¨\006\007"}, d2 = {"Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;", "", "()V", "SCROLL_STATE_DRAGGING", "", "SCROLL_STATE_IDLE", "SCROLL_STATE_SETTLING", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    static final Companion $$INSTANCE = new Companion();
    
    public static final int SCROLL_STATE_DRAGGING = 1;
    
    public static final int SCROLL_STATE_IDLE = 0;
    
    public static final int SCROLL_STATE_SETTLING = 2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\ViewPagerDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */