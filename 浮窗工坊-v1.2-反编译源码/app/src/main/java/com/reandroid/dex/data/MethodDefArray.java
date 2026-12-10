package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IntegerReference;

/* loaded from: classes2.dex */
public class MethodDefArray extends DefArray<MethodDef> {
    private static final Creator<MethodDef> CREATOR = new Creator() { // from class: com.reandroid.dex.data.MethodDefArray$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new MethodDef();
        }
    };

    public MethodDefArray(IntegerReference integerReference) {
        super(integerReference, CREATOR);
    }

    @Override // com.reandroid.dex.data.DefArray
    void sortAnnotations() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            annotationsDirectory.sortMethods();
        }
    }
}
