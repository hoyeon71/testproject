package com.ghayoun.mina;

import java.nio.charset.Charset;
import org.apache.mina.core.session.IoSession;
import org.apache.mina.filter.codec.*;
import org.apache.mina.filter.codec.textline.*;

public class CustomTextLineCodecFactory implements ProtocolCodecFactory {
	private final TextLineEncoder encoder;
	private final TextLineDecoder decoder;

	public CustomTextLineCodecFactory() {
		this(Charset.forName("UTF-8"));
	}

	public CustomTextLineCodecFactory(Charset charset) {
		this.encoder = new TextLineEncoder(charset, LineDelimiter.NUL);
		this.decoder = new TextLineDecoder(charset, LineDelimiter.NUL);
		
		this.encoder.setMaxLineLength(Integer.MAX_VALUE);
		this.decoder.setMaxLineLength(Integer.MAX_VALUE);
	}

	public CustomTextLineCodecFactory(Charset charset, String encodingDelimiter,
									String decodingDelimiter) {
		this.encoder = new TextLineEncoder(charset, encodingDelimiter);
		this.decoder = new TextLineDecoder(charset, decodingDelimiter);
		
		this.encoder.setMaxLineLength(Integer.MAX_VALUE);
		this.decoder.setMaxLineLength(Integer.MAX_VALUE);
	}

	public CustomTextLineCodecFactory(Charset charset,
			LineDelimiter encodingDelimiter, LineDelimiter decodingDelimiter) {
		this.encoder = new TextLineEncoder(charset, encodingDelimiter);
		this.decoder = new TextLineDecoder(charset, decodingDelimiter);
		
		this.encoder.setMaxLineLength(Integer.MAX_VALUE);
		this.decoder.setMaxLineLength(Integer.MAX_VALUE);
	}

	public ProtocolEncoder getEncoder(IoSession session) {
		return this.encoder;
	}

	public ProtocolDecoder getDecoder(IoSession session) {
		return this.decoder;
	}

	public int getEncoderMaxLineLength() {
		return this.encoder.getMaxLineLength();
	}

	public void setEncoderMaxLineLength(int maxLineLength) {
		this.encoder.setMaxLineLength(maxLineLength);
	}

	public int getDecoderMaxLineLength() {
		return this.decoder.getMaxLineLength();
	}

	public void setDecoderMaxLineLength(int maxLineLength) {
		this.decoder.setMaxLineLength(maxLineLength);
	}
}