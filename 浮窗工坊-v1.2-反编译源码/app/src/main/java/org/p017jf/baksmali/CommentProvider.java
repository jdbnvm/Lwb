package org.p017jf.baksmali;

import java.util.Map;

/* loaded from: classes3.dex */
public abstract class CommentProvider {
    public abstract String getComment(int i);

    public static class CommentMap extends CommentProvider {
        private final Map<Integer, String> map;

        public CommentMap(Map<Integer, String> map) {
            this.map = map;
        }

        @Override // org.p017jf.baksmali.CommentProvider
        public String getComment(int i) {
            return this.map.get(Integer.valueOf(i));
        }
    }
}
