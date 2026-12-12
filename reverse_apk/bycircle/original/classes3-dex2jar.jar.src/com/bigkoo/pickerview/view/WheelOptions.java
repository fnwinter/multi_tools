package com.bigkoo.pickerview.view;

import android.graphics.Typeface;
import android.view.View;
import com.bigkoo.pickerview.R;
import com.bigkoo.pickerview.adapter.ArrayWheelAdapter;
import com.bigkoo.pickerview.listener.OnOptionsSelectChangeListener;
import com.contrarywind.adapter.WheelAdapter;
import com.contrarywind.listener.OnItemSelectedListener;
import com.contrarywind.view.WheelView;
import java.util.List;

public class WheelOptions<T> {
  private boolean isRestoreItem;
  
  private boolean linkage = true;
  
  private List<T> mOptions1Items;
  
  private List<List<T>> mOptions2Items;
  
  private List<List<List<T>>> mOptions3Items;
  
  private OnOptionsSelectChangeListener optionsSelectChangeListener;
  
  private View view;
  
  private OnItemSelectedListener wheelListener_option1;
  
  private OnItemSelectedListener wheelListener_option2;
  
  private WheelView wv_option1;
  
  private WheelView wv_option2;
  
  private WheelView wv_option3;
  
  public WheelOptions(View paramView, boolean paramBoolean) {
    this.isRestoreItem = paramBoolean;
    this.view = paramView;
    this.wv_option1 = (WheelView)paramView.findViewById(R.id.options1);
    this.wv_option2 = (WheelView)paramView.findViewById(R.id.options2);
    this.wv_option3 = (WheelView)paramView.findViewById(R.id.options3);
  }
  
  private void itemSelected(int paramInt1, int paramInt2, int paramInt3) {
    if (this.mOptions1Items != null)
      this.wv_option1.setCurrentItem(paramInt1); 
    if (this.mOptions2Items != null) {
      this.wv_option2.setAdapter((WheelAdapter)new ArrayWheelAdapter(this.mOptions2Items.get(paramInt1)));
      this.wv_option2.setCurrentItem(paramInt2);
    } 
    if (this.mOptions3Items != null) {
      this.wv_option3.setAdapter((WheelAdapter)new ArrayWheelAdapter(((List<List>)this.mOptions3Items.get(paramInt1)).get(paramInt2)));
      this.wv_option3.setCurrentItem(paramInt3);
    } 
  }
  
  private void setLineSpacingMultiplier() {}
  
  public int[] getCurrentItems() {
    int[] arrayOfInt = new int[3];
    int i = this.wv_option1.getCurrentItem();
    boolean bool = false;
    arrayOfInt[0] = i;
    List<List<T>> list1 = this.mOptions2Items;
    if (list1 != null && list1.size() > 0) {
      if (this.wv_option2.getCurrentItem() > ((List)this.mOptions2Items.get(arrayOfInt[0])).size() - 1) {
        i = 0;
      } else {
        i = this.wv_option2.getCurrentItem();
      } 
      arrayOfInt[1] = i;
    } else {
      arrayOfInt[1] = this.wv_option2.getCurrentItem();
    } 
    List<List<List<T>>> list = this.mOptions3Items;
    if (list != null && list.size() > 0) {
      if (this.wv_option3.getCurrentItem() > ((List)((List)this.mOptions3Items.get(arrayOfInt[0])).get(arrayOfInt[1])).size() - 1) {
        i = bool;
      } else {
        i = this.wv_option3.getCurrentItem();
      } 
      arrayOfInt[2] = i;
    } else {
      arrayOfInt[2] = this.wv_option3.getCurrentItem();
    } 
    return arrayOfInt;
  }
  
  public View getView() {
    return this.view;
  }
  
  public void isCenterLabel(boolean paramBoolean) {
    this.wv_option1.isCenterLabel(paramBoolean);
    this.wv_option2.isCenterLabel(paramBoolean);
    this.wv_option3.isCenterLabel(paramBoolean);
  }
  
  public void setAlphaGradient(boolean paramBoolean) {
    this.wv_option1.setAlphaGradient(paramBoolean);
    this.wv_option2.setAlphaGradient(paramBoolean);
    this.wv_option3.setAlphaGradient(paramBoolean);
  }
  
  public void setCurrentItems(int paramInt1, int paramInt2, int paramInt3) {
    if (this.linkage) {
      itemSelected(paramInt1, paramInt2, paramInt3);
    } else {
      this.wv_option1.setCurrentItem(paramInt1);
      this.wv_option2.setCurrentItem(paramInt2);
      this.wv_option3.setCurrentItem(paramInt3);
    } 
  }
  
  public void setCyclic(boolean paramBoolean) {
    this.wv_option1.setCyclic(paramBoolean);
    this.wv_option2.setCyclic(paramBoolean);
    this.wv_option3.setCyclic(paramBoolean);
  }
  
  public void setCyclic(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    this.wv_option1.setCyclic(paramBoolean1);
    this.wv_option2.setCyclic(paramBoolean2);
    this.wv_option3.setCyclic(paramBoolean3);
  }
  
  public void setDividerColor(int paramInt) {
    this.wv_option1.setDividerColor(paramInt);
    this.wv_option2.setDividerColor(paramInt);
    this.wv_option3.setDividerColor(paramInt);
  }
  
  public void setDividerType(WheelView.DividerType paramDividerType) {
    this.wv_option1.setDividerType(paramDividerType);
    this.wv_option2.setDividerType(paramDividerType);
    this.wv_option3.setDividerType(paramDividerType);
  }
  
  public void setItemsVisible(int paramInt) {
    this.wv_option1.setItemsVisibleCount(paramInt);
    this.wv_option2.setItemsVisibleCount(paramInt);
    this.wv_option3.setItemsVisibleCount(paramInt);
  }
  
  public void setLabels(String paramString1, String paramString2, String paramString3) {
    if (paramString1 != null)
      this.wv_option1.setLabel(paramString1); 
    if (paramString2 != null)
      this.wv_option2.setLabel(paramString2); 
    if (paramString3 != null)
      this.wv_option3.setLabel(paramString3); 
  }
  
  public void setLineSpacingMultiplier(float paramFloat) {
    this.wv_option1.setLineSpacingMultiplier(paramFloat);
    this.wv_option2.setLineSpacingMultiplier(paramFloat);
    this.wv_option3.setLineSpacingMultiplier(paramFloat);
  }
  
  public void setLinkage(boolean paramBoolean) {
    this.linkage = paramBoolean;
  }
  
  public void setNPicker(List<T> paramList1, List<T> paramList2, List<T> paramList3) {
    this.wv_option1.setAdapter((WheelAdapter)new ArrayWheelAdapter(paramList1));
    this.wv_option1.setCurrentItem(0);
    if (paramList2 != null)
      this.wv_option2.setAdapter((WheelAdapter)new ArrayWheelAdapter(paramList2)); 
    WheelView wheelView = this.wv_option2;
    wheelView.setCurrentItem(wheelView.getCurrentItem());
    if (paramList3 != null)
      this.wv_option3.setAdapter((WheelAdapter)new ArrayWheelAdapter(paramList3)); 
    wheelView = this.wv_option3;
    wheelView.setCurrentItem(wheelView.getCurrentItem());
    this.wv_option1.setIsOptions(true);
    this.wv_option2.setIsOptions(true);
    this.wv_option3.setIsOptions(true);
    if (this.optionsSelectChangeListener != null)
      this.wv_option1.setOnItemSelectedListener(new OnItemSelectedListener() {
            final WheelOptions this$0;
            
            public void onItemSelected(int param1Int) {
              WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(param1Int, WheelOptions.this.wv_option2.getCurrentItem(), WheelOptions.this.wv_option3.getCurrentItem());
            }
          }); 
    if (paramList2 == null) {
      this.wv_option2.setVisibility(8);
    } else {
      this.wv_option2.setVisibility(0);
      if (this.optionsSelectChangeListener != null)
        this.wv_option2.setOnItemSelectedListener(new OnItemSelectedListener() {
              final WheelOptions this$0;
              
              public void onItemSelected(int param1Int) {
                WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(WheelOptions.this.wv_option1.getCurrentItem(), param1Int, WheelOptions.this.wv_option3.getCurrentItem());
              }
            }); 
    } 
    if (paramList3 == null) {
      this.wv_option3.setVisibility(8);
    } else {
      this.wv_option3.setVisibility(0);
      if (this.optionsSelectChangeListener != null)
        this.wv_option3.setOnItemSelectedListener(new OnItemSelectedListener() {
              final WheelOptions this$0;
              
              public void onItemSelected(int param1Int) {
                WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(WheelOptions.this.wv_option1.getCurrentItem(), WheelOptions.this.wv_option2.getCurrentItem(), param1Int);
              }
            }); 
    } 
  }
  
  public void setOptionsSelectChangeListener(OnOptionsSelectChangeListener paramOnOptionsSelectChangeListener) {
    this.optionsSelectChangeListener = paramOnOptionsSelectChangeListener;
  }
  
  public void setPicker(List<T> paramList, List<List<T>> paramList1, List<List<List<T>>> paramList2) {
    this.mOptions1Items = paramList;
    this.mOptions2Items = paramList1;
    this.mOptions3Items = paramList2;
    this.wv_option1.setAdapter((WheelAdapter)new ArrayWheelAdapter(this.mOptions1Items));
    this.wv_option1.setCurrentItem(0);
    if (this.mOptions2Items != null)
      this.wv_option2.setAdapter((WheelAdapter)new ArrayWheelAdapter(this.mOptions2Items.get(0))); 
    WheelView wheelView = this.wv_option2;
    wheelView.setCurrentItem(wheelView.getCurrentItem());
    if (this.mOptions3Items != null)
      this.wv_option3.setAdapter((WheelAdapter)new ArrayWheelAdapter(((List<List>)this.mOptions3Items.get(0)).get(0))); 
    wheelView = this.wv_option3;
    wheelView.setCurrentItem(wheelView.getCurrentItem());
    this.wv_option1.setIsOptions(true);
    this.wv_option2.setIsOptions(true);
    this.wv_option3.setIsOptions(true);
    if (this.mOptions2Items == null) {
      this.wv_option2.setVisibility(8);
    } else {
      this.wv_option2.setVisibility(0);
    } 
    if (this.mOptions3Items == null) {
      this.wv_option3.setVisibility(8);
    } else {
      this.wv_option3.setVisibility(0);
    } 
    this.wheelListener_option1 = new OnItemSelectedListener() {
        final WheelOptions this$0;
        
        public void onItemSelected(int param1Int) {
          if (WheelOptions.this.mOptions2Items == null) {
            if (WheelOptions.this.optionsSelectChangeListener != null)
              WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(WheelOptions.this.wv_option1.getCurrentItem(), 0, 0); 
          } else {
            boolean bool;
            if (!WheelOptions.this.isRestoreItem) {
              int i = WheelOptions.this.wv_option2.getCurrentItem();
              bool = i;
              if (i >= ((List)WheelOptions.this.mOptions2Items.get(param1Int)).size() - 1)
                bool = ((List)WheelOptions.this.mOptions2Items.get(param1Int)).size() - 1; 
            } else {
              bool = false;
            } 
            WheelOptions.this.wv_option2.setAdapter((WheelAdapter)new ArrayWheelAdapter(WheelOptions.this.mOptions2Items.get(param1Int)));
            WheelOptions.this.wv_option2.setCurrentItem(bool);
            if (WheelOptions.this.mOptions3Items != null) {
              WheelOptions.this.wheelListener_option2.onItemSelected(bool);
            } else if (WheelOptions.this.optionsSelectChangeListener != null) {
              WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(param1Int, bool, 0);
            } 
          } 
        }
      };
    this.wheelListener_option2 = new OnItemSelectedListener() {
        final WheelOptions this$0;
        
        public void onItemSelected(int param1Int) {
          List list = WheelOptions.this.mOptions3Items;
          boolean bool = false;
          if (list != null) {
            int i = WheelOptions.this.wv_option1.getCurrentItem();
            int j = i;
            if (i >= WheelOptions.this.mOptions3Items.size() - 1)
              j = WheelOptions.this.mOptions3Items.size() - 1; 
            i = param1Int;
            if (param1Int >= ((List)WheelOptions.this.mOptions2Items.get(j)).size() - 1)
              i = ((List)WheelOptions.this.mOptions2Items.get(j)).size() - 1; 
            param1Int = bool;
            if (!WheelOptions.this.isRestoreItem)
              if (WheelOptions.this.wv_option3.getCurrentItem() >= ((List)((List)WheelOptions.this.mOptions3Items.get(j)).get(i)).size() - 1) {
                param1Int = ((List)((List<List>)WheelOptions.this.mOptions3Items.get(j)).get(i)).size() - 1;
              } else {
                param1Int = WheelOptions.this.wv_option3.getCurrentItem();
              }  
            WheelOptions.this.wv_option3.setAdapter((WheelAdapter)new ArrayWheelAdapter(((List<List>)WheelOptions.this.mOptions3Items.get(WheelOptions.this.wv_option1.getCurrentItem())).get(i)));
            WheelOptions.this.wv_option3.setCurrentItem(param1Int);
            if (WheelOptions.this.optionsSelectChangeListener != null)
              WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(WheelOptions.this.wv_option1.getCurrentItem(), i, param1Int); 
          } else if (WheelOptions.this.optionsSelectChangeListener != null) {
            WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(WheelOptions.this.wv_option1.getCurrentItem(), param1Int, 0);
          } 
        }
      };
    if (paramList != null && this.linkage)
      this.wv_option1.setOnItemSelectedListener(this.wheelListener_option1); 
    if (paramList1 != null && this.linkage)
      this.wv_option2.setOnItemSelectedListener(this.wheelListener_option2); 
    if (paramList2 != null && this.linkage && this.optionsSelectChangeListener != null)
      this.wv_option3.setOnItemSelectedListener(new OnItemSelectedListener() {
            final WheelOptions this$0;
            
            public void onItemSelected(int param1Int) {
              WheelOptions.this.optionsSelectChangeListener.onOptionsSelectChanged(WheelOptions.this.wv_option1.getCurrentItem(), WheelOptions.this.wv_option2.getCurrentItem(), param1Int);
            }
          }); 
  }
  
  public void setTextColorCenter(int paramInt) {
    this.wv_option1.setTextColorCenter(paramInt);
    this.wv_option2.setTextColorCenter(paramInt);
    this.wv_option3.setTextColorCenter(paramInt);
  }
  
  public void setTextColorOut(int paramInt) {
    this.wv_option1.setTextColorOut(paramInt);
    this.wv_option2.setTextColorOut(paramInt);
    this.wv_option3.setTextColorOut(paramInt);
  }
  
  public void setTextContentSize(int paramInt) {
    WheelView wheelView = this.wv_option1;
    float f = paramInt;
    wheelView.setTextSize(f);
    this.wv_option2.setTextSize(f);
    this.wv_option3.setTextSize(f);
  }
  
  public void setTextXOffset(int paramInt1, int paramInt2, int paramInt3) {
    this.wv_option1.setTextXOffset(paramInt1);
    this.wv_option2.setTextXOffset(paramInt2);
    this.wv_option3.setTextXOffset(paramInt3);
  }
  
  public void setTypeface(Typeface paramTypeface) {
    this.wv_option1.setTypeface(paramTypeface);
    this.wv_option2.setTypeface(paramTypeface);
    this.wv_option3.setTypeface(paramTypeface);
  }
  
  public void setView(View paramView) {
    this.view = paramView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\view\WheelOptions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */