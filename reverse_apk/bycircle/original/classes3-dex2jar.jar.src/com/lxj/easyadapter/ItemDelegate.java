package com.lxj.easyadapter;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0002\n\002\030\002\n\000\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\020 \n\002\b\003\n\002\020\013\n\002\b\003\bf\030\000*\004\b\000\020\0012\0020\002J%\020\003\032\0020\0042\006\020\005\032\0020\0062\006\020\007\032\0028\0002\006\020\b\032\0020\tH&¢\006\002\020\nJ3\020\013\032\0020\0042\006\020\005\032\0020\0062\006\020\007\032\0028\0002\006\020\b\032\0020\t2\f\020\f\032\b\022\004\022\0020\0020\rH\026¢\006\002\020\016J\b\020\017\032\0020\tH&J\035\020\020\032\0020\0212\006\020\022\032\0028\0002\006\020\b\032\0020\tH&¢\006\002\020\023¨\006\024"}, d2 = {"Lcom/lxj/easyadapter/ItemDelegate;", "T", "", "bind", "", "holder", "Lcom/lxj/easyadapter/ViewHolder;", "t", "position", "", "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V", "bindWithPayloads", "payloads", "", "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V", "getLayoutId", "isThisType", "", "item", "(Ljava/lang/Object;I)Z", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
public interface ItemDelegate<T> {
  void bind(ViewHolder paramViewHolder, T paramT, int paramInt);
  
  void bindWithPayloads(ViewHolder paramViewHolder, T paramT, int paramInt, List<? extends Object> paramList);
  
  int getLayoutId();
  
  boolean isThisType(T paramT, int paramInt);
  
  @Metadata(k = 3, mv = {1, 6, 0}, xi = 48)
  public static final class DefaultImpls {
    public static <T> void bindWithPayloads(ItemDelegate<T> param1ItemDelegate, ViewHolder param1ViewHolder, T param1T, int param1Int, List<? extends Object> param1List) {
      Intrinsics.checkNotNullParameter(param1ItemDelegate, "this");
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
      Intrinsics.checkNotNullParameter(param1List, "payloads");
      param1ItemDelegate.bind(param1ViewHolder, param1T, param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\easyadapter\ItemDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */