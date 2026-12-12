package com.bigkoo.pickerview.adapter;

import com.contrarywind.adapter.WheelAdapter;
import java.util.List;

public class ArrayWheelAdapter<T> implements WheelAdapter {
  private List<T> items;
  
  public ArrayWheelAdapter(List<T> paramList) {
    this.items = paramList;
  }
  
  public Object getItem(int paramInt) {
    return (paramInt >= 0 && paramInt < this.items.size()) ? (Object)this.items.get(paramInt) : "";
  }
  
  public int getItemsCount() {
    return this.items.size();
  }
  
  public int indexOf(Object paramObject) {
    return this.items.indexOf(paramObject);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\adapter\ArrayWheelAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */