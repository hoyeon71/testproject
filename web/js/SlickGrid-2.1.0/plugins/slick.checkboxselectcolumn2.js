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
			var rows = [];
			var beforeRows = _grid.getSelectedRows();
			if(_grid.getDataLength() != 0) {
				for (var i = 0; i < _grid.getDataLength(); i++) {
					if(_grid.getDataItem(i).chkBox) {
						rows.push(i);
					}
				}
				if(JSON.stringify(beforeRows) != JSON.stringify(rows)) {
	 				_grid.setSelectedRows(rows);
				}
			}
			//jo update
			_grid.focus();
			e.stopPropagation();
			e.stopImmediatePropagation();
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

				_grid.getDataItem(args.row).chkBox = !_grid.getDataItem(args.row).chkBox;
				
				toggleRowSelection(args.row);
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
				var rows = [];
				for (var i = 0; i < _grid.getDataLength(); i++) {
					if ($(e.target).is(":checked")) {
						rows.push(i);
						_grid.getDataItem(i).chkBox = true;
					} else {
						_grid.getDataItem(i).chkBox = false;
					}
				}
				
				var class_nm = $(_grid.getContainerNode()).attr('id') + _defaults.columnId;
				if(Array.isArray(rows) && rows.length === 0) {
					$('.' + class_nm).prop('checked', 'false').removeAttr('checked');
					_grid.setSelectedRows([]);
				} else {
					$('.' + class_nm).prop('checked', 'true');
					_grid.setSelectedRows(rows);
				}
						
				e.stopPropagation();
				e.stopImmediatePropagation();
			}
		}

		function getColumnDefinition() {
			return {
				id: _options.columnId,
				name: "<input type='checkbox'>",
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
				for (var i = 0; i < _grid.getDataLength(); i++) {
					if (_grid.getDataItem(i).chkBox == undefined) {
						_grid.getDataItem(i).chkBox = false;
					}
				}
				if (dataContext.chkBox) {
					strReturn = "<input type='checkbox' name='" + _options.name + "' id='" + _options.name + dataContext.grid_idx + "' class='" + class_nm + "' checked='checked'>";
				} else {
					strReturn = "<input type='checkbox' name='" + _options.name + "' id='" + _options.name + dataContext.grid_idx + "' class='" + class_nm + "' >";
				}

				return strReturn;
				//    	var class_nm = $(_grid.getContainerNode()).attr('id')+_defaults.columnId;
				//    	return _selectedRowsLookup[row]
				//            ? "<input type='checkbox' class='"+class_nm+"' checked='checked'>"
				//            : "<input type='checkbox' class='"+class_nm+"' >";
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