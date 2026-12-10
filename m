Delivery-date: Thu, 10 Dec 2026 12:31:04 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcMa-000Unl-0n
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:31:04 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D5FAE205C71
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:31:02 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dqLLHknO;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=HImPW7XE;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902263;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=hzcqWLI0Triap2D0dBEWQM3a/w/YSdhENENWH3INI10=;
	b=ax4oX6s21h1MyfQcGtlwRNU3JVgoDdQC8qia1xRhlNr20Nr0saMloVSMaNMzFWp6N4JwgJ
	yx3Vut+hyX2A6TOcqPFTZIEmAmaeKe6DeJ4b7W26KYCwPjO4uX2ADIkWqiPlgAmKyeZVeC
	Hx4jNnNBEzWWcpwRNwSt1l3FwzmnUvMKfipC7Y52u1DDiuOx6pUjxsI7tK8tgLAB519hv1
	20tpo5JRR9erRB23GLF/IQ5PnDN757d3anpoG6nTdJ72dhr5IY7V0FwxxXIMZllI1qH5jg
	CEUldnmH3te0Aw8ScbSPk4gzLrEBCWCc8E+m6k8Z1B5wUb3ILygu4Tf5io/B7A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dqLLHknO;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=HImPW7XE;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902263; a=rsa-sha256;
	cv=pass;
	b=Qmyt0c2W4ejRJIISGk581dfSxjIownDR5zOvAMpc1SzjsTOI6u5FETZyhuRXrv0IbKRKLf
	VeKcLtJL7uGVDjd/kL5qcf6YaiW8w5ulwiwTy1eM5bnSFmYPBOUgKeuz/R1i8tf6T+MINY
	KIAivOqJAD6g8vAMoZP9v04h/4aMbdzkZXUwbiPp3sT9gdW+dPrC25j6p8d500/eYAkqtg
	Rge0dv7UiYUc+ZZHZ5jtCceL88EO8kv0JjRv0Bv1zW+ZtQRV8LVoS9dEiWyTa3SqoaQ+FQ
	1WNq67e0U5JRXae0trpnCgpMd+sweEQ9nIs3u4CNyZ4CSlj+NrrrnDoPHPhAPA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hzcqWLI0Triap2D0dBEWQM3a/w/YSdhENENWH3INI10=; b=dqLLHknOBAWGNcyz4BfwchtE5g
	OFeyXx2SusRNaFgqABYUeOi1qndf9JBlBBcN0Mhr7Vz/o1FQfkbm6xmDizbzqF3OvrzxfVfv1vQil
	ipOPF9h53WLnDbQfwq/kT+WgfnP9j22H4WqTJzeTsdf+c87r3rv13e2ckeySACru1ssWhU6n/pS+A
	PheKbUMPBjOWDCXU7PLVLm19rKwz3kISZYR70Dn0eslyy5FsTdeaKfnO7fSUVvYaNR9zS5Fcn+TDn
	8TxOv/XbTJZspnVeWTFxg0OUf6zDpqjvX8F7JI4pA+qOQ5xX/yB+lnw8whPWHsit56hUerTyAUH/v
	Ic7toA2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjUX-04zY;
	Thu, 10 Dec 2026 11:26:05 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHh-0000000EjRL-22P6
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:02 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2BAE1205C59;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hzcqWLI0Triap2D0dBEWQM3a/w/YSdhENENWH3INI10=;
	b=HImPW7XEom9/USr6w6oRm4aBol1SubL8a/YqTaWa/TNPS8bDpJ/+ZVIfvAJnosCTnAsqE5
	fVo3whI/e23exxkYa/nC1aeFa0ApqNEhyl4/S7YhVZjZ8S8J1H6jYQ614WEi+XhUOguyzC
	Cg2qquBz0B+06Ss/5NCIEhdPAJgTqF/hEGk0MNFNUUnwdVYCeduhgFugMCGxJh3s3AeEcw
	aUc17b2M08EygM63k+bCBBafaP5AB7B7p4yuulNyi3+6/egxslV10ngpDiYVW/W+33TEsw
	xFYi75yYOLJa+RQSYV7hg68kfdLU4jOJNJkAtPflwTTi9cWHXZ+HJxLfotOEKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hzcqWLI0Triap2D0dBEWQM3a/w/YSdhENENWH3INI10=;
	b=LiE6x4eGHBM7xoGo18BfuEH4GGIm11x4x1/WKfkglxtJmeQXd1ca4QQGdxmjemDoz8PWwj
	eQ3aIrGoElZ4p9wz6QZCDIw4S53nMJP8QPtKMmWfBnl+TwWae0AqyQBbxTUn5fzP3ti2cp
	2ldKqyAxGXnSXkHf0S8wnidl8IRpSF9Ww6kcT2PXvP8s+L07+lpa2HtvBgO0F2fAOzrw2n
	0RA/kVcdGsfqMOYx5AzyvNiRI1qq/udgapuDpj55qEcEwVGlgNBhLL60J/Ky1AmyTq1qyd
	sTc6TuRFfSNArQnRSWxZVATiDzvJAgsDd037cmBABMF1UQm7+OwCFWL3F5dbYg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=E0e0HzdPocQXdACA93CRb3bfJonUFEkd24CILilBycNglNDmKd6wbKqRarZWiePk8ZpJNl
	oAoxaHtOmy5CtRitR60cQ+loM4KoWIbwgTmUoGOhCpXu9vTh7/la226i1Py0xMQ5NatqSp
	LSUyHY57k99eN1lDK3DgVMf+FrkUUpe43PvJ40XcywTdiGnoi0p0IluH1xnUoebwAFlLBE
	/oUfXYRKmsFc8HDhJQ+ioMYw/vWVzNsGV1kc2zrT7c4qkxdV7BNo2Da3+7nTkhTADUJk0K
	SApVXw+CZkgDqoEJCW2jORI1h8lemj72ukXrpsiMu48k1g/0UTYazlAvVQcG1g==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Subject: [PATCH 00/12] ARM: socfpga: cyclone5: load barebox in the PBL
Date: Thu, 10 Dec 2026 12:25:20 +0100
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQqDMBCF4avIrDuQRFJqr1K6GJOJHRETEhVBv
 Htju3vf5n8HFM7CBZ7NAZk3KRLnCn1rwH1oHhjFV4NR5q6NanG7FmqNCpeYxGGJLqSB0FlM/YT
 7FMmj8p1picLDWgW1lTIH2X8/r/ffZe1HdssVh/P8AoHL3Q+JAAAA
X-Change-ID: 20261203-v2026-11-0-topic-socfpga-c5-pbl-xload-0d923aaf8550
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3250;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=MOieWmcMC/5GckRoWp9ZTuq6EUjEmM/4sg1WhFaoww0=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj/Nb/pOej0J8z+zYkuZxtzlr+/aLs1qifrQ5flH9P
 n2acKVSRykLgxgXg6yYIovKwgo+UY8PnpHTRLhg5rAygQxh4OIUgIlYPWRkuPmhYcKCbQdjpD+c
 1lc4eUtzgoTeLOW5Mt9+5S/7kM424Skjw2U3WcbVV4PCGsVt3uhrmYktWhKeeeMrb5iy7MXrbGd
 fcAIA
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032601_693772_79970C04 
X-CRM114-Status: GOOD (  10.92  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Cyclone5 preloader is a complete xload barebox, which
   has to fit into the 60 KiB the boot ROM loads together with the PBL that sets
    up SDRAM. With socfpga-xload_defconfig, less than 1.2 KiB are le [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: D5FAE205C71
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
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: gq5pu9fdsoiwjgd14hrt44949zn3uhpd

The Cyclone5 preloader is a complete xload barebox, which has to fit
into the 60 KiB the boot ROM loads together with the PBL that sets up
SDRAM. With socfpga-xload_defconfig, less than 1.2 KiB are left, so any
additional option breaks the build, and the preloader needs a
configuration of its own.

This series lets the PBL load barebox itself, with the PBL drivers the
Arria10 and the Agilex5 already use (dw_mmc, Cadence QSPI, SPI-NOR).
The preloader is then only the PBL, about 36 KiB for socdk, and
socfpga_defconfig builds it next to the barebox it loads.

Patches 1 and 2 clean up debug_ll: on the Cyclone5, it wrote to the
wrong address for UART1 since 729315bd487b.

Patches 3-5 are common prerequisites: filetype detects SoCFPGA
preloader images again, which broke with dda64a15ea02, and imd and the
SMP TWD clocksource can be used in the PBL.

Patches 6-10 add the loader and its console to the Cyclone5 PBL,
patches 11 and 12 enable both in socfpga_defconfig.
socfpga-xload_defconfig is left as it is.

Tested only on custom hardware with eMMC as boot source.

Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
Steffen Trumtrar (12):
      ARM: socfpga: debug_ll: access the UART with 32 bit on all SoCs
      ARM: socfpga: debug_ll: take the UART address from the registers of the SoC
      filetype: detect SoCFPGA preloader images again
      common: imd: build for the PBL as well
      clocksource: arm_smp_twd: allow use in the PBL
      ARM: socfpga: provide the UART helpers without DEBUG_LL
      ARM: socfpga: cyclone5: name the boot source values of bootinfo
      ARM: socfpga: cyclone5: no output while the UART is in reset
      ARM: socfpga: cyclone5: load barebox in the PBL
      ARM: socfpga: cyclone5: PBL console for the preloader
      ARM: configs: socfpga: build the preloader as well
      ARM: configs: socfpga: enable the PBL console

 arch/arm/configs/socfpga_defconfig             |   3 +
 arch/arm/mach-socfpga/Kconfig                  |  17 ++
 arch/arm/mach-socfpga/Makefile                 |   1 +
 arch/arm/mach-socfpga/cyclone5-bootsource.c    |  23 +-
 arch/arm/mach-socfpga/cyclone5-generic.c       |   6 +
 arch/arm/mach-socfpga/cyclone5-init.c          |   3 -
 arch/arm/mach-socfpga/cyclone5-xload.c         | 302 +++++++++++++++++++++++++
 common/Makefile                                |   2 +-
 common/filetype.c                              |  10 +-
 common/imd.c                                   |   2 +
 drivers/clocksource/Makefile                   |   2 +-
 drivers/clocksource/arm_smp_twd.c              |  54 +++--
 images/Makefile.socfpga                        |   4 +
 include/clock.h                                |   1 +
 include/mach/socfpga/cyclone5-lowlevel.h       |  61 ++++-
 include/mach/socfpga/cyclone5-system-manager.h |  12 +
 include/mach/socfpga/debug_ll.h                |  57 ++---
 include/mach/socfpga/generic.h                 |  11 +
 18 files changed, 496 insertions(+), 75 deletions(-)
---
base-commit: fada7766edf96c47eabf554373b055d77b2188ed
change-id: 20261203-v2026-11-0-topic-socfpga-c5-pbl-xload-0d923aaf8550

Best regards,
--  
Steffen Trumtrar <s.trumtrar@pengutronix.de>



