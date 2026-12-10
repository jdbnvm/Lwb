package org.antlr.stringtemplate.language;

import androidx.core.os.EnvironmentCompat;
import java.util.LinkedHashMap;
import org.antlr.stringtemplate.StringTemplate;

/* loaded from: classes3.dex */
public class FormalArgument {
    public static final int ONE_OR_MORE = 8;
    public static final int OPTIONAL = 1;
    public static final int REQUIRED = 2;
    public static final int ZERO_OR_MORE = 4;
    public StringTemplate defaultValueST;
    public String name;
    public static final String[] suffixes = {null, "?", "", null, "*", null, null, null, "+"};
    public static final LinkedHashMap UNKNOWN = new LinkedHashMap();

    public FormalArgument(String str) {
        this.name = str;
    }

    public FormalArgument(String str, StringTemplate stringTemplate) {
        this.name = str;
        this.defaultValueST = stringTemplate;
    }

    public static String getCardinalityName(int i) {
        if (i == 1) {
            return "optional";
        }
        if (i == 2) {
            return "exactly one";
        }
        if (i == 4) {
            return "zero-or-more";
        }
        if (i == 8) {
            return "one-or-more";
        }
        return EnvironmentCompat.MEDIA_UNKNOWN;
    }

    public boolean equals(Object obj) {
        if (obj == null || !(obj instanceof FormalArgument)) {
            return false;
        }
        FormalArgument formalArgument = (FormalArgument) obj;
        if (!this.name.equals(formalArgument.name)) {
            return false;
        }
        StringTemplate stringTemplate = this.defaultValueST;
        return (stringTemplate == null || formalArgument.defaultValueST != null) && (stringTemplate != null || formalArgument.defaultValueST == null);
    }

    public String toString() {
        StringTemplate stringTemplate = this.defaultValueST;
        String str = this.name;
        return stringTemplate != null ? new StringBuffer().append(str).append("=").append(this.defaultValueST).toString() : str;
    }
}
