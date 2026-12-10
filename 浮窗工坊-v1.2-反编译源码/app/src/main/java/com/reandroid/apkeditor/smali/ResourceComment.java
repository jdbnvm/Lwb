package com.reandroid.apkeditor.smali;

import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResValue;
import com.reandroid.arsc.value.ValueType;
import java.util.HashMap;
import java.util.Map;
import org.p017jf.baksmali.CommentProvider;

/* loaded from: classes2.dex */
public class ResourceComment extends CommentProvider {
    private final Map<Integer, String> mCommentCache = new HashMap();
    private final PackageBlock packageBlock;
    private final TableBlock tableBlock;

    public ResourceComment(TableBlock tableBlock) {
        this.tableBlock = tableBlock;
        this.packageBlock = tableBlock.pickOne();
    }

    @Override // org.p017jf.baksmali.CommentProvider
    public String getComment(int i) {
        if (!PackageBlock.isResourceId(i)) {
            return null;
        }
        synchronized (this) {
            String str = this.mCommentCache.get(Integer.valueOf(i));
            if (str != null) {
                return str;
            }
            String buildComment = buildComment(i);
            if (buildComment != null) {
                this.mCommentCache.put(Integer.valueOf(i), buildComment);
            }
            return buildComment;
        }
    }

    private String buildComment(int i) {
        ResValue resValue;
        String decodeValue;
        ResourceEntry resource = this.tableBlock.getResource(i);
        if (resource == null || !resource.isDeclared()) {
            return null;
        }
        String buildReference = resource.buildReference(this.packageBlock, ValueType.REFERENCE);
        if (resource.getPackageBlock().getTableBlock() == this.tableBlock && !"id".equals(resource.getType())) {
            Entry entry = resource.get("-en");
            if (entry == null || !entry.isScalar()) {
                entry = resource.get();
            }
            if (entry != null && (resValue = entry.getResValue()) != null && (decodeValue = resValue.decodeValue()) != null) {
                if (decodeValue.length() > 100) {
                    decodeValue = decodeValue.substring(0, 100) + " ...";
                }
                return buildReference + " '" + escapeNewLines(decodeValue) + "'";
            }
        }
        return buildReference;
    }

    private String escapeNewLines(String str) {
        int length = str.length();
        StringBuilder sb = null;
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            char c = charAt == '\n' ? 'n' : charAt == '\r' ? 'r' : charAt == '\t' ? 't' : charAt;
            if (c != charAt) {
                if (sb == null) {
                    sb = new StringBuilder(length + 2);
                    sb.append((CharSequence) str, 0, i);
                }
                sb.append('\\');
                sb.append(c);
            } else if (sb != null) {
                sb.append(charAt);
            }
        }
        return sb != null ? sb.toString() : str;
    }
}
