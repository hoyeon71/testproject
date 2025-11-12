package com.ghayoun.common.util;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.OutputStream;
import java.security.Key;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import javax.crypto.Cipher;
import javax.crypto.CipherOutputStream;
import javax.crypto.KeyGenerator;

/*
 *  파일 암호화
 *  AES256, TripleDES168 (암호화 사용시 디렉토리에서 SecuFile.key 파일 삭제 하여야 한다.)
 */
public class SecurFile {
	public final int kBufferSize = 8192;	
	public Key key = null;
	
	public SecurFile(String file_path) throws Exception{
		initKey(new File(file_path,"SecuFile.key"));
	}
	
	public void initKey(File file) throws Exception{
		if (!file.exists()) {
			makekey(file);
		}
		
		ObjectInputStream in = new ObjectInputStream(new FileInputStream(file));
		key = (Key)in.readObject();
		in.close();
		
	}
	
	public void makekey(File file) throws IOException, NoSuchAlgorithmException{
		KeyGenerator generator = KeyGenerator.getInstance("AES");
		generator.init(256,new SecureRandom());
		
		/* DES 암호화 사용시
		KeyGenerator generator = KeyGenerator.getInstance("TripleDES"); 
		generator.init(168,new SecureRandom());*/
		
		Key key = generator.generateKey();
		ObjectOutputStream out = new ObjectOutputStream(new FileOutputStream(file));
		out.writeObject(key);
		out.close();
	}
	
	public void encrypt(File inputFile, File outputFile) throws Exception {
		doCrypto(Cipher.ENCRYPT_MODE, inputFile, outputFile);
	}
	public void decrypt(File inputFile, File outputFile) throws Exception {
		doCrypto(Cipher.DECRYPT_MODE, inputFile, outputFile);
	}

	private void doCrypto(int cipherMode, File inputFile, File outputFile) throws Exception {
		InputStream is = null;
		OutputStream os = null;
		
		try {
			Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
			
			/* DES 암호화 사용시
			Cipher cipher = Cipher.getInstance("TripleDES/ECB/PKCS5Padding");
			*/
			
			cipher.init(cipherMode, key);

			is = new FileInputStream(inputFile);
			os = new FileOutputStream(outputFile);
			
			CipherOutputStream cos = new CipherOutputStream(os, cipher );
			byte [] buffer = new byte [1024];  
			int r;  
			while ((r = is.read(buffer)) >= 0) {  
				cos.write(buffer, 0, r);  
			}
			
			cos.close();
		}catch(Exception e) {
			throw e;
		}finally{
			if(os!=null) os.close();
			if(is!=null) is.close();
		}
	}
}
