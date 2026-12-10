package com.reandroid.dex.smali;

import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.smali.formatters.ClassComment;
import com.reandroid.dex.smali.formatters.MethodComment;
import com.reandroid.dex.smali.formatters.ResourceIdComment;
import com.reandroid.utils.collection.ArrayCollection;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public class SmaliWriterSetting {
    private List<ClassComment> classCommentList;
    private List<MethodComment> methodCommentList;
    private ResourceIdComment resourceIdComment;
    private boolean sequentialLabel = true;
    private boolean commentUnicodeStrings = false;
    private boolean localRegistersCount = true;
    private boolean enableComments = true;
    private int maximumCommentLines = 500;

    public boolean isSequentialLabel() {
        return this.sequentialLabel;
    }

    public void setSequentialLabel(boolean z) {
        this.sequentialLabel = z;
    }

    public boolean isEnableComments() {
        return this.enableComments;
    }

    public void setEnableComments(boolean z) {
        this.enableComments = z;
    }

    public boolean isCommentUnicodeStrings() {
        return this.commentUnicodeStrings;
    }

    public void setCommentUnicodeStrings(boolean z) {
        this.commentUnicodeStrings = z;
    }

    public boolean isLocalRegistersCount() {
        return this.localRegistersCount;
    }

    public void setLocalRegistersCount(boolean z) {
        this.localRegistersCount = z;
    }

    public int getMaximumCommentLines() {
        return this.maximumCommentLines;
    }

    public void setMaximumCommentLines(int i) {
        this.maximumCommentLines = i;
    }

    public void writeResourceIdComment(SmaliWriter smaliWriter, long j) throws IOException {
        ResourceIdComment resourceIdComment = getResourceIdComment();
        if (resourceIdComment != null) {
            resourceIdComment.writeComment(smaliWriter, (int) j);
        }
    }

    public void writeResourceIdComment(SmaliWriter smaliWriter, int i) throws IOException {
        ResourceIdComment resourceIdComment = getResourceIdComment();
        if (resourceIdComment != null) {
            resourceIdComment.writeComment(smaliWriter, i);
        }
    }

    public ResourceIdComment getResourceIdComment() {
        return this.resourceIdComment;
    }

    public void setResourceIdComment(ResourceIdComment resourceIdComment) {
        this.resourceIdComment = resourceIdComment;
    }

    public void setResourceIdComment(PackageBlock packageBlock) {
        setResourceIdComment(ResourceIdComment.m158of(packageBlock));
    }

    public void writeMethodComment(SmaliWriter smaliWriter, MethodKey methodKey) throws IOException {
        List<MethodComment> methodCommentList;
        if (!isEnableComments() || (methodCommentList = getMethodCommentList()) == null) {
            return;
        }
        Iterator<MethodComment> it = methodCommentList.iterator();
        while (it.hasNext()) {
            it.next().writeComment(smaliWriter, methodKey);
        }
    }

    public List<MethodComment> getMethodCommentList() {
        return this.methodCommentList;
    }

    public void clearMethodComments() {
        List<MethodComment> list = this.methodCommentList;
        if (list != null) {
            list.clear();
        }
    }

    public void addMethodComment(MethodComment methodComment) {
        if (methodComment != null) {
            List list = this.methodCommentList;
            if (list == null) {
                list = new ArrayCollection();
                this.methodCommentList = list;
            }
            if (list.contains(methodComment)) {
                return;
            }
            list.add(methodComment);
        }
    }

    public void addMethodComments(DexClassRepository dexClassRepository) {
        addMethodComment(new MethodComment.MethodOverrideComment(dexClassRepository));
        addMethodComment(new MethodComment.MethodImplementComment(dexClassRepository));
    }

    public void writeClassComment(SmaliWriter smaliWriter, TypeKey typeKey) throws IOException {
        List<ClassComment> classCommentList;
        if (!isEnableComments() || (classCommentList = getClassCommentList()) == null) {
            return;
        }
        Iterator<ClassComment> it = classCommentList.iterator();
        while (it.hasNext()) {
            it.next().writeComment(smaliWriter, typeKey);
        }
    }

    public List<ClassComment> getClassCommentList() {
        return this.classCommentList;
    }

    public void clearClassComments() {
        List<ClassComment> list = this.classCommentList;
        if (list != null) {
            list.clear();
        }
    }

    public void addClassComment(ClassComment classComment) {
        if (classComment != null) {
            List list = this.classCommentList;
            if (list == null) {
                list = new ArrayCollection();
                this.classCommentList = list;
            }
            if (list.contains(classComment)) {
                return;
            }
            list.add(classComment);
        }
    }

    public void addClassComments(DexClassRepository dexClassRepository) {
        addClassComment(new ClassComment.ClassExtendComment(dexClassRepository));
        addClassComment(new ClassComment.ClassImplementComment(dexClassRepository));
    }
}
