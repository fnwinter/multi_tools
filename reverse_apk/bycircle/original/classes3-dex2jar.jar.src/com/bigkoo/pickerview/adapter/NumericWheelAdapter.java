package com.bigkoo.pickerview.adapter;

import com.contrarywind.adapter.WheelAdapter;

public class NumericWheelAdapter implements WheelAdapter {
  private int maxValue;
  
  private int minValue;
  
  public NumericWheelAdapter(int paramInt1, int paramInt2) {
    this.minValue = paramInt1;
    this.maxValue = paramInt2;
  }
  
  public Object getItem(int paramInt) {
    return (paramInt >= 0 && paramInt < getItemsCount()) ? Integer.valueOf(this.minValue + paramInt) : Integer.valueOf(0);
  }
  
  public int getItemsCount() {
    return this.maxValue - this.minValue + 1;
  }
  
  public int indexOf(Object paramObject) {
    try {
      int j = ((Integer)paramObject).intValue();
      int i = this.minValue;
      return j - i;
    } catch (Exception exception) {
      return -1;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\adapter\NumericWheelAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */