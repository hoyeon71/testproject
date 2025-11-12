package com.ghayoun.common.config;


@SuppressWarnings("serial")
public class ConfigValueNotFoundException extends RuntimeException {

    public ConfigValueNotFoundException(String s) {
        super(s);
    }

    public ConfigValueNotFoundException(Exception e) {
        super(e);
    }
}
