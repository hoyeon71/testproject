package com.ghayoun.common.util;

import java.io.File;
import java.io.FileInputStream;
import java.util.*;

import org.apache.poi.ss.usermodel.*;

public class ExcelUtil {
	
	public ArrayList getExcelRead(String filePath, String fileName) {
		
		ArrayList al = new ArrayList();
		
		FileInputStream fis = null;
		try {
			com.ghayoun.site.Site.getInstance().decDRM(filePath,fileName);
			fis = new FileInputStream(new File(filePath,fileName));
			Workbook wb = WorkbookFactory.create(fis);
			//int sheetNum = wb.getNumberOfSheets(); //시트개수 가져오기
			
			Sheet sheet = wb.getSheetAt(0); //시트 가져오기
			int rows = sheet.getPhysicalNumberOfRows(); //행 개수 가져오기
			
			for(int i=0; i<rows; i++) {
				Row row = sheet.getRow(i); //row 가져오기
				if(row!=null) {
					//int cells = row.getPhysicalNumberOfCells(); //cell 개수 가져오기
					//short firstCell = row.getFirstCellNum();
					short lastCell = row.getLastCellNum();
					String[] array = new String[lastCell];
					boolean arrayEmptyChk = false;
					for(short j=0; j<lastCell; j++) {
						Cell cell = row.getCell(j); // cell 가져오기
						
						String value = "";
						if(cell != null) {
							switch(cell.getCellType()) {
								case Cell.CELL_TYPE_FORMULA:
									value = cell.getCellFormula();
									break;
								case Cell.CELL_TYPE_NUMERIC:
									value = String.valueOf((int)cell.getNumericCellValue());
									break;
								case Cell.CELL_TYPE_STRING:
									value = cell.getStringCellValue();
									break;
								case Cell.CELL_TYPE_BOOLEAN:
									value = String.valueOf(cell.getBooleanCellValue());
									break;
								case Cell.CELL_TYPE_BLANK:
									value = "";
									break;
								case Cell.CELL_TYPE_ERROR:
									value = String.valueOf(cell.getErrorCellValue());
									break;
								default:
							}
						}
						array[j] = value.trim();
						
						if (!value.trim().equals("")) {
							arrayEmptyChk = true;
						}
					}
					
					if(arrayEmptyChk) {
						al.add(array);
					}
				}
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}finally{
			if( null != fis ){ try{ fis.close();fis=null;}catch(Exception e){} };
		}
		
		return al;
	}
}
