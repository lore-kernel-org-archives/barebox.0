Delivery-date: Wed, 16 Dec 2026 10:57:50 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlle-002WIf-2t
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:57:50 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3F11A201A7F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:57:50 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TJualhdp;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=TigEgyGr;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415070;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Fi94i53z0+dGuKSwbmXABHLK2CVf2p6hCeG+gAtzMVA=;
	b=ZxzNHmXLkcaEbJYDI7lFZ/WxpQsZ1yBNlaQEMXGexX50lxaWPTf27kHgectH1UUxOGV2KE
	DpYw6GaiaUAaLZP1uSjTU918O21kZ5VILl2r8fMhBk6IMk1RDNJsBxytGJlAv6EpYPvrBo
	GdA/lgwnPcM2y5OqtN53XkUQzzfPMj7K+gf74Iv5EsCUc6FchRqrmH6I1uOPjOb2DEFEt1
	zFX2TlQRQTzZnErXo9LCGcqcjTkLsVpJzlgZIh6cPXhwYsS8ZpGoRAESAdLnGD+GrKrR+u
	CritncVVy7hucnkDIg5GlXQF1paNuvAysvgS0OAoeyB0fgCDzke3Ev0S9Mjn9Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TJualhdp;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=TigEgyGr;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797415070; a=rsa-sha256;
	cv=pass;
	b=Bft/ptzWZtgf/SsVXe0EZLft/U49k/zSlUjmZbbbVOYqwoZwN2WJe+MJalf7So7XIp0bCK
	oNdPeB8gzzbDqNpHLjqs9wrfcxaB99YcZ85zSf9B5pH2g1MxTCUb1KR6mTjrsbZFEn+bY2
	ZSAY9fWuPZgSdr0ikrusbn2q+vmvz9fO+XBTpLxWgPlARDz667tkU9Rz5ASLsnblfiMsqg
	XgdfewXOkK9DlyllDRQBfnIbyVo9Xv6CXhe2f5CAdGFmV8jWjvRdalIGCDBWxwXz7vdvOW
	Br9Mcrm2XuqO985jP+SsDt9nm029ycQeR7Fp1KuW5sCzN96m2448dhGuPocYqw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fi94i53z0+dGuKSwbmXABHLK2CVf2p6hCeG+gAtzMVA=; b=TJualhdp+OS2Yy
	0SaNPZbZq28rJnnlsR9TFXQm42jF0f5VXmbgXzUeIV7hp8H5YSJENZZFqNvEth9tAShOjHLep+1MK
	6S9sXjVqPwG3frQD8kYwkKM9zDOuh/XgGjB5Gb5cHm+mBzkCBwYMvXAxWZ4Pr0GRfdcGe7QGJXGx0
	RbtPP6uraXQOdsnvZF/5Dg+K5KXTTQRdzG6c+ZexQSg0yxJTQ1NScw557Fx6p4s611xvkDVl/hlbX
	YtTlj1fhLMDc64bUFqMM2FM80R7uiaQeb5kVyRnHlUBV1hh2e1E4ewEFIfaQsFmiSbDKW2BfGLr8p
	hdPHU/xVJv91hGu1X1QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlkg-0000000DFnp-0PII;
	Wed, 16 Dec 2026 09:56:50 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlkb-0000000DFlS-339Y
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:56:47 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C39EB20128A;
	Wed, 16 Dec 2026 10:56:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fi94i53z0+dGuKSwbmXABHLK2CVf2p6hCeG+gAtzMVA=;
	b=TigEgyGr64/QhWCSmxPloQeMusGvJpNvyhVcmdgr9ixn1rs6JGIKalv465hLURajRx0/Jk
	FXBu8sZlVcsnQ5uOLb4d/kaIttf7GR5USfKiltbpyHzlorAyBeCbgqWJPRLI9UpTWSHCwv
	Uod845exv904JBC+0kn34uyo+A/mOYE+u65dNc5TApPGZRimf2nvh0kJ6OytCm71jgzm/A
	cY4q/yE047hC61awDB38hktbCsZHIYpzFjsvPBSc+z2VKXrJgZG/3cIngpDkwoNTlBxb+p
	UHbcydbGvmU3INVT1ve5isZXZ9TAdr5gm6Pi7CZN4b3n+kwWYtaiqB8rgse6DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fi94i53z0+dGuKSwbmXABHLK2CVf2p6hCeG+gAtzMVA=;
	b=B2vTPT8QIrXu+6TFxiBvgay3lCDJB8HZ01fepRidMKMA4cAgXY6ZpSQCXDHS5yvHqVqdw2
	lWxf1ADUDh5rms3r52eEjN5rGxAM0L9W8l4c/PGmOVP0P/1T4XJd7jOYnjG47IQcFnoDOX
	VE+/4di28ea9kd1gMpyNVfXMzoimdMbVJM0URyeSAxO2UlTNl6QESL701lbyASzoPc2Exw
	yrKbrcQDxMh8s61ilDGNv4KDBpMVO9x/s3M4wTC+HejNwkwL+54X+sJDi7Ax0D+hp/zHbb
	3nhrvbxXge+G3ee5kkqh91I7syIb9IcCR1M0GmJcGDBQGEj8C2aNCNhoe5pNwQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797415003; a=rsa-sha256;
	cv=none;
	b=VsYRokJhz8PwwZEwSl3MzTKGlAGuYHSf/OIfMcKs3TtQS0zkaFOxo2lR/ruXcCnShX884e
	oX0MzWEsbFbW51nAM3J7T6fUFIrzVQesP7R2HQ1ysbmqbUEFz7SlVj0iu8eX1GGleSHId+
	1IZGL0hNJugqKp/EqTm73lwYH014kzve9RB4rqlOoq5tW6smu96LZGxEiWGWy+XeAZi+lU
	JUIS3z7qqto0sZRkXKZ8KzHI3OXIJ/JGpTcb9niLfQusDZgDWOjCjEQCROHYIIH5mX+pJx
	vcm8zt77XYhy+m5BZlpWNWb716Zj/W0ntjoFbw+oj0g7vaMb1zTeSAYsoT7t6A==
Message-ID: <138610a7-4811-46a7-91cc-8b4d3759a25f@pengutronix.de>
Date: Wed, 16 Dec 2026 10:56:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] of: move BUILTIN_DTB and BUILTIN_DTB_NAME to the
 common Kconfig
To: Alexander Shiyan <eagle.alexander923@gmail.com>
Cc: barebox@lists.infradead.org
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
 <20261216084301.3677911-2-eagle.alexander923@gmail.com>
 <2b151e17-b546-41a7-940a-6acae0045843@pengutronix.de>
 <CAP1tNvTmpyGCAZ+ABm4iqYsSP9cUrnrrHNmLeL2pD3PeRbhx_Q@mail.gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <CAP1tNvTmpyGCAZ+ABm4iqYsSP9cUrnrrHNmLeL2pD3PeRbhx_Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015646_269664_60152968 
X-CRM114-Status: GOOD (  28.59  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello, On 12/16/26 10:34 AM, Alexander Shiyan wrote: > Hi
   Ahmad, > > ... >> On 12/16/26 9:42 AM, Alexander Shiyan wrote: >>> Both symbols
    are duplicated verbatim in arch/mips/Kconfig and >>> arch/openrisc/Kc [...]
    
 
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
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: 3F11A201A7F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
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
	FREEMAIL_TO(0.00)[gmail.com];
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
X-Stat-Signature: duxh9o5gipemo6d6gtskpsmexmx8j335

Hello,

On 12/16/26 10:34 AM, Alexander Shiyan wrote:
> Hi Ahmad,
> 
> ...
>> On 12/16/26 9:42 AM, Alexander Shiyan wrote:
>>> Both symbols are duplicated verbatim in arch/mips/Kconfig and
>>> arch/openrisc/Kconfig, and nothing in either one is architecture
>>> specific: the blob is embedded through the generic __dtb_start/__dtb_end
>>> section and the build rule lives in scripts/Makefile.dtbs.
>>>
>>> Move them next to OFDEVICE in drivers/of/Kconfig, so a new architecture
>>> does not have to copy them again. No functional change.
>>>
>>> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
>>
>> I would rather see us remove this special case instead of pushing it
>> into common code. Can you not replace it with normal
>> lwl-$(CONFIG_something) += something.dtb?
> 
> Removing it is a behaviour change, this series is only a move. barebox
> consumes the blob itself (arch/mips/boot/dtb.c and arch/openrisc/lib/dtb.c
> call barebox_register_fdt(__dtb_start)), and BUILTIN_DTB_NAME is the
> free-form name that selects it, so switching to per-board dtb-y entries
> also changes what barebox hands to the oftree core. Not something to fold
> into a code move.

Sure, but I am objecting to the code move.

> 
>>> +config BUILTIN_DTB
>>> +     bool "link a DTB into the barebox image"
>>> +     depends on OFTREE
>>
>> Seems like this can now be selected on ARM and have no effect there?
> 
> Yes, and it was inert there before as well - the symbol moved verbatim,
> only its location changed.

I don't understand what you are telling me. There was no BUILTIN_DTB
option on ARM beforehand. Now there is one and it doesn't work.

This is confusing.

So my suggestion is either leave it as it is or if you want to clean
this up: Remove it.

Cheers,
Ahmad


> 
>>> +     help
>>> +       Build a device tree blob into the barebox image and hand it to the
>>> +       kernel on boot. The blob is looked up by name at build time, see
>>> +       BUILTIN_DTB_NAME. This is useful on boards whose device tree is not
>>> +       passed in by the preceding boot stage, so that barebox and Linux can
>>> +       boot from the same image without an external DTB file.
>>
>> That's only correct when BOOTM_OFTREE_FALLBACK is enabled. I rather want
>> this option removed, but if we were to add a help text it should start
>> by saying that the DT is used for barebox in the first place.
> 
> Agreed, the text describes the secondary use and not what the option
> primarily does. I'll rework it.
> 
> Thanks!

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



