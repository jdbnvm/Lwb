package com.reandroid.dex.refactor;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.utils.ObjectsUtil;

/* loaded from: classes2.dex */
public interface RenameFactory {
    public static final RenameFactory DEFAULT_FACTORY = new RenameFactory() { // from class: com.reandroid.dex.refactor.RenameFactory.1
        @Override // com.reandroid.dex.refactor.RenameFactory
        public <T extends Key> Rename<T> createRename(SmaliDirective smaliDirective) {
            Object renameTypes = smaliDirective == SmaliDirective.CLASS ? new RenameTypes() : null;
            if (smaliDirective == SmaliDirective.FIELD) {
                renameTypes = new RenameFields();
            }
            if (smaliDirective == SmaliDirective.METHOD) {
                renameTypes = new RenameMethods();
            }
            return (Rename) ObjectsUtil.cast(renameTypes);
        }
    };
    public static final RenameFactory RENAME_INNER_CLASSES_FACTORY = new RenameFactory() { // from class: com.reandroid.dex.refactor.RenameFactory.2
        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.reandroid.dex.refactor.RenameFactory
        public <T extends Key> Rename<T> createRename(SmaliDirective smaliDirective) {
            RenameFields renameFields;
            if (smaliDirective == SmaliDirective.CLASS) {
                RenameTypes renameTypes = new RenameTypes();
                renameTypes.setRenameInnerClasses(true);
                renameFields = renameTypes;
            } else {
                renameFields = null;
            }
            RenameFields renameFields2 = renameFields;
            if (smaliDirective == SmaliDirective.FIELD) {
                renameFields2 = new RenameFields();
            }
            Object obj = renameFields2;
            if (smaliDirective == SmaliDirective.METHOD) {
                obj = new RenameMethods();
            }
            return (Rename) ObjectsUtil.cast(obj);
        }
    };

    <T extends Key> Rename<T> createRename(SmaliDirective smaliDirective);
}
