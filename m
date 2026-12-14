Delivery-date: Mon, 14 Dec 2026 08:11:08 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0DE-001oTX-0w
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:11:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E6AAA200A6A
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:11:07 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=V1OHgjDt;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=CtEgEFVK;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232267;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8LmsWf50i5NtInYWPc/T52uQ7MPuBRyJlc9KEghiiok=;
	b=avCQ5hISx/dPMEwr+nv9Iy3MLwXH94PsZW8TzekFfVRXGwsTbfKkSaKQFFh34pvqHexDND
	tdAKNRGeKXmiAo9/7Hc3XMsIpVKXU42eI2BtURHCkOdWUAmhbvOFLI2O0jlKmMew31btKk
	IlfOHseOLsludHfzSjWjLmEvgliYQAE86rqQudmZKl+v8duIqIZ8e8FGU+jPRUTfu5Abvk
	KLFvKrZxfO06fJMhiXaxf4f7Q7A7c+c5k0D4iLCl2JhUrxHi5yM2t3ALOyCqFAylRbrHEY
	xEa+j+xW12YZ0CGq8KoFdS0JC7N+lYlWFQEYV39tNKAD8qYHNBiLluFZn+LK0A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=V1OHgjDt;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=CtEgEFVK;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232267; a=rsa-sha256;
	cv=pass;
	b=NCT0/8EE+jLNgB5gZq4yfazU9+3pAXRXTMDCpMUM34Wlz2jGmSQDJkiaYqbpwBhPBH2B0Z
	ioWyU19buVKBBEHA8fUqYn7A4s6lccCRvIBoAjkW3mYKT+jO/8/fZlce6cHKnV1MrkfbuG
	gFXGOVkyBQPHIZJzDp/NhjkbKvHaqKQ1VL6XB1tZ7RYl/ROLMDT3c+juY59MXzvoJO1Nsd
	4VMZDSaOEhFjl0Y3w/pXUA+8+MrnFfELZZjPgElBLjYkVavKDWFI9Z2rYk5XWtgW20i26i
	k/P6u02C7JgrWDCYNudqyF8hlDf/jhounqTQx2r4y41BpSH5ZDtExenOxMEHNg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8LmsWf50i5NtInYWPc/T52uQ7MPuBRyJlc9KEghiiok=; b=V1OHgjDtD3QtxP
	snYkUBOqhcTRiIeIGbrkYgV+bKvIpp0w4gqgfmm0Dqyx+1sMBRtxI4VsB3daBiSOLedXxQHjvm/7R
	JBF08rPHlOPfC5YFS8C/ykUITjXDL4ecxoNwOPBCNybeIpvaWTHH+/7iAkn5YZkdRdi1CdWUosXA2
	jjgNuMcSFrumgZHj0BAkNtJuJP00KO78kK9Dfykzp0WUD0HCRA3GDFkEBbLPFIZYkWuUH015uTnua
	5NMT3IKxQ5gpmdtfwa7gCjMKQX20+2Ynk9H/22ogMcnSh+B72G2WusGuawFcjSrQJLEdp7EDlWzOP
	wou/TihC05LUWMqAXRpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0CJ-00000006OrT-1V46;
	Mon, 14 Dec 2026 07:10:11 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0CG-00000006OqG-2PyZ
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:10:09 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EA631201892;
	Mon, 14 Dec 2026 08:10:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8LmsWf50i5NtInYWPc/T52uQ7MPuBRyJlc9KEghiiok=;
	b=CtEgEFVKIu43L9dv19Wfl4N4nrPTj51pWEeJgmkmDe3r72nz2wMAVmMpAuFU1+T2ueda5c
	1wIiJPc072RBaXJFBbppwjisHEQw1Eux+SqSI+av7RriKxYJiJ5/P6ncgD7PJBWTnCgAnS
	ZPbVZW1xXOUTRqHmll9DQIpeww2si0jLkn/8Q+STTjhECYLq5zkjAL/EP6yMAx2Ue61dig
	gsEpvG7lW2GVwMZnHiw+SxBZv7bSeOMEl5fz3Q/ERcuqX/HrknS6/glrNc4ZYmD67TIOpn
	2a0Pj6rKBP0uOchZHHkPWN1NDR9YN6zgJLlLVb57Dp6BpgaG7v1xh/2zjOQyQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8LmsWf50i5NtInYWPc/T52uQ7MPuBRyJlc9KEghiiok=;
	b=gtPAbblknYud1IfUyU6X4gOCKsfMRPe8On6d/1q3Cw0KyQJ83XvAKDjvH++lC91mtzmI09
	Ve/dXcnBR5wGPR7faN/E3WFhqHIt7PcnmEd+QJUdLC94em4elRzijHUGMF6No3W4uQNLJ5
	sbz/dHYukJZrPjFpybvjhhfxvQc3ubl54vYqHukPwr+kncLok0lyhvpZPtzdWRNVAkWt4S
	ZyfEIGzMkYZsMvvNSnH1OUXW3V9LRMrKTON0oiA0BooH63VT/OAbGrgkt7wvvyHYDWwYSD
	DycBfr2F3g+V8fEtKdjXetaU1CB2mPshKpzOCmD2LIJRpt6hwcu7Ip5vx7KTtA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232206; a=rsa-sha256;
	cv=none;
	b=Inu+g3G8rt1/E1kfPsPXGQfnr0FCTyEjUumre+WBwO2j4KPohgLGLMcTRf1f6vzAEH8CZe
	NHMicW6XBSZGDXf8WNUDOwvWyPrYA0G2nSDboqkcAKc+QFszFjmcWGZc2ZZdgvq77Abnrs
	mGx88iR05bG42ukjnXJB3BneTFXR46a3FpoJ+8hXzdXI1glt+NkxvPrIg9ip/clBU/dvlY
	U7F+aDfPMdqzOw5x6De694orALmr6A3RHdiex8yLPxLd9ZZLIlIX8HxjZvSbWveLkCz1wb
	9UqphoLQbRXkegV+Oe5jBe3EM93vE/2sxg+dgQ9zDXvMoCOBt1uVbEfLciv0ZQ==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id D9307FF89B;
	Mon, 14 Dec 2026 08:10:06 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20260218124307.2358552-1-m.felsch@pengutronix.de>
References: <20260218124307.2358552-1-m.felsch@pengutronix.de>
Subject: Re: [PATCH] eeprom: at24: verify that chip is accessible during
 probe
Message-Id: <179723220688.706847.2499817043067979312.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:10:06 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231008_768371_4DFA113B 
X-CRM114-Status: UNSURE (   6.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 18 Feb 2026 13:42:48 +0100, Marco Felsch wrote: >
    Perform a basic sanity check to verify that the EEPROM is actually > accessible
    by reading 1-byte. Linux does the same sanity check for all > [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: E6AAA200A6A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: cga78dd1j9u58taxqozykhddfaa9qde3


On Wed, 18 Feb 2026 13:42:48 +0100, Marco Felsch wrote:
> Perform a basic sanity check to verify that the EEPROM is actually
> accessible by reading 1-byte. Linux does the same sanity check for all
> non-ACPI platforms.
> 
> 

Applied, thanks!

[1/1] eeprom: at24: verify that chip is accessible during probe
      https://git.pengutronix.de/cgit/barebox/commit/?id=98b3e32c4304 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



