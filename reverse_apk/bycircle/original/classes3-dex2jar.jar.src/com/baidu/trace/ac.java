package com.baidu.trace;

import android.text.TextUtils;
import com.baidu.trace.api.entity.AddEntityRequest;
import com.baidu.trace.api.entity.AddEntityResponse;
import com.baidu.trace.api.entity.AroundSearchRequest;
import com.baidu.trace.api.entity.BoundSearchRequest;
import com.baidu.trace.api.entity.CommonRequest;
import com.baidu.trace.api.entity.DeleteEntityRequest;
import com.baidu.trace.api.entity.DeleteEntityResponse;
import com.baidu.trace.api.entity.DistrictSearchRequest;
import com.baidu.trace.api.entity.EntityListRequest;
import com.baidu.trace.api.entity.LocRequest;
import com.baidu.trace.api.entity.OnEntityListener;
import com.baidu.trace.api.entity.PolygonSearchRequest;
import com.baidu.trace.api.entity.SearchRequest;
import com.baidu.trace.api.entity.UpdateEntityRequest;
import com.baidu.trace.api.entity.UpdateEntityResponse;
import com.baidu.trace.b.a;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.LatLng;
import java.net.URLEncoder;
import java.util.Map;
import java.util.TreeMap;

public class ac {
  public byte[] a;
  
  public byte[] b;
  
  protected static void a(AddEntityRequest paramAddEntityRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (a(0, paramAddEntityRequest.getTag(), paramAddEntityRequest.getEntityName(), paramAddEntityRequest.getEntityDesc(), paramAddEntityRequest.getColumns(), (TreeMap)treeMap, paramOnEntityListener))
      a.a((BaseRequest)paramAddEntityRequest, 1, "entity/add", a.c.b, 2, av.a((TreeMap)treeMap, paramAddEntityRequest.getServiceId(), a.c.b), paramOnEntityListener); 
    treeMap.clear();
  }
  
  protected static void a(AroundSearchRequest paramAroundSearchRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (paramAroundSearchRequest.getCenter() != null) {
      LatLng latLng = paramAroundSearchRequest.getCenter();
      StringBuffer stringBuffer = new StringBuffer();
      stringBuffer.append(latLng.latitude).append(",").append(latLng.longitude);
      treeMap.put("center", stringBuffer.toString());
    } 
    if (paramAroundSearchRequest.getRadius() > 0.0D)
      treeMap.put("radius", String.valueOf(paramAroundSearchRequest.getRadius())); 
    if (paramAroundSearchRequest.getCoordTypeInput() != null)
      treeMap.put("coord_type_input", paramAroundSearchRequest.getCoordTypeInput().name()); 
    if (paramAroundSearchRequest.getCoordTypeOutput() != null)
      treeMap.put("coord_type_output", paramAroundSearchRequest.getCoordTypeOutput().name()); 
    a((CommonRequest)paramAroundSearchRequest, (TreeMap)treeMap, "entity/aroundsearch", 8, paramOnEntityListener);
    treeMap.clear();
  }
  
  protected static void a(BoundSearchRequest paramBoundSearchRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (paramBoundSearchRequest.getCoordTypeInput() != null)
      treeMap.put("coord_type_input", paramBoundSearchRequest.getCoordTypeInput().name()); 
    if (paramBoundSearchRequest.getCoordTypeOutput() != null)
      treeMap.put("coord_type_output", paramBoundSearchRequest.getCoordTypeOutput().name()); 
    if (paramBoundSearchRequest.getLowerLeft() != null && paramBoundSearchRequest.getUpperRight() != null) {
      LatLng latLng2 = paramBoundSearchRequest.getLowerLeft();
      LatLng latLng1 = paramBoundSearchRequest.getUpperRight();
      StringBuffer stringBuffer = new StringBuffer();
      stringBuffer.append(latLng2.latitude).append(",").append(latLng2.longitude).append(";");
      stringBuffer.append(latLng1.latitude).append(",").append(latLng1.longitude);
      treeMap.put("bounds", stringBuffer.toString());
    } 
    a((CommonRequest)paramBoundSearchRequest, (TreeMap)treeMap, "entity/boundsearch", 7, paramOnEntityListener);
    treeMap.clear();
  }
  
  private static void a(CommonRequest paramCommonRequest, TreeMap<String, String> paramTreeMap, String paramString, int paramInt, OnEntityListener paramOnEntityListener) {
    ad.a(paramCommonRequest.getFilterCondition(), paramTreeMap);
    ad.a(paramCommonRequest.getSortBy(), paramTreeMap);
    g.a(paramCommonRequest.getPageIndex(), paramCommonRequest.getPageSize(), paramTreeMap);
    a.a((BaseRequest)paramCommonRequest, 1, paramString, a.c.a, paramInt, av.a(paramTreeMap, paramCommonRequest.getServiceId(), a.c.a), paramOnEntityListener);
  }
  
  protected static void a(DeleteEntityRequest paramDeleteEntityRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (a(2, paramDeleteEntityRequest.getTag(), paramDeleteEntityRequest.getEntityName(), null, null, (TreeMap)treeMap, paramOnEntityListener))
      a.a((BaseRequest)paramDeleteEntityRequest, 1, "entity/delete", a.c.b, 3, av.a((TreeMap)treeMap, paramDeleteEntityRequest.getServiceId(), a.c.b), paramOnEntityListener); 
    treeMap.clear();
  }
  
  protected static void a(DistrictSearchRequest paramDistrictSearchRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (!TextUtils.isEmpty(paramDistrictSearchRequest.getKeyword()))
      try {
        treeMap.put("keyword", URLEncoder.encode(paramDistrictSearchRequest.getKeyword(), "UTF-8"));
      } catch (Exception exception) {
        treeMap.put("keyword", paramDistrictSearchRequest.getKeyword());
      }  
    if (paramDistrictSearchRequest.getReturnType() != null)
      treeMap.put("return_type", paramDistrictSearchRequest.getReturnType().name()); 
    if (paramDistrictSearchRequest.getCoordTypeOutput() != null)
      treeMap.put("coord_type_output", paramDistrictSearchRequest.getCoordTypeOutput().name()); 
    a((CommonRequest)paramDistrictSearchRequest, (TreeMap)treeMap, "entity/districtsearch", 10, paramOnEntityListener);
    treeMap.clear();
  }
  
  protected static void a(EntityListRequest paramEntityListRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (paramEntityListRequest.getCoordTypeOutput() != null)
      treeMap.put("coord_type_output", paramEntityListRequest.getCoordTypeOutput().name()); 
    a((CommonRequest)paramEntityListRequest, (TreeMap)treeMap, "entity/list", 1, paramOnEntityListener);
    treeMap.clear();
  }
  
  protected static void a(LocRequest paramLocRequest, String paramString, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    treeMap.put("apinfo", paramString);
    a.a((BaseRequest)paramLocRequest, 1, "internal/androidlocate", a.c.b, 5, av.a((TreeMap)treeMap, paramLocRequest.getServiceId(), a.c.b), paramOnEntityListener);
    treeMap.clear();
  }
  
  protected static void a(PolygonSearchRequest paramPolygonSearchRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (paramPolygonSearchRequest.getVertexes() != null)
      ad.a(paramPolygonSearchRequest.getVertexes(), (TreeMap)treeMap); 
    if (paramPolygonSearchRequest.getCoordTypeInput() != null)
      treeMap.put("coord_type_input", paramPolygonSearchRequest.getCoordTypeInput().name()); 
    if (paramPolygonSearchRequest.getCoordTypeOutput() != null)
      treeMap.put("coord_type_output", paramPolygonSearchRequest.getCoordTypeOutput().name()); 
    a((CommonRequest)paramPolygonSearchRequest, (TreeMap)treeMap, "entity/polygonsearch", 9, paramOnEntityListener);
    treeMap.clear();
  }
  
  protected static void a(SearchRequest paramSearchRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (paramSearchRequest.getCoordTypeOutput() != null)
      treeMap.put("coord_type_output", paramSearchRequest.getCoordTypeOutput().name()); 
    String str = paramSearchRequest.getKeyword();
    if (g.a(str))
      try {
        treeMap.put("query", URLEncoder.encode(str, "UTF-8"));
      } catch (Exception exception) {
        treeMap.put("query", str);
      }  
    a((CommonRequest)paramSearchRequest, (TreeMap)treeMap, "entity/search", 6, paramOnEntityListener);
    treeMap.clear();
  }
  
  protected static void a(UpdateEntityRequest paramUpdateEntityRequest, OnEntityListener paramOnEntityListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (a(1, paramUpdateEntityRequest.getTag(), paramUpdateEntityRequest.getEntityName(), paramUpdateEntityRequest.getEntityDesc(), paramUpdateEntityRequest.getColumns(), (TreeMap)treeMap, paramOnEntityListener))
      a.a((BaseRequest)paramUpdateEntityRequest, 1, "entity/update", a.c.b, 4, av.a((TreeMap)treeMap, paramUpdateEntityRequest.getServiceId(), a.c.b), paramOnEntityListener); 
    treeMap.clear();
  }
  
  private static boolean a(int paramInt1, int paramInt2, String paramString1, String paramString2, Map<String, String> paramMap, TreeMap<String, String> paramTreeMap, OnEntityListener paramOnEntityListener) {
    if (!g.a(paramString1)) {
      if (paramInt1 == 0) {
        paramOnEntityListener.onAddEntityCallback(new AddEntityResponse(paramInt2, 2, "entityName参数错误"));
      } else if (1 == paramInt1) {
        paramOnEntityListener.onUpdateEntityCallback(new UpdateEntityResponse(paramInt2, 2, "entityName参数错误"));
      } else if (2 == paramInt1) {
        paramOnEntityListener.onDeleteEntityCallback(new DeleteEntityResponse(paramInt2, 2, "entityName参数错误"));
      } 
      return false;
    } 
    paramTreeMap.put("entity_name", paramString1);
    if (!TextUtils.isEmpty(paramString2))
      try {
        paramTreeMap.put("entity_desc", URLEncoder.encode(paramString2, "UTF-8"));
      } catch (Exception exception) {
        paramTreeMap.put("entity_desc", paramString2);
      }  
    if (paramMap != null && !paramMap.isEmpty())
      for (Map.Entry<String, String> entry : paramMap.entrySet()) {
        if (!g.b((String)entry.getKey())) {
          if (paramInt1 == 0) {
            paramOnEntityListener.onAddEntityCallback(new AddEntityResponse(paramInt2, 2, "column_key参数错误"));
          } else if (1 == paramInt1) {
            paramOnEntityListener.onUpdateEntityCallback(new UpdateEntityResponse(paramInt2, 2, "column_key参数错误"));
          } 
          return false;
        } 
        if (!TextUtils.isEmpty((CharSequence)entry.getValue()))
          try {
            paramTreeMap.put((String)entry.getKey(), URLEncoder.encode((String)entry.getValue(), "UTF-8"));
          } catch (Exception exception) {
            paramTreeMap.put((String)entry.getKey(), (String)entry.getValue());
          }  
      }  
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ac.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */