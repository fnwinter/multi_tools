package com.lxj.easyadapter;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020 \n\000\n\002\020\b\n\002\b\006\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\020\000\n\002\b\002\b&\030\000*\004\b\000\020\0012\b\022\004\022\002H\0010\002B\033\022\f\020\003\032\b\022\004\022\0028\0000\004\022\006\020\005\032\0020\006¢\006\002\020\007J%\020\f\032\0020\r2\006\020\016\032\0020\0172\006\020\020\032\0028\0002\006\020\021\032\0020\006H$¢\006\002\020\022J3\020\023\032\0020\r2\006\020\016\032\0020\0172\006\020\020\032\0028\0002\006\020\021\032\0020\0062\f\020\024\032\b\022\004\022\0020\0250\004H\024¢\006\002\020\026R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\b\020\t\"\004\b\n\020\013¨\006\027"}, d2 = {"Lcom/lxj/easyadapter/EasyAdapter;", "T", "Lcom/lxj/easyadapter/MultiItemTypeAdapter;", "data", "", "mLayoutId", "", "(Ljava/util/List;I)V", "getMLayoutId", "()I", "setMLayoutId", "(I)V", "bind", "", "holder", "Lcom/lxj/easyadapter/ViewHolder;", "t", "position", "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V", "bindWithPayloads", "payloads", "", "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
public abstract class EasyAdapter<T> extends MultiItemTypeAdapter<T> {
  private int mLayoutId;
  
  public EasyAdapter(List<? extends T> paramList, int paramInt) {
    super(paramList);
    this.mLayoutId = paramInt;
    addItemDelegate(new ItemDelegate<T>() {
          final EasyAdapter<T> this$0;
          
          public void bind(ViewHolder param1ViewHolder, T param1T, int param1Int) {
            Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
            EasyAdapter.this.bind(param1ViewHolder, param1T, param1Int);
          }
          
          public void bindWithPayloads(ViewHolder param1ViewHolder, T param1T, int param1Int, List<? extends Object> param1List) {
            Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
            Intrinsics.checkNotNullParameter(param1List, "payloads");
            EasyAdapter.this.bindWithPayloads(param1ViewHolder, param1T, param1Int, param1List);
          }
          
          public int getLayoutId() {
            return EasyAdapter.this.getMLayoutId();
          }
          
          public boolean isThisType(T param1T, int param1Int) {
            return true;
          }
        });
  }
  
  protected abstract void bind(ViewHolder paramViewHolder, T paramT, int paramInt);
  
  protected void bindWithPayloads(ViewHolder paramViewHolder, T paramT, int paramInt, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    bind(paramViewHolder, paramT, paramInt);
  }
  
  protected final int getMLayoutId() {
    return this.mLayoutId;
  }
  
  protected final void setMLayoutId(int paramInt) {
    this.mLayoutId = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\easyadapter\EasyAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */