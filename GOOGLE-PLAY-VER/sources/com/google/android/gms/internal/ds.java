package com.google.android.gms.internal;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class ds {

    public static final class a {
        private final List<String> nh;
        private final Object ni;

        private a(Object obj) {
            this.ni = du.f(obj);
            this.nh = new ArrayList();
        }

        public a a(String str, Object obj) {
            this.nh.add(((String) du.f(str)) + "=" + String.valueOf(obj));
            return this;
        }

        public String toString() {
            StringBuilder sbAppend = new StringBuilder(100).append(this.ni.getClass().getSimpleName()).append('{');
            int size = this.nh.size();
            for (int i = 0; i < size; i++) {
                sbAppend.append(this.nh.get(i));
                if (i < size - 1) {
                    sbAppend.append(", ");
                }
            }
            return sbAppend.append('}').toString();
        }
    }

    public static a e(Object obj) {
        return new a(obj);
    }

    public static boolean equal(Object a2, Object b) {
        return a2 == b || (a2 != null && a2.equals(b));
    }

    public static int hashCode(Object... objects) {
        return Arrays.hashCode(objects);
    }
}
