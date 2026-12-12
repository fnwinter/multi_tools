package com.ltwoo.estep.db;

import com.ltwoo.estep.module.main.GearDataListBean;
import io.reactivex.rxjava3.core.Flowable;
import java.util.List;
import kotlin.Metadata;

@Metadata(d1 = {"\000.\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\020\021\n\002\030\002\n\002\b\003\n\002\030\002\n\002\020 \n\002\b\002\n\002\020\b\n\000\bg\030\0002\0020\001J%\020\002\032\0020\0032\026\020\004\032\f\022\b\b\001\022\004\030\0010\0060\005\"\004\030\0010\006H'¢\006\002\020\007J\b\020\b\032\0020\003H'J\024\020\t\032\016\022\n\022\b\022\004\022\0020\0060\0130\nH'J\034\020\f\032\016\022\n\022\b\022\004\022\0020\0060\0130\n2\006\020\r\032\0020\016H'¨\006\017"}, d2 = {"Lcom/ltwoo/estep/db/GearDataDao;", "", "insertData", "", "data", "", "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;", "([Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;)V", "deleteAll", "loadAllData", "Lio/reactivex/rxjava3/core/Flowable;", "", "searchGearFromId", "dmId", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public interface GearDataDao {
  void deleteAll();
  
  void insertData(GearDataListBean.DataBean... paramVarArgs);
  
  Flowable<List<GearDataListBean.DataBean>> loadAllData();
  
  Flowable<List<GearDataListBean.DataBean>> searchGearFromId(int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\db\GearDataDao.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */