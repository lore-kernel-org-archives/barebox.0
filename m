Delivery-date: Wed, 02 Dec 2026 16:35:03 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYmMJ-005aNQ-1r
	for lore@lore.pengutronix.de;
	Wed, 02 Dec 2026 16:35:03 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 52BC1200033
	for <lore@pengutronix.de>; Wed, 02 Dec 2026 16:34:59 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nQb5rzgW;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=L9zrG9fh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796225699;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=MOZPIxM1jdgAxvJvToXtJMeuA7hKQDUvqQUbkz/JNes=;
	b=X44enCKFmT56Qvi7b/pNah04LVHNXF3UjRPzL0+GnI8ckhJoZxjzlGVkh5rEXUZ2NP8q72
	HX6Z7+sjJOMO5Xo+K5qnMHIB0Qiv4XGhU1yyu+meUN71XPz9TTjA9C/IXQ7qYzEsD3l5A9
	N3ApdM4vw0w0vf7Aa7d3H8TrS2RzIqYcVj1PQ02QQ2bglAegYFrszpPXRKtnCNCkpQj1+M
	2R4hFssQk2+DCMPTu/APi7EkzpP2HMrW894xWTNEeWyQjczZNAMgt4zoO6XNcrkLvgefYU
	L7fInfpBHnjaz//eHYX8a8WAPOBtyEzPMeXTa3vJlJ+resqXpTeSaGrJp7JYhg==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796225699; a=rsa-sha256;
	cv=pass;
	b=RDvO2nFuZBM3DJTyyo4TwUXPRjcSVs6aPOhdtsttDaXPW1cxz5nToaRCbnMbqA/B3CDti7
	xhCUZ8CFxk2GGosXQkblpguHdrTB8CZcF/CnnS6nG8uvQsaMj+K+GT+hgJ510GpyukAA2A
	eVIwKFUajMln680OFqy2Q1TfyHdoI+y5I1/+V7t+pdbbWsLmJZMIMWykR45NhYAqSEftlX
	ztqw4b37by1xIKgfH9Np/C3wMwgodHOvdd7MeJHRR9bLvmB3fweo0VaoO74Cd8w9pjXsCN
	Hj21huQktm9vn7E31I1B+KS9yZaFat8+ym5sVkq66BO14FNCc9We/uexEU/6EA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nQb5rzgW;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=L9zrG9fh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:To:From:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MOZPIxM1jdgAxvJvToXtJMeuA7hKQDUvqQUbkz/JNes=; b=nQb5rzgWeZouID36m8K19mZidE
	4IALb9HeTb5MbHo+0a0nRYcG9BpQ0XBGbjQle96xrIGUeKocuQkB1CRUeQtACH0Xa5b10Mg3LoZQD
	ydL+r5bgVuEnKh4foBmZtPtlDFjbt/pxQ6S+ZdhCFO0tlrUBubw4gWNjGgJ6CVVgTlJ1adoCVDqoY
	ydzlUzJgdfr2gYTxpYBIpRZESms9RRl9EnvaBmo8gUTI90SWii3uodRLr2TwDSgsZ+JSPMnC7XZr1
	MDv2gF64TvS4zbuW/s0kU4jrQBEHXE/U2esnwNvfbD7HtNaiYUw0henozgoXULShuV80TylHDaMUV
	aOPqKzDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmKz-0000000Byvg-2BMB;
	Wed, 02 Dec 2026 15:33:41 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmKw-0000000Byu3-3I7P
	for barebox@lists.infradead.org;
	Wed, 02 Dec 2026 15:33:40 +0000
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:65f:7d27:f548:9808])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6CD79205BF7;
	Wed, 02 Dec 2026 16:33:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796225610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MOZPIxM1jdgAxvJvToXtJMeuA7hKQDUvqQUbkz/JNes=;
	b=L9zrG9fhek7cyEymScmY4OgJZ+xJyTm/S2mUBiZSQh3EyGnkumdlksYo4YH2b7956jIgiF
	QBwU66BkeX7pjBdrEDniXCpvfHaJ7HDjxRJPoIl5zJTbnVxv+ED7M91CTp8FO14vRe0sn8
	SDni1TeVOtuUJ8Ve77lQD5g3OHFl2SUVkFxpZ1yqDCgARKrU9biCLjp8MyT2EBGuyfrnA9
	b5uJa+bw90G1cR9m/BWI13grbTjD3dICyrMLAZSktQRGJgp4ZQi729+T7cQk6SPB5BlVMW
	OdS7SZJQcMbC9Og4+w9dbV6G4BL+E93PCLNlXO6hDE7WUurD3FS/7aPRJuvcBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796225610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MOZPIxM1jdgAxvJvToXtJMeuA7hKQDUvqQUbkz/JNes=;
	b=e+L1dwbBc+8KZdWM61F2CMGmJKv8YrOTfNSgxCiMKxLQvxNbMfcc4QGlcOoTMJCYRkapXN
	OeSxet35JtzUYJwisVuDgj+/c+9u/cPhzEce3tF8vYdiHMaN/f/nDsZ2S5Wb96EaS24E7b
	aVIEO6bpK3uN1dHynIZ4jNObYY+HYOxgd0J449CXRwtEbOSnFSyzY+gom1jEhRJPgwNoc1
	QiZKDMvg6JymCS9jkXQtYbu2YBeK2SzH7eGBgGFt+NJ1lbF71dU6IIBoI+F7mC6aRTTDPZ
	X48pITuXjlfePhJ4ujc5pWmquT7DVI5dpnYqy3bPgmQb2BZHSC9UhizZyA6A3w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796225610; a=rsa-sha256;
	cv=none;
	b=XKaAUQwSxevnKeQ+WltD/pucBRNIB4k6aRHpL/AaR5WUWdhtVZUTC1Wq3EYsAY7WPxw//E
	19cYyDd7eTpri7ltNN32sOFZUZQmyNKMSUgZ0Ahr22fVgYyJAAhT6O2OsiynxNKN8Sv3qC
	Bp9ESQvC+CFhK9tqc74V7h36lNTE5SpCgOegqeJnZ/9MXhq/AnoozP0kZgH1dIUbL/PiLQ
	o1gVa9FlY3R+Y6zYBYyJOQu5lLv+nxCtLYEuELgYqexa1kWMoSrRSmzlHuqJH5WF9PrWyC
	iFI7GilOoMEovPzM9Svq6EWUGhbeUQPwoEetDeIaaLnBgpX7+vU1ENTOvHqs4g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
From: Freimut Diener <f.diener@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>, Sascha Hauer
 <s.hauer@pengutronix.de>, "open list:BAREBOX"
 <barebox@lists.infradead.org>
Subject: Re: [PATCH 5/5] ARM: nxp-imx93-frdm: select DDR timings at boot
In-Reply-To: <d2f5d91c-41e5-4713-8c48-7abba9655f4a@pengutronix.de>
References: <20261127-imx93-frdm-2cs-ddr-v1-0-64f5a99b3e4b@pengutronix.de>
 <20261127-imx93-frdm-2cs-ddr-v1-5-64f5a99b3e4b@pengutronix.de>
 <d2f5d91c-41e5-4713-8c48-7abba9655f4a@pengutronix.de>
Date: Wed, 02 Dec 2026 16:33:30 +0100
Message-ID: <87bj73d7ed.fsf@theta.mail-host-address-is-not-set>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_073338_978932_2F54C4DE 
X-CRM114-Status: UNSURE (   7.81  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, Ahmad Fatoum <a.fatoum@pengutronix.de> writes: > On 11/27/26
    10:42 AM, Freimut Diener wrote: >> +static const struct { >> + u8 density;
    >> + struct dram_timing_info *timing; >> +} frdm_drams[] = { >> [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Spamd-Result: default: False [-64.40 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.95%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORGED_SENDER(0.00)[f.diener@pengutronix.de,barebox-bounces@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-0.997];
	FROM_NEQ_ENVFROM(0.00)[f.diener@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 52BC1200033
X-Rspamd-Server: mx1
X-Stat-Signature: 1sr67ttkq9sr53r7atywquq1qxd777xx

Hi,

Ahmad Fatoum <a.fatoum@pengutronix.de> writes:
> On 11/27/26 10:42 AM, Freimut Diener wrote:
>> +static const struct {
>> +	u8 density;
>> +	struct dram_timing_info *timing;
>> +} frdm_drams[] = {
>> +	{ 0x4, &frdm_imx93_dram_timing_2cs }, /* 8 Gbit per rank */
>> +	{ 0x6, &frdm_imx93_dram_timing_1cs }, /* 16 Gbit per rank */
>
> U-Boot also has a 1GB DRAM configuration.
> Any reason you skipped that one?

Actually, NXP dropped support for 1GB from uboot-imx in the same commit
that the new 2CS timings where introduced.

While upstream U-Boot might have retained that configuration, it was not
included with the last import of timings from U-Boot and, to my
knowledge, there has not been a public release of hardware that actually
uses these.

Should we include these anyways?


Best,
Freimut


