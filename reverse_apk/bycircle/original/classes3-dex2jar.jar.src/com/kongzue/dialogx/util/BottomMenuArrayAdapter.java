package com.kongzue.dialogx.util;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.Space;
import android.widget.TextView;
import com.kongzue.dialogx.dialogs.BottomMenu;
import java.util.List;

public class BottomMenuArrayAdapter extends BaseAdapter {
  private BottomMenu bottomMenu;
  
  public Context context;
  
  TextInfo defaultMenuTextInfo;
  
  public List<CharSequence> objects;
  
  public BottomMenuArrayAdapter(BottomMenu paramBottomMenu, Context paramContext, List<CharSequence> paramList) {
    this.objects = paramList;
    this.context = paramContext;
    this.bottomMenu = paramBottomMenu;
  }
  
  private int px2dip(float paramFloat) {
    return (int)(paramFloat / (this.context.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public int getCount() {
    return this.objects.size();
  }
  
  public CharSequence getItem(int paramInt) {
    return this.objects.get(paramInt);
  }
  
  public long getItemId(int paramInt) {
    return paramInt;
  }
  
  public View getView(int paramInt, View paramView, ViewGroup paramViewGroup) {
    // Byte code:
    //   0: iconst_1
    //   1: istore #6
    //   3: aload_2
    //   4: ifnonnull -> 231
    //   7: new com/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder
    //   10: dup
    //   11: aload_0
    //   12: invokespecial <init> : (Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;)V
    //   15: astore_2
    //   16: aload_0
    //   17: getfield context : Landroid/content/Context;
    //   20: invokestatic from : (Landroid/content/Context;)Landroid/view/LayoutInflater;
    //   23: astore_3
    //   24: getstatic com/kongzue/dialogx/R$layout.item_dialogx_material_bottom_menu_normal_text : I
    //   27: istore #4
    //   29: aload_0
    //   30: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   33: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   36: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   39: ifnull -> 159
    //   42: aload_0
    //   43: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   46: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   49: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   52: aload_0
    //   53: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   56: invokevirtual isLightTheme : ()Z
    //   59: iload_1
    //   60: aload_0
    //   61: invokevirtual getCount : ()I
    //   64: iconst_0
    //   65: invokevirtual overrideMenuItemLayout : (ZIIZ)I
    //   68: istore #5
    //   70: iload #5
    //   72: ifne -> 83
    //   75: getstatic com/kongzue/dialogx/R$layout.item_dialogx_material_bottom_menu_normal_text : I
    //   78: istore #4
    //   80: goto -> 159
    //   83: aload_0
    //   84: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   87: invokevirtual getTitle : ()Ljava/lang/CharSequence;
    //   90: invokestatic isNull : (Ljava/lang/CharSequence;)Z
    //   93: ifeq -> 123
    //   96: aload_0
    //   97: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   100: invokevirtual getMessage : ()Ljava/lang/CharSequence;
    //   103: invokestatic isNull : (Ljava/lang/CharSequence;)Z
    //   106: ifeq -> 123
    //   109: iload #5
    //   111: istore #4
    //   113: aload_0
    //   114: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   117: invokevirtual getCustomView : ()Landroid/view/View;
    //   120: ifnull -> 159
    //   123: iload #5
    //   125: istore #4
    //   127: iload_1
    //   128: ifne -> 159
    //   131: aload_0
    //   132: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   135: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   138: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   141: aload_0
    //   142: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   145: invokevirtual isLightTheme : ()Z
    //   148: iload_1
    //   149: aload_0
    //   150: invokevirtual getCount : ()I
    //   153: iconst_1
    //   154: invokevirtual overrideMenuItemLayout : (ZIIZ)I
    //   157: istore #4
    //   159: aload_3
    //   160: iload #4
    //   162: aconst_null
    //   163: invokevirtual inflate : (ILandroid/view/ViewGroup;)Landroid/view/View;
    //   166: astore_3
    //   167: aload_2
    //   168: aload_3
    //   169: getstatic com/kongzue/dialogx/R$id.img_dialogx_menu_icon : I
    //   172: invokevirtual findViewById : (I)Landroid/view/View;
    //   175: checkcast android/widget/ImageView
    //   178: putfield imgDialogxMenuIcon : Landroid/widget/ImageView;
    //   181: aload_2
    //   182: aload_3
    //   183: getstatic com/kongzue/dialogx/R$id.img_dialogx_menu_selection : I
    //   186: invokevirtual findViewById : (I)Landroid/view/View;
    //   189: checkcast android/widget/ImageView
    //   192: putfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   195: aload_2
    //   196: aload_3
    //   197: getstatic com/kongzue/dialogx/R$id.txt_dialogx_menu_text : I
    //   200: invokevirtual findViewById : (I)Landroid/view/View;
    //   203: checkcast android/widget/TextView
    //   206: putfield txtDialogxMenuText : Landroid/widget/TextView;
    //   209: aload_2
    //   210: aload_3
    //   211: getstatic com/kongzue/dialogx/R$id.space_dialogx_right_padding : I
    //   214: invokevirtual findViewById : (I)Landroid/view/View;
    //   217: checkcast android/widget/Space
    //   220: putfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   223: aload_3
    //   224: aload_2
    //   225: invokevirtual setTag : (Ljava/lang/Object;)V
    //   228: goto -> 245
    //   231: aload_2
    //   232: invokevirtual getTag : ()Ljava/lang/Object;
    //   235: checkcast com/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder
    //   238: astore #7
    //   240: aload_2
    //   241: astore_3
    //   242: aload #7
    //   244: astore_2
    //   245: aload_0
    //   246: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   249: invokevirtual getSelectMode : ()Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    //   252: getstatic com/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE.SINGLE : Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    //   255: if_acmpne -> 383
    //   258: aload_2
    //   259: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   262: ifnull -> 536
    //   265: aload_0
    //   266: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   269: invokevirtual getSelection : ()I
    //   272: iload_1
    //   273: if_icmpne -> 324
    //   276: aload_2
    //   277: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   280: iconst_0
    //   281: invokevirtual setVisibility : (I)V
    //   284: aload_0
    //   285: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   288: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   291: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   294: aload_0
    //   295: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   298: invokevirtual isLightTheme : ()Z
    //   301: iconst_1
    //   302: invokevirtual overrideSelectionImage : (ZZ)I
    //   305: istore #4
    //   307: iload #4
    //   309: ifeq -> 536
    //   312: aload_2
    //   313: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   316: iload #4
    //   318: invokevirtual setImageResource : (I)V
    //   321: goto -> 536
    //   324: aload_0
    //   325: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   328: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   331: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   334: aload_0
    //   335: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   338: invokevirtual isLightTheme : ()Z
    //   341: iconst_0
    //   342: invokevirtual overrideSelectionImage : (ZZ)I
    //   345: istore #4
    //   347: iload #4
    //   349: ifeq -> 372
    //   352: aload_2
    //   353: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   356: iconst_0
    //   357: invokevirtual setVisibility : (I)V
    //   360: aload_2
    //   361: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   364: iload #4
    //   366: invokevirtual setImageResource : (I)V
    //   369: goto -> 536
    //   372: aload_2
    //   373: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   376: iconst_4
    //   377: invokevirtual setVisibility : (I)V
    //   380: goto -> 536
    //   383: aload_0
    //   384: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   387: invokevirtual getSelectMode : ()Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    //   390: getstatic com/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE.MULTIPLE : Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    //   393: if_acmpne -> 527
    //   396: aload_2
    //   397: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   400: ifnull -> 536
    //   403: aload_0
    //   404: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   407: invokevirtual getSelectionList : ()Ljava/util/ArrayList;
    //   410: iload_1
    //   411: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   414: invokevirtual contains : (Ljava/lang/Object;)Z
    //   417: ifeq -> 468
    //   420: aload_2
    //   421: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   424: iconst_0
    //   425: invokevirtual setVisibility : (I)V
    //   428: aload_0
    //   429: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   432: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   435: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   438: aload_0
    //   439: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   442: invokevirtual isLightTheme : ()Z
    //   445: iconst_1
    //   446: invokevirtual overrideMultiSelectionImage : (ZZ)I
    //   449: istore #4
    //   451: iload #4
    //   453: ifeq -> 536
    //   456: aload_2
    //   457: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   460: iload #4
    //   462: invokevirtual setImageResource : (I)V
    //   465: goto -> 536
    //   468: aload_0
    //   469: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   472: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   475: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   478: aload_0
    //   479: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   482: invokevirtual isLightTheme : ()Z
    //   485: iconst_0
    //   486: invokevirtual overrideMultiSelectionImage : (ZZ)I
    //   489: istore #4
    //   491: iload #4
    //   493: ifeq -> 516
    //   496: aload_2
    //   497: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   500: iconst_0
    //   501: invokevirtual setVisibility : (I)V
    //   504: aload_2
    //   505: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   508: iload #4
    //   510: invokevirtual setImageResource : (I)V
    //   513: goto -> 536
    //   516: aload_2
    //   517: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   520: iconst_4
    //   521: invokevirtual setVisibility : (I)V
    //   524: goto -> 536
    //   527: aload_2
    //   528: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   531: bipush #8
    //   533: invokevirtual setVisibility : (I)V
    //   536: aload_0
    //   537: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   540: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   543: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   546: ifnull -> 574
    //   549: aload_0
    //   550: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   553: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   556: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   559: aload_0
    //   560: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   563: invokevirtual isLightTheme : ()Z
    //   566: invokevirtual overrideSelectionMenuBackgroundColor : (Z)I
    //   569: istore #4
    //   571: goto -> 577
    //   574: iconst_0
    //   575: istore #4
    //   577: aload_0
    //   578: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   581: invokevirtual getSelection : ()I
    //   584: iload_1
    //   585: if_icmpne -> 612
    //   588: iload #4
    //   590: ifeq -> 612
    //   593: aload_3
    //   594: aload_0
    //   595: getfield context : Landroid/content/Context;
    //   598: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   601: iload #4
    //   603: invokevirtual getColor : (I)I
    //   606: invokestatic valueOf : (I)Landroid/content/res/ColorStateList;
    //   609: invokevirtual setBackgroundTintList : (Landroid/content/res/ColorStateList;)V
    //   612: aload_0
    //   613: getfield objects : Ljava/util/List;
    //   616: iload_1
    //   617: invokeinterface get : (I)Ljava/lang/Object;
    //   622: checkcast java/lang/CharSequence
    //   625: astore #7
    //   627: aload_0
    //   628: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   631: invokevirtual isLightTheme : ()Z
    //   634: ifeq -> 645
    //   637: getstatic com/kongzue/dialogx/R$color.black90 : I
    //   640: istore #4
    //   642: goto -> 650
    //   645: getstatic com/kongzue/dialogx/R$color.white90 : I
    //   648: istore #4
    //   650: iload #4
    //   652: istore #5
    //   654: aload_0
    //   655: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   658: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   661: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   664: ifnull -> 716
    //   667: iload #4
    //   669: istore #5
    //   671: aload_0
    //   672: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   675: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   678: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   681: aload_0
    //   682: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   685: invokevirtual isLightTheme : ()Z
    //   688: invokevirtual overrideMenuTextColor : (Z)I
    //   691: ifeq -> 716
    //   694: aload_0
    //   695: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   698: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   701: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   704: aload_0
    //   705: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   708: invokevirtual isLightTheme : ()Z
    //   711: invokevirtual overrideMenuTextColor : (Z)I
    //   714: istore #5
    //   716: aload #7
    //   718: ifnull -> 1206
    //   721: aload_0
    //   722: getfield defaultMenuTextInfo : Lcom/kongzue/dialogx/util/TextInfo;
    //   725: ifnonnull -> 827
    //   728: new com/kongzue/dialogx/util/TextInfo
    //   731: dup
    //   732: invokespecial <init> : ()V
    //   735: astore #8
    //   737: aload_2
    //   738: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   741: invokevirtual getEllipsize : ()Landroid/text/TextUtils$TruncateAt;
    //   744: getstatic android/text/TextUtils$TruncateAt.END : Landroid/text/TextUtils$TruncateAt;
    //   747: if_acmpne -> 753
    //   750: goto -> 756
    //   753: iconst_0
    //   754: istore #6
    //   756: aload_0
    //   757: aload #8
    //   759: iload #6
    //   761: invokevirtual setShowEllipsis : (Z)Lcom/kongzue/dialogx/util/TextInfo;
    //   764: aload_2
    //   765: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   768: invokevirtual getTextColors : ()Landroid/content/res/ColorStateList;
    //   771: invokevirtual getDefaultColor : ()I
    //   774: invokevirtual setFontColor : (I)Lcom/kongzue/dialogx/util/TextInfo;
    //   777: aload_2
    //   778: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   781: invokevirtual getPaint : ()Landroid/text/TextPaint;
    //   784: invokevirtual isFakeBoldText : ()Z
    //   787: invokevirtual setBold : (Z)Lcom/kongzue/dialogx/util/TextInfo;
    //   790: aload_0
    //   791: aload_2
    //   792: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   795: invokevirtual getTextSize : ()F
    //   798: invokespecial px2dip : (F)I
    //   801: invokevirtual setFontSize : (I)Lcom/kongzue/dialogx/util/TextInfo;
    //   804: aload_2
    //   805: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   808: invokevirtual getGravity : ()I
    //   811: invokevirtual setGravity : (I)Lcom/kongzue/dialogx/util/TextInfo;
    //   814: aload_2
    //   815: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   818: invokevirtual getMaxLines : ()I
    //   821: invokevirtual setMaxLines : (I)Lcom/kongzue/dialogx/util/TextInfo;
    //   824: putfield defaultMenuTextInfo : Lcom/kongzue/dialogx/util/TextInfo;
    //   827: aload_2
    //   828: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   831: aload #7
    //   833: invokevirtual setText : (Ljava/lang/CharSequence;)V
    //   836: aload_2
    //   837: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   840: aload_0
    //   841: getfield context : Landroid/content/Context;
    //   844: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   847: iload #5
    //   849: invokevirtual getColor : (I)I
    //   852: invokevirtual setTextColor : (I)V
    //   855: aload_0
    //   856: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   859: invokevirtual getMenuItemTextInfoInterceptor : ()Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
    //   862: ifnull -> 945
    //   865: aload_0
    //   866: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   869: invokevirtual getMenuItemTextInfoInterceptor : ()Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
    //   872: aload_0
    //   873: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   876: iload_1
    //   877: aload #7
    //   879: invokevirtual toString : ()Ljava/lang/String;
    //   882: invokevirtual menuItemTextInfo : (Lcom/kongzue/dialogx/interfaces/BaseDialog;ILjava/lang/String;)Lcom/kongzue/dialogx/util/TextInfo;
    //   885: astore #8
    //   887: aload #8
    //   889: ifnull -> 904
    //   892: aload_2
    //   893: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   896: aload #8
    //   898: invokestatic useTextInfo : (Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    //   901: goto -> 969
    //   904: aload_0
    //   905: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   908: invokevirtual getMenuTextInfo : ()Lcom/kongzue/dialogx/util/TextInfo;
    //   911: ifnull -> 931
    //   914: aload_2
    //   915: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   918: aload_0
    //   919: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   922: invokevirtual getMenuTextInfo : ()Lcom/kongzue/dialogx/util/TextInfo;
    //   925: invokestatic useTextInfo : (Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    //   928: goto -> 969
    //   931: aload_2
    //   932: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   935: aload_0
    //   936: getfield defaultMenuTextInfo : Lcom/kongzue/dialogx/util/TextInfo;
    //   939: invokestatic useTextInfo : (Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    //   942: goto -> 969
    //   945: aload_0
    //   946: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   949: invokevirtual getMenuTextInfo : ()Lcom/kongzue/dialogx/util/TextInfo;
    //   952: ifnull -> 969
    //   955: aload_2
    //   956: getfield txtDialogxMenuText : Landroid/widget/TextView;
    //   959: aload_0
    //   960: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   963: invokevirtual getMenuTextInfo : ()Lcom/kongzue/dialogx/util/TextInfo;
    //   966: invokestatic useTextInfo : (Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    //   969: aload_2
    //   970: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   973: ifnull -> 1045
    //   976: aload_0
    //   977: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   980: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   983: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   986: ifnull -> 1037
    //   989: aload_0
    //   990: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   993: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   996: invokevirtual overrideBottomDialogRes : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    //   999: aload_0
    //   1000: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   1003: invokevirtual isLightTheme : ()Z
    //   1006: invokevirtual selectionImageTint : (Z)Z
    //   1009: ifeq -> 1037
    //   1012: aload_2
    //   1013: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   1016: aload_0
    //   1017: getfield context : Landroid/content/Context;
    //   1020: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   1023: iload #5
    //   1025: invokevirtual getColor : (I)I
    //   1028: invokestatic valueOf : (I)Landroid/content/res/ColorStateList;
    //   1031: invokevirtual setImageTintList : (Landroid/content/res/ColorStateList;)V
    //   1034: goto -> 1045
    //   1037: aload_2
    //   1038: getfield imgDialogxMenuSelection : Landroid/widget/ImageView;
    //   1041: aconst_null
    //   1042: invokevirtual setImageTintList : (Landroid/content/res/ColorStateList;)V
    //   1045: aload_0
    //   1046: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   1049: invokevirtual getOnIconChangeCallBack : ()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    //   1052: ifnull -> 1181
    //   1055: aload_0
    //   1056: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   1059: invokevirtual getOnIconChangeCallBack : ()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    //   1062: aload_0
    //   1063: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   1066: iload_1
    //   1067: aload #7
    //   1069: invokevirtual toString : ()Ljava/lang/String;
    //   1072: invokevirtual getIcon : (Lcom/kongzue/dialogx/interfaces/BaseDialog;ILjava/lang/String;)I
    //   1075: istore_1
    //   1076: aload_0
    //   1077: getfield bottomMenu : Lcom/kongzue/dialogx/dialogs/BottomMenu;
    //   1080: invokevirtual getOnIconChangeCallBack : ()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    //   1083: invokevirtual isAutoTintIconInLightOrDarkMode : ()Z
    //   1086: istore #6
    //   1088: iload_1
    //   1089: ifeq -> 1153
    //   1092: aload_2
    //   1093: getfield imgDialogxMenuIcon : Landroid/widget/ImageView;
    //   1096: iconst_0
    //   1097: invokevirtual setVisibility : (I)V
    //   1100: aload_2
    //   1101: getfield imgDialogxMenuIcon : Landroid/widget/ImageView;
    //   1104: iload_1
    //   1105: invokevirtual setImageResource : (I)V
    //   1108: aload_2
    //   1109: getfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   1112: ifnull -> 1123
    //   1115: aload_2
    //   1116: getfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   1119: iconst_0
    //   1120: invokevirtual setVisibility : (I)V
    //   1123: iload #6
    //   1125: ifeq -> 1206
    //   1128: aload_2
    //   1129: getfield imgDialogxMenuIcon : Landroid/widget/ImageView;
    //   1132: aload_0
    //   1133: getfield context : Landroid/content/Context;
    //   1136: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   1139: iload #5
    //   1141: invokevirtual getColor : (I)I
    //   1144: invokestatic valueOf : (I)Landroid/content/res/ColorStateList;
    //   1147: invokevirtual setImageTintList : (Landroid/content/res/ColorStateList;)V
    //   1150: goto -> 1206
    //   1153: aload_2
    //   1154: getfield imgDialogxMenuIcon : Landroid/widget/ImageView;
    //   1157: bipush #8
    //   1159: invokevirtual setVisibility : (I)V
    //   1162: aload_2
    //   1163: getfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   1166: ifnull -> 1206
    //   1169: aload_2
    //   1170: getfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   1173: bipush #8
    //   1175: invokevirtual setVisibility : (I)V
    //   1178: goto -> 1206
    //   1181: aload_2
    //   1182: getfield imgDialogxMenuIcon : Landroid/widget/ImageView;
    //   1185: bipush #8
    //   1187: invokevirtual setVisibility : (I)V
    //   1190: aload_2
    //   1191: getfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   1194: ifnull -> 1206
    //   1197: aload_2
    //   1198: getfield spaceDialogxRightPadding : Landroid/widget/Space;
    //   1201: bipush #8
    //   1203: invokevirtual setVisibility : (I)V
    //   1206: aload_3
    //   1207: areturn
  }
  
  class ViewHolder {
    ImageView imgDialogxMenuIcon;
    
    ImageView imgDialogxMenuSelection;
    
    Space spaceDialogxRightPadding;
    
    final BottomMenuArrayAdapter this$0;
    
    TextView txtDialogxMenuText;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\BottomMenuArrayAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */