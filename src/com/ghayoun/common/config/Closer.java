package com.ghayoun.common.config;

import java.io.Closeable;


public class Closer {

    public static void close(Object o) {
        if (o == null) {
            return;
        }

        if (o instanceof Closeable) {
            Closeable c = (Closeable) o;
            try {
                c.close();
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        }
    }

    public static void close(Object[] os) {
        for (Object o: os) {
            close(o);
        }
    }
}
