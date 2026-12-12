package com.luck.picture.lib.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.InjectResourceSource;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnAlbumItemClickListener;
import com.luck.picture.lib.style.AlbumWindowStyle;
import java.util.ArrayList;
import java.util.List;

public class PictureAlbumAdapter extends RecyclerView.Adapter<PictureAlbumAdapter.ViewHolder> {
  private List<LocalMediaFolder> albumList;
  
  private OnAlbumItemClickListener onAlbumItemClickListener;
  
  private final SelectorConfig selectorConfig;
  
  public PictureAlbumAdapter(SelectorConfig paramSelectorConfig) {
    this.selectorConfig = paramSelectorConfig;
  }
  
  public void bindAlbumData(List<LocalMediaFolder> paramList) {
    this.albumList = new ArrayList<>(paramList);
  }
  
  public List<LocalMediaFolder> getAlbumList() {
    List<LocalMediaFolder> list = this.albumList;
    if (list == null)
      list = new ArrayList<>(); 
    return list;
  }
  
  public int getItemCount() {
    return this.albumList.size();
  }
  
  public void onBindViewHolder(ViewHolder paramViewHolder, final int position) {
    byte b;
    final LocalMediaFolder folder = this.albumList.get(position);
    String str1 = localMediaFolder1.getFolderName();
    int i = localMediaFolder1.getFolderTotalNum();
    String str2 = localMediaFolder1.getFirstImagePath();
    TextView textView = paramViewHolder.tvSelectTag;
    boolean bool = localMediaFolder1.isSelectTag();
    boolean bool1 = false;
    if (bool) {
      b = 0;
    } else {
      b = 4;
    } 
    textView.setVisibility(b);
    LocalMediaFolder localMediaFolder2 = this.selectorConfig.currentLocalMediaFolder;
    View view = paramViewHolder.itemView;
    bool = bool1;
    if (localMediaFolder2 != null) {
      bool = bool1;
      if (localMediaFolder1.getBucketId() == localMediaFolder2.getBucketId())
        bool = true; 
    } 
    view.setSelected(bool);
    if (PictureMimeType.isHasAudio(localMediaFolder1.getFirstMimeType())) {
      paramViewHolder.ivFirstImage.setImageResource(R.drawable.ps_audio_placeholder);
    } else if (this.selectorConfig.imageEngine != null) {
      this.selectorConfig.imageEngine.loadAlbumCover(paramViewHolder.itemView.getContext(), str2, paramViewHolder.ivFirstImage);
    } 
    Context context = paramViewHolder.itemView.getContext();
    paramViewHolder.tvFolderName.setText(context.getString(R.string.ps_camera_roll_num, new Object[] { str1, Integer.valueOf(i) }));
    paramViewHolder.itemView.setOnClickListener(new View.OnClickListener() {
          final PictureAlbumAdapter this$0;
          
          final LocalMediaFolder val$folder;
          
          final int val$position;
          
          public void onClick(View param1View) {
            if (PictureAlbumAdapter.this.onAlbumItemClickListener == null)
              return; 
            PictureAlbumAdapter.this.onAlbumItemClickListener.onItemClick(position, folder);
          }
        });
  }
  
  public ViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    paramInt = InjectResourceSource.getLayoutResource(paramViewGroup.getContext(), 6, this.selectorConfig);
    LayoutInflater layoutInflater = LayoutInflater.from(paramViewGroup.getContext());
    if (paramInt == 0)
      paramInt = R.layout.ps_album_folder_item; 
    return new ViewHolder(layoutInflater.inflate(paramInt, paramViewGroup, false));
  }
  
  public void setOnIBridgeAlbumWidget(OnAlbumItemClickListener paramOnAlbumItemClickListener) {
    this.onAlbumItemClickListener = paramOnAlbumItemClickListener;
  }
  
  public class ViewHolder extends RecyclerView.ViewHolder {
    ImageView ivFirstImage;
    
    final PictureAlbumAdapter this$0;
    
    TextView tvFolderName;
    
    TextView tvSelectTag;
    
    public ViewHolder(View param1View) {
      super(param1View);
      this.ivFirstImage = (ImageView)param1View.findViewById(R.id.first_image);
      this.tvFolderName = (TextView)param1View.findViewById(R.id.tv_folder_name);
      this.tvSelectTag = (TextView)param1View.findViewById(R.id.tv_select_tag);
      AlbumWindowStyle albumWindowStyle = PictureAlbumAdapter.this.selectorConfig.selectorStyle.getAlbumWindowStyle();
      int i = albumWindowStyle.getAlbumAdapterItemBackground();
      if (i != 0)
        param1View.setBackgroundResource(i); 
      i = albumWindowStyle.getAlbumAdapterItemSelectStyle();
      if (i != 0)
        this.tvSelectTag.setBackgroundResource(i); 
      i = albumWindowStyle.getAlbumAdapterItemTitleColor();
      if (i != 0)
        this.tvFolderName.setTextColor(i); 
      i = albumWindowStyle.getAlbumAdapterItemTitleSize();
      if (i > 0)
        this.tvFolderName.setTextSize(i); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\PictureAlbumAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */