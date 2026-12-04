//
//  AdjustUtil.java
//  Adjust SDK
//
//  Created by Uglješa Erceg (@ugi) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

package ti.adjust;

import java.util.Map;
import java.util.HashMap;
import org.appcelerator.kroll.KrollDict;
import org.appcelerator.kroll.KrollFunction;
import com.adjust.sdk.*;

public class AdjustUtil {
    // values coming from JavaScript

    public static boolean isFieldValid(Object field) {
        if (field == null) {
            return false;
        }
        String value = field.toString();
        return !value.isEmpty() && !value.equals("null") && !value.equals("undefined");
    }

    public static String getString(Map<String, Object> map, String key) {
        if (map == null || !map.containsKey(key)) {
            return null;
        }
        Object value = map.get(key);
        return isFieldValid(value) ? value.toString() : null;
    }

    public static Boolean getBoolean(Map<String, Object> map, String key) {
        String value = getString(map, key);
        if (value == null) {
            return null;
        }
        return Boolean.parseBoolean(value);
    }

    public static boolean isTrue(Map<String, Object> map, String key) {
        Boolean value = getBoolean(map, key);
        return value != null && value;
    }

    public static boolean isFalse(Map<String, Object> map, String key) {
        Boolean value = getBoolean(map, key);
        return value != null && !value;
    }

    public static Double getDouble(Map<String, Object> map, String key) {
        String value = getString(map, key);
        if (value == null) {
            return null;
        }
        try {
            return Double.parseDouble(value);
        } catch (NumberFormatException e) {
            return null;
        }
    }

    public static Long getLong(Map<String, Object> map, String key) {
        Double value = getDouble(map, key);
        return value != null ? value.longValue() : null;
    }

    public static Integer getInteger(Map<String, Object> map, String key) {
        Double value = getDouble(map, key);
        return value != null ? value.intValue() : null;
    }

    public static Object[] getArray(Map<String, Object> map, String key) {
        if (map == null || !map.containsKey(key)) {
            return null;
        }
        Object value = map.get(key);
        return value instanceof Object[] ? (Object[]) value : null;
    }

    @SuppressWarnings("unchecked")
    public static Map<String, Object> getMap(Map<String, Object> map, String key) {
        if (map == null || !map.containsKey(key)) {
            return null;
        }
        Object value = map.get(key);
        return value instanceof Map ? (Map<String, Object>) value : null;
    }

    public static KrollFunction getFunction(Map<String, Object> map, String key) {
        if (map == null || !map.containsKey(key)) {
            return null;
        }
        Object value = map.get(key);
        return value instanceof KrollFunction ? (KrollFunction) value : null;
    }

    // items of parameter lists, which keep their text as it is
    public static String toStringOrNull(Object value) {
        return value != null ? value.toString() : null;
    }

    // values going to JavaScript

    private static void addValueOrEmpty(Map<String, Object> map, String key, Object value) {
        map.put(key, value != null ? value.toString() : "");
    }

    public static KrollDict attributionToDict(AdjustAttribution attribution) {
        KrollDict dict = new KrollDict();
        addValueOrEmpty(dict, "trackerToken", attribution.trackerToken);
        addValueOrEmpty(dict, "trackerName", attribution.trackerName);
        addValueOrEmpty(dict, "network", attribution.network);
        addValueOrEmpty(dict, "campaign", attribution.campaign);
        addValueOrEmpty(dict, "adgroup", attribution.adgroup);
        addValueOrEmpty(dict, "creative", attribution.creative);
        addValueOrEmpty(dict, "clickLabel", attribution.clickLabel);
        addValueOrEmpty(dict, "costType", attribution.costType);
        addValueOrEmpty(dict, "costAmount",
            attribution.costAmount != null && !attribution.costAmount.isNaN() ? attribution.costAmount.toString() : null);
        addValueOrEmpty(dict, "costCurrency", attribution.costCurrency);
        addValueOrEmpty(dict, "fbInstallReferrer", attribution.fbInstallReferrer);
        addValueOrEmpty(dict, "jsonResponse", attribution.jsonResponse);
        return dict;
    }

    public static KrollDict eventSuccessToDict(AdjustEventSuccess event) {
        KrollDict dict = new KrollDict();
        addValueOrEmpty(dict, "message", event.message);
        addValueOrEmpty(dict, "timestamp", event.timestamp);
        addValueOrEmpty(dict, "adid", event.adid);
        addValueOrEmpty(dict, "eventToken", event.eventToken);
        addValueOrEmpty(dict, "callbackId", event.callbackId);
        addValueOrEmpty(dict, "jsonResponse", event.jsonResponse);
        return dict;
    }

    public static KrollDict eventFailureToDict(AdjustEventFailure event) {
        KrollDict dict = new KrollDict();
        addValueOrEmpty(dict, "message", event.message);
        addValueOrEmpty(dict, "timestamp", event.timestamp);
        addValueOrEmpty(dict, "adid", event.adid);
        addValueOrEmpty(dict, "eventToken", event.eventToken);
        addValueOrEmpty(dict, "callbackId", event.callbackId);
        addValueOrEmpty(dict, "willRetry", event.willRetry ? "true" : "false");
        addValueOrEmpty(dict, "jsonResponse", event.jsonResponse);
        return dict;
    }

    public static KrollDict sessionSuccessToDict(AdjustSessionSuccess session) {
        KrollDict dict = new KrollDict();
        addValueOrEmpty(dict, "message", session.message);
        addValueOrEmpty(dict, "timestamp", session.timestamp);
        addValueOrEmpty(dict, "adid", session.adid);
        addValueOrEmpty(dict, "jsonResponse", session.jsonResponse);
        return dict;
    }

    public static KrollDict sessionFailureToDict(AdjustSessionFailure session) {
        KrollDict dict = new KrollDict();
        addValueOrEmpty(dict, "message", session.message);
        addValueOrEmpty(dict, "timestamp", session.timestamp);
        addValueOrEmpty(dict, "adid", session.adid);
        addValueOrEmpty(dict, "willRetry", session.willRetry ? "true" : "false");
        addValueOrEmpty(dict, "jsonResponse", session.jsonResponse);
        return dict;
    }

    public static KrollDict verificationResultToDict(AdjustPurchaseVerificationResult result) {
        KrollDict dict = new KrollDict();
        if (result == null) {
            return dict;
        }
        addValueOrEmpty(dict, "code", String.valueOf(result.getCode()));
        addValueOrEmpty(dict, "verificationStatus", result.getVerificationStatus());
        addValueOrEmpty(dict, "message", result.getMessage());
        return dict;
    }

    public static KrollDict remoteTriggerToDict(AdjustRemoteTrigger remoteTrigger) {
        KrollDict dict = new KrollDict();
        dict.put("label", remoteTrigger != null && remoteTrigger.getLabel() != null ? remoteTrigger.getLabel() : "");
        dict.put("payloadJson", remoteTrigger != null && remoteTrigger.getPayload() != null ? remoteTrigger.getPayload().toString() : "{}");
        return dict;
    }

    public static KrollDict thirdPartySharingResultToDict(AdjustThirdPartySharingResult result) {
        KrollDict dict = new KrollDict();
        String settings = result != null ? result.getThirdPartySharingSettingsJson() : null;
        dict.put("thirdPartySharingSettingsJson", settings != null ? settings : "");
        return dict;
    }
}
