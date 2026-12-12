package com.luck.picture.lib;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.view.View;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.fragment.app.Fragment;
import com.luck.picture.lib.basic.PictureCommonFragment;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnRequestPermissionListener;
import com.luck.picture.lib.permissions.PermissionChecker;
import com.luck.picture.lib.permissions.PermissionConfig;
import com.luck.picture.lib.permissions.PermissionResultCallback;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.ToastUtils;
import java.util.ArrayList;
import java.util.List;

public class PictureSelectorSystemFragment extends PictureCommonFragment {
  public static final String TAG = "PictureSelectorSystemFragment";
  
  private ActivityResultLauncher<String> mContentLauncher;
  
  private ActivityResultLauncher<String> mContentsLauncher;
  
  private ActivityResultLauncher<String> mDocMultipleLauncher;
  
  private ActivityResultLauncher<String> mDocSingleLauncher;
  
  private void createContent() {
    this.mContentLauncher = registerForActivityResult(new ActivityResultContract<String, Uri>() {
          final PictureSelectorSystemFragment this$0;
          
          public Intent createIntent(Context param1Context, String param1String) {
            Intent intent;
            if (TextUtils.equals("video/*", param1String)) {
              intent = new Intent("android.intent.action.PICK", MediaStore.Video.Media.EXTERNAL_CONTENT_URI);
            } else if (TextUtils.equals("audio/*", param1String)) {
              intent = new Intent("android.intent.action.PICK", MediaStore.Audio.Media.EXTERNAL_CONTENT_URI);
            } else {
              intent = new Intent("android.intent.action.PICK", MediaStore.Images.Media.EXTERNAL_CONTENT_URI);
            } 
            return intent;
          }
          
          public Uri parseResult(int param1Int, Intent param1Intent) {
            return (param1Intent == null) ? null : param1Intent.getData();
          }
        }new ActivityResultCallback<Uri>() {
          final PictureSelectorSystemFragment this$0;
          
          public void onActivityResult(Uri param1Uri) {
            if (param1Uri == null) {
              PictureSelectorSystemFragment.this.onKeyBackFragmentFinish();
            } else {
              String str;
              LocalMedia localMedia = PictureSelectorSystemFragment.this.buildLocalMedia(param1Uri.toString());
              if (SdkVersionUtils.isQ()) {
                str = localMedia.getPath();
              } else {
                str = localMedia.getRealPath();
              } 
              localMedia.setPath(str);
              if (PictureSelectorSystemFragment.this.confirmSelect(localMedia, false) == 0) {
                PictureSelectorSystemFragment.this.dispatchTransformResult();
              } else {
                PictureSelectorSystemFragment.this.onKeyBackFragmentFinish();
              } 
            } 
          }
        });
  }
  
  private void createMultipleContents() {
    this.mContentsLauncher = registerForActivityResult(new ActivityResultContract<String, List<Uri>>() {
          final PictureSelectorSystemFragment this$0;
          
          public Intent createIntent(Context param1Context, String param1String) {
            Intent intent;
            if (TextUtils.equals("video/*", param1String)) {
              intent = new Intent("android.intent.action.PICK", MediaStore.Video.Media.EXTERNAL_CONTENT_URI);
            } else if (TextUtils.equals("audio/*", param1String)) {
              intent = new Intent("android.intent.action.PICK", MediaStore.Audio.Media.EXTERNAL_CONTENT_URI);
            } else {
              intent = new Intent("android.intent.action.PICK", MediaStore.Images.Media.EXTERNAL_CONTENT_URI);
            } 
            intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
            return intent;
          }
          
          public List<Uri> parseResult(int param1Int, Intent param1Intent) {
            ClipData clipData;
            ArrayList<Uri> arrayList = new ArrayList();
            if (param1Intent == null)
              return arrayList; 
            if (param1Intent.getClipData() != null) {
              clipData = param1Intent.getClipData();
              int i = clipData.getItemCount();
              for (param1Int = 0; param1Int < i; param1Int++)
                arrayList.add(clipData.getItemAt(param1Int).getUri()); 
            } else if (clipData.getData() != null) {
              arrayList.add(clipData.getData());
            } 
            return arrayList;
          }
        }new ActivityResultCallback<List<Uri>>() {
          final PictureSelectorSystemFragment this$0;
          
          public void onActivityResult(List<Uri> param1List) {
            if (param1List == null || param1List.size() == 0) {
              PictureSelectorSystemFragment.this.onKeyBackFragmentFinish();
              return;
            } 
            for (byte b = 0; b < param1List.size(); b++) {
              String str;
              LocalMedia localMedia = PictureSelectorSystemFragment.this.buildLocalMedia(((Uri)param1List.get(b)).toString());
              if (SdkVersionUtils.isQ()) {
                str = localMedia.getPath();
              } else {
                str = localMedia.getRealPath();
              } 
              localMedia.setPath(str);
              PictureSelectorSystemFragment.this.selectorConfig.addSelectResult(localMedia);
            } 
            PictureSelectorSystemFragment.this.dispatchTransformResult();
          }
        });
  }
  
  private void createMultipleDocuments() {
    this.mDocMultipleLauncher = registerForActivityResult(new ActivityResultContract<String, List<Uri>>() {
          final PictureSelectorSystemFragment this$0;
          
          public Intent createIntent(Context param1Context, String param1String) {
            Intent intent = new Intent("android.intent.action.PICK");
            intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
            intent.setType(param1String);
            return intent;
          }
          
          public List<Uri> parseResult(int param1Int, Intent param1Intent) {
            ClipData clipData;
            ArrayList<Uri> arrayList = new ArrayList();
            if (param1Intent == null)
              return arrayList; 
            if (param1Intent.getClipData() != null) {
              clipData = param1Intent.getClipData();
              int i = clipData.getItemCount();
              for (param1Int = 0; param1Int < i; param1Int++)
                arrayList.add(clipData.getItemAt(param1Int).getUri()); 
            } else if (clipData.getData() != null) {
              arrayList.add(clipData.getData());
            } 
            return arrayList;
          }
        }new ActivityResultCallback<List<Uri>>() {
          final PictureSelectorSystemFragment this$0;
          
          public void onActivityResult(List<Uri> param1List) {
            if (param1List == null || param1List.size() == 0) {
              PictureSelectorSystemFragment.this.onKeyBackFragmentFinish();
              return;
            } 
            for (byte b = 0; b < param1List.size(); b++) {
              String str;
              LocalMedia localMedia = PictureSelectorSystemFragment.this.buildLocalMedia(((Uri)param1List.get(b)).toString());
              if (SdkVersionUtils.isQ()) {
                str = localMedia.getPath();
              } else {
                str = localMedia.getRealPath();
              } 
              localMedia.setPath(str);
              PictureSelectorSystemFragment.this.selectorConfig.addSelectResult(localMedia);
            } 
            PictureSelectorSystemFragment.this.dispatchTransformResult();
          }
        });
  }
  
  private void createSingleDocuments() {
    this.mDocSingleLauncher = registerForActivityResult(new ActivityResultContract<String, Uri>() {
          final PictureSelectorSystemFragment this$0;
          
          public Intent createIntent(Context param1Context, String param1String) {
            Intent intent = new Intent("android.intent.action.PICK");
            intent.setType(param1String);
            return intent;
          }
          
          public Uri parseResult(int param1Int, Intent param1Intent) {
            return (param1Intent == null) ? null : param1Intent.getData();
          }
        },  new ActivityResultCallback<Uri>() {
          final PictureSelectorSystemFragment this$0;
          
          public void onActivityResult(Uri param1Uri) {
            if (param1Uri == null) {
              PictureSelectorSystemFragment.this.onKeyBackFragmentFinish();
            } else {
              String str;
              LocalMedia localMedia = PictureSelectorSystemFragment.this.buildLocalMedia(param1Uri.toString());
              if (SdkVersionUtils.isQ()) {
                str = localMedia.getPath();
              } else {
                str = localMedia.getRealPath();
              } 
              localMedia.setPath(str);
              if (PictureSelectorSystemFragment.this.confirmSelect(localMedia, false) == 0) {
                PictureSelectorSystemFragment.this.dispatchTransformResult();
              } else {
                PictureSelectorSystemFragment.this.onKeyBackFragmentFinish();
              } 
            } 
          }
        });
  }
  
  private void createSystemContracts() {
    if (this.selectorConfig.selectionMode == 1) {
      if (this.selectorConfig.chooseMode == SelectMimeType.ofAll()) {
        createSingleDocuments();
      } else {
        createContent();
      } 
    } else if (this.selectorConfig.chooseMode == SelectMimeType.ofAll()) {
      createMultipleDocuments();
    } else {
      createMultipleContents();
    } 
  }
  
  private String getInput() {
    return (this.selectorConfig.chooseMode == SelectMimeType.ofVideo()) ? "video/*" : ((this.selectorConfig.chooseMode == SelectMimeType.ofAudio()) ? "audio/*" : "image/*");
  }
  
  public static PictureSelectorSystemFragment newInstance() {
    return new PictureSelectorSystemFragment();
  }
  
  private void openSystemAlbum() {
    onPermissionExplainEvent(false, null);
    if (this.selectorConfig.selectionMode == 1) {
      if (this.selectorConfig.chooseMode == SelectMimeType.ofAll()) {
        this.mDocSingleLauncher.launch("image/*,video/*");
      } else {
        this.mContentLauncher.launch(getInput());
      } 
    } else if (this.selectorConfig.chooseMode == SelectMimeType.ofAll()) {
      this.mDocMultipleLauncher.launch("image/*,video/*");
    } else {
      this.mContentsLauncher.launch(getInput());
    } 
  }
  
  public String getFragmentTag() {
    return TAG;
  }
  
  public int getResourceId() {
    return R.layout.ps_empty;
  }
  
  public void handlePermissionSettingResult(String[] paramArrayOfString) {
    boolean bool;
    onPermissionExplainEvent(false, null);
    if (this.selectorConfig.onPermissionsEventListener != null) {
      bool = this.selectorConfig.onPermissionsEventListener.hasPermissions((Fragment)this, paramArrayOfString);
    } else {
      bool = PermissionChecker.isCheckReadStorage(this.selectorConfig.chooseMode, getContext());
    } 
    if (bool) {
      openSystemAlbum();
    } else {
      ToastUtils.showToast(getContext(), getString(R.string.ps_jurisdiction));
      onKeyBackFragmentFinish();
    } 
    PermissionConfig.CURRENT_REQUEST_PERMISSION = new String[0];
  }
  
  public void onActivityResult(int paramInt1, int paramInt2, Intent paramIntent) {
    super.onActivityResult(paramInt1, paramInt2, paramIntent);
    if (paramInt2 == 0)
      onKeyBackFragmentFinish(); 
  }
  
  public void onApplyPermissionsEvent(int paramInt, String[] paramArrayOfString) {
    if (paramInt == -2)
      this.selectorConfig.onPermissionsEventListener.requestPermission((Fragment)this, PermissionConfig.getReadPermissionArray(getAppContext(), this.selectorConfig.chooseMode), new OnRequestPermissionListener() {
            final PictureSelectorSystemFragment this$0;
            
            public void onCall(String[] param1ArrayOfString, boolean param1Boolean) {
              if (param1Boolean) {
                PictureSelectorSystemFragment.this.openSystemAlbum();
              } else {
                PictureSelectorSystemFragment.this.handlePermissionDenied(param1ArrayOfString);
              } 
            }
          }); 
  }
  
  public void onDestroy() {
    super.onDestroy();
    ActivityResultLauncher<String> activityResultLauncher = this.mDocMultipleLauncher;
    if (activityResultLauncher != null)
      activityResultLauncher.unregister(); 
    activityResultLauncher = this.mDocSingleLauncher;
    if (activityResultLauncher != null)
      activityResultLauncher.unregister(); 
    activityResultLauncher = this.mContentsLauncher;
    if (activityResultLauncher != null)
      activityResultLauncher.unregister(); 
    activityResultLauncher = this.mContentLauncher;
    if (activityResultLauncher != null)
      activityResultLauncher.unregister(); 
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    super.onViewCreated(paramView, paramBundle);
    createSystemContracts();
    if (PermissionChecker.isCheckReadStorage(this.selectorConfig.chooseMode, getContext())) {
      openSystemAlbum();
    } else {
      final String[] readPermissionArray = PermissionConfig.getReadPermissionArray(getAppContext(), this.selectorConfig.chooseMode);
      onPermissionExplainEvent(true, arrayOfString);
      if (this.selectorConfig.onPermissionsEventListener != null) {
        onApplyPermissionsEvent(-2, arrayOfString);
      } else {
        PermissionChecker.getInstance().requestPermissions((Fragment)this, arrayOfString, new PermissionResultCallback() {
              final PictureSelectorSystemFragment this$0;
              
              final String[] val$readPermissionArray;
              
              public void onDenied() {
                PictureSelectorSystemFragment.this.handlePermissionDenied(readPermissionArray);
              }
              
              public void onGranted() {
                PictureSelectorSystemFragment.this.openSystemAlbum();
              }
            });
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\PictureSelectorSystemFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */