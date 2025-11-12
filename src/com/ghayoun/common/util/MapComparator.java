/*
 * Map에 있는 데이터 정렬
 */
package com.ghayoun.common.util;

import java.util.Comparator;
import com.ghayoun.works.domain.AttachBean;

public class MapComparator implements Comparator<AttachBean>{

	public final String key;
	public MapComparator(String key){
		this.key = key;
	}
	
	@Override
	public int compare(AttachBean arg1, AttachBean arg2) {
		int result = arg1.getSort__no().compareTo(arg2.getSort__no());
		
		return result;
	}

}
