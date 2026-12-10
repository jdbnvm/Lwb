package com.reandroid.dex.smali.formatters;

import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResConfig;
import com.reandroid.arsc.value.ResValue;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* loaded from: classes2.dex */
public interface ResourceIdComment extends SmaliComment {
    void writeComment(SmaliWriter smaliWriter, int i) throws IOException;

    /* renamed from: of */
    static ResourceIdComment m159of(PackageBlock packageBlock, Locale locale) {
        return new ResourceTableComment(packageBlock, locale);
    }

    /* renamed from: of */
    static ResourceIdComment m158of(PackageBlock packageBlock) {
        return new ResourceTableComment(packageBlock);
    }

    public static class ResourceTableComment implements ResourceIdComment {
        private final ResConfig localeConfig;
        private final Map<Integer, Object> mCachedComment;
        private final Object mNoComment;
        private final PackageBlock packageBlock;
        private final TableBlock tableBlock;

        public ResourceTableComment(PackageBlock packageBlock, Locale locale) {
            this.packageBlock = packageBlock;
            this.tableBlock = packageBlock.getTableBlock();
            locale = locale == null ? new Locale("en") : locale;
            ResConfig resConfig = new ResConfig();
            resConfig.setLanguage(locale.getLanguage());
            resConfig.setRegion(locale.getCountry());
            this.localeConfig = resConfig;
            this.mCachedComment = new HashMap();
            this.mNoComment = new Object();
        }

        public ResourceTableComment(PackageBlock packageBlock) {
            this(packageBlock, Locale.getDefault());
        }

        @Override // com.reandroid.dex.smali.formatters.ResourceIdComment
        public void writeComment(SmaliWriter smaliWriter, int i) {
            String comment;
            if (!PackageBlock.isResourceId(i) || (comment = getComment(i)) == null) {
                return;
            }
            smaliWriter.appendComment(comment);
        }

        private synchronized String getComment(int i) {
            Integer valueOf = Integer.valueOf(i);
            Map<Integer, Object> map = this.mCachedComment;
            Object obj = map.get(valueOf);
            if (obj == this.mNoComment) {
                return null;
            }
            if (obj != null) {
                return (String) obj;
            }
            String buildComment = buildComment(i);
            map.put(valueOf, buildComment == null ? this.mNoComment : buildComment);
            return buildComment;
        }

        private String buildComment(int i) {
            Entry matchingOrAny;
            ResValue resValue;
            String decodeValue;
            ResourceEntry resource = this.tableBlock.getResource(i);
            if (resource == null || !resource.isDeclared()) {
                return null;
            }
            String buildReference = resource.buildReference(this.packageBlock, ValueType.REFERENCE);
            if (!resource.isContext(this.tableBlock) || "id".equals(resource.getType()) || (matchingOrAny = resource.getMatchingOrAny(this.localeConfig)) == null || (resValue = matchingOrAny.getResValue()) == null || (decodeValue = resValue.decodeValue()) == null) {
                return buildReference;
            }
            if (decodeValue.length() > 100) {
                decodeValue = decodeValue.substring(0, 100) + " ...";
            }
            return buildReference + " '" + decodeValue + "'";
        }
    }
}
