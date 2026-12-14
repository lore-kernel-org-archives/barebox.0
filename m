Delivery-date: Mon, 14 Dec 2026 08:42:03 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0h9-001oq1-2D
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:42:03 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 29A532007E0
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:42:03 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tHHgaxiJ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=HswDgMEX;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797234123;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Ifo+hVMO86SOX2lxvK8/VZgpTB6jUYz1vOdPzaZvg6I=;
	b=I27m/+FFNSHrvJsSUMg26gYFKON2GrpFPgc6RoSBWXQSxK7awUgyWQ9mm94i4+in2KLt0J
	WlNvlJpYtXcPuIjII3eVjPCUkNarqjg4i/gGXSRJsa8+PeX0p5Gmmto0btZA9fZTdjYQ/B
	KFx7swbhyvJiX5SBiylKoOCi46PVICDeZh0DxXozT+dR4RLMQcrmZnk5RGO72YD0rm9+7t
	XgSyb5DfpdF7lzs8QuwRrMK9grwFDjvpZdup/YVaVfBEUyxMI573Pb4RAeKHucXkdr3+x2
	DQChqvTGKpygRBDkqYwJHQ99+JE92Z+yXcCc32BlrzXpI0SIBlmib8OXO3Nz/g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tHHgaxiJ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=HswDgMEX;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797234123; a=rsa-sha256;
	cv=pass;
	b=IZ2z7tjWFj1KtiBbHXdi2ayDdM7ghsEvUbsXpbhIwuE63Wcuj1ixihJeEI2pONWz5H3Hfq
	oUT9F6qTXCKRZqSmFw2k6867pDdKPFPCdTa4ZSW/51Q0n2cBMdFXHhkDe5xUCvNJAmeAgS
	prQ26DlVUcxnwXt9XW1DhEu8EJZd23ksp2jpF3WUOYWGhjJh6EYS61AaI6qQzzT0C2l8PA
	SslRVZdJ9zRwNQvEZEoirC7Lxk05qiX5rudyi60RP68/1U57MXTNSLg/5a/9ymK/JgdH5H
	c6ZRvFB7ZA8SGXEE16e1n/pAtyEFhZCd8TyyB9twkJfCe2QloLUyzW1o28pMvA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Reply-To:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ifo+hVMO86SOX2lxvK8/VZgpTB6jUYz1vOdPzaZvg6I=; b=tHHgaxiJmLVg2dlDP8GDCoINRN
	TEojOG34elfIkAsjV9Q9oW0QAGfaW69pvfD3KKCKV9o5VIkJMhJ/07YJRDLmlNOqb+4/XM2jt6itm
	VdfTqHTCQ2oqAbqPRzfqG2R1FWnOygsT9PAO5GbpTc1XpXMjid8tWrN7lJ6gZeWw4Ex1gTx1F6O/3
	I0GcNEOlp/sQGWWltMcay7dltSpoRQklRwjt8JLIQkmZ80tYXss8LTQsTSttyWG2p9/UgjadEY5II
	l8XVNtdlaQUwmcCgzmNfu23krrusL0JUrRBFVoya6+Lk/oaQNdYBisQ4HhxRZoxHWrHU+UIIyRVYs
	AwuKYIcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0g8-00000006WrC-39Iz;
	Mon, 14 Dec 2026 07:41:00 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0g5-00000006WqA-2PWH
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:40:59 +0000
Received: from [127.0.0.1] (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 81A7D200183;
	Mon, 14 Dec 2026 08:40:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797234055;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ifo+hVMO86SOX2lxvK8/VZgpTB6jUYz1vOdPzaZvg6I=;
	b=HswDgMEXTKWZxQXY9Z9z6yD+tZRNrE5QsWUAFOKuHkGjrerukBrnwfzO/brkYT13Y2X3Mz
	2MI34v+Rfp5rGDH1/WgNOOTM8DJnvaY2qeIeiwbiE4+YuotYf9XWvb14ZV0BLomW1qh+Ck
	9MteAbrWPRT987Yd2zr1wywUGhRf1/ROwe2v6/wG7RZsn7DhHiWBfYzeTpZ+96eOsS2Rcj
	Hlb0xhmlRPGTG8Gb/XfyxxbjBflURo7hulaEtueKVsiYC14XGUVLZkQ/UdRI8jJ2ZllsW0
	el1X9BpbZGt0/lUhaMmvfUQ8BDlSDfI9XnF/G2GBM+aOyfDOstgtLoneN1AXdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797234055;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ifo+hVMO86SOX2lxvK8/VZgpTB6jUYz1vOdPzaZvg6I=;
	b=P+RmMT4E88PPSLH6SGMQJC5TlXrN498twwAWeON8p76wxnBX3n/gul4TTA8oeBfWTzqA9e
	nwkx0gZ8vlTpE+4tf1Nl88T/kQ1CyiIaFmSeBwSoR/swv1PCABi4IYulzUQhJQ5KWoiVKt
	VY2S2XEq+SMNsS27TWgEEOd8xif9XeEJsmBck67ahysGTyzVlMGMOKW0DLWoMbF+17P4UM
	BM+jnd9H/B6p6tTDQtGVxC/nXRFoyG/AnNp5KFRTl/QFTIKn5PY2syO0Kr48pxfyMua5Oa
	hozOjq5/NFgss60B9Wks+5FRdZO8dj2MFGbbdRZ7aDC6e3r+vraczRrVUMxA+g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797234055; a=rsa-sha256;
	cv=none;
	b=DVyu6D9gSQ3uQ+IuPHkzcB6T39dstvtV1fZCLq2CP9aya2A4VQpn2MpVxj5oG41B+2rxzo
	ZPJ8AD6gexU/x96DqIGE9EsPlmW84RKzvWhEsl2K+aO8ZDTFHwf94WwITHOIr9xaYe860w
	4M0yFvGTFKkqkJZ1eW/bPNPFvHkGw6oP2a0lnmS5foeGPvwppKdavQYu7Xv1qT7h0lotNS
	CIfWKn8MDnk9wD9wFWsq+N5dmcOxYYUM93UyWM/z3zaxHFndf29IObvy25HuSmF166grko
	3E4D/Q49GWMowykNOnt0NugKxbN9Ihs8JcGpZcVTesT3kPWnnfWE250C2/jHKg==
Message-ID: <e02aba08-ba86-4a63-bf9c-9233415d29f2@pengutronix.de>
From: "Sascha Hauer" <s.hauer@pengutronix.de>
Subject: Re: [PATCH 10/12] ARM: socfpga: cyclone5: PBL console for the
 preloader
To: "Steffen Trumtrar" <s.trumtrar@pengutronix.de>
Cc: barebox@lists.infradead.org, "Steffen Trumtrar" <s.trumtrar@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-10-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
 <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-10-51c5f0c114f3@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 07:40:55 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234057_766794_AF1C0451 
X-CRM114-Status: GOOD (  16.15  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 2026-12-10 12:25, Steffen Trumtrar wrote: > The preloader
    that loads barebox in the PBL reports with pr_*(), but > nothing sets up
   a console for it: without DEBUG_LL, nothing appears > between the [...] 
 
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
X-Rspamd-Queue-Id: 29A532007E0
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-62.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	MISSING_MIME_VERSION(2.00)[];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	MISSING_XM_UA(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: yfg6t9basyhmb9fkwd1fnf9xx19grihh

On 2026-12-10 12:25, Steffen Trumtrar wrote:
> The preloader that loads barebox in the PBL reports with pr_*(), but
> nothing sets up a console for it: without DEBUG_LL, nothing appears
> between the boot ROM and barebox, not even why no barebox was found.
>=20
> With CONFIG_PBL_CONSOLE, set up UART0 for the PBL console after
> socfpga_lowlevel_init(), as i.MX boards do in their PBL. Its clock,
> l4_sp_clk, comes from the board's pll_config.h like the SD/MMC and
> QSPI clocks. The messages of the SDRAM setup in cyclone5-lowlevel.h
> stay with puts_ll().
>=20
> The console makes the preloader about 3.8 KiB larger: for socdk, this
> leaves 5.3 KiB of the 60 KiB the boot ROM loads for the stack.
>=20
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
> ---
>  include/mach/socfpga/cyclone5-lowlevel.h | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20
> diff --git a/include/mach/socfpga/cyclone5-lowlevel.h b/include/mach/socf=
pga/cyclone5-lowlevel.h
> index 04488c35ac..a6a1be79f6 100644
> --- a/include/mach/socfpga/cyclone5-lowlevel.h
> +++ b/include/mach/socfpga/cyclone5-lowlevel.h
> @@ -11,6 +11,9 @@
>  #include <asm/barebox-arm.h>
>  #include <mach/socfpga/generic.h>
>  #include <debug_ll.h>
> +#include <console.h>
> +#include <mach/socfpga/debug_ll.h>
> +#include <mach/socfpga/cyclone5-regs.h>
>  #include <asm/cache.h>
>  #include <mach/socfpga/cyclone5-sdram-config.h>
>  #include <mach/socfpga/pll_config.h>
> @@ -71,6 +74,13 @@ static noinline void start_socfpga_c5_xload_common(uin=
t32_t size,
> =20
>  	socfpga_lowlevel_init(&cm_default_cfg, &io_config);
> =20
> +	if (IS_ENABLED(CONFIG_PBL_CONSOLE)) {
> +		void __iomem *uart =3D IOMEM(CYCLONE5_UART0_ADDRESS);

Why UART0, is this the universal debug UART for Cyclone 5? Should this
be board specific?

Sascha

--
Pengutronix e.K.                           |                             |
Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |



