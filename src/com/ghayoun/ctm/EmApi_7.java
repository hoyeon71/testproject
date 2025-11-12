package com.ghayoun.ctm;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.text.*;
import javax.xml.soap.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

import javax.xml.bind.*;
import com.bmc.ctmem.emapi.*;
import com.bmc.ctmem.schema700.*;

public class EmApi_7 {
	private static final EmApi_7 emApi = new EmApi_7();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	
	private ObjectFactory objectFactory = new ObjectFactory();
	private static String user_token = "";
	private EmApi_7(){
		Properties props = System.getProperties();
		props.setProperty("org.omg.CORBA.ORBClass", "org.jacorb.orb.ORB");
		//props.setProperty("org.omg.CORBA.ORBSingletonClass", "org.jacorb.orb.ORBSingleton");
		props.setProperty("ORBid",CommonUtil.getMessage("host.prop."+CommonUtil.getMessage("init.host"))+".jacorb");
		
		EMXMLInvoker.init((String[]) null, props);
		
	}
	
	public static EmApi_7 getInstance(){
		return emApi;
	}
	
	private Marshaller marshalling(JAXBContext context) throws JAXBException {
		 
		Marshaller marshaller = context.createMarshaller();
			
		marshaller.setProperty(Marshaller.JAXB_ENCODING, "ISO-8859-1");
		marshaller.setProperty(Marshaller.JAXB_FORMATTED_OUTPUT,  Boolean.TRUE); 
		marshaller.setProperty(Marshaller.JAXB_FRAGMENT,   Boolean.TRUE);	
		 
		marshaller.setProperty("com.sun.xml.bind.namespacePrefixMapper", new com.sun.xml.bind.marshaller.NamespacePrefixMapper() {
			
			@Override
			public String getPreferredPrefix(String arg0, String arg1, boolean arg2) {
				return "ctmem";
			}
		});

		return marshaller;
	}
	private String marshllingAdd(java.io.StringWriter sw){

		 String reqXml = ""; 
		 reqXml+= "<?xml version='1.0' encoding='ISO-8859-1'?>";
		 reqXml+= "<SOAP-ENV:Envelope xmlns:SOAP-ENV='http://schemas.xmlsoap.org/soap/envelope/'>";
		 reqXml+= "<SOAP-ENV:Body>";
		 reqXml+= sw.toString();
		 reqXml+= "</SOAP-ENV:Body>";
		 reqXml+= "</SOAP-ENV:Envelope>";
		 
		 return reqXml;
	}
	
	private EMXMLInvoker getInvoker(){
		return new EMXMLInvoker(new GSRComponent(CommonUtil.getMessage("CTM.EM.GSR")));
	}
	private boolean chkUserToken() throws InvokeException, Exception{
		
		boolean bChk = false;
		if(!"".equals(user_token)){
			InputStream is = null;
			try{
				EMXMLInvoker ivk = this.getInvoker();
				
				RequestCheckUserTokenType reqType = objectFactory.createRequestCheckUserTokenType();
				reqType.setUserToken(user_token);
				
				StringWriter sw 			= new StringWriter();
				Marshaller marshaller = this.marshalling(JAXBContext.newInstance(RequestCheckUserTokenType.class));
				marshaller.marshal(objectFactory.createRequestCheckUserToken(reqType), sw);
				String reqXml = this.marshllingAdd(sw);
				
				logger.debug("EmApi - chkUserToken[reqXml]\n"+reqXml);
				String resXml 	= ivk.invoke(reqXml);
				logger.debug("EmApi - chkUserToken[resXml]\n"+resXml);
				
				is = new ByteArrayInputStream(resXml.getBytes());
				SOAPBody soapBody = MessageFactory.newInstance().createMessage(null,is).getSOAPBody();
				
				if(!"Fault".equals(soapBody.getFirstChild().getLocalName())){
					bChk = true;
				}
				
			}catch (InvokeException ivke) {
				throw ivke;
	        }catch(Exception e){
	        	throw e;
			}finally{
				try{if(is!=null) is.close();is=null;}catch(Exception e){}
			}
		}
		
		return bChk;
	}
	public void initUserToken() throws InvokeException, Exception{
		
		if(!chkUserToken()){
			user_token = "";
			InputStream is = null;
			try{
				EMXMLInvoker ivk = this.getInvoker();
				
				RequestUserRegistrationType reqType = objectFactory.createRequestUserRegistrationType();
				reqType.setUserName(CommonUtil.getMessage("CTM.EM.ID"));
				reqType.setPassword(ivk.BuildPasswordString(CommonUtil.toCrypDec(CommonUtil.getMessage("CTM.EM.PW"))));
				reqType.setTimeout("60000");
				
				StringWriter sw 			= new StringWriter();
				Marshaller marshaller = this.marshalling(JAXBContext.newInstance(RequestUserRegistrationType.class));
				marshaller.marshal(objectFactory.createRequestRegister(reqType), sw);
				String reqXml = this.marshllingAdd(sw);
				
				logger.debug("EmApi - initUserToken[reqXml]\n"+reqXml);
				String resXml 	= ivk.invoke(reqXml);
				logger.debug("EmApi - initUserToken[resXml]\n"+resXml);
				
				is = new ByteArrayInputStream(resXml.getBytes());
				SOAPBody soapBody = MessageFactory.newInstance().createMessage(null,is).getSOAPBody();
				
				Unmarshaller unmarshaller = null;
				if("Fault".equals(soapBody.getFirstChild().getLocalName())){
					unmarshaller = JAXBContext.newInstance(ErrorType.class).createUnmarshaller();
					ErrorType resType = (ErrorType)unmarshaller.unmarshal(soapBody.getElementsByTagName("ctmem:error").item(0));
					
					throw new Exception(resType.getErrorMessage());
				}else{
					unmarshaller = JAXBContext.newInstance(ResponseUserRegistrationType.class).createUnmarshaller();
					ResponseUserRegistrationType _resType = objectFactory.createResponseUserRegistrationType();
					JAXBElement<ResponseUserRegistrationType> resType = unmarshaller.unmarshal(soapBody.getFirstChild(), objectFactory.createResponseRegister(_resType).getDeclaredType());
					
					user_token = resType.getValue().getUserToken();
				}
				
			}catch (InvokeException ivke) {
				throw ivke;
	        }catch(Exception e){
	        	throw e;
			}finally{
				try{if(is!=null) is.close();is=null;}catch(Exception e){}
			}
		}
		
	}
	
	public void addCond(JobBean bean){
		
		InputStream is = null;
		try{
			initUserToken();
			
			EMXMLInvoker ivk = this.getInvoker();
			
			RequestAddConditionType reqType = objectFactory.createRequestAddConditionType();
			reqType.setUserToken(user_token);
			reqType.setControlM(CommonUtil.isNull(bean.getData_center()));
			
			ConditionType condType = new ConditionType();
			condType.setName(CommonUtil.isNull(bean.getCtm_cond()));
			condType.setOdate(bean.getOrder_ymd().substring(4));
			reqType.setCondition(condType);
			
			StringWriter sw 			= new StringWriter();
			Marshaller marshaller = this.marshalling(JAXBContext.newInstance(RequestAddConditionType.class));
			
			marshaller.marshal(objectFactory.createRequestAddCondition(reqType), sw);
			
			String reqXml = this.marshllingAdd(sw);
			
			logger.debug("EmApi - addCond[reqXml]\n"+reqXml);
			String resXml 	= ivk.invoke(reqXml);
			logger.debug("EmApi - addCond[resXml]\n"+resXml);
			
			is = new ByteArrayInputStream(resXml.getBytes());
			SOAPBody soapBody = MessageFactory.newInstance().createMessage(null,is).getSOAPBody();
			
			Unmarshaller unmarshaller = null;
			if("Fault".equals(soapBody.getFirstChild().getLocalName())){
				unmarshaller = JAXBContext.newInstance(ErrorType.class).createUnmarshaller();
				ErrorType resType = (ErrorType)unmarshaller.unmarshal(soapBody.getElementsByTagName("ctmem:error").item(0));
				
				throw new Exception(resType.getErrorMessage());
			}else{
				unmarshaller = JAXBContext.newInstance(SimpleTokenResponseType.class).createUnmarshaller();
				SimpleTokenResponseType _resType = objectFactory.createSimpleTokenResponseType();
				JAXBElement<SimpleTokenResponseType> resType = unmarshaller.unmarshal(soapBody.getFirstChild(), objectFactory.createResponseAddCondition(_resType).getDeclaredType());
				
				bean.setCtm_err_yn("N");
			}
			
		}catch (InvokeException ivke) {
			bean.setCtm_err(ivke.getMessage());
			logger.error("EmApi addCond : ", ivke);
		}catch(Exception e){
			bean.setCtm_err(e.getMessage());
			logger.error("EmApi addCond : "+ e);
		}finally{
			try{if(is!=null) is.close();is=null;}catch(Exception e){}
		}
		
	}

	public void deleteCond(JobBean bean){
		
		InputStream is = null;
		try{
			initUserToken();
			
			EMXMLInvoker ivk = this.getInvoker();
			
			RequestDeleteConditionType reqType = objectFactory.createRequestDeleteConditionType();
			reqType.setUserToken(user_token);
			reqType.setControlM(CommonUtil.isNull(bean.getData_center()));
			
			ConditionType condType = new ConditionType();
			condType.setName(CommonUtil.isNull(bean.getCtm_cond()));
			condType.setOdate(bean.getOrder_ymd().substring(4));
			reqType.setCondition(condType);
			
			StringWriter sw 			= new StringWriter();
			Marshaller marshaller = this.marshalling(JAXBContext.newInstance(RequestDeleteConditionType.class));
			
			marshaller.marshal(objectFactory.createRequestDeleteCondition(reqType), sw);
			
			String reqXml = this.marshllingAdd(sw);
			
			logger.debug("EmApi - deleteCond[reqXml]\n"+reqXml);
			String resXml 	= ivk.invoke(reqXml);
			logger.debug("EmApi - deleteCond[resXml]\n"+resXml);
			
			is = new ByteArrayInputStream(resXml.getBytes());
			SOAPBody soapBody = MessageFactory.newInstance().createMessage(null,is).getSOAPBody();
			
			Unmarshaller unmarshaller = null;
			if("Fault".equals(soapBody.getFirstChild().getLocalName())){
				unmarshaller = JAXBContext.newInstance(ErrorType.class).createUnmarshaller();
				ErrorType resType = (ErrorType)unmarshaller.unmarshal(soapBody.getElementsByTagName("ctmem:error").item(0));
				
				throw new Exception(resType.getErrorMessage());
			}else{
				unmarshaller = JAXBContext.newInstance(SimpleTokenResponseType.class).createUnmarshaller();
				SimpleTokenResponseType _resType = objectFactory.createSimpleTokenResponseType();
				JAXBElement<SimpleTokenResponseType> resType = unmarshaller.unmarshal(soapBody.getFirstChild(), objectFactory.createResponseDeleteCondition(_resType).getDeclaredType());
				
				bean.setCtm_err_yn("N");
			}
			
		}catch (InvokeException ivke) {
			bean.setCtm_err(ivke.getMessage());
			logger.error("EmApi deleteCond : ", ivke);
		}catch(Exception e){
			bean.setCtm_err(e.getMessage());
			logger.error("EmApi deleteCond : "+ e);
		}finally{
			try{if(is!=null) is.close();is=null;}catch(Exception e){}
		}
		
	}
	
}
