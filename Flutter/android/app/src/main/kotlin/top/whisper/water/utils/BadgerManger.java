package top.whisper.water.utils;

import android.content.Context;

import com.blankj.utilcode.util.RomUtils;

public class BadgerManger {

    public static void addBadgerNum(Context context, int num) {
        if (RomUtils.isHuawei()) {
            BadgerUtils.setHuaweiBadge(context, num);

        } else if (RomUtils.isVivo()) {
            BadgerUtils.setVivoBadge(context, num);

        } else if (RomUtils.isXiaomi() || RomUtils.isOppo()) {
            BadgerUtils.setNotificationBadge(context, num);

        } else if (RomUtils.isSamsung()) {
            BadgerUtils.setSamsungBadge(context, num);

        } else if (RomUtils.isLenovo()) {
            BadgerUtils.setZukBadge(context, num);

        } else if (RomUtils.isHtc()) {
            BadgerUtils.setHTCBadge(context, num);

        } else if (RomUtils.isSony()) {
            BadgerUtils.setSonyBadge(context, num);

        }
    }

    public static void badgerRemoveAll(Context context) {
        if (RomUtils.isHuawei()) {
            BadgerUtils.setHuaweiBadge(context, 0);

        } else if (RomUtils.isVivo()) {
            BadgerUtils.setVivoBadge(context, 0);

        } else if (RomUtils.isXiaomi() || RomUtils.isOppo()) {
            BadgerUtils.setNotificationBadge(context, 0);

        } else if (RomUtils.isSamsung()) {
            BadgerUtils.setSamsungBadge(context, 0);

        } else if (RomUtils.isLenovo()) {
            BadgerUtils.setZukBadge(context, 0);

        } else if (RomUtils.isHtc()) {
            BadgerUtils.setHTCBadge(context, 0);

        } else if (RomUtils.isSony()) {
            BadgerUtils.setSonyBadge(context, 0);

        }
    }

}