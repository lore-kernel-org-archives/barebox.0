Delivery-date: Fri, 18 Dec 2026 15:46:50 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZEQ-003Goc-2W
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:46:50 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 36436200194
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:46:46 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=uh4DJj0q;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZiyFEEo+;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797605206; a=rsa-sha256;
	cv=pass;
	b=ckNPiMEWtfROD9v4sgyrSCcNPYXBMQndDLNH+KdBJE1s2Ng1U5dpTp3fP6fn4YiDmf1OeS
	yHgDCY6pRKQjtl0CU34BU8K4piqEXwCB7U63QXZHuHUiSkBLzuwEyvKqrckf9EtBdaSC5Q
	wJgYza2fMV7V5m9ISEJbFEIu2ok2gCX9p7w531YXGKJNl5JTkGUEbqp3KFAju4ThJwRxgR
	kRhNYjHNPPQ2Mme8Wy5Uycr+CtUV5L5/jRztHubLuHo7CKHMd+HvoWoYXxZxYKwAIGMW2t
	MsMkfsGdhozERSZFXiA2zF9vqnX5XhXj/t8yZSxxmXCBhsckwBoyX/iNeF6LJA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=uh4DJj0q;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZiyFEEo+;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605206;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=DjNjEikWfQANsMQSyrZTY78hiMaYvZzPJI57rJss/as=;
	b=JsEsjr5ASCUpSaSVacmX8BsyZ8oCGMgyKp4Fo9oQsTNN0JWQwMduLZXfRkLCCYhNCMu5v7
	WSh9OwRtHt7Cmx0gg6xfvMbaCnMZ2TLTtOHhewmOTxi18Vl+gWR0vLInBzDXhMFNy6gj9C
	AQrim6Y1CccVwhsF5nLTJRP5vYDCje1mejR7FTC+p4q2YvTWUw3n3kO5gFKcIkzGdTizR8
	2+uw9xKqg4XtIW1f8vOmuVxxq6i+fJTJJqFceolSn01qnf2qra6FlwHuuUKjD0teLCQkx4
	8lBm4QJraaE/WpAxwCMEuWtfV3NQPUSeHNrFQD3m4UkPa4nNn4PxwhwHrQe8Pw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DjNjEikWfQANsMQSyrZTY78hiMaYvZzPJI57rJss/as=; b=uh4DJj0q3TXi05
	tTxvXTW1psCC9VANOBr34cdpZFyjMkazBbP4MT7O9FHL3kfoYdci2MFTXIAp+o2fzAV0fl3zeqNGg
	rGLrE2nwpspSqifI6dfjdT6m16yJ8oag+O4T6rmJSEKXHujKuUSkfeO5jZ/eMJHaD1LwV6I6Y/rSy
	VgU9nr3g15Tujy3syVAh23P2ADr+u2m7tPovhKpfdoSZwED5wEwaZNFzsMnAmXSO4OIThjI8WTd++
	1T6n0541qU2KSfe6t8nc0oY4BzcI/bPBvwmykxDyQzr9WMc0JVnkSUerRAjEZHMt19GnRGTEB3MSi
	xMb6csFiubbPyGRf94Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZDt-00000002oXo-3eMh;
	Fri, 18 Dec 2026 14:46:17 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZDq-00000002oWU-1WsT
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:46:15 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 99074201B44;
	Fri, 18 Dec 2026 15:46:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DjNjEikWfQANsMQSyrZTY78hiMaYvZzPJI57rJss/as=;
	b=ZiyFEEo+AOcb3022d/Hn5TNsA1uXR6IsnpJByuqWHiJoc0hE4RlxOaPivd9nbWciFHqpe5
	GpuU2TTce6Poci/jSrz/IAIwROdms9ET179gn4DQ3yoo4ZAdj9omDvz2zJmKykhFeryGQp
	fz00JyVgyntvMzW6U/HWLveaRLe6tO7bjkNIeAhHB9klwp5tsH5Lirwm+pq5OJGMIZUi0y
	cfz7XppEz3oHtMaoPQD7ekcT4DkNmmYiHwbRZxo5suL8VkbEY9rYVnD6cU2WgCaezCF0uS
	buUtDEJiJajLPbKFv1HGxSmqE9pqYAn/w77CEL84h/bxcGWoOLxkXQ4qITzqzg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797605168; a=rsa-sha256;
	cv=none;
	b=NzgO+3Q5tLebBQwsUvbvKFFmQrtTmv7GqZj/nQ+s7CdMhcXASCjYV9L8Res80Da0HuA3QJ
	VTSRUzyc7+XSpWY5PqJ/RvRAWJDEgNh/Ih+11VdaDt6er6RvMbPlkt3REqKwx3gBs66H7m
	vt5uhUf/X245jM8te0UY6Yc/vxxliReOKSbuTrEDeJzIuXc7bnRxbNxNZc+NWmJsJF0Dqy
	FRNOgo3MuCl0/WqyVXvPerq7yY2Jw/R7LB57SAlh0shLhqnT32C+p42UGVfcCm1azTpog1
	V9zn+5fVXNV1jMpGe2JZQpgyD/gxu7IsoVu764jubvjYKnJXRmstIANUmOb0VA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DjNjEikWfQANsMQSyrZTY78hiMaYvZzPJI57rJss/as=;
	b=XPGpWtOva/lD4pbx+1vPEX6wrBBopL7c555NmBYvWxERq+2v2qvgHLqLSsf0pzznxTpYf7
	vgsjZpEIkGO+dMvLv51hXlbuehfJvXRlTyUDmKlvjz+4EKEHqH5F558sGfw0zNRfuD6vn0
	2v2S/8qiQQQ74Ss/3w8oIcvX7avYjupK4m3qWMa7ctuvlcrAKSgwpa6eHDIEomXXomxpiI
	Bl/HpWFMHWxBhKtssaFQ4g2yL6vx4Pbqfy5zmJsIsfjjnU4DXTdYxU6FxcS5K+13faBzI8
	BSWgGo4HjovpZjuLRLmxOHzBKLwlRlM1fnpyg5AzCQHLaBI+/OLR+jKC5w6qlg==
Message-ID: <bf99c14c-3907-4037-967c-a43485654fa0@pengutronix.de>
Date: Fri, 18 Dec 2026 15:46:07 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/13] MIPS: stop suppressing format warnings
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
 <20261218143820.2840195-14-eagle.alexander923@gmail.com>
 <bc565ff7-40e8-417c-9e1a-6073e6287b1a@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <bc565ff7-40e8-417c-9e1a-6073e6287b1a@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_064614_555578_7364B708 
X-CRM114-Status: GOOD (  18.02  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 12/18/26 3:45 PM, Ahmad Fatoum wrote: > Hello Alexander,
    > > On 12/18/26 3:38 PM, Alexander Shiyan wrote: >> arch/mips/Makefile disables
    -Wformat together with -Wuninitialized and >> -Wmain. The su [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 36436200194
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: uzwq9x7fe7dif8zsrwmrztoe44yt7ogs

On 12/18/26 3:45 PM, Ahmad Fatoum wrote:
> Hello Alexander,
> 
> On 12/18/26 3:38 PM, Alexander Shiyan wrote:
>> arch/mips/Makefile disables -Wformat together with -Wuninitialized and
>> -Wmain. The suppression does not work with clang: -Wall is given before
>> -Wno-format and GCC honours that order, but clang re-enables -Wformat
>> whenever -Wall appears anywhere on the command line, so LLVM=1 builds
>> still report the warnings while CROSS_COMPILE builds stay silent.
>>
>> There is no reason to hide them in the first place. Drop -Wno-format and
>> fix the only mismatch it was covering: do_bootm_elf() printed a u64 entry
>> point with a 32-bit format.
> 
> Where is this do_bootm_elf() fix it speaks of?

Ah, in the preceding patch. :)

> 
>> The whole defconfig matrix builds without format warnings for both GCC
>> and clang after this change.
> 
> defconfig matrix meaning that the CI defconfig workflow succeeded?
> 
> Cheers,
> Ahmad
> 
>>
>> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
>> ---
>>  arch/mips/Makefile | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/arch/mips/Makefile b/arch/mips/Makefile
>> index 8569bcbabe..869e000d3a 100644
>> --- a/arch/mips/Makefile
>> +++ b/arch/mips/Makefile
>> @@ -25,7 +25,7 @@ KBUILD_CPPFLAGS += -D__MIPS__ -fno-strict-aliasing $(call cc-option,-fno-merge-c
>>  
>>  cflags-y += -G 0 -mno-abicalls -fno-pic -pipe
>>  cflags-y += -Wall -Wstrict-prototypes \
>> -	-Wno-uninitialized -Wno-format -Wno-main
>> +	-Wno-uninitialized -Wno-main
>>  
>>  ifdef CONFIG_32BIT
>>  ld-emul		= $(32bit-emul)
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



