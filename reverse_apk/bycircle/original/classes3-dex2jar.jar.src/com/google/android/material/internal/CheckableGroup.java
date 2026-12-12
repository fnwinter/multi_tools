package com.google.android.material.internal;

import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class CheckableGroup<T extends MaterialCheckable<T>> {
  private final Map<Integer, T> checkables = new HashMap<>();
  
  private final Set<Integer> checkedIds = new HashSet<>();
  
  private OnCheckedStateChangeListener onCheckedStateChangeListener;
  
  private boolean selectionRequired;
  
  private boolean singleSelection;
  
  private boolean checkInternal(MaterialCheckable<T> paramMaterialCheckable) {
    int i = paramMaterialCheckable.getId();
    if (this.checkedIds.contains(Integer.valueOf(i)))
      return false; 
    MaterialCheckable<T> materialCheckable = (MaterialCheckable)this.checkables.get(Integer.valueOf(getSingleCheckedId()));
    if (materialCheckable != null)
      uncheckInternal(materialCheckable, false); 
    boolean bool = this.checkedIds.add(Integer.valueOf(i));
    if (!paramMaterialCheckable.isChecked())
      paramMaterialCheckable.setChecked(true); 
    return bool;
  }
  
  private void onCheckedStateChanged() {
    OnCheckedStateChangeListener onCheckedStateChangeListener = this.onCheckedStateChangeListener;
    if (onCheckedStateChangeListener != null)
      onCheckedStateChangeListener.onCheckedStateChanged(getCheckedIds()); 
  }
  
  private boolean uncheckInternal(MaterialCheckable<T> paramMaterialCheckable, boolean paramBoolean) {
    int i = paramMaterialCheckable.getId();
    if (!this.checkedIds.contains(Integer.valueOf(i)))
      return false; 
    if (paramBoolean && this.checkedIds.size() == 1 && this.checkedIds.contains(Integer.valueOf(i))) {
      paramMaterialCheckable.setChecked(true);
      return false;
    } 
    paramBoolean = this.checkedIds.remove(Integer.valueOf(i));
    if (paramMaterialCheckable.isChecked())
      paramMaterialCheckable.setChecked(false); 
    return paramBoolean;
  }
  
  public void addCheckable(T paramT) {
    this.checkables.put(Integer.valueOf(paramT.getId()), paramT);
    if (paramT.isChecked())
      checkInternal((MaterialCheckable<T>)paramT); 
    paramT.setInternalOnCheckedChangeListener(new MaterialCheckable.OnCheckedChangeListener<T>() {
          final CheckableGroup this$0;
          
          public void onCheckedChanged(T param1T, boolean param1Boolean) {
            if (param1Boolean) {
              if (CheckableGroup.this.checkInternal((MaterialCheckable<T>)param1T)) {
                CheckableGroup.this.onCheckedStateChanged();
                return;
              } 
            } else {
              CheckableGroup checkableGroup = CheckableGroup.this;
              if (checkableGroup.uncheckInternal((MaterialCheckable<T>)param1T, checkableGroup.selectionRequired)) {
                CheckableGroup.this.onCheckedStateChanged();
                return;
              } 
            } 
          }
        });
  }
  
  public void check(int paramInt) {
    MaterialCheckable<T> materialCheckable = (MaterialCheckable)this.checkables.get(Integer.valueOf(paramInt));
    if (materialCheckable == null)
      return; 
    if (checkInternal(materialCheckable))
      onCheckedStateChanged(); 
  }
  
  public void clearCheck() {
    boolean bool = this.checkedIds.isEmpty();
    Iterator<MaterialCheckable<T>> iterator = this.checkables.values().iterator();
    while (iterator.hasNext())
      uncheckInternal(iterator.next(), false); 
    if (!bool)
      onCheckedStateChanged(); 
  }
  
  public Set<Integer> getCheckedIds() {
    return new HashSet<>(this.checkedIds);
  }
  
  public List<Integer> getCheckedIdsSortedByChildOrder(ViewGroup paramViewGroup) {
    Set<Integer> set = getCheckedIds();
    ArrayList<Integer> arrayList = new ArrayList();
    for (byte b = 0; b < paramViewGroup.getChildCount(); b++) {
      View view = paramViewGroup.getChildAt(b);
      if (view instanceof MaterialCheckable && set.contains(Integer.valueOf(view.getId())))
        arrayList.add(Integer.valueOf(view.getId())); 
    } 
    return arrayList;
  }
  
  public int getSingleCheckedId() {
    byte b;
    if (this.singleSelection && !this.checkedIds.isEmpty()) {
      b = ((Integer)this.checkedIds.iterator().next()).intValue();
    } else {
      b = -1;
    } 
    return b;
  }
  
  public boolean isSelectionRequired() {
    return this.selectionRequired;
  }
  
  public boolean isSingleSelection() {
    return this.singleSelection;
  }
  
  public void removeCheckable(T paramT) {
    paramT.setInternalOnCheckedChangeListener((MaterialCheckable.OnCheckedChangeListener)null);
    this.checkables.remove(Integer.valueOf(paramT.getId()));
    this.checkedIds.remove(Integer.valueOf(paramT.getId()));
  }
  
  public void setOnCheckedStateChangeListener(OnCheckedStateChangeListener paramOnCheckedStateChangeListener) {
    this.onCheckedStateChangeListener = paramOnCheckedStateChangeListener;
  }
  
  public void setSelectionRequired(boolean paramBoolean) {
    this.selectionRequired = paramBoolean;
  }
  
  public void setSingleSelection(boolean paramBoolean) {
    if (this.singleSelection != paramBoolean) {
      this.singleSelection = paramBoolean;
      clearCheck();
    } 
  }
  
  public void uncheck(int paramInt) {
    MaterialCheckable<T> materialCheckable = (MaterialCheckable)this.checkables.get(Integer.valueOf(paramInt));
    if (materialCheckable == null)
      return; 
    if (uncheckInternal(materialCheckable, this.selectionRequired))
      onCheckedStateChanged(); 
  }
  
  public static interface OnCheckedStateChangeListener {
    void onCheckedStateChanged(Set<Integer> param1Set);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\CheckableGroup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */