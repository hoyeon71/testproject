<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ghayoun.common.util.*" %>

<%
	Paging paging = (Paging)request.getAttribute("Paging");
	
%>

<table width="100%" border="0" cellpadding="0" cellspacing="0" >
	<tr align="center" height="20">
		<td> 
			<%if(paging !=null && paging.getTotalRowSize()>0 ){ %>
			<span id='btnFirstPage'  ></span>
			<span id='btnPrePage'  ></span>
			<span style='font-size:13px;'>
			&nbsp;
			<%for(int i=paging.getViewStartPage(); i<=paging.getViewEndPage(); i++){
				if(i==paging.getCurrentPage()){
					out.println("<span style='font-weight:bold;' >"+i+"</span>");
				}else{
					out.println("<span onclick='goPage("+i+");' style='font-weight:normal;cursor:pointer;' >"+i+"</span>");
				}
				if( i<paging.getViewEndPage() ) out.println("<span style='font-weight:normal;' > | </span>");
			} %>
			&nbsp;
			</span>
			<span id='btnNextPage'  ></span>
			<span id='btnLastPage'   ></span>
			<%	} %>
		</td>
	<tr>
</table>
<script type='text/javascript'>
<%if(paging !=null && paging.getTotalRowSize()>0 ){ %>

	$( "#btnFirstPage" ).button({
		text: false,
		icons: {
			primary: "ui-icon-seek-first"
		}
	});
	
	$( "#btnPrePage" ).button({
		text: false,
		icons: {
			primary: "ui-icon-seek-prev"
		}
	});
	$( "#btnNextPage" ).button({
		text: false,
		icons: {
			primary: "ui-icon-seek-next"
		}
	});
	$( "#btnLastPage" ).button({
		text: false,
		icons: {
			primary: "ui-icon-seek-end"
		}
	});

	<%if( paging.getFirstPage()!=paging.getCurrentPage() ){ %>
		$('#btnFirstPage').unbind('click').click(function(){
			goPage('<%=paging.getFirstPage() %>');
		});
	<%}else{%>
		$('#btnFirstPage').addClass('ui-state-disabled');
	<%}%>
	<%if( paging.getViewStartPage()!=paging.getFirstPage() ){ %>
		$('#btnPrePage').unbind('click').click(function(){
			goPage('<%=paging.getPrePage() %>');
		});
	<%}else{%>
		$('#btnPrePage').addClass('ui-state-disabled');
	<%}%>
	<%if( paging.getViewEndPage()!=paging.getLastPage() ){ %>
		$('#btnNextPage').unbind('click').click(function(){
			goPage('<%=paging.getNextPage() %>');
		});
	<%}else{%>
		$('#btnNextPage').addClass('ui-state-disabled');
	<%}%>
	<%if( paging.getLastPage()!=paging.getCurrentPage() ){ %>
		$('#btnLastPage').unbind('click').click(function(){
			goPage('<%=paging.getLastPage() %>');
		});
	<%}else{%>
		$('#btnLastPage').addClass('ui-state-disabled');
	<%}%>
	
<%	} %>
</script>


