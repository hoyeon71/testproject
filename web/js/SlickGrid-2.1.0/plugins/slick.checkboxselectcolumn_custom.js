(function($) {
	// register namespace
	$.extend(true, window, {
		"Slick": {
			"CheckboxSelectColumn": CheckboxSelectColumn
		}
	});


	function CheckboxSelectColumn(options) {
		var _grid;
		var _self = this;
		var _handler = new Slick.EventHandler();
		var _selectedRowsLookup = {};
		var _defaults = {
			columnId: "_checkbox_selector",
			cssClass: null,
			toolTip: "Select/Deselect All",
			width: 30,
			name: "chkBox"
		};

		var _options = $.extend(true, {}, _defaults, options);

		function init(grid) {
			_grid = grid;
			_handler
				.subscribe(_grid.onSelectedRowsChanged, handleSelectedRowsChanged)
				.subscribe(_grid.onClick, handleClick)
				.subscribe(_grid.onHeaderClick, handleHeaderClick)
				.subscribe(_grid.onKeyDown, handleKeyDown);
		}

		function destroy() {
			_handler.unsubscribeAll();
		}

		function handleSelectedRowsChanged(e, args) {
			var selectedRows = _grid.getSelectedRows();
			var lookup = {}, row, i;
			for (i = 0; i < selectedRows.length; i++) {
				row = selectedRows[i];
				lookup[row] = true;
				if (lookup[row] !== _selectedRowsLookup[row]) {
					//jo update
					//_grid.invalidateRow(row);
					delete _selectedRowsLookup[row];
				}
				//jo update
				$(_grid.getCellNode(row, _grid.getColumnIndex(_defaults.columnId))).find(':checkbox').prop('checked', true);
			}
			for (i in _selectedRowsLookup) {
				//jo update
				$(_grid.getCellNode(i, _grid.getColumnIndex(_defaults.columnId))).find(':checkbox').prop('checked', false);
				//_grid.invalidateRow(i);
			}
			_selectedRowsLookup = lookup;
			//jo update
			//_grid.render();

			if (selectedRows.length && selectedRows.length == _grid.getDataLength()) {
				_grid.updateColumnHeader(_options.columnId, "<input type='checkbox' checked='checked'>", _options.toolTip);
			} else {
				_grid.updateColumnHeader(_options.columnId, "<input type='checkbox'>", _options.toolTip);
			}

			//jo update
			_grid.focus();
		}

		function handleKeyDown(e, args) {
			if (e.which == 32) {
				if (_grid.getColumns()[args.cell].id === _options.columnId) {
					// if editing, try to commit
					if (!_grid.getEditorLock().isActive() || _grid.getEditorLock().commitCurrentEdit()) {
						toggleRowSelection(args.row);
					}
					e.preventDefault();
					e.stopImmediatePropagation();
				}
			}
		}

		function handleClick(e, args) {
			// clicking on a row select checkbox
			if (_grid.getColumns()[args.cell].id === _options.columnId && $(e.target).is(":checkbox")) {
				// if editing, try to commit
				if (_grid.getEditorLock().isActive() && !_grid.getEditorLock().commitCurrentEdit()) {
					e.preventDefault();
					e.stopImmediatePropagation();
					return;
				}

				var item = _grid.getDataItem(args.row);
				if (item) {

//					if (e.target.checked) {
//						item.chkBox = true;
//
//					} else {
//						item.chkBox = false;
//					}
//					toggleRowSelection(args.row);
					
					var aSelRow = _grid.getSelectedRows();
					var findRow = aSelRow.indexOf(args.row);

					if (findRow > -1) { 
						aSelRow.splice(findRow, 1);
						item.chkBox = false;
					} else {
						aSelRow.push(args.row);
						item.chkBox = true;
					}

					if (item.c_gb_b == "menuM") {
						var i = item.grid_idx;
						while (true) {
							var childItem = gridObj.rows[i++];
							if (gridObj.rows.length == i-1 || item.c_gb_m != childItem.c_gb_m) {
								break;
							}
							childItem.chkBox = item.chkBox;
							if (item._expanded == true) {
								findRow = aSelRow.indexOf(childItem.row_num - 1);
								
								if (findRow > -1 && childItem.chkBox == false) {
									aSelRow.splice(findRow, 1);
								} else {
									aSelRow.push(childItem.row_num - 1);
								}
								
//								var id = _options.name + childItem.grid_idx;
//								$('#' + id).prop('checked', item.chkBox);
//								toggleRowSelection(args.row + j++);
							}
						}
					} else if (item.c_gb_b != "menuM" && item.c_gb_b != undefined) {
						var i = item.grid_idx-1;
						while (true) {
							var parentItem = gridObj.rows[i--];
							if (parentItem.c_gb_b == "menuM") {
								var id = _options.name + parentItem.grid_idx;
								if (!e.target.checked && $('#' + id).is(':checked')) {
										parentItem.chkBox = false;
										aSelRow.splice(aSelRow.indexOf(parentItem.row_num - 1), 1);

//										$('#' + id).prop('checked', false);
//										toggleRowSelection(parentItem.row_num - 1);
								} else if(e.target.checked && !$('#' + id).is(':checked')) {
									var idx = parentItem.grid_idx;
									while (true) {
										var childItem = gridObj.rows[idx++];
										if (parentItem.c_gb_m != childItem.c_gb_m || gridObj.rows.length == idx) {
											parentItem.chkBox = true;
											aSelRow.push(parentItem.row_num - 1);
											break;
										}
										
										if(childItem.chkBox == undefined || childItem.chkBox == false) {
											break;
										}
										
									}
								}
								break;
							}
						}
					}
					
					clearGridSelected(gridObj);
					_grid.setSelectedRows(aSelRow);
				}

				e.stopPropagation();
				e.stopImmediatePropagation();
			}
		}

		function toggleRowSelection(row) {
			if (_selectedRowsLookup[row]) {
				_grid.setSelectedRows($.grep(_grid.getSelectedRows(), function(n) {
					return n != row
				}));
			} else {
				_grid.setSelectedRows(_grid.getSelectedRows().concat(row));
			}
		}

		function handleHeaderClick(e, args) {
			if (args.column.id == _options.columnId && $(e.target).is(":checkbox")) {
				// if editing, try to commit
				if (_grid.getEditorLock().isActive() && !_grid.getEditorLock().commitCurrentEdit()) {
					e.preventDefault();
					e.stopImmediatePropagation();
					return;
				}

				//jo update
				var class_nm = $(_grid.getContainerNode()).attr('id') + _defaults.columnId;
				var gridObj = $('#' + $(_grid.getContainerNode()).attr('id')).data('gridObj');
				var rowLen = gridObj.rows.length;

				if ($(e.target).is(":checked")) {
					var rows = [];
					for (var i = 0; i < _grid.getDataLength(); i++) {
						if (!$('.' + class_nm).eq(i).attr('disabled')) {
							rows.push(i);
						}
					}
					for (var i = 0; i < rowLen; i++) {
						gridObj.rows[i].chkBox = true;
					}

					//jo update
//					$('.' + class_nm + ':not(:disabled)').prop('checked', 'true');
					clearGridSelected(gridObj);
					_grid.setSelectedRows(rows);
//					$("div[title='Select/Deselect All']").children("span").children("input").prop('checked', 'true');

				} else {
					for (var i = 0; i < rowLen; i++) {
						if (gridObj.rows[i].chkBox) {
							gridObj.rows[i].chkBox = false;
						}
					}

					//jo update
					$('.' + class_nm + ':not(:disabled)').prop('checked', 'false').removeAttr('checked');
					_grid.setSelectedRows([]);
				}
				e.stopPropagation();
				e.stopImmediatePropagation();
			}
		}

		function getColumnDefinition() {
			return {
				id: _options.columnId,
				name: "<input type='checkbox' name='" + _options.name + "' >",
				toolTip: _options.toolTip,
				field: "sel",
				width: _options.width,
				resizable: false,
				sortable: false,
				cssClass: _options.cssClass,
				formatter: checkboxSelectionFormatter
			};
		}

		function checkboxSelectionFormatter(row, cell, value, columnDef, dataContext) {
			if (dataContext) {
				//jo update  
				var class_nm = $(_grid.getContainerNode()).attr('id') + _defaults.columnId;
				var strReturn = "";
				if (dataContext.chkBox) {
					strReturn = "<input type='checkbox' name='" + _options.name + "' id='" + _options.name + dataContext.grid_idx + "' class='" + class_nm + "' checked='checked'>";
				} else {
					strReturn = "<input type='checkbox' name='" + _options.name + "' id='" + _options.name + dataContext.grid_idx + "' class='" + class_nm + "' >";
				}

				return strReturn;

				//     	return _selectedRowsLookup[row]
				//            ? "<input type='checkbox' name='" + _options.name + "' class='"+class_nm+"' checked='checked'>"
				//            : "<input type='checkbox' name='" + _options.name + "' class='"+class_nm+"' >";
			}

			return null;
		}

		$.extend(this, {
			"init": init,
			"destroy": destroy,

			"getColumnDefinition": getColumnDefinition
		});
	}
})(jQuery);