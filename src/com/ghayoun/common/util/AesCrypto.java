package com.ghayoun.common.util;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.spec.AlgorithmParameterSpec;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import org.apache.commons.codec.binary.Base64;

/*
 *  AES256 Encrypt, Decrypt
 *  256 암호화: iv -> 16, key -> 32
 */
public class AesCrypto {

	public static byte[] byteIv  = { 0x11, 0x22, 0x22, 0x33, 0x44, 0x44, 0x55, 0x66, 0x77, 0x78, 0x79, 0x12, 0x13, 0x14, 0x15, 0x16 };
	public static String strKey  = "abcdefghijklmnopqrstuvwxyz012345";
	
	public static String encrypt(String strData) throws java.io.UnsupportedEncodingException, NoSuchAlgorithmException, NoSuchPaddingException, InvalidKeyException, InvalidAlgorithmParameterException, IllegalBlockSizeException, BadPaddingException {
		byte[] byteText = strData.getBytes("UTF-8");
		AlgorithmParameterSpec aps = new IvParameterSpec(byteIv);
		SecretKeySpec sks = new SecretKeySpec(strKey.getBytes("UTF-8"), "AES");
		Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
		cipher.init(Cipher.ENCRYPT_MODE, sks, aps);
		
		return Base64.encodeBase64String(cipher.doFinal(byteText));
	}
	
	public static String decrypt(String strData) throws java.io.UnsupportedEncodingException, NoSuchAlgorithmException, NoSuchPaddingException, InvalidKeyException, InvalidAlgorithmParameterException, IllegalBlockSizeException, BadPaddingException {
		
		try{
			byte[] byteText = Base64.decodeBase64(strData);
			//byte[] byteText = strData.getBytes("UTF-8");
			AlgorithmParameterSpec aps = new IvParameterSpec(byteIv);
			SecretKeySpec sks = new SecretKeySpec(strKey.getBytes("UTF-8"), "AES");
			Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
			cipher.init(Cipher.DECRYPT_MODE, sks, aps);
			
			return new String(cipher.doFinal(byteText), "UTF-8");
			
		}catch(Exception e){
			return strData;
		}
	}
}
