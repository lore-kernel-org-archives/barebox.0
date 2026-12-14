Delivery-date: Mon, 14 Dec 2026 11:35:29 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3Oz-001rNJ-32
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:35:29 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5CDB5200591
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:35:29 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=w1cABINk;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VDsPtkaP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244529;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=M5/fapg8Tfkq1nxs/11nW5moCeSM1dyCU8mlw/CNYCg=;
	b=ZltprS+YSaiJGsuCZODLCB49FTT3PfWh8rSlN8JkFrIU6Yw8+VpxviWXbs+pzfvwFa34Sd
	zNLTpHlgq0KZ5Ui4AYMr8uEF/uVse60vomTzmseDgJtpc5mJuOfnh3BD9acYowgVU5f86L
	EYnlusFLksN2hfcuL/mu2KC/TPNC7QTVZB2NBYZccSS1t7e/zO6BFVkWCx75wCB/Br3GDN
	fsoWb+NIhG9NQoIwfTMVI0dTT15ysc9nOyDxh7BaRZAZt+YSA2KU+S9lq82Pvwja+dhTpA
	EnpZ8yI7505zY5lDsWPVLm0Yx75qELQcf4OiGAxKAf4YaPlP0OI7lVNwWocVVw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=w1cABINk;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VDsPtkaP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797244529; a=rsa-sha256;
	cv=pass;
	b=OOhoIjcX0H/o9I+0+YacZlWhDMcZvHsMSd1tD8jgIrlJhD8d2qGW37C8xPriHA74Sd/qFN
	TUvXSGY5p/cR/HoJ6wis7UMYImkHQL/JLnsF7/XSTZBxIZTZ3CroBzClsbnQ+AI66HzD1a
	8EPZQ3x8codAd+tRlc2Vy/tszRtXE1aWlBit6Ok3HV2Ei++dqYiOGxh/uky5TJv65LchU4
	ETlNKPq9WbCOtmNOskU/J9Qnn+7ww7DTOjXNCtyWcnBQAe6dnxWyW2c0JpluNDDR87/UBe
	nPL5zciOCllLeb8EoTbiOn2qfspVlnn0LsKPs2bJx6LSy8BqFRvGEBWREgWoPg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M5/fapg8Tfkq1nxs/11nW5moCeSM1dyCU8mlw/CNYCg=; b=w1cABINkjI0ss4
	gDfqrV/Q0/c0em3p7avD5BmnWXso/7qReFa7zhZGSjrfv4ePb6jW9LlvXESX0XI2QqNPu0Vcgp2ET
	YoXCjappKYHcieR+Bve2uyN6MlWcXnU15nE5GXf+DwF2VJ20vVLMluHfgXB0w8yQlZY0k9dPfnQwq
	h+hdtsbrHxnc3eIpovacDE33mPIDTYZcKfV/m85iIn52ZUwECIyzsEdtPWBWRF1hcDpaLCaNNjKte
	LlZfsDN3/wCTKGIOVAE2WqCrh4+JKxlymzcKMLNPfZZ1b1A1NN3CapqyN6njTJFCx1ayi6sAYjbVk
	no7FTY2LmC+mQz2t3b2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Nx-000000077EQ-2nsD;
	Mon, 14 Dec 2026 10:34:25 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Nu-000000077DE-18nm
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:34:24 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 374CD2004C1;
	Mon, 14 Dec 2026 11:34:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244460;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M5/fapg8Tfkq1nxs/11nW5moCeSM1dyCU8mlw/CNYCg=;
	b=VDsPtkaPRZrhRfkJfY+2Up4aM7HZWHfFKpdymIdjcrWpGNw6i2UktCVSN4bR2GLXZnMXOZ
	A4DGNJwQbLhM9ojHmdLNueg91jnKccrXdd2ISiOMaWbQNe2DHISbT2WD4bYz4sBqe5R+YZ
	LHJadUzOGrEoIG6zYeTvQisQJRU3EYMswVG3gpooHHUMPJ3Z6bGcghxrvQ2hWqOmSlo3Es
	1QhJ4IIJ9Ny2M1pZKnW8k8Idm7a9MQ+YgGfN9x8asu8XuEvmOV1q3BsGghSBu9eRNRLgb4
	AiRbNsyi0tqb2aWBs0Tbhy5DxHjRcHppnXai6tn5gUfXPD0g8uYlZFopD0c82w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244460;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M5/fapg8Tfkq1nxs/11nW5moCeSM1dyCU8mlw/CNYCg=;
	b=IuRyLXbVeosU0t9vMUOWVY4J5rajdUYqYqGGRPa6We9w8pjifNN2J8ntJKpnywKBy3ZpJo
	3n0LFrqThMfk3LNVcb61JbQD4Dkw4npBMnXp/uJGX22B6u6m6+ZM+p+atNqr7p4SalPcO7
	0ydlqYBmM0GTuMWpj5PQRl2bWHZ7Ht6HbQM40qqJ/aBuIGx6aWkO/g3rkWrMEbWCNMkBSL
	0mkYys3JGx232upC3u2DO3eOvB0lSNPX3KCECuyxDcm10C0fOkAl95KqUsku5V2KNgybA7
	gMjx/sR1VbVAUOGj4oFu50iB5ppKTMUCl/aNXW98GfhDO8iPXFA6KcZZbESoVA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797244460; a=rsa-sha256;
	cv=none;
	b=Wrc5IF3wG1r3wLZzQVTZyPYVi4lpHqCgu1ekelJCy5F062YXsQdHUHviGeSqTRMwwL6dxj
	xv8kHEfYCGepm//Xdb4bcydZqo1T7l8lJoMBDnhViaDwBdAIc9ayTIpAv6kx3bWHHGDysn
	07CFhje0fNn2d3dgPT1PZqrDrs43X/kavt4dAVa6tf1V/8ipFe1Cc9786wKKzATixZmlyM
	IhQ2DaUWkO/Q+j9xoRvUfQzGCiDcKIEWxKhq47vYaUvvgzuNDZfM0l7qL/IgbWWG037Fae
	xlhN65TR5asVjc0u7/B2LUzRSSsHY3kTbU3C/WVRZ1F/t6ux2T+ymJoh7Fy5Cw==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 23D61FF873;
	Mon, 14 Dec 2026 11:34:20 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 00/30] build and link fixes found with randconfig
Message-Id: <179724446013.745565.14059963920822019725.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:34:20 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_023422_473809_2584F266 
X-CRM114-Status: GOOD (  10.27  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 15:01:35 +0300, Alexander Shiyan wrote:
    > A batch of build and link fixes found by running randconfig builds for
   > several architectures and by building the existing defconfigs wi [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: 5CDB5200591
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 3fbynn5iwkh4rcuc9r439eqpqqig6o7u


On Mon, 07 Dec 2026 15:01:35 +0300, Alexander Shiyan wrote:
> A batch of build and link fixes found by running randconfig builds for
> several architectures and by building the existing defconfigs with clang.
> Most of them are configurations that the defconfigs do not cover; the
> rest are warnings that CONFIG_WERROR turns into build breaks.
> 
> Everything here is a separate logical fix, so the series is meant to be
> picked up as a whole or split per subsystem, whatever is easier.
> 
> [...]

Applied, thanks!

[01/30] arm: socfpga: pass an __iomem pointer to readl()/writel()
        https://git.pengutronix.de/cgit/barebox/commit/?id=658427e4ab50 (link may not be stable)
[02/30] x86: <asm/io.h>: mark the MMIO accessors as macros for asm-generic/io.h
        https://git.pengutronix.de/cgit/barebox/commit/?id=c80e0e3beb46 (link may not be stable)
[03/30] mci: atmel_mci: use a 32-bit mask for ATMCI_IDR
        https://git.pengutronix.de/cgit/barebox/commit/?id=49b5e8408d0f (link may not be stable)
[04/30] net: ksz9477: allow building with only one of SPI/I2C
        https://git.pengutronix.de/cgit/barebox/commit/?id=f3614c47550b (link may not be stable)
[05/30] fuzz: fix build with CONFIG_CONSOLE_NONE
        https://git.pengutronix.de/cgit/barebox/commit/?id=861f4a92c09f (link may not be stable)
[06/30] arch: x86: provide dma_alloc_writecombine()
        https://git.pengutronix.de/cgit/barebox/commit/?id=6b49b59ca4b5 (link may not be stable)
[07/30] commands: bfetch: fix build without CONFIG_BLOCK
        https://git.pengutronix.de/cgit/barebox/commit/?id=c29dff2c6f98 (link may not be stable)
[08/30] crypto: imx-scc: test the symbol that guards the blob generator
        https://git.pengutronix.de/cgit/barebox/commit/?id=d98480552888 (link may not be stable)
[09/30] gpio: fix reference to renamed HAVE_LIBFTDI symbol
        https://git.pengutronix.de/cgit/barebox/commit/?id=620740a055c1 (link may not be stable)
[10/30] rtc: test the symbol that guards rtc_nvmem_register()
        https://git.pengutronix.de/cgit/barebox/commit/?id=b183adf3f53e (link may not be stable)
[11/30] of: provide reserve map stubs for !CONFIG_OFTREE
        https://git.pengutronix.de/cgit/barebox/commit/?id=2e0b141e04ba (link may not be stable)
[12/30] scripts/dtc: fix discarded const qualifiers in fdt_overlay.c
        https://git.pengutronix.de/cgit/barebox/commit/?id=4ed2e8380b4b (link may not be stable)
[13/30] kconfig: fix discarded const qualifiers in confdata.c
        https://git.pengutronix.de/cgit/barebox/commit/?id=3d0885bfbc16 (link may not be stable)
[14/30] net: arc_emac: drop the pointer to integer conversion warnings
        https://git.pengutronix.de/cgit/barebox/commit/?id=47dffb272617 (link may not be stable)
[15/30] ARM: i.MX: use the symbolic coprocessor name in the lowlevel asm
        https://git.pengutronix.de/cgit/barebox/commit/?id=dc302c290cf0 (link may not be stable)
[16/30] ARM: pass the endianness flags to the linker via KBUILD_LDFLAGS
        https://git.pengutronix.de/cgit/barebox/commit/?id=e4bfd3f562d7 (link may not be stable)
[17/30] ARM: probe the assembler flags with as-option
        https://git.pengutronix.de/cgit/barebox/commit/?id=b58a01bff321 (link may not be stable)
[18/30] lib: add abort()
        https://git.pengutronix.de/cgit/barebox/commit/?id=9978ea10c600 (link may not be stable)
[19/30] arm: use 64-bit operands for the arm64 system register accesses
        https://git.pengutronix.de/cgit/barebox/commit/?id=42cc4c93dfcd (link may not be stable)
[20/30] arm: fix two arm64 warnings that break CONFIG_WERROR builds
        https://git.pengutronix.de/cgit/barebox/commit/?id=628a82109208 (link may not be stable)
[21/30] rockchip: size the scratch area for the device tree passed to TF-A
        https://git.pengutronix.de/cgit/barebox/commit/?id=e56ac29f6600 (link may not be stable)
[22/30] ARM: imx93: remove unused ddrphy_trained_csr arrays
        https://git.pengutronix.de/cgit/barebox/commit/?id=41eded04cc7f (link may not be stable)
[23/30] arm64: fix adr expression for the start of the image
        https://git.pengutronix.de/cgit/barebox/commit/?id=2ff424a3a0d8 (link may not be stable)
[24/30] dm: lvm: avoid a label at the end of a compound statement
        https://git.pengutronix.de/cgit/barebox/commit/?id=4336d1b29678 (link may not be stable)
[25/30] arm: widen the DAIF operand to 64 bits
        https://git.pengutronix.de/cgit/barebox/commit/?id=2e70eea24a15 (link may not be stable)
[26/30] dm: lvm: include xfuncs.h for xmemdup()
        https://git.pengutronix.de/cgit/barebox/commit/?id=15c68427b74f (link may not be stable)
[27/30] ddr: fsl: drop the redundant interleaving check
        https://git.pengutronix.de/cgit/barebox/commit/?id=daa72a636421 (link may not be stable)
[28/30] usb: provide a stub for of_usb_get_maximum_speed()
        https://git.pengutronix.de/cgit/barebox/commit/?id=1954fb13a2d9 (link may not be stable)
[29/30] usb: gadget: provide a stub for usbgadget_autostart()
        https://git.pengutronix.de/cgit/barebox/commit/?id=89c5d98b7e25 (link may not be stable)
[30/30] ARM: omit the frame pointer in Thumb-2 builds
        https://git.pengutronix.de/cgit/barebox/commit/?id=fb238b23f288 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



