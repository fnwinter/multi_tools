package com.luck.picture.lib.magical;

import android.view.View;
import android.view.ViewGroup;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.List;

public class BuildRecycleItemViewParams {
  private static final List<ViewParams> viewParams = new ArrayList<>();
  
  public static void clear() {
    List<ViewParams> list = viewParams;
    if (list.size() > 0)
      list.clear(); 
  }
  
  private static void fillPlaceHolder(List<View> paramList, int paramInt1, int paramInt2, int paramInt3) {
    if (paramInt2 > 0)
      while (paramInt2 >= 1) {
        paramList.add(0, null);
        paramInt2--;
      }  
    if (paramInt3 < paramInt1)
      for (paramInt1 = paramInt1 - 1 - paramInt3; paramInt1 >= 1; paramInt1--)
        paramList.add(null);  
  }
  
  public static void generateViewParams(ViewGroup paramViewGroup, int paramInt) {
    GridLayoutManager gridLayoutManager;
    int k;
    ArrayList<View> arrayList = new ArrayList();
    boolean bool = paramViewGroup instanceof RecyclerView;
    if (bool) {
      i = ((RecyclerView)paramViewGroup).getChildCount();
    } else if (paramViewGroup instanceof ListView) {
      i = ((ListView)paramViewGroup).getChildCount();
    } else {
      throw new IllegalArgumentException(paramViewGroup.getClass().getCanonicalName() + " Must be " + RecyclerView.class + " or " + ListView.class);
    } 
    int j;
    for (j = 0; j < i; j++) {
      View view = paramViewGroup.getChildAt(j);
      if (view != null)
        arrayList.add(view); 
    } 
    if (bool) {
      gridLayoutManager = (GridLayoutManager)((RecyclerView)paramViewGroup).getLayoutManager();
      if (gridLayoutManager == null)
        return; 
      k = gridLayoutManager.getItemCount();
      j = gridLayoutManager.findFirstVisibleItemPosition();
      i = gridLayoutManager.findLastVisibleItemPosition();
    } else {
      ListView listView = (ListView)gridLayoutManager;
      ListAdapter listAdapter = listView.getAdapter();
      if (listAdapter == null)
        return; 
      k = listAdapter.getCount();
      j = listView.getFirstVisiblePosition();
      i = listView.getLastVisiblePosition();
    } 
    int m = i;
    if (i > k)
      m = k - 1; 
    fillPlaceHolder(arrayList, k, j, m);
    viewParams.clear();
    for (int i = 0; i < arrayList.size(); i++) {
      View view = arrayList.get(i);
      ViewParams viewParams = new ViewParams();
      if (view == null) {
        viewParams.setLeft(0);
        viewParams.setTop(0);
        viewParams.setWidth(0);
        viewParams.setHeight(0);
      } else {
        int[] arrayOfInt = new int[2];
        view.getLocationOnScreen(arrayOfInt);
        viewParams.setLeft(arrayOfInt[0]);
        viewParams.setTop(arrayOfInt[1] - paramInt);
        viewParams.setWidth(view.getWidth());
        viewParams.setHeight(view.getHeight());
      } 
      viewParams.add(viewParams);
    } 
  }
  
  public static ViewParams getItemViewParams(int paramInt) {
    List<ViewParams> list = viewParams;
    if (list.size() > paramInt) {
      ViewParams viewParams = list.get(paramInt);
    } else {
      list = null;
    } 
    return (ViewParams)list;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\magical\BuildRecycleItemViewParams.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */