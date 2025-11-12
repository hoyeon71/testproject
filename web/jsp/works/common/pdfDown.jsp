<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*,java.nio.charset.*,java.awt.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>

<%@ page import="com.itextpdf.awt.*" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>
<%@ page import="com.itextpdf.tool.xml.* " %>
<%@ page import="com.itextpdf.tool.xml.css.* " %>
<%@ page import="com.itextpdf.tool.xml.html.* " %>
<%@ page import="com.itextpdf.tool.xml.parser.* " %>
<%@ page import="com.itextpdf.tool.xml.pipeline.css.* " %>
<%@ page import="com.itextpdf.tool.xml.pipeline.end.* " %>
<%@ page import="com.itextpdf.tool.xml.pipeline.html.* " %>
<%@ page import="com.itextpdf.text.pdf.codec.* " %>

<%@ page import="org.apache.batik.bridge.* " %>
<%@ page import="org.apache.batik.dom.svg.* " %>
<%@ page import="org.apache.batik.gvt.* " %>
<%@ page import="org.apache.batik.util.* " %>
<%@ page import="org.apache.batik.transcoder.* " %>
<%@ page import="org.w3c.dom.svg.* " %>
<%@ page import="org.apache.batik.anim.dom.* " %>
<%@ page import="org.apache.batik.svggen.* " %>
<%@ page import="org.apache.batik.transcoder.image.* " %>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
%>

<%
	String user_agent =request.getHeader("User-Agent");	

	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));

	PdfWriter pw = null;
	Document doc = null;
	OutputStream os = null;
	try{
		response.reset() ;
		response.setHeader("Content-Description", "JSP Generated Data");
		response.setHeader("Content-Type", "application/octet-stream; charset=UTF-8");
		response.setHeader("Content-Transper-Encoding", "binary");
		
		StringBuffer csb = new StringBuffer();
		csb.append("body {font-family: MalgunGothic;} ");
		
		StringBuffer hsb = new StringBuffer();
		
		
		
		if("c1301_img".equals(c)){
			String job_kind = CommonUtil.isNull(paramMap.get("job_kind"));
			
			String file_name = CommonUtil.getMessage("CATEGORY.GB.13")+"_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+".png";
			if( user_agent.contains("Trident") || user_agent.contains("Edge") ) {
	        	response.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
			}else{
	    		response.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
			
			String svg_t = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("svg_t")))
								.replaceAll("url\\(\"","url(").replaceAll("\"\\)",")")
								.replaceAll("xmlns:NS[0-9]+=\"http://www.w3.org/XML/1998/namespace\"","")
								.replaceAll("NS[0-9]+:space","xml:space");
			
			Float svg_w = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_w")))+50.0f;
			Float svg_h = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_h")))+50.0f;
			Float svg_x = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_x")))-20.0f;
			Float svg_y = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_y")))-20.0f;
			
			String svgNS = "http://www.w3.org/2000/svg";
			
			StringBuffer ssb = new StringBuffer();
			ssb.append(svg_t);
			
			String parser = XMLResourceDescriptor.getXMLParserClassName();
			SAXSVGDocumentFactory sax = new SAXSVGDocumentFactory(parser);
			SVGDocument svgDoc = sax.createSVGDocument(null,new StringReader(ssb.toString()) );
			
			org.w3c.dom.Element svgRoot = svgDoc.getElementById("ly_svg");
			svgRoot.setAttribute("width",svg_w+"");
			svgRoot.setAttribute("height",svg_h+"");
			svgRoot.setAttribute("viewBox",svg_x+" "+svg_y+" "+svg_w+" "+svg_h+"");
			
			csb.append("\n .clusters rect {fill: #ffffff;stroke: #999;stroke-width: 2.0px;}");
			csb.append("\n .clusters tspan {font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;}");
			csb.append("\n text {font-family:맑은 고딕;font-size:11px;}");
			
			csb.append("\n .rect_warn {stroke:#DE4F4F; stroke-width:2px;}");
			csb.append("\n .rect_default {stroke:#999; stroke-width:2px;}");
			csb.append("\n .rect_sel {stroke:#4374D9; stroke-width:3px;}");
			
			csb.append("\n .edge_default {stroke:#999; stroke-width:1.5px;}");
			csb.append("\n .edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default {fill:#999;}");
			
			csb.append("\n .edge_default_e {stroke:#DE4F4F; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default_e {fill:#DE4F4F;}");
			csb.append("\n .edge_default_s {stroke:#469840; stroke-width:1.5px;}");
			csb.append("\n .marker_default_s {fill:#469840;}");
			
			csb.append("\n .edge_cond {stroke:#4374D9; stroke-width:1.9px;}");
			csb.append("\n .edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}");
			csb.append("\n .marker_cond {fill:#4374D9;}");
			
			csb.append("\n .edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}");
			csb.append("\n .marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}");
			org.w3c.dom.Element elCSS = svgDoc.createElementNS(svgNS,"style");
			elCSS.setTextContent(csb.toString());
			svgRoot.appendChild(elCSS);
			
			SVGGraphics2D g = new SVGGraphics2D(svgDoc);
			
			PNGTranscoder transcoder = new PNGTranscoder();
			transcoder.addTranscodingHint(PNGTranscoder.KEY_WIDTH, svg_w);
			transcoder.addTranscodingHint(PNGTranscoder.KEY_HEIGHT, svg_h);
			
			os = response.getOutputStream();
			TranscoderOutput transcoderOutput = new TranscoderOutput(os);
			transcoder.transcode( new TranscoderInput(g.getDOMFactory()), transcoderOutput);
			os.flush();
			os.close();
			
		}else if("c1301_pdf".equals(c)){
			String job_kind = CommonUtil.isNull(paramMap.get("job_kind"));
			
			String file_name = CommonUtil.getMessage("CATEGORY.GB.13")+"_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+".pdf";
			if( user_agent.contains("Trident") || user_agent.contains("Edge") ) {
	        	response.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
			}else{
	    		response.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
			
			String svg_t = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("svg_t")))
							.replaceAll("url\\(\"","url(").replaceAll("\"\\)",")")
							.replaceAll("xmlns:NS[0-9]+=\"http://www.w3.org/XML/1998/namespace\"","")
							.replaceAll("NS[0-9]+:space","xml:space");
			
			Float svg_w = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_w")))+50.0f;
			Float svg_h = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_h")))+50.0f;
			Float svg_x = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_x")))-20.0f;
			Float svg_y = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_y")))-20.0f;
			
			String svgNS = "http://www.w3.org/2000/svg";
			if(svg_w>svg_h) doc = new Document(PageSize.A4.rotate(), 50, 20, 20, 50);
			else doc = new Document(PageSize.A4, 50, 20, 20, 50);
			pw = PdfWriter.getInstance(doc, response.getOutputStream());
			//pw.setInitialLeading(12.5f);
			doc.open();
			
			StringBuffer ssb = new StringBuffer();
			ssb.append(svg_t);
			
			String parser = XMLResourceDescriptor.getXMLParserClassName();
			SAXSVGDocumentFactory sax = new SAXSVGDocumentFactory(parser);
			SVGDocument svgDoc = sax.createSVGDocument(null,new StringReader(ssb.toString()) );
			
			org.w3c.dom.Element svgRoot = svgDoc.getElementById("ly_svg");
			svgRoot.setAttribute("width",svg_w+"");
			svgRoot.setAttribute("height",svg_h+"");
			svgRoot.setAttribute("viewBox",svg_x+" "+svg_y+" "+svg_w+" "+svg_h+"");
			
			csb.append("\n .clusters rect {fill: #ffffff;stroke: #999;stroke-width: 2.0px;}");
			csb.append("\n .clusters tspan {font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;}");
			csb.append("\n text {font-family:맑은 고딕;font-size:11px;}");
			
			csb.append("\n .rect_warn {stroke:#DE4F4F; stroke-width:2px;}");
			csb.append("\n .rect_default {stroke:#999; stroke-width:2px;}");
			csb.append("\n .rect_sel {stroke:#4374D9; stroke-width:3px;}");
			
			csb.append("\n .edge_default {stroke:#999; stroke-width:1.5px;}");
			csb.append("\n .edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default {fill:#999;}");
			
			csb.append("\n .edge_default_e {stroke:#DE4F4F; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default_e {fill:#DE4F4F;}");
			csb.append("\n .edge_default_s {stroke:#469840; stroke-width:1.5px;}");
			csb.append("\n .marker_default_s {fill:#469840;}");
			
			csb.append("\n .edge_cond {stroke:#4374D9; stroke-width:1.9px;}");
			csb.append("\n .edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}");
			csb.append("\n .marker_cond {fill:#4374D9;}");
			
			csb.append("\n .edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}");
			csb.append("\n .marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}");
			org.w3c.dom.Element elCSS = svgDoc.createElementNS(svgNS,"style");
			elCSS.setTextContent(csb.toString());
			svgRoot.appendChild(elCSS);
			
			SVGGraphics2D g = new SVGGraphics2D(svgDoc);
			
			PNGTranscoder transcoder = new PNGTranscoder();
			transcoder.addTranscodingHint(PNGTranscoder.KEY_WIDTH, svg_w);
			transcoder.addTranscodingHint(PNGTranscoder.KEY_HEIGHT, svg_h);
			
			os = new ByteArrayOutputStream();
			TranscoderOutput transcoderOutput = new TranscoderOutput(os);
			transcoder.transcode( new TranscoderInput(g.getDOMFactory()), transcoderOutput);
			os.flush();
			String imgData = new String(com.itextpdf.text.pdf.codec.Base64.encodeBytes(((ByteArrayOutputStream) os).toByteArray()));
			os.close();
			
			hsb.append("<!DOCTYPE html><html>");
			hsb.append("<head><meta http-equiv='Content-Type' content='application/xhtml+xml; charset=utf-8' /></head>");
			hsb.append("<body>");
			
			Float perImg_w = 1.0f;
			Float perImg_h = 1.0f;
			if(svg_w>doc.getPageSize().getWidth()) perImg_w = (doc.getPageSize().getWidth()/svg_w);
			if(svg_h>doc.getPageSize().getHeight()) perImg_h = (doc.getPageSize().getHeight()/svg_h);
			Float perImg = 1.0f;
			if(perImg_w<1 || perImg_h<1){
				perImg = (perImg_w<perImg_h)? perImg_w:perImg_h;
				
				svg_w = svg_w*perImg;
				svg_h = svg_h*perImg;
			}
			hsb.append("<div style='text-align:center;'>");
			hsb.append("<img src='data:image/png;base64,"+imgData+"' style='width:"+svg_w+";height:"+svg_h+";' />");
			hsb.append("</div>");
			
			hsb.append("</body>");
			hsb.append("</html>");
		}else if("c1601_img".equals(c)){
			String job_kind = CommonUtil.isNull(paramMap.get("job_kind"));
			
			String file_name = CommonUtil.getMessage("CATEGORY.GB.16")+"_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+".png";
			if( user_agent.contains("Trident") || user_agent.contains("Edge") ) {
	        	response.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
			}else{
	    		response.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
			
			String svg_t = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("svg_t")))
								.replaceAll("url\\(\"","url(").replaceAll("\"\\)",")")
								.replaceAll("xmlns:NS[0-9]+=\"http://www.w3.org/XML/1998/namespace\"","")
								.replaceAll("NS[0-9]+:space","xml:space");
			
			Float svg_w = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_w")))+50.0f;
			Float svg_h = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_h")))+50.0f;
			Float svg_x = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_x")))-20.0f;
			Float svg_y = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_y")))-20.0f;
			
			//System.out.println(svg_t);
			
			String svgNS = "http://www.w3.org/2000/svg";
			
			StringBuffer ssb = new StringBuffer();
			ssb.append(svg_t);
			
			String parser = XMLResourceDescriptor.getXMLParserClassName();
			SAXSVGDocumentFactory sax = new SAXSVGDocumentFactory(parser);
			SVGDocument svgDoc = sax.createSVGDocument(null,new StringReader(ssb.toString()) );
			
			org.w3c.dom.Element svgRoot = svgDoc.getElementById("ly_svg");
			svgRoot.setAttribute("width",svg_w+"");
			svgRoot.setAttribute("height",svg_h+"");
			svgRoot.setAttribute("viewBox",svg_x+" "+svg_y+" "+svg_w+" "+svg_h+"");
			
			csb.append("\n .clusters rect {fill: #ffffff;stroke: #999;stroke-width: 2.0px;}");
			csb.append("\n .clusters tspan {font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;}");
			csb.append("\n text {font-family:맑은 고딕;font-size:11px;}");
			
			csb.append("\n .rect_warn {stroke:#DE4F4F; stroke-width:2px;}");
			csb.append("\n .rect_default {stroke:#999; stroke-width:2px;}");
			csb.append("\n .rect_sel {stroke:#4374D9; stroke-width:3px;}");
			
			csb.append("\n .edge_default {stroke:#999; stroke-width:1.5px;}");
			csb.append("\n .edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default {fill:#999;}");
			
			csb.append("\n .edge_default_e {stroke:#DE4F4F; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default_e {fill:#DE4F4F;}");
			csb.append("\n .edge_default_s {stroke:#469840; stroke-width:1.5px;}");
			csb.append("\n .marker_default_s {fill:#469840;}");
			
			csb.append("\n .edge_cond {stroke:#4374D9; stroke-width:1.9px;}");
			csb.append("\n .edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}");
			csb.append("\n .marker_cond {fill:#4374D9;}");
			
			csb.append("\n .edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}");
			csb.append("\n .marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}");
			org.w3c.dom.Element elCSS = svgDoc.createElementNS(svgNS,"style");
			elCSS.setTextContent(csb.toString());
			svgRoot.appendChild(elCSS);
			
			SVGGraphics2D g = new SVGGraphics2D(svgDoc);
			
			PNGTranscoder transcoder = new PNGTranscoder();
			transcoder.addTranscodingHint(PNGTranscoder.KEY_WIDTH, svg_w);
			transcoder.addTranscodingHint(PNGTranscoder.KEY_HEIGHT, svg_h);
			
			os = response.getOutputStream();
			TranscoderOutput transcoderOutput = new TranscoderOutput(os);
			transcoder.transcode( new TranscoderInput(g.getDOMFactory()), transcoderOutput);
			os.flush();
			os.close();
			
		}else if("c1601_pdf".equals(c)){
			String job_kind = CommonUtil.isNull(paramMap.get("job_kind"));
			
			String file_name = CommonUtil.getMessage("CATEGORY.GB.16")+"_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+".pdf";
			if( user_agent.contains("Trident") || user_agent.contains("Edge") ) {
	        	response.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
			}else{
	    		response.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
			
			String svg_t = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("svg_t")))
							.replaceAll("url\\(\"","url(").replaceAll("\"\\)",")")
							.replaceAll("xmlns:NS[0-9]+=\"http://www.w3.org/XML/1998/namespace\"","")
							.replaceAll("NS[0-9]+:space","xml:space");
			
			Float svg_w = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_w")))+50.0f;
			Float svg_h = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_h")))+50.0f;
			Float svg_x = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_x")))-20.0f;
			Float svg_y = Float.parseFloat(CommonUtil.isNull(paramMap.get("svg_y")))-20.0f;
			
			//System.out.println(svg_t);
			
			String svgNS = "http://www.w3.org/2000/svg";
			if(svg_w>svg_h) doc = new Document(PageSize.A4.rotate(), 50, 20, 20, 50);
			else doc = new Document(PageSize.A4, 50, 20, 20, 50);
			pw = PdfWriter.getInstance(doc, response.getOutputStream());
			//pw.setInitialLeading(12.5f);
			doc.open();
			
			StringBuffer ssb = new StringBuffer();
			ssb.append(svg_t);
			
			String parser = XMLResourceDescriptor.getXMLParserClassName();
			SAXSVGDocumentFactory sax = new SAXSVGDocumentFactory(parser);
			SVGDocument svgDoc = sax.createSVGDocument(null,new StringReader(ssb.toString()) );
			
			org.w3c.dom.Element svgRoot = svgDoc.getElementById("ly_svg");
			svgRoot.setAttribute("width",svg_w+"");
			svgRoot.setAttribute("height",svg_h+"");
			svgRoot.setAttribute("viewBox",svg_x+" "+svg_y+" "+svg_w+" "+svg_h+"");
			
			csb.append("\n .clusters rect {fill: #ffffff;stroke: #999;stroke-width: 2.0px;}");
			csb.append("\n .clusters tspan {font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;}");
			csb.append("\n text {font-family:맑은 고딕;font-size:11px;}");
			
			csb.append("\n .rect_warn {stroke:#DE4F4F; stroke-width:2px;}");
			csb.append("\n .rect_default {stroke:#999; stroke-width:2px;}");
			csb.append("\n .rect_sel {stroke:#4374D9; stroke-width:3px;}");
			
			csb.append("\n .edge_default {stroke:#999; stroke-width:1.5px;}");
			csb.append("\n .edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default {fill:#999;}");
			
			csb.append("\n .edge_default_e {stroke:#DE4F4F; stroke-width:1.5px; stroke-dasharray:5,5}");
			csb.append("\n .marker_default_e {fill:#DE4F4F;}");
			csb.append("\n .edge_default_s {stroke:#469840; stroke-width:1.5px;}");
			csb.append("\n .marker_default_s {fill:#469840;}");
			
			csb.append("\n .edge_cond {stroke:#4374D9; stroke-width:1.9px;}");
			csb.append("\n .edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}");
			csb.append("\n .marker_cond {fill:#4374D9;}");
			
			csb.append("\n .edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}");
			csb.append("\n .marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}");
			org.w3c.dom.Element elCSS = svgDoc.createElementNS(svgNS,"style");
			elCSS.setTextContent(csb.toString());
			svgRoot.appendChild(elCSS);
			
			SVGGraphics2D g = new SVGGraphics2D(svgDoc);
			
			PNGTranscoder transcoder = new PNGTranscoder();
			transcoder.addTranscodingHint(PNGTranscoder.KEY_WIDTH, svg_w);
			transcoder.addTranscodingHint(PNGTranscoder.KEY_HEIGHT, svg_h);
			
			os = new ByteArrayOutputStream();
			TranscoderOutput transcoderOutput = new TranscoderOutput(os);
			transcoder.transcode( new TranscoderInput(g.getDOMFactory()), transcoderOutput);
			os.flush();
			String imgData = new String(com.itextpdf.text.pdf.codec.Base64.encodeBytes(((ByteArrayOutputStream) os).toByteArray()));
			os.close();
			
			hsb.append("<!DOCTYPE html><html>");
			hsb.append("<head><meta http-equiv='Content-Type' content='application/xhtml+xml; charset=utf-8' /></head>");
			hsb.append("<body>");
			
			Float perImg_w = 1.0f;
			Float perImg_h = 1.0f;
			if(svg_w>doc.getPageSize().getWidth()) perImg_w = (doc.getPageSize().getWidth()/svg_w);
			if(svg_h>doc.getPageSize().getHeight()) perImg_h = (doc.getPageSize().getHeight()/svg_h);
			Float perImg = 1.0f;
			if(perImg_w<1 || perImg_h<1){
				perImg = (perImg_w<perImg_h)? perImg_w:perImg_h;
				
				svg_w = svg_w*perImg;
				svg_h = svg_h*perImg;
			}
			hsb.append("<div style='text-align:center;'>");
			hsb.append("<img src='data:image/png;base64,"+imgData+"' style='width:"+svg_w+";height:"+svg_h+";' />");
			hsb.append("</div>");
			
			hsb.append("</body>");
			hsb.append("</html>");
		}
		
		if(c.indexOf("_pdf")>-1){
			CSSResolver cssResolver = new StyleAttrCSSResolver();
			cssResolver.addCss(XMLWorkerHelper.getCSS(new ByteArrayInputStream(csb.toString().getBytes())));
			
			XMLWorkerFontProvider fontProvider = new XMLWorkerFontProvider(XMLWorkerFontProvider.DONTLOOKFORFONTS);
			fontProvider.register(CommonUtil.getWebRootPath()+"/jsp/works/common/malgun.ttf", "MalgunGothic");
			CssAppliers cssAppliers = new CssAppliersImpl(fontProvider);
			
			HtmlPipelineContext htmlContext = new HtmlPipelineContext(cssAppliers);
			htmlContext.setTagFactory(Tags.getHtmlTagProcessorFactory());
			
			PdfWriterPipeline pdf = new PdfWriterPipeline(doc, pw);
			HtmlPipeline html = new HtmlPipeline(htmlContext, pdf);
			CssResolverPipeline css = new CssResolverPipeline(cssResolver, html);
			
			htmlContext.setTagFactory(Tags.getHtmlTagProcessorFactory());
		    htmlContext.setImageProvider(new Base64ImageProvider());
			
			XMLParser xmlParser = new XMLParser(new XMLWorker(css, true), Charset.forName("UTF-8"));
			xmlParser.parse(new StringReader(hsb.toString()));
		}
		
		out.clear();
		out = pageContext.pushBody();
	}catch(Exception e){
		System.out.println("pdfDown Error : "+e);
	}finally{
		try {if(doc!=null) doc.close();}catch(Exception e){}
		try {if(pw!=null) pw.close();}catch(Exception e){}
		try {if(os!=null) os.close();}catch(Exception e){}
		
	}	
	
%>