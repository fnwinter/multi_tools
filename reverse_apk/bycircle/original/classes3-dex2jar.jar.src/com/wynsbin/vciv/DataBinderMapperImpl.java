package com.wynsbin.vciv;

import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

public class DataBinderMapperImpl extends DataBinderMapper {
  private static final SparseIntArray INTERNAL_LAYOUT_ID_LOOKUP = new SparseIntArray(0);
  
  public List<DataBinderMapper> collectDependencies() {
    ArrayList<androidx.databinding.library.baseAdapters.DataBinderMapperImpl> arrayList = new ArrayList(1);
    arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
    return (List)arrayList;
  }
  
  public String convertBrIdToString(int paramInt) {
    return (String)InnerBrLookup.sKeys.get(paramInt);
  }
  
  public ViewDataBinding getDataBinder(DataBindingComponent paramDataBindingComponent, View paramView, int paramInt) {
    if (INTERNAL_LAYOUT_ID_LOOKUP.get(paramInt) <= 0 || paramView.getTag() != null)
      return null; 
    throw new RuntimeException("view must have a tag");
  }
  
  public ViewDataBinding getDataBinder(DataBindingComponent paramDataBindingComponent, View[] paramArrayOfView, int paramInt) {
    if (paramArrayOfView == null || paramArrayOfView.length == 0 || INTERNAL_LAYOUT_ID_LOOKUP.get(paramInt) <= 0 || paramArrayOfView[0].getTag() != null)
      return null; 
    throw new RuntimeException("view must have a tag");
  }
  
  public int getLayoutId(String paramString) {
    int i = 0;
    if (paramString == null)
      return 0; 
    Integer integer = InnerLayoutIdLookup.sKeys.get(paramString);
    if (integer != null)
      i = integer.intValue(); 
    return i;
  }
  
  private static class InnerBrLookup {
    static final SparseArray<String> sKeys;
    
    static {
      SparseArray<String> sparseArray = new SparseArray(2);
      sKeys = sparseArray;
      sparseArray.put(0, "_all");
    }
  }
  
  private static class InnerLayoutIdLookup {
    static final HashMap<String, Integer> sKeys = new HashMap<>(0);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\wynsbin\vciv\DataBinderMapperImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */