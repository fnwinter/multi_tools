package com.ltwoo.estep.api;

import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.UploadBean;
import com.ltwoo.estep.base.UploadMultipleFileBean;
import com.ltwoo.estep.module.app_update.AppVersionInfoBean;
import com.ltwoo.estep.module.bicycle.BicycleDetailBean;
import com.ltwoo.estep.module.bicycle.BicycleListBean;
import com.ltwoo.estep.module.community.MyEquipmentBean;
import com.ltwoo.estep.module.community.post_list.CommentListBean;
import com.ltwoo.estep.module.community.post_list.DynamicDetailBean;
import com.ltwoo.estep.module.community.post_list.DynamicDraftBean;
import com.ltwoo.estep.module.community.post_list.PostsListIndexBean;
import com.ltwoo.estep.module.device.DeviceListBean;
import com.ltwoo.estep.module.device.detail_2202.SoftRollTwoVersionBean;
import com.ltwoo.estep.module.device.detail_2501.manage.forceUpgradeDeviceTypeListBean;
import com.ltwoo.estep.module.device.detail_2601.add_device_info.DerailleurBrandCateBean;
import com.ltwoo.estep.module.device.detail_2601.add_device_info.DerailleurBrandList;
import com.ltwoo.estep.module.device.detail_2601.add_device_info.DerailleurModelBean;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.module.device.find_device.DeviceIdBean;
import com.ltwoo.estep.module.login.LoginBean;
import com.ltwoo.estep.module.main.GearDataListBean;
import com.ltwoo.estep.module.main.SysTimeBean;
import com.ltwoo.estep.module.mine.device.DeviceDetailBean;
import com.ltwoo.estep.module.mine.device.MyDeviceBean;
import com.ltwoo.estep.module.mine.feedback.FeedbackListBean;
import com.ltwoo.estep.module.mine.help.AllProductCateListBean;
import com.ltwoo.estep.module.mine.help.FaqSearchListBean;
import com.ltwoo.estep.module.mine.help.ListByCategoryBean;
import com.ltwoo.estep.module.mine.info.MyInfoBean;
import com.ltwoo.estep.module.mine.setting.SentObtainBean;
import com.ltwoo.estep.module.mine.verify_device.AntiCounterfeitInfoBean;
import com.ltwoo.estep.module.product.CategoriesByConditionBean;
import com.ltwoo.estep.module.product.ProductDetailBean;
import com.ltwoo.estep.module.product.ProductIndexBean;
import com.ltwoo.estep.module.product.ProductsListBean;
import io.reactivex.rxjava3.core.Observable;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import okhttp3.MultipartBody;
import retrofit2.http.FieldMap;
import retrofit2.http.FormUrlEncoded;
import retrofit2.http.Multipart;
import retrofit2.http.POST;
import retrofit2.http.Part;

@Metadata(d1 = {"\000\002\n\002\030\002\n\002\020\000\n\000\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\020\016\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020 \n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\003\bf\030\0002\0020\001J4\020\002\032\b\022\004\022\0020\0040\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\t\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\013\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\f\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\r\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\016\032\b\022\004\022\0020\0170\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\020\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\021\032\b\022\004\022\0020\0220\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\023\032\b\022\004\022\0020\0240\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\025\032\b\022\004\022\0020\0260\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J\036\020\027\032\b\022\004\022\0020\0300\0032\016\b\001\020\031\032\b\022\004\022\0020\0330\032H'J4\020\034\032\b\022\004\022\0020\0350\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\036\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020\037\032\b\022\004\022\0020 0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020!\032\b\022\004\022\0020\"0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020#\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020$\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020%\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020&\032\b\022\004\022\0020'0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020(\032\b\022\004\022\0020'0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020)\032\b\022\004\022\0020*0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020+\032\b\022\004\022\0020'0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020,\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020-\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020.\032\b\022\004\022\0020/0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\0200\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\0201\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\0202\032\b\022\004\022\002030\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\0204\032\b\022\004\022\002050\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\0206\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J\036\0207\032\b\022\004\022\002080\0032\016\b\001\020\031\032\b\022\004\022\0020\0330\032H'J4\0209\032\b\022\004\022\0020:0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020;\032\b\022\004\022\0020<0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020=\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020>\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020?\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020@\032\b\022\004\022\0020A0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020B\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020C\032\b\022\004\022\0020D0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020E\032\b\022\004\022\0020*0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020F\032\b\022\004\022\0020G0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020H\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020I\032\b\022\004\022\0020J0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020K\032\b\022\004\022\0020L0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020M\032\b\022\004\022\0020N0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020O\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020P\032\b\022\004\022\0020Q0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020R\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020S\032\b\022\004\022\0020T0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020U\032\b\022\004\022\0020V0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020W\032\b\022\004\022\0020X0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020Y\032\b\022\004\022\0020Z0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020[\032\b\022\004\022\0020\\0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020]\032\b\022\004\022\0020^0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020_\032\b\022\004\022\0020`0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020a\032\b\022\004\022\0020b0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020c\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020d\032\b\022\004\022\0020e0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020f\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020g\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020h\032\b\022\004\022\0020i0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020j\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'J4\020k\032\b\022\004\022\0020\n0\0032$\b\001\020\005\032\036\022\004\022\0020\007\022\004\022\0020\0070\006j\016\022\004\022\0020\007\022\004\022\0020\007`\bH'¨\006l"}, d2 = {"Lcom/ltwoo/estep/api/ApiService;", "", "login", "Lio/reactivex/rxjava3/core/Observable;", "Lcom/ltwoo/estep/module/login/LoginBean;", "map", "Ljava/util/HashMap;", "", "Lkotlin/collections/HashMap;", "setPassword", "Lcom/ltwoo/estep/base/BaseBean;", "customEquipmentName", "resetPassword", "captcha", "sendSMS", "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;", "smsCheck", "getDerailleurBrandList", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;", "getDerailleurBrandCateList", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;", "getDerailleurModelList", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurModelBean;", "upload", "Lcom/ltwoo/estep/base/UploadBean;", "list", "", "Lokhttp3/MultipartBody$Part;", "getUserInfo", "Lcom/ltwoo/estep/module/mine/info/MyInfoBean;", "updateUserInfo", "getEquipmentList", "Lcom/ltwoo/estep/module/device/DeviceListBean;", "getDeviceId", "Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;", "addEquipment", "relieveEquipment", "batchRelieveEquipment", "getSoftRollVersion", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "getShifterVersion", "getSoftRollTwoVersion", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "getFrontDerailleurVersion", "updateEquipmentVersion", "isBindingEquipment", "getAppVersionInfo", "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;", "userCancellation", "userLogout", "getGearDataList", "Lcom/ltwoo/estep/module/main/GearDataListBean;", "getSysTime", "Lcom/ltwoo/estep/module/main/SysTimeBean;", "feedback", "multipleUploads", "Lcom/ltwoo/estep/base/UploadMultipleFileBean;", "feedbackList", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;", "getMyEquipmentList", "Lcom/ltwoo/estep/module/mine/device/MyDeviceBean;", "updateEquipment", "saveEquipmentData", "updatePassword", "getEquipmentDetails", "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;", "sendMail", "forceUpgradeDeviceTypes", "Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;", "getForceUpgradeVersion", "getAntiCounterfeitInfo", "Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;", "activateEquipment", "listAllProductCategory", "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean;", "listByCategory", "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean;", "faqSearch", "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean;", "releaseDynamic", "getDynamicDraft", "Lcom/ltwoo/estep/module/community/post_list/DynamicDraftBean;", "liked", "getDynamicDetails", "Lcom/ltwoo/estep/module/community/post_list/DynamicDetailBean;", "getMyEquipment", "Lcom/ltwoo/estep/module/community/MyEquipmentBean;", "postsListIndex", "Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;", "getCommentList", "Lcom/ltwoo/estep/module/community/post_list/CommentListBean;", "productIndex", "Lcom/ltwoo/estep/module/product/ProductIndexBean;", "getProductDetail", "Lcom/ltwoo/estep/module/product/ProductDetailBean;", "getCategoriesByCondition", "Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;", "getProductList", "Lcom/ltwoo/estep/module/product/ProductsListBean;", "addBicycleTag", "listBicycleTag", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;", "batchMoveEquipment", "deleteBicycleTag", "getBicycleTagById", "Lcom/ltwoo/estep/module/bicycle/BicycleDetailBean;", "updateBicycleTag", "removeEquipment", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public interface ApiService {
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/activateEquipment")
  Observable<BaseBean> activateEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/addBicycleTag")
  Observable<BaseBean> addBicycleTag(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v2/addEquipment")
  Observable<BaseBean> addEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/batchMoveEquipment")
  Observable<BaseBean> batchMoveEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/batchRelieveEquipment")
  Observable<BaseBean> batchRelieveEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("loginregister/userlogin/v2/captcha")
  Observable<BaseBean> captcha(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/customEquipmentName")
  Observable<BaseBean> customEquipmentName(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/deleteBicycleTag")
  Observable<BaseBean> deleteBicycleTag(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("tutorial/faq/search")
  Observable<FaqSearchListBean> faqSearch(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/opinionfeedback/v1/submit")
  Observable<BaseBean> feedback(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/opinionfeedback/v1/getList")
  Observable<FeedbackListBean> feedbackList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v2/forceUpgradeDeviceTypes")
  Observable<forceUpgradeDeviceTypeListBean> forceUpgradeDeviceTypes(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/getAntiCounterfeitInfo")
  Observable<AntiCounterfeitInfoBean> getAntiCounterfeitInfo(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v1/getAppVersionInfo")
  Observable<AppVersionInfoBean> getAppVersionInfo(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/getBicycleTagById")
  Observable<BicycleDetailBean> getBicycleTagById(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("pr/product/category/v1/getCategoriesByCondition")
  Observable<CategoriesByConditionBean> getCategoriesByCondition(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("comment/operation/v1/getCommentList")
  Observable<CommentListBean> getCommentList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/derailleur/v1/getDerailleurBrandCateList")
  Observable<DerailleurBrandCateBean> getDerailleurBrandCateList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/derailleur/v1/getDerailleurBrandList")
  Observable<DerailleurBrandList> getDerailleurBrandList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/derailleur/v1/getDerailleurModelList")
  Observable<DerailleurModelBean> getDerailleurModelList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/getDeviceId")
  Observable<DeviceIdBean> getDeviceId(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("dynamic/operation/v1/getDynamicDetails")
  Observable<DynamicDetailBean> getDynamicDetails(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("dynamic/operation/v1/getDynamicDraft")
  Observable<DynamicDraftBean> getDynamicDraft(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/getEquipmentDetails")
  Observable<DeviceDetailBean> getEquipmentDetails(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v2/getEquipmentList")
  Observable<DeviceListBean> getEquipmentList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v1/getForceUpgradeVersion")
  Observable<SoftRollTwoVersionBean> getForceUpgradeVersion(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v2/getFrontDerailleurVersion")
  Observable<DeviceCheckUpdateBean> getFrontDerailleurVersion(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/getGearDataList")
  Observable<GearDataListBean> getGearDataList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/getMyEquipment")
  Observable<MyEquipmentBean> getMyEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v2/getMyEquipmentList")
  Observable<MyDeviceBean> getMyEquipmentList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("pr/product/v2/getProductDetail")
  Observable<ProductDetailBean> getProductDetail(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("pr/product/v1/getProductList")
  Observable<ProductsListBean> getProductList(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v1/getShifterVersion")
  Observable<DeviceCheckUpdateBean> getShifterVersion(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v1/getSoftRollTwoVersion")
  Observable<SoftRollTwoVersionBean> getSoftRollTwoVersion(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/version/v1/getSoftRollVersion")
  Observable<DeviceCheckUpdateBean> getSoftRollVersion(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("common/service/getSysTime")
  Observable<SysTimeBean> getSysTime(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("user/operation/v1/getUserInfo")
  Observable<MyInfoBean> getUserInfo(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/isBindingEquipment")
  Observable<BaseBean> isBindingEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("dynamic/operation/v1/liked")
  Observable<BaseBean> liked(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("tutorial/listAllProductCategory")
  Observable<AllProductCateListBean> listAllProductCategory(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/listBicycleTag")
  Observable<BicycleListBean> listBicycleTag(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("tutorial/listByCategory")
  Observable<ListByCategoryBean> listByCategory(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("loginregister/userlogin/v2/login")
  Observable<LoginBean> login(@FieldMap HashMap<String, String> paramHashMap);
  
  @Multipart
  @POST("oss/service/v1/uploads")
  Observable<UploadMultipleFileBean> multipleUploads(@Part List<MultipartBody.Part> paramList);
  
  @FormUrlEncoded
  @POST("dynamic/operation/v1/index")
  Observable<PostsListIndexBean> postsListIndex(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("pr/product/category/v1/index")
  Observable<ProductIndexBean> productIndex(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("dynamic/operation/v1/releaseDynamic")
  Observable<BaseBean> releaseDynamic(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/relieveEquipment")
  Observable<BaseBean> relieveEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/removeEquipment")
  Observable<BaseBean> removeEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("loginregister/userlogin/v1/resetPassword")
  Observable<BaseBean> resetPassword(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/saveEquipmentData")
  Observable<BaseBean> saveEquipmentData(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("email/service/v1/sendMail")
  Observable<BaseBean> sendMail(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("sms/service/v1/sentObtainSmsNew")
  Observable<SentObtainBean> sendSMS(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("user/operation/v1/setPassword")
  Observable<BaseBean> setPassword(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("sms/service/v1/smsCheck")
  Observable<BaseBean> smsCheck(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/tag/updateBicycleTag")
  Observable<BaseBean> updateBicycleTag(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/updateEquipment")
  Observable<BaseBean> updateEquipment(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/updateEquipmentVersion")
  Observable<BaseBean> updateEquipmentVersion(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("bicycle/equipment/v1/updatePassword")
  Observable<BaseBean> updatePassword(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("user/operation/v1/updateUserInfo")
  Observable<BaseBean> updateUserInfo(@FieldMap HashMap<String, String> paramHashMap);
  
  @Multipart
  @POST("oss/service/v1/upload")
  Observable<UploadBean> upload(@Part List<MultipartBody.Part> paramList);
  
  @FormUrlEncoded
  @POST("user/operation/v1/userCancellation")
  Observable<BaseBean> userCancellation(@FieldMap HashMap<String, String> paramHashMap);
  
  @FormUrlEncoded
  @POST("user/operation/v1/outLogin")
  Observable<BaseBean> userLogout(@FieldMap HashMap<String, String> paramHashMap);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\ApiService.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */