package com.luck.picture.lib;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.SystemClock;
import android.os.Vibrator;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.SimpleItemAnimator;
import com.luck.picture.lib.adapter.PictureImageGridAdapter;
import com.luck.picture.lib.animators.AlphaInAnimationAdapter;
import com.luck.picture.lib.animators.SlideInBottomAnimationAdapter;
import com.luck.picture.lib.basic.FragmentInjectManager;
import com.luck.picture.lib.basic.IPictureSelectorEvent;
import com.luck.picture.lib.basic.PictureCommonFragment;
import com.luck.picture.lib.config.InjectResourceSource;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.decoration.GridSpacingItemDecoration;
import com.luck.picture.lib.dialog.AlbumListPopWindow;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnAlbumItemClickListener;
import com.luck.picture.lib.interfaces.OnQueryAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryAllAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;
import com.luck.picture.lib.interfaces.OnRecyclerViewPreloadMoreListener;
import com.luck.picture.lib.interfaces.OnRecyclerViewScrollListener;
import com.luck.picture.lib.interfaces.OnRecyclerViewScrollStateListener;
import com.luck.picture.lib.interfaces.OnRequestPermissionListener;
import com.luck.picture.lib.loader.IBridgeMediaLoader;
import com.luck.picture.lib.loader.LocalMediaLoader;
import com.luck.picture.lib.loader.LocalMediaPageLoader;
import com.luck.picture.lib.magical.BuildRecycleItemViewParams;
import com.luck.picture.lib.permissions.PermissionChecker;
import com.luck.picture.lib.permissions.PermissionConfig;
import com.luck.picture.lib.permissions.PermissionResultCallback;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.ActivityCompatHelper;
import com.luck.picture.lib.utils.AnimUtils;
import com.luck.picture.lib.utils.DateUtils;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.DoubleUtils;
import com.luck.picture.lib.utils.StyleUtils;
import com.luck.picture.lib.utils.ToastUtils;
import com.luck.picture.lib.utils.ValueOf;
import com.luck.picture.lib.widget.BottomNavBar;
import com.luck.picture.lib.widget.CompleteSelectView;
import com.luck.picture.lib.widget.RecyclerPreloadView;
import com.luck.picture.lib.widget.SlideSelectTouchListener;
import com.luck.picture.lib.widget.SlideSelectionHandler;
import com.luck.picture.lib.widget.TitleBar;
import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

public class PictureSelectorFragment extends PictureCommonFragment implements OnRecyclerViewPreloadMoreListener, IPictureSelectorEvent {
  private static final Object LOCK = new Object();
  
  private static int SELECT_ANIM_DURATION = 135;
  
  public static final String TAG = "PictureSelectorFragment";
  
  private AlbumListPopWindow albumListPopWindow;
  
  private int allFolderSize;
  
  private BottomNavBar bottomNarBar;
  
  private CompleteSelectView completeSelectView;
  
  private int currentPosition = -1;
  
  private long intervalClickTime = 0L;
  
  private boolean isCameraCallback;
  
  private boolean isDisplayCamera;
  
  private boolean isMemoryRecycling;
  
  private PictureImageGridAdapter mAdapter;
  
  private SlideSelectTouchListener mDragSelectTouchListener;
  
  private RecyclerPreloadView mRecycler;
  
  private TitleBar titleBar;
  
  private TextView tvCurrentDataTime;
  
  private TextView tvDataEmpty;
  
  private void addAlbumPopWindowAction() {
    this.albumListPopWindow.setOnIBridgeAlbumWidget(new OnAlbumItemClickListener() {
          final PictureSelectorFragment this$0;
          
          public void onItemClick(int param1Int, LocalMediaFolder param1LocalMediaFolder) {
            boolean bool;
            PictureSelectorFragment pictureSelectorFragment = PictureSelectorFragment.this;
            if (pictureSelectorFragment.selectorConfig.isDisplayCamera && param1LocalMediaFolder.getBucketId() == -1L) {
              bool = true;
            } else {
              bool = false;
            } 
            PictureSelectorFragment.access$1302(pictureSelectorFragment, bool);
            PictureSelectorFragment.this.mAdapter.setDisplayCamera(PictureSelectorFragment.this.isDisplayCamera);
            PictureSelectorFragment.this.titleBar.setTitle(param1LocalMediaFolder.getFolderName());
            LocalMediaFolder localMediaFolder = PictureSelectorFragment.this.selectorConfig.currentLocalMediaFolder;
            long l = localMediaFolder.getBucketId();
            if (PictureSelectorFragment.this.selectorConfig.isPageStrategy) {
              if (param1LocalMediaFolder.getBucketId() != l) {
                localMediaFolder.setData(PictureSelectorFragment.this.mAdapter.getData());
                localMediaFolder.setCurrentDataPage(PictureSelectorFragment.this.mPage);
                localMediaFolder.setHasMore(PictureSelectorFragment.this.mRecycler.isEnabledLoadMore());
                if (param1LocalMediaFolder.getData().size() > 0 && !param1LocalMediaFolder.isHasMore()) {
                  PictureSelectorFragment.this.setAdapterData(param1LocalMediaFolder.getData());
                  PictureSelectorFragment.access$1902(PictureSelectorFragment.this, param1LocalMediaFolder.getCurrentDataPage());
                  PictureSelectorFragment.this.mRecycler.setEnabledLoadMore(param1LocalMediaFolder.isHasMore());
                  PictureSelectorFragment.this.mRecycler.smoothScrollToPosition(0);
                } else {
                  PictureSelectorFragment.access$2002(PictureSelectorFragment.this, 1);
                  if (PictureSelectorFragment.this.selectorConfig.loaderDataEngine != null) {
                    PictureSelectorFragment.this.selectorConfig.loaderDataEngine.loadFirstPageMediaData(PictureSelectorFragment.this.getContext(), param1LocalMediaFolder.getBucketId(), PictureSelectorFragment.this.mPage, PictureSelectorFragment.this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
                          final PictureSelectorFragment.null this$1;
                          
                          public void onComplete(ArrayList<LocalMedia> param2ArrayList, boolean param2Boolean) {
                            PictureSelectorFragment.this.handleSwitchAlbum(param2ArrayList, param2Boolean);
                          }
                        });
                  } else {
                    PictureSelectorFragment.this.mLoader.loadPageMediaData(param1LocalMediaFolder.getBucketId(), PictureSelectorFragment.this.mPage, PictureSelectorFragment.this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
                          final PictureSelectorFragment.null this$1;
                          
                          public void onComplete(ArrayList<LocalMedia> param2ArrayList, boolean param2Boolean) {
                            PictureSelectorFragment.this.handleSwitchAlbum(param2ArrayList, param2Boolean);
                          }
                        });
                  } 
                } 
              } 
            } else if (param1LocalMediaFolder.getBucketId() != l) {
              PictureSelectorFragment.this.setAdapterData(param1LocalMediaFolder.getData());
              PictureSelectorFragment.this.mRecycler.smoothScrollToPosition(0);
            } 
            PictureSelectorFragment.this.selectorConfig.currentLocalMediaFolder = param1LocalMediaFolder;
            PictureSelectorFragment.this.albumListPopWindow.dismiss();
            if (PictureSelectorFragment.this.mDragSelectTouchListener != null && PictureSelectorFragment.this.selectorConfig.isFastSlidingSelect)
              PictureSelectorFragment.this.mDragSelectTouchListener.setRecyclerViewHeaderCount(PictureSelectorFragment.this.mAdapter.isDisplayCamera()); 
          }
        });
  }
  
  private void addRecyclerAction() {
    this.mAdapter.setOnItemClickListener(new PictureImageGridAdapter.OnItemClickListener() {
          final PictureSelectorFragment this$0;
          
          public void onItemClick(View param1View, int param1Int, LocalMedia param1LocalMedia) {
            if (PictureSelectorFragment.this.selectorConfig.selectionMode == 1 && PictureSelectorFragment.this.selectorConfig.isDirectReturnSingle) {
              PictureSelectorFragment.this.selectorConfig.selectedResult.clear();
              if (PictureSelectorFragment.this.confirmSelect(param1LocalMedia, false) == 0)
                PictureSelectorFragment.this.dispatchTransformResult(); 
            } else {
              if (DoubleUtils.isFastDoubleClick())
                return; 
              PictureSelectorFragment.this.onStartPreview(param1Int, false);
            } 
          }
          
          public void onItemLongClick(View param1View, int param1Int) {
            if (PictureSelectorFragment.this.mDragSelectTouchListener != null && PictureSelectorFragment.this.selectorConfig.isFastSlidingSelect) {
              ((Vibrator)PictureSelectorFragment.this.getActivity().getSystemService("vibrator")).vibrate(50L);
              PictureSelectorFragment.this.mDragSelectTouchListener.startSlideSelection(param1Int);
            } 
          }
          
          public int onSelected(View param1View, int param1Int, LocalMedia param1LocalMedia) {
            param1Int = PictureSelectorFragment.this.confirmSelect(param1LocalMedia, param1View.isSelected());
            if (param1Int == 0)
              if (PictureSelectorFragment.this.selectorConfig.onSelectAnimListener != null) {
                long l = PictureSelectorFragment.this.selectorConfig.onSelectAnimListener.onSelectAnim(param1View);
                if (l > 0L)
                  PictureSelectorFragment.access$3902((int)l); 
              } else {
                Animation animation = AnimationUtils.loadAnimation(PictureSelectorFragment.this.getContext(), R.anim.ps_anim_modal_in);
                PictureSelectorFragment.access$3902((int)animation.getDuration());
                param1View.startAnimation(animation);
              }  
            return param1Int;
          }
          
          public void openCameraClick() {
            if (DoubleUtils.isFastDoubleClick())
              return; 
            PictureSelectorFragment.this.openSelectedCamera();
          }
        });
    this.mRecycler.setOnRecyclerViewScrollStateListener(new OnRecyclerViewScrollStateListener() {
          final PictureSelectorFragment this$0;
          
          public void onScrollFast() {
            if (PictureSelectorFragment.this.selectorConfig.imageEngine != null)
              PictureSelectorFragment.this.selectorConfig.imageEngine.pauseRequests(PictureSelectorFragment.this.getContext()); 
          }
          
          public void onScrollSlow() {
            if (PictureSelectorFragment.this.selectorConfig.imageEngine != null)
              PictureSelectorFragment.this.selectorConfig.imageEngine.resumeRequests(PictureSelectorFragment.this.getContext()); 
          }
        });
    this.mRecycler.setOnRecyclerViewScrollListener(new OnRecyclerViewScrollListener() {
          final PictureSelectorFragment this$0;
          
          public void onScrollStateChanged(int param1Int) {
            if (param1Int == 1) {
              PictureSelectorFragment.this.showCurrentMediaCreateTimeUI();
            } else if (param1Int == 0) {
              PictureSelectorFragment.this.hideCurrentMediaCreateTimeUI();
            } 
          }
          
          public void onScrolled(int param1Int1, int param1Int2) {
            PictureSelectorFragment.this.setCurrentMediaCreateTimeText();
          }
        });
    if (this.selectorConfig.isFastSlidingSelect) {
      SlideSelectionHandler slideSelectionHandler = new SlideSelectionHandler(new SlideSelectionHandler.ISelectionHandler() {
            final PictureSelectorFragment this$0;
            
            final HashSet val$selectedPosition;
            
            public void changeSelection(int param1Int1, int param1Int2, boolean param1Boolean1, boolean param1Boolean2) {
              ArrayList<LocalMedia> arrayList = PictureSelectorFragment.this.mAdapter.getData();
              if (arrayList.size() != 0 && param1Int1 <= arrayList.size()) {
                LocalMedia localMedia = arrayList.get(param1Int1);
                PictureSelectorFragment pictureSelectorFragment = PictureSelectorFragment.this;
                param1Int1 = pictureSelectorFragment.confirmSelect(localMedia, pictureSelectorFragment.selectorConfig.getSelectedResult().contains(localMedia));
                SlideSelectTouchListener slideSelectTouchListener = PictureSelectorFragment.this.mDragSelectTouchListener;
                if (param1Int1 != -1) {
                  param1Boolean1 = true;
                } else {
                  param1Boolean1 = false;
                } 
                slideSelectTouchListener.setActive(param1Boolean1);
              } 
            }
            
            public HashSet<Integer> getSelection() {
              for (byte b = 0; b < PictureSelectorFragment.this.selectorConfig.getSelectCount(); b++) {
                LocalMedia localMedia = PictureSelectorFragment.this.selectorConfig.getSelectedResult().get(b);
                selectedPosition.add(Integer.valueOf(localMedia.position));
              } 
              return selectedPosition;
            }
          });
      SlideSelectTouchListener slideSelectTouchListener = (new SlideSelectTouchListener()).setRecyclerViewHeaderCount(this.mAdapter.isDisplayCamera()).withSelectListener((SlideSelectTouchListener.OnSlideSelectListener)slideSelectionHandler);
      this.mDragSelectTouchListener = slideSelectTouchListener;
      this.mRecycler.addOnItemTouchListener((RecyclerView.OnItemTouchListener)slideSelectTouchListener);
    } 
  }
  
  private void beginLoadData() {
    onPermissionExplainEvent(false, null);
    if (this.selectorConfig.isOnlySandboxDir) {
      loadOnlyInAppDirectoryAllMediaData();
    } else {
      loadAllAlbumData();
    } 
  }
  
  private boolean checkNotifyStrategy(boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   4: getfield isMaxSelectEnabledMask : Z
    //   7: istore #5
    //   9: iconst_0
    //   10: istore #4
    //   12: iload #4
    //   14: istore_3
    //   15: iload #5
    //   17: ifeq -> 251
    //   20: aload_0
    //   21: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   24: getfield isWithVideoImage : Z
    //   27: ifeq -> 96
    //   30: aload_0
    //   31: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   34: getfield selectionMode : I
    //   37: iconst_1
    //   38: if_icmpne -> 47
    //   41: iload #4
    //   43: istore_3
    //   44: goto -> 251
    //   47: aload_0
    //   48: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   51: invokevirtual getSelectCount : ()I
    //   54: aload_0
    //   55: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   58: getfield maxSelectNum : I
    //   61: if_icmpeq -> 249
    //   64: iload #4
    //   66: istore_3
    //   67: iload_1
    //   68: ifne -> 251
    //   71: iload #4
    //   73: istore_3
    //   74: aload_0
    //   75: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   78: invokevirtual getSelectCount : ()I
    //   81: aload_0
    //   82: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   85: getfield maxSelectNum : I
    //   88: iconst_1
    //   89: isub
    //   90: if_icmpne -> 251
    //   93: goto -> 249
    //   96: aload_0
    //   97: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   100: invokevirtual getSelectCount : ()I
    //   103: ifeq -> 249
    //   106: iload_1
    //   107: ifeq -> 124
    //   110: aload_0
    //   111: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   114: invokevirtual getSelectCount : ()I
    //   117: iconst_1
    //   118: if_icmpne -> 124
    //   121: goto -> 249
    //   124: aload_0
    //   125: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   128: invokevirtual getResultFirstMimeType : ()Ljava/lang/String;
    //   131: invokestatic isHasVideo : (Ljava/lang/String;)Z
    //   134: ifeq -> 203
    //   137: aload_0
    //   138: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   141: getfield maxVideoSelectNum : I
    //   144: ifle -> 158
    //   147: aload_0
    //   148: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   151: getfield maxVideoSelectNum : I
    //   154: istore_2
    //   155: goto -> 166
    //   158: aload_0
    //   159: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   162: getfield maxSelectNum : I
    //   165: istore_2
    //   166: aload_0
    //   167: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   170: invokevirtual getSelectCount : ()I
    //   173: iload_2
    //   174: if_icmpeq -> 249
    //   177: iload #4
    //   179: istore_3
    //   180: iload_1
    //   181: ifne -> 251
    //   184: iload #4
    //   186: istore_3
    //   187: aload_0
    //   188: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   191: invokevirtual getSelectCount : ()I
    //   194: iload_2
    //   195: iconst_1
    //   196: isub
    //   197: if_icmpne -> 251
    //   200: goto -> 249
    //   203: aload_0
    //   204: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   207: invokevirtual getSelectCount : ()I
    //   210: aload_0
    //   211: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   214: getfield maxSelectNum : I
    //   217: if_icmpeq -> 249
    //   220: iload #4
    //   222: istore_3
    //   223: iload_1
    //   224: ifne -> 251
    //   227: iload #4
    //   229: istore_3
    //   230: aload_0
    //   231: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   234: invokevirtual getSelectCount : ()I
    //   237: aload_0
    //   238: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   241: getfield maxSelectNum : I
    //   244: iconst_1
    //   245: isub
    //   246: if_icmpne -> 251
    //   249: iconst_1
    //   250: istore_3
    //   251: iload_3
    //   252: ireturn
  }
  
  private void handleAllAlbumData(boolean paramBoolean, List<LocalMediaFolder> paramList) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    if (paramList.size() > 0) {
      LocalMediaFolder localMediaFolder;
      if (paramBoolean) {
        localMediaFolder = paramList.get(0);
        this.selectorConfig.currentLocalMediaFolder = localMediaFolder;
      } else if (this.selectorConfig.currentLocalMediaFolder != null) {
        localMediaFolder = this.selectorConfig.currentLocalMediaFolder;
      } else {
        localMediaFolder = paramList.get(0);
        this.selectorConfig.currentLocalMediaFolder = localMediaFolder;
      } 
      this.titleBar.setTitle(localMediaFolder.getFolderName());
      this.albumListPopWindow.bindAlbumData(paramList);
      if (this.selectorConfig.isPageStrategy) {
        if (this.selectorConfig.isPreloadFirst) {
          this.mRecycler.setEnabledLoadMore(true);
        } else {
          loadFirstPageMediaData(localMediaFolder.getBucketId());
        } 
      } else {
        setAdapterData(localMediaFolder.getData());
      } 
    } else {
      showDataNull();
    } 
  }
  
  private void handleFirstPageMedia(ArrayList<LocalMedia> paramArrayList, boolean paramBoolean) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    this.mRecycler.setEnabledLoadMore(paramBoolean);
    if (this.mRecycler.isEnabledLoadMore() && paramArrayList.size() == 0) {
      onRecyclerViewPreloadMore();
    } else {
      setAdapterData(paramArrayList);
    } 
  }
  
  private void handleInAppDirAllMedia(LocalMediaFolder paramLocalMediaFolder) {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      boolean bool;
      String str = this.selectorConfig.sandboxDir;
      if (paramLocalMediaFolder != null) {
        bool = true;
      } else {
        bool = false;
      } 
      if (bool) {
        str = paramLocalMediaFolder.getFolderName();
      } else {
        str = (new File(str)).getName();
      } 
      this.titleBar.setTitle(str);
      if (bool) {
        this.selectorConfig.currentLocalMediaFolder = paramLocalMediaFolder;
        setAdapterData(paramLocalMediaFolder.getData());
      } else {
        showDataNull();
      } 
    } 
  }
  
  private void handleMoreMediaData(List<LocalMedia> paramList, boolean paramBoolean) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    this.mRecycler.setEnabledLoadMore(paramBoolean);
    if (this.mRecycler.isEnabledLoadMore()) {
      removePageCameraRepeatData(paramList);
      if (paramList.size() > 0) {
        int i = this.mAdapter.getData().size();
        this.mAdapter.getData().addAll(paramList);
        PictureImageGridAdapter pictureImageGridAdapter = this.mAdapter;
        pictureImageGridAdapter.notifyItemRangeChanged(i, pictureImageGridAdapter.getItemCount());
        hideDataNull();
      } else {
        onRecyclerViewPreloadMore();
      } 
      if (paramList.size() < 10) {
        RecyclerPreloadView recyclerPreloadView = this.mRecycler;
        recyclerPreloadView.onScrolled(recyclerPreloadView.getScrollX(), this.mRecycler.getScrollY());
      } 
    } 
  }
  
  private void handleRecoverAlbumData(List<LocalMediaFolder> paramList) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    if (paramList.size() > 0) {
      LocalMediaFolder localMediaFolder;
      if (this.selectorConfig.currentLocalMediaFolder != null) {
        localMediaFolder = this.selectorConfig.currentLocalMediaFolder;
      } else {
        localMediaFolder = paramList.get(0);
        this.selectorConfig.currentLocalMediaFolder = localMediaFolder;
      } 
      this.titleBar.setTitle(localMediaFolder.getFolderName());
      this.albumListPopWindow.bindAlbumData(paramList);
      if (this.selectorConfig.isPageStrategy) {
        handleFirstPageMedia(new ArrayList<>(this.selectorConfig.dataSource), true);
      } else {
        setAdapterData(localMediaFolder.getData());
      } 
    } else {
      showDataNull();
    } 
  }
  
  private void handleSwitchAlbum(ArrayList<LocalMedia> paramArrayList, boolean paramBoolean) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    this.mRecycler.setEnabledLoadMore(paramBoolean);
    if (paramArrayList.size() == 0)
      this.mAdapter.getData().clear(); 
    setAdapterData(paramArrayList);
    this.mRecycler.onScrolled(0, 0);
    this.mRecycler.smoothScrollToPosition(0);
  }
  
  private void hideCurrentMediaCreateTimeUI() {
    if (this.selectorConfig.isDisplayTimeAxis && this.mAdapter.getData().size() > 0)
      this.tvCurrentDataTime.animate().setDuration(250L).alpha(0.0F).start(); 
  }
  
  private void hideDataNull() {
    if (this.tvDataEmpty.getVisibility() == 0)
      this.tvDataEmpty.setVisibility(8); 
  }
  
  private void initAlbumListPopWindow() {
    AlbumListPopWindow albumListPopWindow = AlbumListPopWindow.buildPopWindow(getContext(), this.selectorConfig);
    this.albumListPopWindow = albumListPopWindow;
    albumListPopWindow.setOnPopupWindowStatusListener(new AlbumListPopWindow.OnPopupWindowStatusListener() {
          final PictureSelectorFragment this$0;
          
          public void onDismissPopupWindow() {
            if (!PictureSelectorFragment.this.selectorConfig.isOnlySandboxDir)
              AnimUtils.rotateArrow(PictureSelectorFragment.this.titleBar.getImageArrow(), false); 
          }
          
          public void onShowPopupWindow() {
            if (!PictureSelectorFragment.this.selectorConfig.isOnlySandboxDir)
              AnimUtils.rotateArrow(PictureSelectorFragment.this.titleBar.getImageArrow(), true); 
          }
        });
    addAlbumPopWindowAction();
  }
  
  private void initBottomNavBar() {
    this.bottomNarBar.setBottomNavBarStyle();
    this.bottomNarBar.setOnBottomNavBarListener(new BottomNavBar.OnBottomNavBarListener() {
          final PictureSelectorFragment this$0;
          
          public void onCheckOriginalChange() {
            PictureSelectorFragment.this.sendSelectedOriginalChangeEvent();
          }
          
          public void onPreview() {
            PictureSelectorFragment.this.onStartPreview(0, true);
          }
        });
    this.bottomNarBar.setSelectedChange();
  }
  
  private void initComplete() {
    if (this.selectorConfig.selectionMode == 1 && this.selectorConfig.isDirectReturnSingle) {
      this.selectorConfig.selectorStyle.getTitleBarStyle().setHideCancelButton(false);
      this.titleBar.getTitleCancelView().setVisibility(0);
      this.completeSelectView.setVisibility(8);
    } else {
      this.completeSelectView.setCompleteSelectViewStyle();
      this.completeSelectView.setSelectedChange(false);
      if (this.selectorConfig.selectorStyle.getSelectMainStyle().isCompleteSelectRelativeTop())
        if (this.completeSelectView.getLayoutParams() instanceof ConstraintLayout.LayoutParams) {
          ((ConstraintLayout.LayoutParams)this.completeSelectView.getLayoutParams()).topToTop = R.id.title_bar;
          ((ConstraintLayout.LayoutParams)this.completeSelectView.getLayoutParams()).bottomToBottom = R.id.title_bar;
          if (this.selectorConfig.isPreviewFullScreenMode)
            ((ConstraintLayout.LayoutParams)this.completeSelectView.getLayoutParams()).topMargin = DensityUtil.getStatusBarHeight(getContext()); 
        } else if (this.completeSelectView.getLayoutParams() instanceof RelativeLayout.LayoutParams && this.selectorConfig.isPreviewFullScreenMode) {
          ((RelativeLayout.LayoutParams)this.completeSelectView.getLayoutParams()).topMargin = DensityUtil.getStatusBarHeight(getContext());
        }  
      this.completeSelectView.setOnClickListener(new View.OnClickListener() {
            final PictureSelectorFragment this$0;
            
            public void onClick(View param1View) {
              if (PictureSelectorFragment.this.selectorConfig.isEmptyResultReturn && PictureSelectorFragment.this.selectorConfig.getSelectCount() == 0) {
                PictureSelectorFragment.this.onExitPictureSelector();
              } else {
                PictureSelectorFragment.this.dispatchTransformResult();
              } 
            }
          });
    } 
  }
  
  private void initRecycler(View paramView) {
    this.mRecycler = (RecyclerPreloadView)paramView.findViewById(R.id.recycler);
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    int i = selectMainStyle.getMainListBackgroundColor();
    if (StyleUtils.checkStyleValidity(i)) {
      this.mRecycler.setBackgroundColor(i);
    } else {
      this.mRecycler.setBackgroundColor(ContextCompat.getColor(getAppContext(), R.color.ps_color_black));
    } 
    if (this.selectorConfig.imageSpanCount <= 0) {
      i = 4;
    } else {
      i = this.selectorConfig.imageSpanCount;
    } 
    if (this.mRecycler.getItemDecorationCount() == 0)
      if (StyleUtils.checkSizeValidity(selectMainStyle.getAdapterItemSpacingSize())) {
        this.mRecycler.addItemDecoration((RecyclerView.ItemDecoration)new GridSpacingItemDecoration(i, selectMainStyle.getAdapterItemSpacingSize(), selectMainStyle.isAdapterItemIncludeEdge()));
      } else {
        this.mRecycler.addItemDecoration((RecyclerView.ItemDecoration)new GridSpacingItemDecoration(i, DensityUtil.dip2px(paramView.getContext(), 1.0F), selectMainStyle.isAdapterItemIncludeEdge()));
      }  
    this.mRecycler.setLayoutManager((RecyclerView.LayoutManager)new GridLayoutManager(getContext(), i));
    RecyclerView.ItemAnimator itemAnimator = this.mRecycler.getItemAnimator();
    if (itemAnimator != null) {
      ((SimpleItemAnimator)itemAnimator).setSupportsChangeAnimations(false);
      this.mRecycler.setItemAnimator(null);
    } 
    if (this.selectorConfig.isPageStrategy) {
      this.mRecycler.setReachBottomRow(2);
      this.mRecycler.setOnRecyclerViewPreloadListener(this);
    } else {
      this.mRecycler.setHasFixedSize(true);
    } 
    PictureImageGridAdapter pictureImageGridAdapter = new PictureImageGridAdapter(getContext(), this.selectorConfig);
    this.mAdapter = pictureImageGridAdapter;
    pictureImageGridAdapter.setDisplayCamera(this.isDisplayCamera);
    i = this.selectorConfig.animationMode;
    if (i != 1) {
      if (i != 2) {
        this.mRecycler.setAdapter((RecyclerView.Adapter)this.mAdapter);
      } else {
        this.mRecycler.setAdapter((RecyclerView.Adapter)new SlideInBottomAnimationAdapter((RecyclerView.Adapter)this.mAdapter));
      } 
    } else {
      this.mRecycler.setAdapter((RecyclerView.Adapter)new AlphaInAnimationAdapter((RecyclerView.Adapter)this.mAdapter));
    } 
    addRecyclerAction();
  }
  
  private void initTitleBar() {
    if (this.selectorConfig.selectorStyle.getTitleBarStyle().isHideTitleBar())
      this.titleBar.setVisibility(8); 
    this.titleBar.setTitleBarStyle();
    this.titleBar.setOnTitleBarListener(new TitleBar.OnTitleBarListener() {
          final PictureSelectorFragment this$0;
          
          public void onBackPressed() {
            if (PictureSelectorFragment.this.albumListPopWindow.isShowing()) {
              PictureSelectorFragment.this.albumListPopWindow.dismiss();
            } else {
              PictureSelectorFragment.this.onKeyBackFragmentFinish();
            } 
          }
          
          public void onShowAlbumPopWindow(View param1View) {
            PictureSelectorFragment.this.albumListPopWindow.showAsDropDown(param1View);
          }
          
          public void onTitleDoubleClick() {
            if (PictureSelectorFragment.this.selectorConfig.isAutomaticTitleRecyclerTop)
              if (SystemClock.uptimeMillis() - PictureSelectorFragment.this.intervalClickTime < 500L && PictureSelectorFragment.this.mAdapter.getItemCount() > 0) {
                PictureSelectorFragment.this.mRecycler.scrollToPosition(0);
              } else {
                PictureSelectorFragment.access$602(PictureSelectorFragment.this, SystemClock.uptimeMillis());
              }  
          }
        });
  }
  
  private boolean isAddSameImp(int paramInt) {
    boolean bool2 = false;
    if (paramInt == 0)
      return false; 
    int i = this.allFolderSize;
    boolean bool1 = bool2;
    if (i > 0) {
      bool1 = bool2;
      if (i < paramInt)
        bool1 = true; 
    } 
    return bool1;
  }
  
  private void mergeFolder(LocalMedia paramLocalMedia) {
    // Byte code:
    //   0: aload_0
    //   1: getfield albumListPopWindow : Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    //   4: invokevirtual getAlbumList : ()Ljava/util/List;
    //   7: astore #6
    //   9: aload_0
    //   10: getfield albumListPopWindow : Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    //   13: invokevirtual getFolderCount : ()I
    //   16: ifne -> 117
    //   19: new com/luck/picture/lib/entity/LocalMediaFolder
    //   22: dup
    //   23: invokespecial <init> : ()V
    //   26: astore #4
    //   28: aload_0
    //   29: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   32: getfield defaultAlbumName : Ljava/lang/String;
    //   35: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   38: ifeq -> 74
    //   41: aload_0
    //   42: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   45: getfield chooseMode : I
    //   48: invokestatic ofAudio : ()I
    //   51: if_icmpne -> 61
    //   54: getstatic com/luck/picture/lib/R$string.ps_all_audio : I
    //   57: istore_2
    //   58: goto -> 65
    //   61: getstatic com/luck/picture/lib/R$string.ps_camera_roll : I
    //   64: istore_2
    //   65: aload_0
    //   66: iload_2
    //   67: invokevirtual getString : (I)Ljava/lang/String;
    //   70: astore_3
    //   71: goto -> 82
    //   74: aload_0
    //   75: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   78: getfield defaultAlbumName : Ljava/lang/String;
    //   81: astore_3
    //   82: aload #4
    //   84: aload_3
    //   85: invokevirtual setFolderName : (Ljava/lang/String;)V
    //   88: aload #4
    //   90: ldc_w ''
    //   93: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
    //   96: aload #4
    //   98: ldc2_w -1
    //   101: invokevirtual setBucketId : (J)V
    //   104: aload #6
    //   106: iconst_0
    //   107: aload #4
    //   109: invokeinterface add : (ILjava/lang/Object;)V
    //   114: goto -> 127
    //   117: aload_0
    //   118: getfield albumListPopWindow : Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    //   121: iconst_0
    //   122: invokevirtual getFolder : (I)Lcom/luck/picture/lib/entity/LocalMediaFolder;
    //   125: astore #4
    //   127: aload #4
    //   129: aload_1
    //   130: invokevirtual getPath : ()Ljava/lang/String;
    //   133: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
    //   136: aload #4
    //   138: aload_1
    //   139: invokevirtual getMimeType : ()Ljava/lang/String;
    //   142: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
    //   145: aload #4
    //   147: aload_0
    //   148: getfield mAdapter : Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    //   151: invokevirtual getData : ()Ljava/util/ArrayList;
    //   154: invokevirtual setData : (Ljava/util/ArrayList;)V
    //   157: aload #4
    //   159: ldc2_w -1
    //   162: invokevirtual setBucketId : (J)V
    //   165: aload_0
    //   166: aload #4
    //   168: invokevirtual getFolderTotalNum : ()I
    //   171: invokespecial isAddSameImp : (I)Z
    //   174: ifeq -> 186
    //   177: aload #4
    //   179: invokevirtual getFolderTotalNum : ()I
    //   182: istore_2
    //   183: goto -> 194
    //   186: aload #4
    //   188: invokevirtual getFolderTotalNum : ()I
    //   191: iconst_1
    //   192: iadd
    //   193: istore_2
    //   194: aload #4
    //   196: iload_2
    //   197: invokevirtual setFolderTotalNum : (I)V
    //   200: aload_0
    //   201: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   204: getfield currentLocalMediaFolder : Lcom/luck/picture/lib/entity/LocalMediaFolder;
    //   207: astore_3
    //   208: aload_3
    //   209: ifnull -> 219
    //   212: aload_3
    //   213: invokevirtual getFolderTotalNum : ()I
    //   216: ifne -> 228
    //   219: aload_0
    //   220: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   223: aload #4
    //   225: putfield currentLocalMediaFolder : Lcom/luck/picture/lib/entity/LocalMediaFolder;
    //   228: iconst_0
    //   229: istore_2
    //   230: iload_2
    //   231: aload #6
    //   233: invokeinterface size : ()I
    //   238: if_icmpge -> 276
    //   241: aload #6
    //   243: iload_2
    //   244: invokeinterface get : (I)Ljava/lang/Object;
    //   249: checkcast com/luck/picture/lib/entity/LocalMediaFolder
    //   252: astore_3
    //   253: aload_3
    //   254: invokevirtual getFolderName : ()Ljava/lang/String;
    //   257: aload_1
    //   258: invokevirtual getParentFolderName : ()Ljava/lang/String;
    //   261: invokestatic equals : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    //   264: ifeq -> 270
    //   267: goto -> 278
    //   270: iinc #2, 1
    //   273: goto -> 230
    //   276: aconst_null
    //   277: astore_3
    //   278: aload_3
    //   279: astore #5
    //   281: aload_3
    //   282: ifnonnull -> 304
    //   285: new com/luck/picture/lib/entity/LocalMediaFolder
    //   288: dup
    //   289: invokespecial <init> : ()V
    //   292: astore #5
    //   294: aload #6
    //   296: aload #5
    //   298: invokeinterface add : (Ljava/lang/Object;)Z
    //   303: pop
    //   304: aload #5
    //   306: aload_1
    //   307: invokevirtual getParentFolderName : ()Ljava/lang/String;
    //   310: invokevirtual setFolderName : (Ljava/lang/String;)V
    //   313: aload #5
    //   315: invokevirtual getBucketId : ()J
    //   318: ldc2_w -1
    //   321: lcmp
    //   322: ifeq -> 335
    //   325: aload #5
    //   327: invokevirtual getBucketId : ()J
    //   330: lconst_0
    //   331: lcmp
    //   332: ifne -> 344
    //   335: aload #5
    //   337: aload_1
    //   338: invokevirtual getBucketId : ()J
    //   341: invokevirtual setBucketId : (J)V
    //   344: aload_0
    //   345: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   348: getfield isPageStrategy : Z
    //   351: ifeq -> 363
    //   354: aload #5
    //   356: iconst_1
    //   357: invokevirtual setHasMore : (Z)V
    //   360: goto -> 411
    //   363: aload_0
    //   364: aload #4
    //   366: invokevirtual getFolderTotalNum : ()I
    //   369: invokespecial isAddSameImp : (I)Z
    //   372: ifeq -> 401
    //   375: aload_0
    //   376: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   379: getfield outPutCameraDir : Ljava/lang/String;
    //   382: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   385: ifeq -> 401
    //   388: aload_0
    //   389: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   392: getfield outPutAudioDir : Ljava/lang/String;
    //   395: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   398: ifne -> 411
    //   401: aload #5
    //   403: invokevirtual getData : ()Ljava/util/ArrayList;
    //   406: iconst_0
    //   407: aload_1
    //   408: invokevirtual add : (ILjava/lang/Object;)V
    //   411: aload_0
    //   412: aload #4
    //   414: invokevirtual getFolderTotalNum : ()I
    //   417: invokespecial isAddSameImp : (I)Z
    //   420: ifeq -> 432
    //   423: aload #5
    //   425: invokevirtual getFolderTotalNum : ()I
    //   428: istore_2
    //   429: goto -> 440
    //   432: aload #5
    //   434: invokevirtual getFolderTotalNum : ()I
    //   437: iconst_1
    //   438: iadd
    //   439: istore_2
    //   440: aload #5
    //   442: iload_2
    //   443: invokevirtual setFolderTotalNum : (I)V
    //   446: aload #5
    //   448: aload_0
    //   449: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   452: getfield cameraPath : Ljava/lang/String;
    //   455: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
    //   458: aload #5
    //   460: aload_1
    //   461: invokevirtual getMimeType : ()Ljava/lang/String;
    //   464: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
    //   467: aload_0
    //   468: getfield albumListPopWindow : Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    //   471: aload #6
    //   473: invokevirtual bindAlbumData : (Ljava/util/List;)V
    //   476: return
  }
  
  public static PictureSelectorFragment newInstance() {
    PictureSelectorFragment pictureSelectorFragment = new PictureSelectorFragment();
    pictureSelectorFragment.setArguments(new Bundle());
    return pictureSelectorFragment;
  }
  
  private void onStartPreview(int paramInt, boolean paramBoolean) {
    if (ActivityCompatHelper.checkFragmentNonExits(getActivity(), PictureSelectorPreviewFragment.TAG)) {
      int i;
      long l;
      ArrayList<LocalMedia> arrayList;
      int j = 0;
      if (paramBoolean) {
        arrayList = new ArrayList(this.selectorConfig.getSelectedResult());
        i = arrayList.size();
        l = 0L;
      } else {
        arrayList = new ArrayList(this.mAdapter.getData());
        LocalMediaFolder localMediaFolder = this.selectorConfig.currentLocalMediaFolder;
        if (localMediaFolder != null) {
          i = localMediaFolder.getFolderTotalNum();
          l = localMediaFolder.getBucketId();
        } else {
          i = arrayList.size();
          if (arrayList.size() > 0) {
            l = ((LocalMedia)arrayList.get(0)).getBucketId();
          } else {
            l = -1L;
          } 
        } 
      } 
      if (!paramBoolean && this.selectorConfig.isPreviewZoomEffect) {
        RecyclerPreloadView recyclerPreloadView = this.mRecycler;
        if (!this.selectorConfig.isPreviewFullScreenMode)
          j = DensityUtil.getStatusBarHeight(getContext()); 
        BuildRecycleItemViewParams.generateViewParams((ViewGroup)recyclerPreloadView, j);
      } 
      if (this.selectorConfig.onPreviewInterceptListener != null) {
        this.selectorConfig.onPreviewInterceptListener.onPreview(getContext(), paramInt, i, this.mPage, l, this.titleBar.getTitleText(), this.mAdapter.isDisplayCamera(), arrayList, paramBoolean);
      } else if (ActivityCompatHelper.checkFragmentNonExits(getActivity(), PictureSelectorPreviewFragment.TAG)) {
        PictureSelectorPreviewFragment pictureSelectorPreviewFragment = PictureSelectorPreviewFragment.newInstance();
        pictureSelectorPreviewFragment.setInternalPreviewData(paramBoolean, this.titleBar.getTitleText(), this.mAdapter.isDisplayCamera(), paramInt, i, this.mPage, l, arrayList);
        FragmentInjectManager.injectFragment(getActivity(), PictureSelectorPreviewFragment.TAG, (Fragment)pictureSelectorPreviewFragment);
      } 
    } 
  }
  
  private boolean preloadPageFirstData() {
    boolean bool;
    if (this.selectorConfig.isPageStrategy && this.selectorConfig.isPreloadFirst) {
      LocalMediaFolder localMediaFolder = new LocalMediaFolder();
      localMediaFolder.setBucketId(-1L);
      if (TextUtils.isEmpty(this.selectorConfig.defaultAlbumName)) {
        int i;
        Context context;
        TitleBar titleBar = this.titleBar;
        if (this.selectorConfig.chooseMode == SelectMimeType.ofAudio()) {
          context = requireContext();
          i = R.string.ps_all_audio;
        } else {
          context = requireContext();
          i = R.string.ps_camera_roll;
        } 
        titleBar.setTitle(context.getString(i));
      } else {
        this.titleBar.setTitle(this.selectorConfig.defaultAlbumName);
      } 
      localMediaFolder.setFolderName(this.titleBar.getTitleText());
      this.selectorConfig.currentLocalMediaFolder = localMediaFolder;
      loadFirstPageMediaData(localMediaFolder.getBucketId());
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void recoverSaveInstanceData() {
    this.mAdapter.setDisplayCamera(this.isDisplayCamera);
    setEnterAnimationDuration(0L);
    if (this.selectorConfig.isOnlySandboxDir) {
      handleInAppDirAllMedia(this.selectorConfig.currentLocalMediaFolder);
    } else {
      handleRecoverAlbumData(new ArrayList<>(this.selectorConfig.albumDataSource));
    } 
  }
  
  private void recoveryRecyclerPosition() {
    if (this.currentPosition > 0)
      this.mRecycler.post(new Runnable() {
            final PictureSelectorFragment this$0;
            
            public void run() {
              PictureSelectorFragment.this.mRecycler.scrollToPosition(PictureSelectorFragment.this.currentPosition);
              PictureSelectorFragment.this.mRecycler.setLastVisiblePosition(PictureSelectorFragment.this.currentPosition);
            }
          }); 
  }
  
  private void removePageCameraRepeatData(List<LocalMedia> paramList) {
    try {
      if (this.selectorConfig.isPageStrategy && this.isCameraCallback)
        synchronized (LOCK) {
          Iterator<LocalMedia> iterator = paramList.iterator();
          while (iterator.hasNext()) {
            if (this.mAdapter.getData().contains(iterator.next()))
              iterator.remove(); 
          } 
        }  
    } catch (Exception exception) {
      exception.printStackTrace();
    } finally {}
    this.isCameraCallback = false;
  }
  
  private void requestLoadData() {
    this.mAdapter.setDisplayCamera(this.isDisplayCamera);
    if (PermissionChecker.isCheckReadStorage(this.selectorConfig.chooseMode, getContext())) {
      beginLoadData();
    } else {
      final String[] readPermissionArray = PermissionConfig.getReadPermissionArray(getAppContext(), this.selectorConfig.chooseMode);
      onPermissionExplainEvent(true, arrayOfString);
      if (this.selectorConfig.onPermissionsEventListener != null) {
        onApplyPermissionsEvent(-1, arrayOfString);
      } else {
        PermissionChecker.getInstance().requestPermissions((Fragment)this, arrayOfString, new PermissionResultCallback() {
              final PictureSelectorFragment this$0;
              
              final String[] val$readPermissionArray;
              
              public void onDenied() {
                PictureSelectorFragment.this.handlePermissionDenied(readPermissionArray);
              }
              
              public void onGranted() {
                PictureSelectorFragment.this.beginLoadData();
              }
            });
      } 
    } 
  }
  
  private void setAdapterData(final ArrayList<LocalMedia> result) {
    long l = getEnterAnimationDuration();
    if (l > 0L) {
      requireView().postDelayed(new Runnable() {
            final PictureSelectorFragment this$0;
            
            final ArrayList val$result;
            
            public void run() {
              PictureSelectorFragment.this.setAdapterDataComplete(result);
            }
          },  l);
    } else {
      setAdapterDataComplete(result);
    } 
  }
  
  private void setAdapterDataComplete(ArrayList<LocalMedia> paramArrayList) {
    setEnterAnimationDuration(0L);
    sendChangeSubSelectPositionEvent(false);
    this.mAdapter.setDataAndDataSetChanged(paramArrayList);
    this.selectorConfig.dataSource.clear();
    this.selectorConfig.albumDataSource.clear();
    recoveryRecyclerPosition();
    if (this.mAdapter.isDataEmpty()) {
      showDataNull();
    } else {
      hideDataNull();
    } 
  }
  
  private void setCurrentMediaCreateTimeText() {
    if (this.selectorConfig.isDisplayTimeAxis) {
      int i = this.mRecycler.getFirstVisiblePosition();
      if (i != -1) {
        ArrayList<LocalMedia> arrayList = this.mAdapter.getData();
        if (arrayList.size() > i && ((LocalMedia)arrayList.get(i)).getDateAddedTime() > 0L)
          this.tvCurrentDataTime.setText(DateUtils.getDataFormat(getContext(), ((LocalMedia)arrayList.get(i)).getDateAddedTime())); 
      } 
    } 
  }
  
  private void showCurrentMediaCreateTimeUI() {
    if (this.selectorConfig.isDisplayTimeAxis && this.mAdapter.getData().size() > 0 && this.tvCurrentDataTime.getAlpha() == 0.0F)
      this.tvCurrentDataTime.animate().setDuration(150L).alphaBy(1.0F).start(); 
  }
  
  private void showDataNull() {
    if (this.selectorConfig.currentLocalMediaFolder == null || this.selectorConfig.currentLocalMediaFolder.getBucketId() == -1L) {
      int i;
      if (this.tvDataEmpty.getVisibility() == 8)
        this.tvDataEmpty.setVisibility(0); 
      this.tvDataEmpty.setCompoundDrawablesRelativeWithIntrinsicBounds(0, R.drawable.ps_ic_no_data, 0, 0);
      if (this.selectorConfig.chooseMode == SelectMimeType.ofAudio()) {
        i = R.string.ps_audio_empty;
      } else {
        i = R.string.ps_empty;
      } 
      String str = getString(i);
      this.tvDataEmpty.setText(str);
    } 
  }
  
  public void dispatchCameraMediaResult(LocalMedia paramLocalMedia) {
    if (!isAddSameImp(this.albumListPopWindow.getFirstAlbumImageCount())) {
      this.mAdapter.getData().add(0, paramLocalMedia);
      this.isCameraCallback = true;
    } 
    if (this.selectorConfig.selectionMode == 1 && this.selectorConfig.isDirectReturnSingle) {
      this.selectorConfig.selectedResult.clear();
      if (confirmSelect(paramLocalMedia, false) == 0)
        dispatchTransformResult(); 
    } else {
      confirmSelect(paramLocalMedia, false);
    } 
    this.mAdapter.notifyItemInserted(this.selectorConfig.isDisplayCamera);
    this.mAdapter.notifyItemRangeChanged(this.selectorConfig.isDisplayCamera, this.mAdapter.getData().size());
    if (this.selectorConfig.isOnlySandboxDir) {
      LocalMediaFolder localMediaFolder2 = this.selectorConfig.currentLocalMediaFolder;
      LocalMediaFolder localMediaFolder1 = localMediaFolder2;
      if (localMediaFolder2 == null)
        localMediaFolder1 = new LocalMediaFolder(); 
      localMediaFolder1.setBucketId(ValueOf.toLong(Integer.valueOf(paramLocalMedia.getParentFolderName().hashCode())));
      localMediaFolder1.setFolderName(paramLocalMedia.getParentFolderName());
      localMediaFolder1.setFirstMimeType(paramLocalMedia.getMimeType());
      localMediaFolder1.setFirstImagePath(paramLocalMedia.getPath());
      localMediaFolder1.setFolderTotalNum(this.mAdapter.getData().size());
      localMediaFolder1.setCurrentDataPage(this.mPage);
      localMediaFolder1.setHasMore(false);
      localMediaFolder1.setData(this.mAdapter.getData());
      this.mRecycler.setEnabledLoadMore(false);
      this.selectorConfig.currentLocalMediaFolder = localMediaFolder1;
    } else {
      mergeFolder(paramLocalMedia);
    } 
    this.allFolderSize = 0;
    if (this.mAdapter.getData().size() > 0 || this.selectorConfig.isDirectReturnSingle) {
      hideDataNull();
      return;
    } 
    showDataNull();
  }
  
  public String getFragmentTag() {
    return TAG;
  }
  
  public int getResourceId() {
    int i = InjectResourceSource.getLayoutResource(getContext(), 1, this.selectorConfig);
    return (i != 0) ? i : R.layout.ps_fragment_selector;
  }
  
  public void handlePermissionSettingResult(String[] paramArrayOfString) {
    boolean bool;
    boolean bool1;
    if (paramArrayOfString == null)
      return; 
    onPermissionExplainEvent(false, null);
    if (paramArrayOfString.length > 0 && TextUtils.equals(paramArrayOfString[0], PermissionConfig.CAMERA[0])) {
      bool = true;
    } else {
      bool = false;
    } 
    if (this.selectorConfig.onPermissionsEventListener != null) {
      bool1 = this.selectorConfig.onPermissionsEventListener.hasPermissions((Fragment)this, paramArrayOfString);
    } else {
      bool1 = PermissionChecker.isCheckSelfPermission(getContext(), paramArrayOfString);
    } 
    if (bool1) {
      if (bool) {
        openSelectedCamera();
      } else {
        beginLoadData();
      } 
    } else if (bool) {
      ToastUtils.showToast(getContext(), getString(R.string.ps_camera));
    } else {
      ToastUtils.showToast(getContext(), getString(R.string.ps_jurisdiction));
      onKeyBackFragmentFinish();
    } 
    PermissionConfig.CURRENT_REQUEST_PERMISSION = new String[0];
  }
  
  public void loadAllAlbumData() {
    if (this.selectorConfig.loaderDataEngine != null) {
      this.selectorConfig.loaderDataEngine.loadAllAlbumData(getContext(), new OnQueryAllAlbumListener<LocalMediaFolder>() {
            final PictureSelectorFragment this$0;
            
            public void onComplete(List<LocalMediaFolder> param1List) {
              PictureSelectorFragment.this.handleAllAlbumData(false, param1List);
            }
          });
    } else {
      final boolean isPreload = preloadPageFirstData();
      this.mLoader.loadAllAlbum(new OnQueryAllAlbumListener<LocalMediaFolder>() {
            final PictureSelectorFragment this$0;
            
            final boolean val$isPreload;
            
            public void onComplete(List<LocalMediaFolder> param1List) {
              PictureSelectorFragment.this.handleAllAlbumData(isPreload, param1List);
            }
          });
    } 
  }
  
  public void loadFirstPageMediaData(long paramLong) {
    this.mPage = 1;
    this.mRecycler.setEnabledLoadMore(true);
    if (this.selectorConfig.loaderDataEngine != null) {
      this.selectorConfig.loaderDataEngine.loadFirstPageMediaData(getContext(), paramLong, this.mPage, this.mPage * this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
            final PictureSelectorFragment this$0;
            
            public void onComplete(ArrayList<LocalMedia> param1ArrayList, boolean param1Boolean) {
              PictureSelectorFragment.this.handleFirstPageMedia(param1ArrayList, param1Boolean);
            }
          });
    } else {
      this.mLoader.loadPageMediaData(paramLong, this.mPage, this.mPage * this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
            final PictureSelectorFragment this$0;
            
            public void onComplete(ArrayList<LocalMedia> param1ArrayList, boolean param1Boolean) {
              PictureSelectorFragment.this.handleFirstPageMedia(param1ArrayList, param1Boolean);
            }
          });
    } 
  }
  
  public void loadMoreMediaData() {
    if (this.mRecycler.isEnabledLoadMore()) {
      long l;
      this.mPage++;
      LocalMediaFolder localMediaFolder = this.selectorConfig.currentLocalMediaFolder;
      if (localMediaFolder != null) {
        l = localMediaFolder.getBucketId();
      } else {
        l = 0L;
      } 
      if (this.selectorConfig.loaderDataEngine != null) {
        this.selectorConfig.loaderDataEngine.loadMoreMediaData(getContext(), l, this.mPage, this.selectorConfig.pageSize, this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
              final PictureSelectorFragment this$0;
              
              public void onComplete(ArrayList<LocalMedia> param1ArrayList, boolean param1Boolean) {
                PictureSelectorFragment.this.handleMoreMediaData(param1ArrayList, param1Boolean);
              }
            });
      } else {
        this.mLoader.loadPageMediaData(l, this.mPage, this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
              final PictureSelectorFragment this$0;
              
              public void onComplete(ArrayList<LocalMedia> param1ArrayList, boolean param1Boolean) {
                PictureSelectorFragment.this.handleMoreMediaData(param1ArrayList, param1Boolean);
              }
            });
      } 
    } 
  }
  
  public void loadOnlyInAppDirectoryAllMediaData() {
    if (this.selectorConfig.loaderDataEngine != null) {
      this.selectorConfig.loaderDataEngine.loadOnlyInAppDirAllMediaData(getContext(), new OnQueryAlbumListener<LocalMediaFolder>() {
            final PictureSelectorFragment this$0;
            
            public void onComplete(LocalMediaFolder param1LocalMediaFolder) {
              PictureSelectorFragment.this.handleInAppDirAllMedia(param1LocalMediaFolder);
            }
          });
    } else {
      this.mLoader.loadOnlyInAppDirAllMedia(new OnQueryAlbumListener<LocalMediaFolder>() {
            final PictureSelectorFragment this$0;
            
            public void onComplete(LocalMediaFolder param1LocalMediaFolder) {
              PictureSelectorFragment.this.handleInAppDirAllMedia(param1LocalMediaFolder);
            }
          });
    } 
  }
  
  public void onApplyPermissionsEvent(int paramInt, String[] paramArrayOfString) {
    if (paramInt != -1) {
      super.onApplyPermissionsEvent(paramInt, paramArrayOfString);
    } else {
      this.selectorConfig.onPermissionsEventListener.requestPermission((Fragment)this, paramArrayOfString, new OnRequestPermissionListener() {
            final PictureSelectorFragment this$0;
            
            public void onCall(String[] param1ArrayOfString, boolean param1Boolean) {
              if (param1Boolean) {
                PictureSelectorFragment.this.beginLoadData();
              } else {
                PictureSelectorFragment.this.handlePermissionDenied(param1ArrayOfString);
              } 
            }
          });
    } 
  }
  
  public void onCheckOriginalChange() {
    this.bottomNarBar.setOriginalCheck();
  }
  
  public void onCreateLoader() {
    if (this.selectorConfig.loaderFactory != null) {
      this.mLoader = this.selectorConfig.loaderFactory.onCreateLoader();
      if (this.mLoader == null)
        throw new NullPointerException("No available " + IBridgeMediaLoader.class + " loader found"); 
    } else {
      LocalMediaLoader localMediaLoader;
      if (this.selectorConfig.isPageStrategy) {
        LocalMediaPageLoader localMediaPageLoader = new LocalMediaPageLoader(getAppContext(), this.selectorConfig);
      } else {
        localMediaLoader = new LocalMediaLoader(getAppContext(), this.selectorConfig);
      } 
      this.mLoader = (IBridgeMediaLoader)localMediaLoader;
    } 
  }
  
  public void onDestroyView() {
    super.onDestroyView();
    SlideSelectTouchListener slideSelectTouchListener = this.mDragSelectTouchListener;
    if (slideSelectTouchListener != null)
      slideSelectTouchListener.stopAutoScroll(); 
  }
  
  public void onFixedSelectedChange(LocalMedia paramLocalMedia) {
    this.mAdapter.notifyItemPositionChanged(paramLocalMedia.position);
  }
  
  public void onFragmentResume() {
    setRootViewKeyListener(requireView());
  }
  
  public void onRecyclerViewPreloadMore() {
    if (this.isMemoryRecycling) {
      requireView().postDelayed(new Runnable() {
            final PictureSelectorFragment this$0;
            
            public void run() {
              PictureSelectorFragment.this.loadMoreMediaData();
            }
          },  350L);
    } else {
      loadMoreMediaData();
    } 
  }
  
  public void onSaveInstanceState(Bundle paramBundle) {
    super.onSaveInstanceState(paramBundle);
    paramBundle.putInt("com.luck.picture.lib.all_folder_size", this.allFolderSize);
    paramBundle.putInt("com.luck.picture.lib.current_page", this.mPage);
    RecyclerPreloadView recyclerPreloadView = this.mRecycler;
    if (recyclerPreloadView != null)
      paramBundle.putInt("com.luck.picture.lib.current_preview_position", recyclerPreloadView.getLastVisiblePosition()); 
    PictureImageGridAdapter pictureImageGridAdapter = this.mAdapter;
    if (pictureImageGridAdapter != null) {
      paramBundle.putBoolean("com.luck.picture.lib.display_camera", pictureImageGridAdapter.isDisplayCamera());
      this.selectorConfig.addDataSource(this.mAdapter.getData());
    } 
    if (this.albumListPopWindow != null)
      this.selectorConfig.addAlbumDataSource(this.albumListPopWindow.getAlbumList()); 
  }
  
  public void onSelectedChange(boolean paramBoolean, LocalMedia paramLocalMedia) {
    this.bottomNarBar.setSelectedChange();
    this.completeSelectView.setSelectedChange(false);
    if (checkNotifyStrategy(paramBoolean)) {
      this.mAdapter.notifyItemPositionChanged(paramLocalMedia.position);
      this.mRecycler.postDelayed(new Runnable() {
            final PictureSelectorFragment this$0;
            
            public void run() {
              PictureSelectorFragment.this.mAdapter.notifyDataSetChanged();
            }
          },  SELECT_ANIM_DURATION);
    } else {
      this.mAdapter.notifyItemPositionChanged(paramLocalMedia.position);
    } 
    if (!paramBoolean)
      sendChangeSubSelectPositionEvent(true); 
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    boolean bool;
    super.onViewCreated(paramView, paramBundle);
    reStartSavedInstance(paramBundle);
    if (paramBundle != null) {
      bool = true;
    } else {
      bool = false;
    } 
    this.isMemoryRecycling = bool;
    this.tvDataEmpty = (TextView)paramView.findViewById(R.id.tv_data_empty);
    this.completeSelectView = (CompleteSelectView)paramView.findViewById(R.id.ps_complete_select);
    this.titleBar = (TitleBar)paramView.findViewById(R.id.title_bar);
    this.bottomNarBar = (BottomNavBar)paramView.findViewById(R.id.bottom_nar_bar);
    this.tvCurrentDataTime = (TextView)paramView.findViewById(R.id.tv_current_data_time);
    onCreateLoader();
    initAlbumListPopWindow();
    initTitleBar();
    initComplete();
    initRecycler(paramView);
    initBottomNavBar();
    if (this.isMemoryRecycling) {
      recoverSaveInstanceData();
    } else {
      requestLoadData();
    } 
  }
  
  public void reStartSavedInstance(Bundle paramBundle) {
    if (paramBundle != null) {
      this.allFolderSize = paramBundle.getInt("com.luck.picture.lib.all_folder_size");
      this.mPage = paramBundle.getInt("com.luck.picture.lib.current_page", this.mPage);
      this.currentPosition = paramBundle.getInt("com.luck.picture.lib.current_preview_position", this.currentPosition);
      this.isDisplayCamera = paramBundle.getBoolean("com.luck.picture.lib.display_camera", this.selectorConfig.isDisplayCamera);
    } else {
      this.isDisplayCamera = this.selectorConfig.isDisplayCamera;
    } 
  }
  
  public void sendChangeSubSelectPositionEvent(boolean paramBoolean) {
    if (this.selectorConfig.selectorStyle.getSelectMainStyle().isSelectNumberStyle()) {
      int i = 0;
      while (i < this.selectorConfig.getSelectCount()) {
        LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(i);
        int j = i + 1;
        localMedia.setNum(j);
        i = j;
        if (paramBoolean) {
          this.mAdapter.notifyItemPositionChanged(localMedia.position);
          i = j;
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\PictureSelectorFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */