package com.reandroid.xml;

import com.reandroid.utils.ObjectsUtil;

/* loaded from: classes2.dex */
public interface Span {
    public static final String RAW_STYLE_TAG_ATTRIBUTE = ObjectsUtil.m174of("raw_style_tag_attribute");

    int getFirstChar();

    int getLastChar();

    String getSpanAttributes();

    int getSpanOrder();

    String getTagName();

    default StyleElement toElement() {
        StyleElement styleElement = new StyleElement();
        styleElement.setName(getTagName());
        String spanAttributes = getSpanAttributes();
        if (spanAttributes != null) {
            new SpanAttributesDecoder(styleElement, spanAttributes).decode();
        }
        return styleElement;
    }

    static String splitTagName(String str) {
        if (str == null) {
            return null;
        }
        int indexOf = str.indexOf(59);
        if (indexOf < 0) {
            indexOf = str.indexOf(32);
        }
        return indexOf < 0 ? str : str.substring(0, indexOf);
    }

    static String splitAttribute(String str) {
        if (str == null || str.length() == 0) {
            return null;
        }
        if (str.charAt(0) == ' ') {
            str = str.trim();
        }
        int indexOf = str.indexOf(59);
        int indexOf2 = str.indexOf(32);
        if (indexOf < 0 || (indexOf2 >= 0 && indexOf2 < indexOf)) {
            indexOf = indexOf2;
        }
        if (indexOf < 0) {
            return null;
        }
        String substring = str.substring(indexOf + 1);
        if (substring.length() == 0) {
            return null;
        }
        return substring;
    }
}
