/************************************************************************** 
    Title       :   Export to Excel
    Description :   Jquery Plugin for Exporting Slick Grid to Excel
    Author      :   Ranjithprabhu K
    Version     :   1.0.0
*****************************************************************************/


(function ($) {

	$.fn.exportToExcel = function (aId, fileName, sheetName, data, options, afterExportCallback, map) {

		//actual data to be imported to excel
		var excelData = data;

		//store the base 64 content to be returned
		var returnValue;
		
		//체크박스 그리드 여부(첫 열 제외를 위해 확인)
		var checkBoxYn = false;
		if ("sel" == excelData.colModel[0].field)
			checkBoxYn = true;
		
        require(['excel-builder'], function (EB, downloader) {

            //new excel workbook created
            var newWorkbook = EB.createWorkbook();

            //new worksheet created in the already created newWorsheet
            var newWorksheet = newWorkbook.createWorksheet({ name: sheetName });

            //new stylesheet for adding styles to the newworkbook
            var stylesheet = newWorkbook.getStyleSheet();


            //styles array to store header and cell styles
            var styles = new Array();

        	//if header style is defined by the user, then use that styles
        	if (options && options.headerStyle)
        		styles["headerstyle"] = stylesheet.createFormat(options.headerStyle);

        		//else use default styles
        	else {
        		styles["headerstyle"] = stylesheet.createFormat({
        			font: {
						bold: false,  //enable bold
						font: 12, // font size
						color: '00000000' //font color --Note: Add 00 before the color code
					},
					fill: {   //fill background
						type: 'pattern', 
						patternType: 'solid',
						fgColor: '00DAEBFF' //background color --Note: Add 00 before the color code
					}
        		});
        	}

        	//if cell style is defined by the user, then use that styles
        	if (options && options.cellStyles)
        		styles["cellstyles"] = stylesheet.createFormat(options.cellStyle);

        		//else use default styles
        	else {
        		styles["cellstyles"] = stylesheet.createFormat({
        			font: {
						bold: false,  //enable bold
						font: 12, // font size
						color: '00000000' //font color --Note: Add 00 before the color code
					},
					fill: {   //fill background
						type: 'pattern',
						patternType: 'solid',
						fgColor: '00ffffff' //background color --Note: Add 00 before the color code
					}
        		});
        	}

			var widthList 	= null;
			if(map == null || map.isEmpty()) {
				widthList 	= new Array(map.size());
			} else {
				widthList 	= new Array();
			}

        	//Write the headers of the slick grid values into excel
            function writeHeaders() {
            	var headers = [];
				//get the header values
				if(map == null || map.isEmpty()) {
	            	var i = 0;
	            	if (checkBoxYn) i = 1;
	            	for(i ; i < excelData.colModel.length; i++) {
	            		if(excelData.colModel[i].headerCssClass != 'cellHid') {
	            			headers.push({ value: excelData.colModel[i].name.toUpperCase(), metadata: { style: styles["headerstyle"].id } });
	            		}
	            	}
				} else {
					for(var i = 0; i < map.size(); i++) {
						var headerName = map.keys()[i].toUpperCase();
						var headerNameLen = strHangulLen(headerName);
						
						if(widthList[i] == undefined ||  widthList[i] < headerNameLen) {
            				widthList[i] = headerNameLen;
            			}
            			
						headers.push({ value: headerName, metadata: { style: styles["headerstyle"].id } });
					}
				}
				
//            	for (var headerValue in excelData[0]) {
//            		headers.push({ value: headerValue.toUpperCase(), metadata: { style: styles["headerstyle"].id } });
//            	}
            	//push the headers in to excel
            	newWorksheet.data.push(headers);
            };

        	//write the cell values of each rows in to the excel
            function writeCell() {
            	if(map == null || map.isEmpty()) {
	            	//get each row data
	            	for (var i=0; i<$('#'+excelData.id).data('dataView').getLength(); i++) {
	            		var rowData 	= [];
	            		
	            		//get each cell value of the row and store it in
	            		var j = 0;
	                	if (checkBoxYn) j = 1;
	        			for (j ; j < excelData.colModel.length; j++) {
	        				if(excelData.colModel[j].headerCssClass != 'cellHid') {
	        					var value = getCellValue(excelData,i,excelData.colModel[j].id);
	        					rowData.push({ value: value, metadata: { style: styles["cellstyles"].id } });
	        				}
	            		}
	            		
	        			//push the row data in to the excel
	        			newWorksheet.data.push(rowData);
	            	}
            	} else {
            		for (var i=0; i<$('#'+excelData.id).data('dataView').getLength(); i++) {
            			var rowData 	= [];
            			for (var j = 0; j < map.size(); j++) {
            				var value = getCellValue(excelData,i, map.get(map.keys()[j]));
            				var valueLen = strHangulLen(value);
            				 
            				if(widthList[j] == undefined ||  widthList[j] < valueLen) {
            					widthList[j] = valueLen;
            				}
	        				rowData.push({ value: value, metadata: { style: styles["cellstyles"].id } });
            			}
            			
            			newWorksheet.data.push(rowData);
            		}
            	}
            	
            	//get each row data
            	/*for (var i = 0; i < excelData.length; i++) {
            		var rowData = [];
					//get each cell value of the row and store it in 
            		for (var key in excelData[i]) {
            			rowData.push({ value: excelData[i][key], metadata: { style: styles["cellstyles"].id } });
            		}
            		//push the row data in to the excel
            		newWorksheet.data.push(rowData);
            	}*/
            };

        	//iniate the write Excel function
            writeHeaders();
            writeCell();

        	var grid_columns = excelData.colModel;
        	var arr_width = new Array();
        	var obj_column = null;
        	var n = 0;
        	if(map == null || map.isEmpty()) {
        		if (checkBoxYn) n = 1; 
	        	for (n; n < grid_columns.length; n++) {
	        		obj_column = new Object();
	        		obj_column.width = grid_columns[n].width/8; //화면설정 너비대로면 너무 넓게 그려짐.
	        		obj_column.hidden = grid_columns[n].excelHid; //엑셀에서 숨김 설정 여부(그리드 속성에 추가 필요)
	        		arr_width.push(obj_column);
	        	}
        	} else {
        		for (n; n < map.size(); n++) {
    				obj_column = new Object();
	        		obj_column.width = (widthList[n] + 1 >= 255 ? 254 : widthList[n] + 1); //화면설정 너비대로면 너무 넓게 그려짐.
	        		obj_column.hidden = grid_columns[n].excelHid; //엑셀에서 숨김 설정 여부(그리드 속성에 추가 필요)
	        		arr_width.push(obj_column);
    			}
        	}
        	
        	if (arr_width.length > 0) {
            	newWorksheet.setColumns(arr_width);
        	} else {
        		newWorksheet.setColumns([
                    { width: 30 },
                    { width: 20, hidden: false }, //enable hidden if that column needs to be hidden in the excel file
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                    { width: 15 },
                ]);
        	}

            var s2ab = function (s) {
        	  var buf = new ArrayBuffer(s.length);
        	  var view = new Uint8Array(buf);
        	  for (var i=0; i!=s.length; ++i) view[i] = s.charCodeAt(i) & 0xFF;
        	  return buf;
        	};
        	
            //downloader method to add the excel file as base 64 
            var downloader = function (filename, value) {
            	//add the download and href attributes to the excel file download trigeer button
            	var ua = window.navigator.userAgent;
                var msie = ua.indexOf("MSIE ");
            	if (msie > 0 || !!navigator.userAgent.match(/Trident.*rv\:11\./)) {
            		if (window.navigator.msSaveBlob) {
            			var blob = new Blob([s2ab(atob(data))], { type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;base64,' });
            			navigator.msSaveBlob(blob, filename);
            			returnValue = 'blob use exceldown';
            		} else {
            			returnValue = 'version IE8 higher request'; 
            		}
            		
//            		$("#"+aId).attr({
//                        download: filename,
//                        href: URL.createObjectURL(blob)
//                	});
//            		returnValue = URL.createObjectURL(blob);
                } else {
                	$("#"+aId).attr({
                        download: filename,
                        href: 'data:application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;base64,' + value
                	});
                	//store the base 64 content to be returned
                	returnValue = 'data:application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;base64,' + value;
                }
            };


        	
            //add the created worksheet to the new workbook
            newWorkbook.addWorksheet(newWorksheet);

            //create the excel file
            var data = EB.createFile(newWorkbook);

            //call the downloader method with the parameteres, 1.Name of the Excel file to be downloaded, 2.Created Excel File
            downloader(fileName, data);

            //iniate the callback function
            if (afterExportCallback)
            	afterExportCallback(returnValue);
        });
    };

}(jQuery));