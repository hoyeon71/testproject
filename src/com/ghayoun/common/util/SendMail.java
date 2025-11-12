package com.ghayoun.common.util;

import java.util.Properties;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.mail.internet.MimeUtility;
import javax.mail.BodyPart;
import javax.mail.Message;
import javax.mail.Multipart;
import javax.activation.*;
import java.util.*;

public class SendMail {

	
	/*
	public static void senderMail(	String fAddress,                                      
									String tAddress,                                      
									String title,                                         
									String content,
									String fUserNm) throws Exception {
    
		try{
			String MAIL_HOST         	= CommonUtil.getMessage("MAIL.HOST");
			//String MAIL_AUTH_ID         = CommonUtil.getMessage("MAIL.AUTH.ID");
			//String MAIL_AUTH_PW         = CommonUtil.getMessage("MAIL.AUTH.PW");
			
			String fromEmail 		= CommonUtil.getMessage("COM.EMAIL");
			String fromUserNm 		= CommonUtil.getMessage("COM.NM");
			
			if( fAddress != null && !fAddress.equals("") ){
				fromEmail = fAddress;
			}
			if( fUserNm != null && !fUserNm.equals("") ){
				fromUserNm = fUserNm;
			}
			
			//MyAuthenticator auth = new MyAuthenticator (MAIL_AUTH_ID,MAIL_AUTH_PW);
			Properties props = new Properties();
			Transport transport = null;
			//props.put("mail.MailTransport.protocol", "smtp");
			props.put("mail.smtp.host", MAIL_HOST); 
			//props.put("mail.smtp.auth", "true");
			//Session MailSession = Session.getInstance(props, auth);
			Session MailSession = Session.getInstance(props,null);
			Message mailMessage = new MimeMessage(MailSession); 
			InternetAddress add=new InternetAddress();  
			add.setAddress(fromEmail); 
			add.setPersonal(fromUserNm, "UTF-8"); 
		    mailMessage.setFrom(add);  
			mailMessage.setRecipient(Message.RecipientType.TO, new InternetAddress(tAddress)); 
			mailMessage.setSentDate(new Date()); 
			mailMessage.setContent(content,"text/html;charset=UTF-8"); 
			mailMessage.setSubject(MimeUtility.encodeText(title, "UTF-8", "B")); 
	
			Multipart multipart = new MimeMultipart();    
			MimeBodyPart mbp1 = new MimeBodyPart();
			mbp1.setText(new String(title.getBytes("8859_1"),"UTF-8"));
			multipart.addBodyPart(mbp1);  
			transport = MailSession.getTransport("smtp");
			//transport.connect(MAIL_HOST,MAIL_AUTH_ID,MAIL_AUTH_PW);
			transport.send(mailMessage);
			transport.close();
	      		                                                                              
		}catch (MessagingException e){                                                        
			e.printStackTrace();
		}                                                                                     
	}          
	*/
	
	public static void senderMail(	String fAddress,
									String tAddress,
									String title,
									String content,
									String charset, 
									String mailhost ,String authId , String authpwd ) throws Exception {
    try{
		MyAuthenticator auth = null;
		if(authId!=null && !"".equals(authId)) auth = new MyAuthenticator (authId,authpwd);
		
		Properties props = new Properties();
		props.put("mail.MailTransport.protocol", "smtp");
		props.put("mail.smtp.host", mailhost);
		if(auth!=null) props.put("mail.smtp.auth", "true");
		
		Session MailSession = Session.getInstance(props, auth);
		Message mailMessage = new MimeMessage(MailSession);
		InternetAddress add=new InternetAddress();
		add.setAddress(fAddress);
		mailMessage.setFrom(add);
		mailMessage.setRecipient(Message.RecipientType.TO, new InternetAddress(tAddress));
		mailMessage.setSentDate(new Date());
		mailMessage.setContent(content,"text/html;charset="+charset);
		mailMessage.setSubject(title);

		Multipart multipart = new MimeMultipart();
		MimeBodyPart mbp1 = new MimeBodyPart();
		mbp1.setText(title);
		multipart.addBodyPart(mbp1);
		Transport transport = MailSession.getTransport("smtp");
		if(auth!=null) transport.connect(mailhost,authId,authpwd);
		transport.send(mailMessage);
		transport.close();

   	}catch (MessagingException e){
   		e.printStackTrace();
    }
  }

	public static void senderMailFile(	String fAddress,
									String tAddress,
									String title,
									String content,String filename , String mailhost ,String authId , String authpwd  ) throws Exception {
		try{
			Properties props = System.getProperties();
			props.put("mail.smtp.host", mailhost);
			Session session = Session.getInstance(props, null);
			Message message = new MimeMessage(session);
			message.setFrom(new InternetAddress(fAddress));
			message.addRecipient(Message.RecipientType.TO, new InternetAddress(tAddress));

			message.setSubject(title);
			BodyPart messageBodyPart = new MimeBodyPart();
			messageBodyPart.setText(content);

			Multipart multipart = new MimeMultipart();
			multipart.addBodyPart(messageBodyPart);
			messageBodyPart = new MimeBodyPart();
			DataSource source = new FileDataSource(filename);
			messageBodyPart.setDataHandler(new DataHandler(source));
			//messageBodyPart.setFileName(new String(filename.getBytes("8859_1"),"KSC5601"));
			messageBodyPart.setFileName(filename);
			multipart.addBodyPart(messageBodyPart);
			message.setContent(multipart);
			message.setSentDate(new Date());
			Transport.send(message);

        }catch (MessagingException e){
        }

}

}

class MyAuthenticator extends javax.mail.Authenticator
{
	String smtpUsername = null;
	String smtpPassword = null;


	public MyAuthenticator(String username, String password)
	{
		smtpUsername = username;
		smtpPassword = password;
	}


	protected javax.mail.PasswordAuthentication getPasswordAuthentication()
	{
		return new javax.mail.PasswordAuthentication(smtpUsername,smtpPassword);
	}


}

