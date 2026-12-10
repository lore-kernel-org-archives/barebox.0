Delivery-date: Thu, 10 Dec 2026 12:31:07 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcMd-000Uo6-0c
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:31:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 780A4205C62
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:31:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IN1vTBVF;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=YKt1dHdE;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902267;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=5aOC7w1FkqZGvdkCi1+Y3/B5N5vnheK6c5oQ3NopASY=;
	b=RFXb3S83cj/rAiR7eGpx37zIt+BavBqHF2zv9BpUMiTOBMqD+bHPH9ITz2XpoK4P70oTks
	KCDJSdReAxhqoR72WMMu/BXTdjttd6Vd3tAw7nUpuSDPa4i1xLyG9WU85Rj1WYpkR0ZFHQ
	D41kMujprq+Oh54ZYZxi3yni6Fi8A6aAJ23eJ8o19AiwIrO1DQ5NLhAgTG4JU8Ubpjqtr+
	YVOQbxojesLD2qvvf7VtHNutKAlIJhmbH2TA1UNETjXFBJcfHzTbA+s8Dc4QTJt+ktUh3x
	nJGYouSpHpNVmCr5EtPZawgrFCt9XkZC1APe8z2Mu6W3sV5+Icsuvc4sIb0KMQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IN1vTBVF;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=YKt1dHdE;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902267; a=rsa-sha256;
	cv=pass;
	b=ba+AFHDI+zO/VwgNzcW3wobWt15GNLAUvfuhz1OTxO6noM1Nn0L/WGqvtqovYebe1sqUPr
	wlAzi+ZqvxZ0GNP4EzEEumXVgdGrwf44DjKQZzBO3Vz+P+meUE9u6ijAkEys5Dx9nyLekP
	WJWKNU2V1R/KfYzuplIu+K7Kbtl5cmoLVdBsg/O9tnj8EjZ9owy6iVEhinb8okUVeaJqDv
	NpREvH3Y9PIcqXKXNCmLyA+nUs6AvqZ3a9UqMg0YzaA5pUUcVVDMDWsumot7rpzenChY12
	xvD4YdijmCLn7SQ+QGOksncRLW7fwssEaDY/oQVOFXiGiNcy6ilDH20xKtY2aA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5aOC7w1FkqZGvdkCi1+Y3/B5N5vnheK6c5oQ3NopASY=; b=IN1vTBVFEdAH9P
	DzguUXmfFfJs9HKIskI/ZXtYMAAZKZyoZyydYstjHsh79n2g+/wsJwZpRapo9hP9yOB7mc4evEVGC
	tZN3jymCrMWytkKoP0x8fzlK7sGlL42AWzRxhciX6dlF64BjMvQB/WmGiNto+JrEWQsn8nLPVEck6
	xUPN3Tg6bphtEoXLmu3pEhry1iMlfTkoC9q2dqvVZdY5DrPJ+cVJ8fjMtcCvxZHynBM0bZ1JEwQX9
	HFRSxBLryJ0FsU8aYdWI/T7134FRleWE0ut/92I0uiAFkquvgD5C5iQZVCE3SZQ2ijwylTZF6KAxb
	m1hRt9uOJGUpYhJMWjng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHq-0000000EjbT-3Qae;
	Thu, 10 Dec 2026 11:26:10 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjTw-37Bm
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:08 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 35783205C73;
	Thu, 10 Dec 2026 12:25:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5aOC7w1FkqZGvdkCi1+Y3/B5N5vnheK6c5oQ3NopASY=;
	b=YKt1dHdEllr8ItIHE/ajbVu0AKPxXuQnIGDDZLjghemG2tZRW+k2ive+KAv8Q0WynEFJwz
	B1FwCLco+CVfhcdMGWqR9FANcnRC/S63uCqRhpCpC5gSSqAYnY/9fAmCF5y/6iAwgmOBdR
	g8rUI9UIBiFW1GGfuC8b8lrt2H4HLkjr+5gU1r0Qk7JHcH3NGnqA87KWHWXtk3B68h5bcl
	i3dgdAsXXItjt4ERGrKYKqmYKEgqQYXTtEOHa+nFZhIPojly62oUgrRikO2j8O7jUL0LXH
	Rt/awqNgZk3VsX5WNTi5cTqv/aNnzOVz9FXrhFlrQF9qyLuPzacveIKyymeVWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5aOC7w1FkqZGvdkCi1+Y3/B5N5vnheK6c5oQ3NopASY=;
	b=JSET/3td9GqEzDAr2+hIxZC5489gpxZXY4UwlqQ0Vx7m2R9Yi1kquk5ylg6VQyNqGitibG
	UtL+epBxFb64EZYWFzQak0xeXiwLWC6F2KMT/O/kKqHUHjJQOQTTKIH4vstvXV6nZvhc1A
	LSCGUJ4HEMt6hdyFNZKSEYHJNFzvmlqS738vUvn+44mX9NJFyMGKlQ9JH+BxabDoCJ/eGt
	rCy+IpMM049QfghdbFBCXirMZRID8hhJY6HF/pINV+ecrxPxkXUjkSBkOXSTaMycieD6Fg
	Pd0dl3wUd+c/Zq8yiKKM/yilZWOfTFWkkSC4mTEYNbArEnaS/CEX/XAOWDoqww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901959; a=rsa-sha256;
	cv=none;
	b=DCYEU/5oULAmYiM+pm57Wui//9BPn2QyGb9mpMg61PQ1OnNJhj+HcJJNYdDT7uSlEmqRnu
	i017rqvo9nL0vU4ClVg3iq0a2HR216TXsTpMwQ50/O4/Bo26ca1g7PQj/z6hI244yqOE6n
	IP/mN5VDV4SRldszj7Hat2kqMN8Of8ARI/SY7mldVME3aZ0PbHNuxs7u282bjf7WlZQAeE
	UuIxgekXnc9G2Nfa0+18okur1d3p4wLilD7jb9ulb5ynZcYudJlAhFOyDTyWXpjrU49L/9
	NRX12wuUwAT5rX8DTx6MjWEvh6SjD/lyHhlLMLXqWR2pVhyDQYXkLP2fycztVQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:29 +0100
Subject: [PATCH 09/12] ARM: socfpga: cyclone5: load barebox in the PBL
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-9-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=19068;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=Gqqt9gnnnpUPC/O5Ne7FcZWibqM45sKeWR4Q1QsErBQ=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj+tJFyuZM5F7ztzedderMNkhzJj72OIcHf9ifZ3mT
 NHmNd86SlkYxLgYZMUUWVQWVvCJenzwjJwmwgUzh5UJZAgDF6cATOTgbob/GTZL521UN9nZ/u5w
 ybl3XFw+5Z9O7J+aOF/4HuM/2QLPEoZ/5gs2eazS+FVzPOzNjzSOhBnT5/5KuxiYu8ktTz+/Xn8
 BKwA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032606_296751_4B7C92E3 
X-CRM114-Status: GOOD (  29.86  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Cyclone5 preloader carries a complete barebox of its own,
    only to read barebox.bin from the SD card or the image from QSPI. Together
    with the PBL that sets up SDRAM it has to fit into the 60 KiB t [...] 
 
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
X-Rspamd-Queue-Id: 780A4205C62
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
X-Stat-Signature: kauf3pxjhpjm5zuranfgxy8r4yw5bwq9

The Cyclone5 preloader carries a complete barebox of its own, only to
read barebox.bin from the SD card or the image from QSPI. Together with
the PBL that sets up SDRAM it has to fit into the 60 KiB the boot ROM
loads; for socfpga-xload_defconfig, which does not even enable QSPI,
less than 1.2 KiB are left, so any additional option breaks the build.

Add an option to load barebox in the PBL instead, with the PBL drivers
Arria10 (dw_mmc) and Agilex5 (Cadence QSPI, SPI-NOR) already use: from
SD/MMC barebox.bin with pbl_fat_load(), from QSPI the image at an
offset, sized by its ARM head. As the barebox proper is not referenced
then, the linker drops the piggy data, and the preloader is only the
PBL: 35920 bytes for socdk, of which SPI-NOR, QSPI and the
clocksource take about 16 KiB.
With the 16 KiB of BSS, about 9 KiB stay free below the stack.

This leaves room to build the preloader from a regular configuration
next to the barebox it loads, as Agilex5 does: with the option,
socfpga_defconfig builds the -xload.img for the preloader slots of the
boot ROM next to the image the preloader loads, and no separate xload
configuration is needed.

As the xload barebox did, the preloader loads from where the boot ROM
loaded it, and tries a list of locations in turn: by default
barebox.bin on the first partition, or the image at 256 KiB in QSPI.
Boards can pass their own list with SOCFPGA_C5_XLOAD_ENTRY_PARTS(),
using the new mmc_part member of struct socfpga_barebox_part for SD.
With CONFIG_IMD, an image whose CRC32 tag does not match is skipped
like a missing one. The loader reports with pr_*(), for the PBL console:
without CONFIG_PBL_CONSOLE, its messages are compiled out, also with
DEBUG_LL.

Both PBL drivers keep what the boot ROM set up, the SD card in
transfer mode and the QSPI controller configuration, but the ROM did
that for its clocks, before socfpga_lowlevel_init() changed the PLLs.
So the SD/MMC clock divider and the QSPI baud rate divisor are set
again (25 MHz each), and the QSPI chip select delays to their maximum.
The clock rates come from the handoff files of the board
(pll_config.h), for the PLL settings socfpga_lowlevel_init() programs,
and not from the fixed rates cyclone5-generic.c registers for the xload
barebox. The SMP TWD, clocked by mpu_clk / 4, serves as
clocksource for the QSPI timeouts.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/mach-socfpga/Kconfig            |  17 ++
 arch/arm/mach-socfpga/Makefile           |   1 +
 arch/arm/mach-socfpga/cyclone5-generic.c |   6 +
 arch/arm/mach-socfpga/cyclone5-xload.c   | 302 +++++++++++++++++++++++++++++++
 images/Makefile.socfpga                  |   4 +
 include/mach/socfpga/cyclone5-lowlevel.h |  51 +++++-
 include/mach/socfpga/generic.h           |  11 ++
 7 files changed, 389 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-socfpga/Kconfig b/arch/arm/mach-socfpga/Kconfig
index 84bdba1d23..0c83c438d8 100644
--- a/arch/arm/mach-socfpga/Kconfig
+++ b/arch/arm/mach-socfpga/Kconfig
@@ -121,6 +121,23 @@ config ARCH_SOCFPGA_XLOAD
 	depends on ARCH_SOCFPGA_CYCLONE5
 	prompt "Build SoCFPGA preloader image"
 
+config ARCH_SOCFPGA_XLOAD_PBL
+	bool
+	depends on ARCH_SOCFPGA_CYCLONE5 && MCI && FS_FAT && MTD_SPI_NOR
+	select MCI_DW_PBL
+	select SPI_CADENCE_QUADSPI_PBL
+	select PBL_CLOCKSOURCE
+	prompt "Load barebox in the PBL"
+	help
+	  Let the preloader load barebox directly in the PBL instead of
+	  starting a barebox of its own for that: barebox.bin from the FAT
+	  filesystem on the SD card, or the image in the QSPI NOR flash,
+	  depending on where the boot ROM loaded the preloader from. The
+	  preloader is then only the PBL and well below the 60 KiB the
+	  boot ROM loads into the OCRAM, so a regular configuration builds
+	  it next to the barebox it loads: the -xload.img goes into the
+	  preloader slots, the other image is the barebox it loads.
+
 config SOCFPGA_AGILEX5_XLOAD
 	bool
 	depends on ARCH_SOCFPGA_AGILEX5
diff --git a/arch/arm/mach-socfpga/Makefile b/arch/arm/mach-socfpga/Makefile
index f061d82f01..f16d9cabaa 100644
--- a/arch/arm/mach-socfpga/Makefile
+++ b/arch/arm/mach-socfpga/Makefile
@@ -31,4 +31,5 @@ obj-$(CONFIG_ARCH_SOCFPGA_AGILEX5) += secure_reg_helper.o \
 
 ifdef CONFIG_ARCH_SOCFPGA_CYCLONE5
 obj-$(CONFIG_ARCH_SOCFPGA_XLOAD) += xload.o
+pbl-$(CONFIG_ARCH_SOCFPGA_XLOAD_PBL) += cyclone5-xload.o
 endif
diff --git a/arch/arm/mach-socfpga/cyclone5-generic.c b/arch/arm/mach-socfpga/cyclone5-generic.c
index 0cb46b51e9..80da4631a3 100644
--- a/arch/arm/mach-socfpga/cyclone5-generic.c
+++ b/arch/arm/mach-socfpga/cyclone5-generic.c
@@ -37,6 +37,11 @@ static struct dw_mmc_platform_data mmc_pdata = {
 	.ciu_div = 3,
 };
 
+/*
+ * Fixed rates for the xload barebox, not necessarily what the PLLs of the
+ * board run at. The PBL xload (ARCH_SOCFPGA_XLOAD_PBL) takes them from the
+ * board's pll_config.h instead, see cyclone5-lowlevel.h.
+ */
 void socfpga_cyclone5_mmc_init(void)
 {
 	clks[mmc] = clk_fixed("mmc", 400000000);
@@ -78,6 +83,7 @@ static void add_cadence_qspi_device(int id, resource_size_t ctrl,
 	dev_dbg(dev, "added resource\n");
 }
 
+/* fixed rate for the xload barebox, see socfpga_cyclone5_mmc_init() */
 void socfpga_cyclone5_qspi_init(void)
 {
 	clks[qspi_clk] = clk_fixed("qspi_clk", 370000000);
diff --git a/arch/arm/mach-socfpga/cyclone5-xload.c b/arch/arm/mach-socfpga/cyclone5-xload.c
new file mode 100644
index 0000000000..07a3c760fe
--- /dev/null
+++ b/arch/arm/mach-socfpga/cyclone5-xload.c
@@ -0,0 +1,302 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Load barebox in the PBL, from where the boot ROM loaded the
+ * preloader. Like the xload barebox proper did before: barebox.bin
+ * from the FAT filesystem of an SD card partition, or the image at an
+ * offset in the QSPI NOR flash, trying each location of the list in
+ * turn. Without a barebox of our own in between, as that left too
+ * little of the 60 KiB the boot ROM loads.
+ */
+
+#define pr_fmt(fmt) "xload: " fmt
+
+#include <common.h>
+#include <clock.h>
+#include <filetype.h>
+#include <io.h>
+#include <linux/iopoll.h>
+#include <linux/sizes.h>
+#include <asm/cache.h>
+#include <asm/unaligned.h>
+#include <efi/partition.h>
+#include <image-metadata.h>
+#include <mci.h>
+#include <pbl/bio.h>
+#include <pbl/mci.h>
+#include <pbl/mtd.h>
+#include <mach/socfpga/cyclone5-regs.h>
+#include <mach/socfpga/cyclone5-system-manager.h>
+#include <mach/socfpga/generic.h>
+#include "../../../drivers/mci/dw_mmc.h"
+#include "../../../drivers/mtd/spi-nor/cadence-quadspi.h"
+
+/*
+ * Fixed dividers after the clock manager (Cyclone V HPS TRM, as in
+ * socfpga.dtsi): sdmmc_clk_divided and mpu_periph_clk, the SMP TWD
+ * clock
+ */
+#define CYCLONE5_SDMMC_CIU_DIV		4
+#define CYCLONE5_MPU_PERIPH_DIV		4
+
+#define CYCLONE5_SDMMC_HZ		25000000
+/* conservative: the ROM's QSPI setup was for its clocks, not ours */
+#define CYCLONE5_QSPI_HZ		25000000
+#define CYCLONE5_QSPI_FIFO_DEPTH	128
+
+/* above the boot ROM/OCRAM that may be mapped at 0 */
+#define CYCLONE5_XLOAD_ADDR		SZ_1M
+#define CYCLONE5_XLOAD_MAX_SIZE		SZ_8M
+
+/* as default_parts of the old xload barebox (xload.c) */
+static const struct socfpga_barebox_part default_parts[] = {
+	{
+		.nor_offset = SZ_256K,
+		.nor_size = SZ_1M,
+		.mmc_part = 1,
+	},
+	{ /* sentinel */ }
+};
+
+/* like the old xload: only a mismatching checksum is fatal */
+static bool cyclone5_xload_valid(void *buf, size_t size)
+{
+	if (!IS_ENABLED(CONFIG_IMD))
+		return true;
+
+	return imd_verify_crc32(buf, size) != -EILSEQ;
+}
+
+struct cyclone5_part_bio {
+	struct pbl_bio bio;
+	struct pbl_bio *disk;
+	u32 start;
+};
+
+static int cyclone5_part_read(struct pbl_bio *bio, off_t block,
+			      void *buf, unsigned int nblocks)
+{
+	struct cyclone5_part_bio *part = container_of(bio, struct cyclone5_part_bio, bio);
+
+	return pbl_bio_read(part->disk, part->start + block, buf, nblocks);
+}
+
+/* bio of one primary partition, for pbl_fat_load() */
+static int cyclone5_part_init(struct cyclone5_part_bio *part,
+			      struct pbl_bio *disk, unsigned int num)
+{
+	legacy_mbr mbr __aligned(8);
+	int ret;
+
+	if (num < 1 || num > ARRAY_SIZE(mbr.partition_record))
+		return -EINVAL;
+
+	ret = pbl_bio_read(disk, 0, &mbr, 1);
+	if (ret < 0)
+		return ret;
+
+	if (le16_to_cpu(mbr.signature) != MSDOS_MBR_SIGNATURE)
+		return -ENODEV;
+
+	part->bio.read = cyclone5_part_read;
+	part->disk = disk;
+	part->start = le32_to_cpu(mbr.partition_record[num - 1].start_sect);
+
+	return part->start ? 0 : -ENOENT;
+}
+
+static int cyclone5_mmc_update_clk(void __iomem *base)
+{
+	u32 val;
+
+	writel(DWMCI_CMD_START | DWMCI_CMD_UPD_CLK | DWMCI_CMD_PRV_DAT_WAIT,
+	       base + DWMCI_CMD);
+
+	return readl_poll_timeout(base + DWMCI_CMD, val,
+				  !(val & DWMCI_CMD_START), USEC_PER_SEC);
+}
+
+/*
+ * The boot ROM left the card in transfer mode, but set the clock
+ * divider for the clocks before socfpga_lowlevel_init() changed the
+ * PLLs. Set it again for our sdmmc_clk.
+ */
+static int cyclone5_mmc_set_clock(void __iomem *base, unsigned long sdmmc_hz,
+				  unsigned int freq)
+{
+	unsigned int sclk = sdmmc_hz / CYCLONE5_SDMMC_CIU_DIV;
+	/* CLKDIV n divides by 2 * n, 0 passes sclk through */
+	unsigned int div = sclk <= freq ? 0 : DIV_ROUND_UP(sclk, 2 * freq);
+	int ret;
+
+	writel(0, base + DWMCI_CLKENA);
+	writel(0, base + DWMCI_CLKSRC);
+	writel(min(div, 255U), base + DWMCI_CLKDIV);
+	ret = cyclone5_mmc_update_clk(base);
+	if (ret)
+		return ret;
+
+	writel(DWMCI_CLKEN_ENABLE, base + DWMCI_CLKENA);
+
+	return cyclone5_mmc_update_clk(base);
+}
+
+static ssize_t cyclone5_load_mmc(struct pbl_bio *disk,
+				 const struct socfpga_barebox_part *part,
+				 void *buf)
+{
+	struct cyclone5_part_bio pbio;
+	ssize_t size;
+
+	if (cyclone5_part_init(&pbio, disk, part->mmc_part)) {
+		pr_warn("no partition %u\n", part->mmc_part);
+		return -ENOENT;
+	}
+
+	size = pbl_fat_load(&pbio.bio, "barebox.bin", buf,
+			    CYCLONE5_XLOAD_MAX_SIZE);
+	if (size < 0)
+		pr_warn("failed to load barebox.bin from partition %u\n",
+			part->mmc_part);
+
+	return size;
+}
+
+/* the QSPI bio counts in bytes, the image size is in its ARM head */
+static ssize_t cyclone5_load_qspi(struct pbl_bio *nor,
+				  const struct socfpga_barebox_part *part,
+				  void *buf)
+{
+	u32 size;
+	int ret;
+
+	ret = pbl_bio_read(nor, part->nor_offset, buf, ARM_HEAD_SIZE);
+	if (ret < ARM_HEAD_SIZE || !is_barebox_arm_head(buf)) {
+		pr_warn("no barebox in QSPI at %#x\n", part->nor_offset);
+		return -ENOENT;
+	}
+
+	size = get_unaligned_le32(buf + ARM_HEAD_SIZE_OFFSET);
+	if (size <= ARM_HEAD_SIZE || size > part->nor_size) {
+		pr_warn("bad barebox size in QSPI at %#x\n", part->nor_offset);
+		return -EINVAL;
+	}
+
+	ret = pbl_bio_read(nor, part->nor_offset + ARM_HEAD_SIZE,
+			   buf + ARM_HEAD_SIZE, size - ARM_HEAD_SIZE);
+	if (ret < (int)(size - ARM_HEAD_SIZE)) {
+		pr_warn("failed to read barebox from QSPI at %#x\n",
+			part->nor_offset);
+		return -EIO;
+	}
+
+	return size;
+}
+
+/*
+ * The PBL driver keeps the controller configuration it finds, which the
+ * boot ROM made for the clocks before socfpga_lowlevel_init() changed
+ * the PLLs. Set the baud rate divisor for our qspi_clk, and the maximum
+ * chip select delays, as they count qspi_clk cycles.
+ */
+static void cyclone5_qspi_set_clock(void __iomem *base, unsigned long qspi_hz,
+				    unsigned int freq)
+{
+	/* SCLK = qspi_clk / (2 * (BAUD + 1)) */
+	unsigned int baud = DIV_ROUND_UP(qspi_hz, 2 * freq) - 1;
+	u32 reg;
+
+	reg = readl(base + CQSPI_REG_CONFIG);
+	writel(reg & ~CQSPI_REG_CONFIG_ENABLE_MASK, base + CQSPI_REG_CONFIG);
+
+	reg &= ~(CQSPI_REG_CONFIG_BAUD_MASK << CQSPI_REG_CONFIG_BAUD_LSB);
+	reg |= min_t(u32, baud, CQSPI_REG_CONFIG_BAUD_MASK) << CQSPI_REG_CONFIG_BAUD_LSB;
+
+	writel(0xffffffff, base + CQSPI_REG_DELAY);
+	writel(reg, base + CQSPI_REG_CONFIG);
+}
+
+static int cyclone5_qspi_init(struct pbl_bio *nor, unsigned long qspi_hz)
+{
+	void __iomem *base = IOMEM(CYCLONE5_QSPI_CTRL_ADDRESS);
+	struct cadence_qspi_platform_data pdata = {
+		.is_decoded_cs = 0,
+		.fifo_depth = CYCLONE5_QSPI_FIFO_DEPTH,
+	};
+
+	cyclone5_qspi_set_clock(base, qspi_hz, CYCLONE5_QSPI_HZ);
+
+	return cqspi_bio_init(nor, base, IOMEM(CYCLONE5_QSPI_DATA_ADDRESS),
+			      qspi_hz, &pdata);
+}
+
+void __noreturn cyclone5_xload(const struct socfpga_barebox_part *parts,
+			       const struct cyclone5_xload_clocks *clocks)
+{
+	void __iomem *sdmmc = IOMEM(CYCLONE5_SDMMC_ADDRESS);
+	void *buf = (void *)CYCLONE5_XLOAD_ADDR;
+	void __noreturn (*bb)(void) = buf;
+	u32 bsel = readl(CYCLONE5_SYSMGR_ADDRESS + CYCLONE5_SYSMGR_BOOTINFO) &
+		   CYCLONE5_SYSMGR_BOOTINFO_BSEL_MASK;
+	bool mmc;
+	struct pbl_bio bio;
+	ssize_t size;
+	int ret;
+
+	/* the QSPI and SPI-NOR timeouts need a clocksource */
+	smp_twd_init(IOMEM(CYCLONE5_SMP_TWD_ADDRESS),
+		     clocks->mpu_hz / CYCLONE5_MPU_PERIPH_DIV);
+
+	/* see cyclone5_boot_save_loc() */
+	switch (bsel) {
+	case CYCLONE5_BSEL_SDMMC_1V8:
+	case CYCLONE5_BSEL_SDMMC_3V0:
+		mmc = true;
+		ret = cyclone5_mmc_set_clock(sdmmc, clocks->sdmmc_hz,
+					     CYCLONE5_SDMMC_HZ);
+		if (!ret)
+			ret = dw_mmc_pbl_bio_init(&bio, sdmmc);
+		break;
+	case CYCLONE5_BSEL_QSPI_1V8:
+	case CYCLONE5_BSEL_QSPI_3V0:
+		mmc = false;
+		ret = cyclone5_qspi_init(&bio, clocks->qspi_hz);
+		break;
+	default:
+		pr_err("unsupported boot source %u\n", bsel);
+		hang();
+	}
+
+	if (ret) {
+		pr_err("boot source init failed: %d\n", ret);
+		hang();
+	}
+
+	if (!parts)
+		parts = default_parts;
+
+	for (; parts->mmc_part || parts->nor_size; parts++) {
+		if (mmc && parts->mmc_part)
+			size = cyclone5_load_mmc(&bio, parts, buf);
+		else if (!mmc && parts->nor_size)
+			size = cyclone5_load_qspi(&bio, parts, buf);
+		else
+			continue;
+
+		if (size < 0)
+			continue;
+
+		if (!cyclone5_xload_valid(buf, size)) {
+			pr_warn("barebox image corrupted, trying next\n");
+			continue;
+		}
+
+		pr_info("starting bootloader...\n");
+
+		sync_caches_for_execution();
+
+		bb();
+	}
+
+	pr_err("no bootable barebox found\n");
+	hang();
+}
diff --git a/images/Makefile.socfpga b/images/Makefile.socfpga
index 38bb27ac0e..033d3fda77 100644
--- a/images/Makefile.socfpga
+++ b/images/Makefile.socfpga
@@ -113,4 +113,8 @@ ifdef CONFIG_ARCH_SOCFPGA_XLOAD
 image-y += $(socfpga-xload-y)
 else
 image-y += $(socfpga-barebox-y)
+# the preloader is only a PBL then and fits next to the full barebox
+ifdef CONFIG_ARCH_SOCFPGA_XLOAD_PBL
+image-y += $(socfpga-xload-y)
+endif
 endif
diff --git a/include/mach/socfpga/cyclone5-lowlevel.h b/include/mach/socfpga/cyclone5-lowlevel.h
index f5b8d579e1..04488c35ac 100644
--- a/include/mach/socfpga/cyclone5-lowlevel.h
+++ b/include/mach/socfpga/cyclone5-lowlevel.h
@@ -4,6 +4,7 @@
 #define __MACH_SOCFPGA_LOWLEVEL_H
 
 #include <common.h>
+#include <linux/build_bug.h>
 #include <linux/sizes.h>
 #include <io.h>
 #include <asm/barebox-arm-head.h>
@@ -34,7 +35,24 @@ static void __noreturn start_socfpga_c5_common(uint32_t size, void *fdt_blob)
 		start_socfpga_c5_common(memory_size, __dtb_##fdt_name##_start); \
 	}
 
-static noinline void start_socfpga_c5_xload_common(uint32_t size)
+/*
+ * Clock rates after socfpga_lowlevel_init(): the board's handoff
+ * (pll_config.h) has them as CONFIG_HPS_CLK_*_HZ for the PLL settings that
+ * function programs, all but mpu_clk, which is the main VCO divided by
+ * mpuclk.cnt + 1 and alteragrp.mpuclk + 1.
+ *
+ * The xload barebox (ARCH_SOCFPGA_XLOAD) does not take them from there: it
+ * registers fixed rates in cyclone5-generic.c instead, which need not be
+ * what the PLLs run at. With them, the SD card runs at half the clock the
+ * driver asks for (sdmmc_clk is 200 MHz on the boards here, not 400 MHz),
+ * and the QSPI flash above it where qspi_clk is faster than 370 MHz.
+ */
+#define CYCLONE5_MPU_CLK_HZ						\
+	(CONFIG_HPS_CLK_MAINVCO_HZ / (CONFIG_HPS_ALTERAGRP_MPUCLK + 1) /	\
+	 (CONFIG_HPS_MAINPLLGRP_MPUCLK_CNT + 1))
+
+static noinline void start_socfpga_c5_xload_common(uint32_t size,
+						  const struct socfpga_barebox_part *parts)
 {
 	struct socfpga_io_config io_config;
 	int ret;
@@ -66,17 +84,44 @@ static noinline void start_socfpga_c5_xload_common(uint32_t size)
 
 	puts_ll("done\n");
 
+	if (IS_ENABLED(CONFIG_ARCH_SOCFPGA_XLOAD_PBL)) {
+		const struct cyclone5_xload_clocks clocks = {
+			.mpu_hz = CYCLONE5_MPU_CLK_HZ,
+			.sdmmc_hz = CONFIG_HPS_CLK_SDMMC_HZ,
+			.qspi_hz = CONFIG_HPS_CLK_QSPI_HZ,
+		};
+
+		/* 0 from the handoff for a clock from the FPGA */
+		BUILD_BUG_ON_MSG(!CONFIG_HPS_CLK_SDMMC_HZ, "sdmmc_clk rate unknown");
+		BUILD_BUG_ON_MSG(!CONFIG_HPS_CLK_QSPI_HZ, "qspi_clk rate unknown");
+
+		cyclone5_xload(parts, &clocks);
+	}
+
 	barebox_arm_entry(0x0, size, NULL);
 }
 
-#define SOCFPGA_C5_XLOAD_ENTRY(name, memory_size)				\
+/*
+ * barebox_parts: where to load barebox from with
+ * CONFIG_ARCH_SOCFPGA_XLOAD_PBL, tried in order: .mmc_part on SD,
+ * .nor_offset/.nor_size in QSPI; ends with an empty entry
+ */
+#define SOCFPGA_C5_XLOAD_ENTRY_PARTS(name, memory_size, barebox_parts)	\
 	ENTRY_FUNCTION(name, r0, r1, r2)				\
 	{								\
+		const struct socfpga_barebox_part *parts = barebox_parts; \
+									\
 		arm_cpu_lowlevel_init();				\
 									\
 		arm_setup_stack(0xffff0000 + SZ_64K - SZ_4K);		\
 									\
-		start_socfpga_c5_xload_common(memory_size);		\
+		if (parts)						\
+			parts = (void *)parts + get_runtime_offset();	\
+									\
+		start_socfpga_c5_xload_common(memory_size, parts);	\
 	}
 
+#define SOCFPGA_C5_XLOAD_ENTRY(name, memory_size)				\
+	SOCFPGA_C5_XLOAD_ENTRY_PARTS(name, memory_size, NULL)
+
 #endif
diff --git a/include/mach/socfpga/generic.h b/include/mach/socfpga/generic.h
index a2a3fad58b..bf4d8b3321 100644
--- a/include/mach/socfpga/generic.h
+++ b/include/mach/socfpga/generic.h
@@ -130,8 +130,19 @@ struct socfpga_barebox_part {
 	unsigned int nor_offset;
 	unsigned int nor_size;
 	const char *mmc_disk;
+	unsigned int mmc_part;	/* MBR partition (1-4), for the Cyclone5 PBL */
 };
 
+/* clock rates after socfpga_lowlevel_init(), from the board's pll_config.h */
+struct cyclone5_xload_clocks {
+	unsigned long mpu_hz;
+	unsigned long sdmmc_hz;
+	unsigned long qspi_hz;
+};
+
+void __noreturn cyclone5_xload(const struct socfpga_barebox_part *parts,
+			       const struct cyclone5_xload_clocks *clocks);
+
 /* Partition/device for xloader to load main bootloader from */
 extern const struct socfpga_barebox_part *barebox_part;
 

-- 
2.56.0



