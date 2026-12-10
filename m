Delivery-date: Thu, 10 Dec 2026 12:27:22 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcJ0-000UkK-1w
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:27:22 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 039EF200207
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:27:22 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TZQInRRX;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="ITTfP/2+";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902042;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=O72ijJ8+vQ9bt8s9pdCmyZAloSgcCWtuUL/UeuSfKak=;
	b=TcF4Bo3icOA62Dikc3tWkupAgK9RN2Km8p+G8uGFkcBrYDj1LZES7VzRGTaNSE8vmRR/fM
	2bOImWMEwEldyfCVAiF9wWzyBqRYBFNAYICXrwzTy1ZSqzYlbHPZXmshlYGzF7DXpmZs1c
	3ZhuHHM6g72qU+OYFumcVEJslA0XSRchQVkuIncTOwMOX5Am+gPHV889z7r9Iat88+bVfr
	59tafOdMFqrcTUAkCxqcXZSyyCzgSR46YLhZhr4aowJxlv+olptm2UEZf9CizvJ9FDhq4q
	lebakp5d79JL5n1IVFWWmAELpOvs878DBiO5Z2gMYG2ywHFLQPy3LHdea9o5ZA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TZQInRRX;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="ITTfP/2+";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902042; a=rsa-sha256;
	cv=pass;
	b=boWaXnT6HWYtoEr6y4uki+OWStf9TXQRkfrMtor8zZnGwRdpgLbPgaROMhHT1EXJrmO4pY
	Jre+UcYmnJUvQUT1ihjikVdYDMxnI9jVyR5lWamVQUqwc1FTwm304kS0t1I6C2VgckR9Ab
	UyDDYTQg4hJQmi/0ROOrX021C7kQUiR8+IFqgchEBepNCjq6T0a0Q16zWKSs6O0KWObmJf
	7HId2gAWpnhfmV7+hVPD5QRtoWJBovokhZS10G5DEUJ/Oxf4OJGHALynGw84X18rEBu9Az
	WLuZWhooDZrr5v2nvJcKi9x1mRxK4GfsSAVWjpllHzfji6vE122x2Ph6sjecgA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O72ijJ8+vQ9bt8s9pdCmyZAloSgcCWtuUL/UeuSfKak=; b=TZQInRRXCv4Szr
	xRUvQz3GY0G/lUKJot+cK3L9om6QnoF0rD2STzvdys4/hg5dY+OmjbkSHIZaIp8fu73mYoCnRFH8H
	jRX8kmyKwmCCJnhy0QnETHaXkS05MiifkvfL/Ztbwk478ptRDmrSISEv24KFaz/6j8haDhjPztN5D
	1mRHbJQabCjpaUG0fB6buUkOXFJOnAxcufjVZpZk1hseIgUTewjkMRFd9pyj/INRSjk2ilHIcBbhw
	rsAnKUBJgcXszw/HalVz9Jx8gHj0rsddRbZ87bie0jqBNfoaTfdJZuLsIhtzu/PQ5hojmGNe78jtZ
	IgupX5vbZOAjbTIyp1zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHq-0000000EjbG-2ZSS;
	Thu, 10 Dec 2026 11:26:10 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjTy-3QmD
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:08 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 72022205C75;
	Thu, 10 Dec 2026 12:25:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O72ijJ8+vQ9bt8s9pdCmyZAloSgcCWtuUL/UeuSfKak=;
	b=ITTfP/2+P66v0bZlTnnvNFg0OC3CLymLcXkDtld0mVGBpEDAAeb8YLU4prs2JTsWt7GevN
	yzXNIB79JTwVBk/AK57aEOiOeNBcnS3G5esvAO5s/8Bc1S4yaE6BjLFVoNQjeMkdz2vwuL
	jZu83jKGRANrTEUgLbGhXbJJKI5TRzluMDHUjjy9PfC630qMbiTtzEXqKofPOLrLSKBfp7
	iY1Vdf4+lzQgBRYPQ8jzJucwZ9rPk+odHEr+SZzo7n+HfULh78OyDEH6c22ypxqhPWZZun
	T1u///xMxPkD1R+sSe281H+2gzK4ZCRNltkmtEVnAEDskoDFcChml1KR3geinw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O72ijJ8+vQ9bt8s9pdCmyZAloSgcCWtuUL/UeuSfKak=;
	b=ZjtlxYig4VBCzJQ9YENhMJbgwLYGaQUlElTO4seAdbjbv/vVHXHUjaG56qKe0dmqsi4D/w
	79Myf98Go/Xw1bSnDx25KZK35kRuljFV8cgwKoZH1cHHJ70XPAeoNESMxYJa7+znekQcti
	WoN2TsEem5R/hP8Lshc4wgajWsZmg1fcuGmI/mcu46Ob7V3L6CkjC8s0jJgCSZcTM08YRm
	cgudAkCVAsFjjyU7njKWXOKDHZ3Osc5OqxoiY+139K0ihu/tSRXcaGZGLI5f4WTJp9GNs9
	Q+s5X/nkEHd/yfSI4yYG7Iqu5nO9h4dOTlfuk0vZuspPWVLVu3JOkpGgMaA2nQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901959; a=rsa-sha256;
	cv=none;
	b=gOhXG+Mn5Ai0Y9rpCzn5QSceif+Um/QtuyZUcYcqid6MBqVshegEPEX7tG3Pwzr/rLvBcX
	uyBEkSksnUGtbHcVA9A/merviNfWB0/d64u1kS1s+QoHxNXOROKSX7/M8pAWJr4joegKOL
	o357r3m8KKOLmCmBguG9RLXC6D9QFhvWv+9JK2t7Coq+ltNIW3fcmZjy91L+9H+SKvtHDG
	RN9Kpu9rerj8f1NfUoGKDA2yh90+EOq8lEMpKrX391qa6Hu0NWQCKzJTFjrV+4OBS0bWZB
	FrChDpPNVl3Z5AQLhYmv00bI2hi+Py9nQ/X9YP4qjd97pK98Rbqp59W32eqS8w==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:31 +0100
Subject: [PATCH 11/12] ARM: configs: socfpga: build the preloader as well
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-11-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1169;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=f7hBOpU87750rMeP0Tq3aixaCoAj8VX4s7B0FHDY6D8=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj+ul5J9dGfN2NfwtvX5w6ueVqx33CHtLp+xtMZ0V2
 mzZvoino5SFQYyLQVZMkUVlYQWfqMcHz8hpIlwwc1iZQIYwcHEKwEQuxDEyTE4SueWn+kbtrM6M
 Td7P+r6e/sG/qjlh9azcNbVS5heWzmdkWPutt+SP5sNg73ehvD+ZFh4OCqrTt4gUiI16nne0PqO
 MEwA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032606_310002_34AC26F1 
X-CRM114-Status: UNSURE (   6.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Enable ARCH_SOCFPGA_XLOAD_PBL, so socfpga_defconfig builds
    the -xload.img preloaders next to the barebox images they load from SD/MMC
    or QSPI. Enable IMD for the preloader to check the CRC32 tag of th [...] 
 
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
X-Rspamd-Queue-Id: 039EF200207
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
X-Stat-Signature: jcy31iu11d4zskctxbm8y1o6j8fz65fd

Enable ARCH_SOCFPGA_XLOAD_PBL, so socfpga_defconfig builds the
-xload.img preloaders next to the barebox images they load from SD/MMC
or QSPI. Enable IMD for the preloader to check the CRC32 tag of the
image, as the xload barebox does.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/configs/socfpga_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/configs/socfpga_defconfig b/arch/arm/configs/socfpga_defconfig
index 4f879cd45f..bd57a59e46 100644
--- a/arch/arm/configs/socfpga_defconfig
+++ b/arch/arm/configs/socfpga_defconfig
@@ -5,6 +5,7 @@ CONFIG_MACH_SOCFPGA_ENCLUSTRA_SA2=y
 CONFIG_MACH_SOCFPGA_TERASIC_DE0_NANO_SOC=y
 CONFIG_MACH_SOCFPGA_TERASIC_DE10_NANO=y
 CONFIG_MACH_SOCFPGA_TERASIC_SOCKIT=y
+CONFIG_ARCH_SOCFPGA_XLOAD_PBL=y
 CONFIG_THUMB2_BAREBOX=y
 CONFIG_ARM_OPTIMZED_STRING_FUNCTIONS=y
 CONFIG_ARM_UNWIND=y
@@ -20,6 +21,7 @@ CONFIG_MENU=y
 CONFIG_BOOTM_SHOW_TYPE=y
 CONFIG_BOOTM_VERBOSE=y
 CONFIG_BOOTM_INITRD=y
+CONFIG_IMD=y
 CONFIG_CONSOLE_ACTIVATE_NONE=y
 CONFIG_DEFAULT_ENVIRONMENT_GENERIC_NEW=y
 CONFIG_LONGHELP=y

-- 
2.56.0



