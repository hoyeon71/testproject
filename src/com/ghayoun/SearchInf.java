package com.ghayoun;

import java.io.IOException;
import java.util.Map;

public interface SearchInf {

	public Map<String, String> getSearchText(String file_path, String pattern, String field) throws IOException;
}
