Delivery-date: Thu, 10 Dec 2026 12:30:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcMV-000UnB-0S
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:30:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 988CE205C25
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:30:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NmRZxD7d;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="HP8+S/2F";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902258;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=2Rh9qkNpLIZzA5NxnHe4+Yty1BI/frhgoCmGVtiMHTk=;
	b=eHC/HVynX7XUN9+T32ykg2pthkTUQPQ4onlcmKWLiaRKSc0Q5zy3FjbK0op9Q/q/W0973b
	7RUNlwqJKmeXTTAjMdbmpVgyPEi7+JK8SsTjf3NGrNYu315325jSwLVreZWscdf8H5WuGJ
	lC0y/pk5BQSSFBEDJbC/FlEjPzUGfjsVfMKj1MP4Ds2qEDEHzYZKmxwj9FknHmKY14x/X3
	FJuIjjgPACWvYLO7D5HYvP+4dXlMWH5g6qDVoMCVhFZ/yvWiGuBQsi+QWgJ8X4UATrFRjq
	yPERucitxOX2pQnTgWumypxTmqLLgZ2dlyu8AJcWsafXrqKPeJGJJniIXxHbeQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NmRZxD7d;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="HP8+S/2F";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902258; a=rsa-sha256;
	cv=pass;
	b=Dsd7G5yThgkHCRScacNCrywH9YlyxbR7KdcUGroSZRNSzuncLupi8+vL0cQNwMpsljCdg4
	8LWnKg3DiRZX63m9oHSAQhWIgLOwu+5HEkg9eo4FkjsdMghRc3WIy+T9G4xRdkRsyaW8jl
	o2trUSIE71IJ4ZjyykNPhuNdh4Rxv/sdV5M3egkvf2m+h/zh/P7tmztK7N9IkSHkTj2FC9
	jrdjjPAk3OJVZ4v3Z63QpKt4cpdLmYABuLktBEL9u0njA2GawIEaWqk1LWmIXdsT7pJMaa
	tPIBXnqYdwjqwpWFDXnLiBSWwEEDbtJklTVBGGVBoYOlV3hYyGzh/ucrfBh3xg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Rh9qkNpLIZzA5NxnHe4+Yty1BI/frhgoCmGVtiMHTk=; b=NmRZxD7dfOJlrf
	VKhbEhO878u6sOcxS73Vq+o6KTDZ1mftWjq+76qhee4hdKTREceBMs6+USXbVqbncivcOVeA5v1mN
	guo3WL5MeQuBIoafvY54jihCNsse+U0fk64uqWL9T09MSrfxdRq/XMi3Iva46yltuZtXhtjBjpIGa
	O3IhXw2RPin11YaIEbbobT1DJWezwPJkSYci1q8IRY7D1lhma7L6/TaV2kIof1GGujFG9v369f9kD
	hdB9j+cwd9SXprqLAnZx6gVGznV5NvXZ/qoERMhqtuM6/h1Z1md2BdVExre0XV1ij8OlpCktK6mEw
	2WSfbdeSGGJAqrxK34AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHq-0000000Ejb3-2Dau;
	Thu, 10 Dec 2026 11:26:10 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjTO-0phr
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:08 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F1DF4205C71;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2Rh9qkNpLIZzA5NxnHe4+Yty1BI/frhgoCmGVtiMHTk=;
	b=HP8+S/2F3wcsrO8MyVrgzYbbTpPrXt/khIPkG2r5qX0l7xjXzTVwMxI/tlShf1rRDdrl/G
	WMAYERw+B77LgM2+CJyw14qx/4nCNMe0HFCARmJvFRqLNsT/Tk7V8QsNvg4FV46EbZN0UU
	SJ5L/QhFrv422KsQgIOgTl3U6rzq1wtIzXliKLXGRCbFd1Ev4x9cRrnEd+wfqX6bKGSCmJ
	PX/h/POBAckFW6X/UhAslFkm7nVG4Srs8zJFGtzSmg7y7rm85ZwyVS5oXJzIOXlVBXg+uM
	dX0pFpp+oFAvDXOz8dZRSdIordnNE4a6B3YXD3m2hsFkf6N9yEBI10CNTgexdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2Rh9qkNpLIZzA5NxnHe4+Yty1BI/frhgoCmGVtiMHTk=;
	b=QELHFF3GmkdV9gE8RP8IawH+jddUctZBywX/8RiJE09NzN8K5GAenlG+Zesa3itbi01ENP
	ZgQNuAnpfgc+EiiYHnSXgdTDIbnIw37ay088XgbUZ4x4vAP4tM8i9wgY6isZLiyuJm8sJY
	70zWUidYy3Jnqmw6q4X3W28b8pZaq/3YQfIV3DPjHzP6nEzD+XMkDDpfxOH3w7fIucrYAw
	oU25+QeRKREdjCwaBY5EqTkMcGHoG+P0Zp3z3DObfvBVcqYFX+HS6MXxp7a7C+/aMM718i
	EO8r8ephTWMSHvfnH78Hr0Inwv2j0KOmB83j9+I70U0viKRxlGDoiEgIozGCvw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901959; a=rsa-sha256;
	cv=none;
	b=dS8Q5wvGGmxQbzbxhoeSUauVm2QEM3GY+iJdTlseOWksDrG6QIaCCapBbFXzk8HgsO7VCz
	5B7FrIAdHePHX9iZ44ziYAjWZyq8rtUh/+ZuVR3yqhC3Tj6lwOgert0bdYOS8zov0Vq0GN
	pYSyvBYKdV7r/XrozjFofT6+iA3XkT8GUMJwKa+AC/Kb056DR9CaEI/vdjjftAtR1XOtbg
	RFvYc7rfRg0MOuUbGwQ75EGIpEnh+ZTx65BKphgge/ycCpTG5IfTIKASlp41EbOSu2MjiF
	H0cIJ2eTcr24jzpk4iwmzvgNDF3PCjuRyuKTe2C8ueTYDk+PFreoZ3qYjN2MWg==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:27 +0100
Subject: [PATCH 07/12] ARM: socfpga: cyclone5: name the boot source values
 of bootinfo
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-7-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2832;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=PFhKaOtUDqBRhSllt4w+myWY4XtV6pHGtk+CYwc3HUA=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj8vJTT43VS5fDimysOG70s2UvWFFQPeene/zXinVF
 klmO6/qKGVhEONikBVTZFFZWMEn6vHBM3KaCBfMHFYmkCEMXJwCMJFpSxgZWo++KXArZrXdI6J9
 c5rmw6BC7qlt8Wx7lZSYAz4mlFazMjI8Xcd7oOl9fvoN2UcCLDcEZWzD/99d6phxOsBErPShFwc
 nAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032605_426820_28636B6D 
X-CRM114-Status: GOOD (  10.02  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  cyclone5_boot_save_loc() decodes the BSEL field of the system
    manager's bootinfo register with bare numbers. Move the register offset to
    cyclone5-system-manager.h and add names for the field and its v [...] 
 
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
X-Rspamd-Queue-Id: 988CE205C25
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
X-Stat-Signature: o1ngt7s5t3sx9kurwdnb6bfbx9uysudm

cyclone5_boot_save_loc() decodes the BSEL field of the system manager's
bootinfo register with bare numbers. Move the register offset to
cyclone5-system-manager.h and add names for the field and its values,
as the Cyclone V HPS Technical Reference Manual lists them, so other
code reading the boot source can use them as well.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/mach-socfpga/cyclone5-bootsource.c    | 23 ++++++++++-------------
 include/mach/socfpga/cyclone5-system-manager.h | 12 ++++++++++++
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/arch/arm/mach-socfpga/cyclone5-bootsource.c b/arch/arm/mach-socfpga/cyclone5-bootsource.c
index d69eb65ce4..5cbd176e4c 100644
--- a/arch/arm/mach-socfpga/cyclone5-bootsource.c
+++ b/arch/arm/mach-socfpga/cyclone5-bootsource.c
@@ -20,8 +20,6 @@
 #include <mach/socfpga/cyclone5-regs.h>
 #include <mach/socfpga/arria10-system-manager.h>
 
-#define CYCLONE5_SYSMGR_BOOTINFO	0x14
-
 static int cyclone5_boot_save_loc(void)
 {
 	enum bootsource src = BOOTSOURCE_UNKNOWN;
@@ -29,23 +27,22 @@ static int cyclone5_boot_save_loc(void)
 
 	val = readl(CYCLONE5_SYSMGR_ADDRESS + CYCLONE5_SYSMGR_BOOTINFO);
 
-	switch (val & 0x7) {
-	case 0:
-		/* reserved */
+	switch (val & CYCLONE5_SYSMGR_BOOTINFO_BSEL_MASK) {
+	case CYCLONE5_BSEL_RESERVED:
 		break;
-	case 1:
-		/* FPGA, currently not decoded */
+	case CYCLONE5_BSEL_FPGA:
+		/* currently not decoded */
 		break;
-	case 2:
-	case 3:
+	case CYCLONE5_BSEL_NAND_1V8:
+	case CYCLONE5_BSEL_NAND_3V0:
 		src = BOOTSOURCE_NAND;
 		break;
-	case 4:
-	case 5:
+	case CYCLONE5_BSEL_SDMMC_1V8:
+	case CYCLONE5_BSEL_SDMMC_3V0:
 		src = BOOTSOURCE_MMC;
 		break;
-	case 6:
-	case 7:
+	case CYCLONE5_BSEL_QSPI_1V8:
+	case CYCLONE5_BSEL_QSPI_3V0:
 		src = BOOTSOURCE_SPI;
 		break;
 	}
diff --git a/include/mach/socfpga/cyclone5-system-manager.h b/include/mach/socfpga/cyclone5-system-manager.h
index 341eaaac7e..264ec966c3 100644
--- a/include/mach/socfpga/cyclone5-system-manager.h
+++ b/include/mach/socfpga/cyclone5-system-manager.h
@@ -20,6 +20,18 @@
 
 void socfpga_sysmgr_pinmux_init(unsigned long *sys_mgr_init_table, int num);
 
+#define CYCLONE5_SYSMGR_BOOTINFO	0x14
+/* bootinfo.bsel: boot source from the BSEL pins (Cyclone V HPS TRM) */
+#define CYCLONE5_SYSMGR_BOOTINFO_BSEL_MASK	0x7
+#define CYCLONE5_BSEL_RESERVED		0
+#define CYCLONE5_BSEL_FPGA		1
+#define CYCLONE5_BSEL_NAND_1V8		2
+#define CYCLONE5_BSEL_NAND_3V0		3
+#define CYCLONE5_BSEL_SDMMC_1V8		4
+#define CYCLONE5_BSEL_SDMMC_3V0		5
+#define CYCLONE5_BSEL_QSPI_1V8		6
+#define CYCLONE5_BSEL_QSPI_3V0		7
+
 /* address */
 #define CONFIG_SYSMGR_ROMCODEGRP_CTRL	(CYCLONE5_SYSMGR_ADDRESS + 0xc0)
 

-- 
2.56.0



