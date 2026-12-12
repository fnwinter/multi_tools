package com.luck.picture.lib.dialog;

import android.app.Dialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.luck.picture.lib.R;
import com.luck.picture.lib.interfaces.OnItemClickListener;
import com.luck.picture.lib.utils.DensityUtil;

public class PhotoItemSelectedDialog extends DialogFragment implements View.OnClickListener {
  public static final int IMAGE_CAMERA = 0;
  
  public static final int VIDEO_CAMERA = 1;
  
  private boolean isCancel = true;
  
  private OnDismissListener onDismissListener;
  
  private OnItemClickListener onItemClickListener;
  
  private void initDialogStyle() {
    Dialog dialog = getDialog();
    if (dialog != null) {
      Window window = dialog.getWindow();
      if (window != null) {
        window.setLayout(DensityUtil.getRealScreenWidth(getContext()), -2);
        window.setGravity(80);
        window.setWindowAnimations(R.style.PictureThemeDialogFragmentAnim);
      } 
    } 
  }
  
  public static PhotoItemSelectedDialog newInstance() {
    return new PhotoItemSelectedDialog();
  }
  
  public void onClick(View paramView) {
    int i = paramView.getId();
    if (this.onItemClickListener != null)
      if (i == R.id.ps_tv_photo) {
        this.onItemClickListener.onItemClick(paramView, 0);
        this.isCancel = false;
      } else if (i == R.id.ps_tv_video) {
        this.onItemClickListener.onItemClick(paramView, 1);
        this.isCancel = false;
      }  
    dismissAllowingStateLoss();
  }
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    if (getDialog() != null) {
      getDialog().requestWindowFeature(1);
      if (getDialog().getWindow() != null)
        getDialog().getWindow().setBackgroundDrawableResource(17170445); 
    } 
    return paramLayoutInflater.inflate(R.layout.ps_dialog_camera_selected, paramViewGroup);
  }
  
  public void onDismiss(DialogInterface paramDialogInterface) {
    super.onDismiss(paramDialogInterface);
    OnDismissListener onDismissListener = this.onDismissListener;
    if (onDismissListener != null)
      onDismissListener.onDismiss(this.isCancel, paramDialogInterface); 
  }
  
  public void onStart() {
    super.onStart();
    initDialogStyle();
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    super.onViewCreated(paramView, paramBundle);
    TextView textView3 = (TextView)paramView.findViewById(R.id.ps_tv_photo);
    TextView textView2 = (TextView)paramView.findViewById(R.id.ps_tv_video);
    TextView textView1 = (TextView)paramView.findViewById(R.id.ps_tv_cancel);
    textView2.setOnClickListener(this);
    textView3.setOnClickListener(this);
    textView1.setOnClickListener(this);
  }
  
  public void setOnDismissListener(OnDismissListener paramOnDismissListener) {
    this.onDismissListener = paramOnDismissListener;
  }
  
  public void setOnItemClickListener(OnItemClickListener paramOnItemClickListener) {
    this.onItemClickListener = paramOnItemClickListener;
  }
  
  public void show(FragmentManager paramFragmentManager, String paramString) {
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    fragmentTransaction.add((Fragment)this, paramString);
    fragmentTransaction.commitAllowingStateLoss();
  }
  
  public static interface OnDismissListener {
    void onDismiss(boolean param1Boolean, DialogInterface param1DialogInterface);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\dialog\PhotoItemSelectedDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */