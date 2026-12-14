Delivery-date: Mon, 14 Dec 2026 08:19:12 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0L2-001odT-0i
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:19:12 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0E2C320179C
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:19:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HwO3qGas;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=NMqomj5P;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232752;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=VEqWnW3gG6Y9VbiWKrX1bjxPkLAdDaX5QzCbtbc8/vI=;
	b=gU3odBOxBVg6NDSobany7S+nASiUp/8idqRWorJXYWiU8V9lMmZaLP0V+Ez1hDNRNYN9Pe
	Ay3uT1vnIrZynk7eWt3drmma05Vuv9Ds2Tw2SJFDe7Udia6C1aoAbScta33TP6dd/413ag
	5J5xRWtFGBs22Xj+JtO9w7KI6JyRrMsEo+Imm9k15ZPCEMJlgdCHRPPzr+Wzwzq3DD55LW
	WaxFQSxMbY2N7DovEXEwYb791gtvWV6hElZqUNYd6PMYXC1/DlxUgpJl9z/JykvbSC9cyz
	tmcF/Rij/3T0gpIwW8YcGeGws+8ng0qtbrpy+5KA66nKebLzclqhrVHr6OGA+A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HwO3qGas;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=NMqomj5P;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232752; a=rsa-sha256;
	cv=pass;
	b=fLCs6EhlusfvdIXSEfyGH1SQJuTUB4JKFBTBMObR98280DURNSLuMho2l2S3Dd9nNgJALU
	LJux9PN8soeUUr8faTDioYufzH5c+qfd7xap8pX31lCAef1ofH14J9Lt3O+hSiqQjNX8HJ
	XZp27z/6fBSb+4BWf17riUkeBcRFrQgR0KHqxWkBwyJKLhwMxMrvVQgEIWXz/9/fjbgZ/l
	wxq6VZ0cfhOwgd0eKVZ67qcG57/QfZ/ymJAYQh6EVO7VxvGx9bm0acGWQBnFx2Pl1nJ0El
	qbsP4bCaVIRzy8H3bawk2TaC6KX5KTZGIhB/i/UEChQC+iZz92djb1DUcYPO4g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VEqWnW3gG6Y9VbiWKrX1bjxPkLAdDaX5QzCbtbc8/vI=; b=HwO3qGas9Qt/7z
	Ii0o4mYgSahN1iIA5RVnw1KuaIf2WW8XUmkrWT5A4hUh1mNoeFqnJS+J35MlMN5WKC0HxhCY7ycpZ
	1aYhU9Lvj8qVI4m4De60pdC9JUY8nbMpxJC/c07xLmXGURX0gzjmyxUtEj1dri6qNgG5x7tYnAY58
	d2NPZuVvEnfmmkE3KEUQIlPCDr2lndFqlpAXZwBYeL5/czX25hz8NGStgC1Rf4KeZuVgT03YJZ6D9
	Z0aNF9GWf5t5cYAa6jcA1HD2IoaXSbCAGPaGXW3XvIcfFhjsr8L8sOBzt34gOMN6UONQLkH+rNh3w
	WmyVfE+qV3Ov02+5ov7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0KB-00000006PUd-0A15;
	Mon, 14 Dec 2026 07:18:19 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0K8-00000006PUG-1eUR
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:18:17 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BDEC2200B8F;
	Mon, 14 Dec 2026 08:18:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VEqWnW3gG6Y9VbiWKrX1bjxPkLAdDaX5QzCbtbc8/vI=;
	b=NMqomj5PY7GiKiETb9Ve2TJuBfsh2BzGs5HpvXgV7IjOXZ36UeyYK8wyGPbYuzhaatBRIv
	/1HSkZJ3NQ2j5pm+K3l2UV6swCIHK15SdoAxIeNXKvth2XXHPAQSJUtuGlC32pCvFmq0eb
	EQmobaiUl/FidumiOeMXbkQoxdlpJR4DfaYoPki1bpF1KQgsC3J4PQBASl/F9v5z3rXsh6
	6n0FEJcTR01sg1c57NG37/0eV4xaH4ENZVyYbuSzbJ3ZuZ0W6a2IvHi2nkYPQg5NQrSauX
	L9VNmimH1bLmvsdTftrpN4ee/fV65YYTwlws6IBrcTLb8uXgGemQk74kIHjf3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VEqWnW3gG6Y9VbiWKrX1bjxPkLAdDaX5QzCbtbc8/vI=;
	b=XazIE5k3DnAjmWGYVnTRGaID5SKVfFzGCl/rLUgSbSCz1RARV9xDoiRKFkQwBj2prHS9IR
	tmt3i6uu5Y3IhgNxVhnxI19Fp+BD4IiLW8gG66ogjCNgMqvPQsDOgsFskCwTKWIoretavc
	XahluXayEm85p87OUORFdidNHT7G5NU8d34WEQyMAg84CuBHU8jCbOAkR2temmTNqYk2ut
	MvdRj/g+CZPZ3DOIdFOEYQZaJDe4KZzvqapARcFZFONH29k5zzAP4p6R8+aExD6k3eLYKU
	wclKRQl1mK3jJmhKpkj4Tbq6AzdFN/YTrWrqfQK9J+dCTYdvYV7Dp3QbFxpsMw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232694; a=rsa-sha256;
	cv=none;
	b=WCyMEatJVpY54T1znDj5c26BlZUUlvDOe71HTw7+JxWfKtC5f+qDwqO+dC4iE7I6HqHOis
	2ExSFhT+DYUNs4PB+fRCQw3y9DuBX5yz3WvTxeHjYfOTKTb1DGVtRMSm5qOwLC1yp+qTLa
	Ubf+L7iaRCqK2vJp4Eh+XfuA54GeNcFFAq/QVqMFzMOKhOIvTzcEB6cfDKe3Zzz12H/ASk
	lkQGLxk2VUEhlTICA8gjJvbyYvEsVzR+E3ACjwzO1OaFOCIS7GhVia7jDh7gMVFGHm3GaW
	TP2uM8PPD2sjPfrfOtYCylHYCDYfPCiLaPG5sx4HlcD5l4OH4+J0LfnwT3frag==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id AE900FF89B;
	Mon, 14 Dec 2026 08:18:14 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261211151234.2819178-1-eagle.alexander923@gmail.com>
References: <20261211151234.2819178-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 1/2] w1: gpio: request the pullup pin instead of the
 data pin
Message-Id: <179723269470.707537.2146015100133397333.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:18:14 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231816_607795_5031851E 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Fri, 11 Dec 2026 18:12:33 +0300, Alexander Shiyan wrote:
    > When a pullup GPIO is described in the device tree, the driver requests
    > and drives pdata->pin a second time instead of > pdata->ext_pul [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 0E2C320179C
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[4];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 3gu3qpahnt5tg76mo5p5ts771am1r95k


On Fri, 11 Dec 2026 18:12:33 +0300, Alexander Shiyan wrote:
> When a pullup GPIO is described in the device tree, the driver requests
> and drives pdata->pin a second time instead of
> pdata->ext_pullup_enable_pin. The data pin is therefore requested twice,
> the pullup pin is left unconfigured, and the second gpio_request() fails
> because the first one already claimed it, so the driver never probes.
> 
> Use the pullup pin for both the request and the direction change.
> 
> [...]

Applied, thanks!

[1/2] w1: gpio: request the pullup pin instead of the data pin
      https://git.pengutronix.de/cgit/barebox/commit/?id=985121bdb198 (link may not be stable)
[2/2] w1: gpio: allow COMPILE_TEST
      https://git.pengutronix.de/cgit/barebox/commit/?id=fa995a87df4a (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



