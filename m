Delivery-date: Thu, 10 Dec 2026 12:27:15 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcIs-000UjM-31
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:27:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 646E72004C1
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:27:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="awJCva//";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QvSTUr5O;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902034;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Wwm5UsidoS6nrKySSyvgJ13FV7FKhg9KXQ83GpqkMP4=;
	b=buP0+VqoP+ypimu+X3CSFBhwT26OWTYJgapbFZkxXey1r0hOyhBS+j+imhDUsMcuFMa5Jg
	8sHB0EpIql0MzY6piIQFN4J15KPYxNP/jGgVV8kCbqbSsWdnHVEoW/lwmViZFMwhL3HXaJ
	uavgxmba489hZg53yefCRFckOcqqnCHsVcivWqPncb2dm5bhboAgBehvwYHQzKecAkJ46I
	8zBH017joHmjSfX8UqGLDGDIMaGStJfyARYEL7NaJ0AVeYzoHIZeEIVXNJtuLGVBlqdnPM
	Ei0kiuGria+65ZiXfD0ScQ45Eb+7i68YkS7CMtNGRtM6qK/VH7TV8fK13uaDMw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="awJCva//";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QvSTUr5O;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902034; a=rsa-sha256;
	cv=pass;
	b=HhI9HSxC+tvLW/RYrkIUpF05shVpHVgydMc6hz/99OyWCrVBHBS4JZEEZZsZgkYg09JLPE
	oP56fuEz3ZM26/BBumN4OVZdIbhOyfXLsphGiPCXvg7cp0nOyl5MdLo09HiiUNe2j9FFAn
	LAn8lHJIERTUn0GirT7QucsajpEJ3pm9P74XzXb/bB+W3Nl93L4KhS/TRW7C8W5gFRHCZh
	53GSh2Idbp5gs0Z18Xot8WyiZG1NV8WO94tz+WHO7PyS+Ql+94tvQE4Y7vvEfmIPUf5zj5
	4SVgVLa5IZ4cGbUvReC7CFwh4UWljScivKYLnrp8/VOpb35JbQN4VylkfSvqyg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wwm5UsidoS6nrKySSyvgJ13FV7FKhg9KXQ83GpqkMP4=; b=awJCva//xeKkCK
	2qXB1r3e9TmP6UwmoTh6LXKujxO/YplI7sbkKq6tRU/s2DWkCwXxjaXLqEf/QE11yuvyDDPTkyKM9
	VzB8uBwlMI9Ua6i2qeuLiJsrQu7uijWcYo2Hmr+I7bRbts68qDD4nOTZcLHXfvlE8kF4Rvm7L3RE/
	4ffrx1Q6pt9pOuALaXPcTHDkynicfhSm4+++GiHGOJ4IyyK7UL/M6+//UBPFbrSDyr9OaV/E3itlw
	KVRhr5bodJLj+LX35WqdtC1Mfzu+WtfaDjXzu+G0QT4vv+fSOvEvgnRnHZIHDPpoxsd4ZwSVrKoVk
	0n0d/M+n+yafApKnOS6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHp-0000000EjZs-3AXQ;
	Thu, 10 Dec 2026 11:26:09 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjTP-0fVx
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:07 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 19DFC205C72;
	Thu, 10 Dec 2026 12:25:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wwm5UsidoS6nrKySSyvgJ13FV7FKhg9KXQ83GpqkMP4=;
	b=QvSTUr5OWNqE/7Noj3IHnqBpADXSkCpgINAEQJDW3TIZ1tdpiERF/pn/8RcRZ2bZkBoZIy
	eFQmCm6PBhYGT6NCQccepTejpBMf6e4f40KCjhvSnaQKVH0whxEuv4GRcsJ5GuvYecYuba
	q++IDvrUeDXUptl/415jTGBHwz628WQfdbt6KlpSX0IvWmsmXQWnWWp8tiQ1RK09wGe3Rd
	5/TewbVvXlvt0wpYO/nam4M4hRcDJuWKk/N0kxyKkw/xQfB7DbyelanAhnuj+wtMv4rdGR
	yENUNV2x17SXOGW8XD6AkCu7plCa4jiJpW0XU8yoKWuSKSbrNnF61zlNKS4EUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wwm5UsidoS6nrKySSyvgJ13FV7FKhg9KXQ83GpqkMP4=;
	b=Wh0q8AOIkFNUA2/L7rllpNapVcLbdFOa29tq/q9JI8Owvhaiy3VJN8MBE7GKUS44PGktBS
	WFxB5MExhal74cxDHONFgS5qdFKodgYDKbWY5tyCx7DnVQEolZh+HWXq3ZJKRj5DLibY/n
	l2XJlTFhm0FfEk7B6DkZkHZ8t93yWLZ83tXaYj3UoQtkhN/WsopT6Km7V8+Zhk7QPXpiyT
	PPBefH+RO54zAghnsGs0To5cCWR7ukOyWcPAXHLYNgOTSGzOTp27lElBDP5dI35RTt2PCm
	c5vBcxA5Pu8thXeM/6tOy9fCrEGCBfOzBLXetsZxs/1Bz/LXw6oJU6qPoInjSg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901959; a=rsa-sha256;
	cv=none;
	b=HoHDlhh/sRrtkKsotjiC7fDg4UT9o465rMjhiPf2s1pnwWUBYz7ntBAEUJs73a0Wl319vE
	1Q9C3s93fRedAxcDkf+LS5NICUW0Wyl31ar9G9Ex3jdw5bjAbUzEjpWklYlCjIFriVL5UF
	omDXxmsSTNR9YMjCK7jS0NaymJYUeejVDSSwKXE4TCxwk0R1AeW8csLKNnBP+z4MHFlgVM
	f+IYLt+wSN6ppJ/slxPuARD5zRtX71iCf2mm80em7ckKRNbQ+pT1g5sBzSUEtAfw9q+uy5
	z6B0CuObX3Xge7yvWnqt2aTnidnfyPMMOXE0O9jZONqQb8LjQED8Ncmm3A1dUQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:28 +0100
Subject: [PATCH 08/12] ARM: socfpga: cyclone5: no output while the UART is
 in reset
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-8-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1515;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=Fd6q6M8c9WFp9Bz2d/UyA1bw+JDt7Cy/RD5Ao+j3x4M=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj6vwjAVVt6bEGSZeVL5U1r1RwJoleVKXfbmpL+sFJ
 8PNlTodpSwMYlwMsmKKLCoLK/hEPT54Rk4T4YKZw8oEMoSBi1MAJtK/luG/T2NG0ft1rjffpWSl
 zPNccGfGlfDXSoeCVzt8yVrB0D5Ti5Fh/iaO1Qde58dlhv0omKJamGtV5vq2uuD8+9w8ayPp8Bm
 sAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032605_371974_41385320 
X-CRM114-Status: UNSURE (   5.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  socfpga_lowlevel_init() puts all peripherals into reset, UART0
    included, before it reprograms the PLLs, and only releases them after the
    pin muxing. Its two debug() messages in between can never be pr [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: 646E72004C1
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
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 5iwwohih44ezeewuwc3frttiro9wokgn

socfpga_lowlevel_init() puts all peripherals into reset, UART0
included, before it reprograms the PLLs, and only releases them after
the pin muxing. Its two debug() messages in between can never be
printed.

With CONFIG_PBL_CONSOLE, they are no longer compiled out with a
compile log level of 7. Before pbl_set_putc(), the PBL console falls
back to putc_ll(), and with DEBUG_LL, this waits for THRE of a UART in
reset, which reads as 0: the preloader hangs before any output.

Drop the two messages.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/mach-socfpga/cyclone5-init.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/arm/mach-socfpga/cyclone5-init.c b/arch/arm/mach-socfpga/cyclone5-init.c
index c515110c6e..a3d64bde3e 100644
--- a/arch/arm/mach-socfpga/cyclone5-init.c
+++ b/arch/arm/mach-socfpga/cyclone5-init.c
@@ -30,12 +30,9 @@ void socfpga_lowlevel_init(struct socfpga_cm_config *cm_config,
 
 	writel(~0, CYCLONE5_RSTMGR_ADDRESS + RESET_MGR_BRG_MOD_RESET_OFS);
 
-	debug("Reconfigure Clock Manager\n");
-
 	/* reconfigure the PLLs */
 	socfpga_cm_basic_init(cm_config);
 
-	debug("Configure IOCSR\n");
 	/* configure the IOCSR through scan chain */
 	scan_mgr_io_scan_chain_prg(IO_SCAN_CHAIN_0, CONFIG_HPS_IOCSR_SCANCHAIN0_LENGTH, io_config->iocsr_emac_mixed2);
 	scan_mgr_io_scan_chain_prg(IO_SCAN_CHAIN_1, CONFIG_HPS_IOCSR_SCANCHAIN1_LENGTH, io_config->iocsr_mixed1_flash);

-- 
2.56.0



