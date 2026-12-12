package com.luck.picture.lib.dialog;

import android.content.Context;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.PopupWindow;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.adapter.PictureAlbumAdapter;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.decoration.WrapContentLinearLayoutManager;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnAlbumItemClickListener;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.SdkVersionUtils;
import java.util.List;

public class AlbumListPopWindow extends PopupWindow {
  private static final int ALBUM_MAX_COUNT = 8;
  
  private boolean isDismiss = false;
  
  private PictureAlbumAdapter mAdapter;
  
  private final Context mContext;
  
  private RecyclerView mRecyclerView;
  
  private SelectorConfig selectorConfig;
  
  private View windMask;
  
  private int windowMaxHeight;
  
  private OnPopupWindowStatusListener windowStatusListener;
  
  public AlbumListPopWindow(Context paramContext, SelectorConfig paramSelectorConfig) {
    this.mContext = paramContext;
    this.selectorConfig = paramSelectorConfig;
    setContentView(LayoutInflater.from(paramContext).inflate(R.layout.ps_window_folder, null));
    setWidth(-1);
    setHeight(-2);
    setAnimationStyle(R.style.PictureThemeWindowStyle);
    setFocusable(true);
    setOutsideTouchable(true);
    update();
    initViews();
  }
  
  public static AlbumListPopWindow buildPopWindow(Context paramContext, SelectorConfig paramSelectorConfig) {
    return new AlbumListPopWindow(paramContext, paramSelectorConfig);
  }
  
  private void initViews() {
    this.windowMaxHeight = (int)(DensityUtil.getScreenHeight(this.mContext) * 0.6D);
    this.mRecyclerView = (RecyclerView)getContentView().findViewById(R.id.folder_list);
    this.windMask = getContentView().findViewById(R.id.rootViewBg);
    this.mRecyclerView.setLayoutManager((RecyclerView.LayoutManager)new WrapContentLinearLayoutManager(this.mContext));
    PictureAlbumAdapter pictureAlbumAdapter = new PictureAlbumAdapter(this.selectorConfig);
    this.mAdapter = pictureAlbumAdapter;
    this.mRecyclerView.setAdapter((RecyclerView.Adapter)pictureAlbumAdapter);
    this.windMask.setOnClickListener(new View.OnClickListener() {
          final AlbumListPopWindow this$0;
          
          public void onClick(View param1View) {
            AlbumListPopWindow.this.dismiss();
          }
        });
    getContentView().findViewById(R.id.rootView).setOnClickListener(new View.OnClickListener() {
          final AlbumListPopWindow this$0;
          
          public void onClick(View param1View) {
            if (SdkVersionUtils.isMinM())
              AlbumListPopWindow.this.dismiss(); 
          }
        });
  }
  
  public void bindAlbumData(List<LocalMediaFolder> paramList) {
    byte b;
    this.mAdapter.bindAlbumData(paramList);
    this.mAdapter.notifyDataSetChanged();
    ViewGroup.LayoutParams layoutParams = this.mRecyclerView.getLayoutParams();
    if (paramList.size() > 8) {
      b = this.windowMaxHeight;
    } else {
      b = -2;
    } 
    layoutParams.height = b;
  }
  
  public void changeSelectedAlbumStyle() {
    List<LocalMediaFolder> list = this.mAdapter.getAlbumList();
    for (byte b = 0; b < list.size(); b++) {
      LocalMediaFolder localMediaFolder = list.get(b);
      localMediaFolder.setSelectTag(false);
      this.mAdapter.notifyItemChanged(b);
      for (byte b1 = 0; b1 < this.selectorConfig.getSelectCount(); b1++) {
        LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(b1);
        if (TextUtils.equals(localMediaFolder.getFolderName(), localMedia.getParentFolderName()) || localMediaFolder.getBucketId() == -1L) {
          localMediaFolder.setSelectTag(true);
          this.mAdapter.notifyItemChanged(b);
          break;
        } 
      } 
    } 
  }
  
  public void dismiss() {
    if (this.isDismiss)
      return; 
    this.windMask.setAlpha(0.0F);
    OnPopupWindowStatusListener onPopupWindowStatusListener = this.windowStatusListener;
    if (onPopupWindowStatusListener != null)
      onPopupWindowStatusListener.onDismissPopupWindow(); 
    this.isDismiss = true;
    this.windMask.post(new Runnable() {
          final AlbumListPopWindow this$0;
          
          public void run() {
            AlbumListPopWindow.this.dismiss();
            AlbumListPopWindow.access$102(AlbumListPopWindow.this, false);
          }
        });
  }
  
  public List<LocalMediaFolder> getAlbumList() {
    return this.mAdapter.getAlbumList();
  }
  
  public int getFirstAlbumImageCount() {
    int j = getFolderCount();
    int i = 0;
    if (j > 0)
      i = getFolder(0).getFolderTotalNum(); 
    return i;
  }
  
  public LocalMediaFolder getFolder(int paramInt) {
    LocalMediaFolder localMediaFolder;
    if (this.mAdapter.getAlbumList().size() > 0 && paramInt < this.mAdapter.getAlbumList().size()) {
      localMediaFolder = this.mAdapter.getAlbumList().get(paramInt);
    } else {
      localMediaFolder = null;
    } 
    return localMediaFolder;
  }
  
  public int getFolderCount() {
    return this.mAdapter.getAlbumList().size();
  }
  
  public void setOnIBridgeAlbumWidget(OnAlbumItemClickListener paramOnAlbumItemClickListener) {
    this.mAdapter.setOnIBridgeAlbumWidget(paramOnAlbumItemClickListener);
  }
  
  public void setOnPopupWindowStatusListener(OnPopupWindowStatusListener paramOnPopupWindowStatusListener) {
    this.windowStatusListener = paramOnPopupWindowStatusListener;
  }
  
  public void showAsDropDown(View paramView) {
    if (getAlbumList() != null && getAlbumList().size() != 0) {
      if (SdkVersionUtils.isN()) {
        int[] arrayOfInt = new int[2];
        paramView.getLocationInWindow(arrayOfInt);
        showAtLocation(paramView, 0, 0, arrayOfInt[1] + paramView.getHeight());
      } else {
        super.showAsDropDown(paramView);
      } 
      this.isDismiss = false;
      OnPopupWindowStatusListener onPopupWindowStatusListener = this.windowStatusListener;
      if (onPopupWindowStatusListener != null)
        onPopupWindowStatusListener.onShowPopupWindow(); 
      this.windMask.animate().alpha(1.0F).setDuration(250L).setStartDelay(250L).start();
      changeSelectedAlbumStyle();
    } 
  }
  
  public static interface OnPopupWindowStatusListener {
    void onDismissPopupWindow();
    
    void onShowPopupWindow();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\dialog\AlbumListPopWindow.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */