package com.ghayoun.common.config;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;
import org.apache.commons.lang.StringUtils;
import org.springframework.core.io.Resource;


public class Config {

    private static Properties properties = new Properties();

    public Config(Resource location) {
        try {
            if (location.exists()) {
                properties.loadFromXML(location.getInputStream());
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static void loadConfiguration(String path) {
        try {
            File file = new File(path);
            InputStream input = new FileInputStream(file);
            properties.loadFromXML(input);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public static String getString(String key) {
        String propertiesValue = properties.getProperty(key);
        if (propertiesValue == null) {
        	//throw new ConfigValueNotFoundException(key + " 에 해당하는 환경 변수값을 찾을 수 없음");
        	return "";
        } else {
            return propertiesValue;
        }
    }

    public static String getString(String key, String defaultValue) {
        return properties.getProperty(key, defaultValue);
    }

    public static int getInt(String key) {
        String value = properties.getProperty(key);
        if (value == null) {
        	throw new ConfigValueNotFoundException(key);
        } else {
        	try {
        		return Integer.parseInt(properties.getProperty(key));
        	} catch(NumberFormatException e) {
        		throw new ConfigValueNotFoundException(key);
        	}
        }
    }

    public static int getInt(String key, int defaultValue) {
        try {
            return Integer.parseInt(properties.getProperty(key));
        } catch (Exception e) {
            return defaultValue;
        }
    }

    public static boolean getBoolean(String key) {
        return stringToBoolean(properties.getProperty(key));
    }

    private static boolean stringToBoolean(String value) {
        if (value == null) {
            return false;
        }
        if (value.equals("true")) {
            return true;
        }
        if (value.equals("on")) {
            return true;
        }
        if (value.equals("yes")) {
            return true;
        }
        if (value.equals("1")) {
            return true;
        }
        if (value.equals("Y")) {
            return true;
        }
        return false;
    }

    public static long getLong(String key, long defaultValue) {
        try {
            return Long.parseLong(properties.getProperty(key));
        } catch (Exception e) {
            return defaultValue;
        }
    }

    public static Properties properties() {
        return (Properties) properties.clone();
    }

    /**
     * newline 으로 분리되는 설정값 리스트를 반환한다.
     *
     * @param key
     * @return \n으로 분리되는 설정값 리스트
     */
    public static List<String> getStrings(String key) {
        String propertyValue = getString(key);
        BufferedReader reader = null;
        StringReader stringReader = new StringReader(propertyValue);

        List<String> propertyValues = new ArrayList<String>();
        try {
            reader = new BufferedReader(stringReader);
            for (;;) {
                String line = readline(reader);
                if (line == null) {
                    break;
                } else if (StringUtils.isEmpty(line.trim())) {
                    continue;
                } else {
                    propertyValues.add(line.trim());
                }
            }
        } finally {
            if (reader != null) {
                Closer.close(reader);
            }
        }

        return propertyValues;
    }

    /**
     * Exception 안나
     * @param reader
     * @return
     */
    private static String readline(BufferedReader reader) {
        try {
            return reader.readLine();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
