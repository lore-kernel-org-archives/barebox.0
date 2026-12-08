Delivery-date: Tue, 08 Dec 2026 09:15:33 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaqMG-007ajC-0w
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 09:15:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 90949205BEC
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 09:15:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=smBYLSu9;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=axWXuaZs;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717731;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=B6GWKHtKhHsGG597S2UoN6dkTd0PYNmnTUq1vUcmCIs=;
	b=ZEiyc07SgVmYNalgy7pR2VVLc3OgP9eQ3KshZ1bRbE33RTSsQ73Ut5YCAa56Wkg+WIdaZI
	Psk8XZw/RRa29C2FCxscd5JFRZ/DnSNbe933VQqC09sNxM9ckg3SwKDDAHVEjWk7Bd03SU
	PIjl7fKKz5hL/rFYW1GQGIOiGr6hkpbjCOjRJ3sOawcvlkKk+lIppHAUNdLpdydTJaadMA
	G+61QiouoetJBB8HjsQrDY+NBuW9vpZtscO+Z4V8krE6cSe3ngEf23p8AJBUWE5UMAYBVy
	NOW65iTraJs18ogV94INT4FbmHaRw1xOaNOj2V/OyKrMUcRdF4NlxX8LRE5oWg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=smBYLSu9;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=axWXuaZs;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796717731; a=rsa-sha256;
	cv=pass;
	b=eOWpBGbBlmVLRZUEN/HPWReZHn2aMwRcmMYe+xdF2KH5GPzNZCtAO3QIQPqLd+/4qa1iUv
	bROzLC6JMOXXZNQo7GE8wrNforN4lJKMJXw1uQwMp+fZfWIESTeHbRl62V1ffYjpNacQOY
	LBBo9YUag3RUFlpHh6lMae8oYvx85P1A/Bh+zEPhVmOmuHZxpGjMc6oYYYh5/O0rd6sTQe
	1X0baOv58rnteYf9RqnMV2IvaLBJSYoSZu+8dyeYKSGB0Bn5eHZDe10EGo05fFXOO7kWEz
	jr/Dxnse5aSviYOj+c403wQoNH76u7otkA3vR/QMtWo04NGgJMHjHh5itZYezg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B6GWKHtKhHsGG597S2UoN6dkTd0PYNmnTUq1vUcmCIs=; b=smBYLSu9w2sVEU56U2xvKvR5Il
	2UI6pS4tUl3clFBcwtHdsh99LKP1Sxrgi+AV9wL6TREMXc9FBinQfyKVH1oBwGb49LPiE+7/ntSHI
	vxG6YX1wN04rGVHftaq3UMkdxuVchKvm4bpHH4KP9GeqI2eScQ6t5pRMXlABZ4laGUYLjxlQhod6K
	VAcnNBv8sxLUpPmufpwr0BYQBjnArCoc50X+oLTU7dAkW/qv4/ZSl8dBq4MijwoDPgxobJcaWbxrl
	OloIwBxIGVHnJS+PXm4ddR70dfzS0whMtzKAIFOKAh/xalEHXF5uIbPLWgLZV2WQb++ot1o2lZMgu
	cY+1G5Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqL0-00000008SPl-04KD;
	Tue, 08 Dec 2026 08:14:14 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqKx-00000008SOr-17Wo
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 08:14:12 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 21710201ACF;
	Tue, 08 Dec 2026 09:14:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717648;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=B6GWKHtKhHsGG597S2UoN6dkTd0PYNmnTUq1vUcmCIs=;
	b=axWXuaZsSNEQuxAYIxfy6WLbHPWw1B3qklIxU3sMDQYTdgneolM3wOZoRX6Im7UM7W8j5l
	sm4i8wsjFaoLkQiI9SquAFMCJ13b53RAW0XALegNUdkJeGyZDP8gFrIYL2nDz06ot4n1Lw
	SCzNk1Na+7dUYl8bMYzQosP8tOTsA14g/DMLFwQgWEd1dfIYQxoaYzySSoL0t8x+pY1Jz3
	FQEjKmZjtKtt014f5u8CgcRYKyxZnXbYdJ2alSbNDn+Uko22bIw+c2osVeqDLgN21URnym
	qz0G1j7+nNxYQK6RT8W4U1mgXszgJ9A5WCHs6NIyGtIPnFMXD+m78sM+xv8W8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717648;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=B6GWKHtKhHsGG597S2UoN6dkTd0PYNmnTUq1vUcmCIs=;
	b=SeYBNJ7mr10KEWvgCHzU4YNU6oiKR7yoVMbeDOyFykrMh4IcVgLPO0FOoozHGawYW/soi0
	uHGrBOHzumRVusg9Vv56dzQKOQogaM+w38QV4SL11PBptFtb3AJ95L/bxxdLFYAE2ipKEs
	4/ep27892mkGyGarlUk7mtQf4QVgvfpop3sDEclBSH8LCuLA2qpxu36KeJKTx1n9y3QA4V
	QzMvtSMZ1CDvmZPDS32aaBr4MucVhc7c+5hVOyii3fLqvcq5p0SZ6fyv5RZ8ZsJOycpFTG
	ZDhPwubxfgZt8enrCyaPrsRzA+ySynLsA5MndNwosCtnZij5vS+LvUQFnOvHKg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796717648; a=rsa-sha256;
	cv=none;
	b=UYsAhbkb9HuI0AsnDMI5A/CmFlqMvqrtumRt5l4WFlk9IY3Ti7Umb2PuFKNr7oSUojsMn/
	2X0VW1rgDBvYRednX2mt/RyWAhzXg1DOB/JWQ3kqUx0OeQZjs3aGHpoWtpY8G2CcPfPPxU
	DxeiuPP4CpgUxoNnBAvxNX/R4UFGmR4PYZ+JT1FjNQf261srPu9yy0XKsegs0VBf3H4zX8
	ClGnexWX3uJc3E4iuK7ZV4GQ3I5wb0PPz86obO3kI+uPwxY7ca9k+PlxBQutPB2Z1ImmR5
	QTuKOcgz5mP7Dc7PohMcd1PAv6ZIwIR78/MYYO6FMY0iSeZ61tH6wy0OaFsPjw==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 0C9DA740322;
	Tue, 08 Dec 2026 09:14:08 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Andrei Lalaev <andrey.lalaev@gmail.com>
Subject: [PATCH] ARM: dts: rpi5: make power domain optional
Date: Tue,  8 Dec 2026 09:13:59 +0100
Message-ID: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_001411_461367_325DBBBD 
X-CRM114-Status: UNSURE (   9.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712:
    Add USB OTG port"), imported with the v7.4-rc1 dts sync, enables the RPi5
    DWC2 controller. It is the first node in the RPi5 DT that reference [...]
    
 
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
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: r6pmjcnj1qymuxuctqfazcxbtdetyt7h
X-Rspamd-Queue-Id: 90949205BEC
X-Spamd-Result: default: False [-63.21 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	MID_CONTAINS_FROM(1.00)[];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::54:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	HAS_LIST_UNSUB(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FREEMAIL_CC(0.00)[pengutronix.de,gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]

Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG
port"), imported with the v7.4-rc1 dts sync, enables the RPi5 DWC2
controller. It is the first node in the RPi5 DT that references the
firmware power domain controller.

barebox has no driver for it, so with deep probe enabled, dwc2 would
now probe with a "power domain not found (ignoring)" warning on every boot.

Let's mark the power domain as optional like we already do for the
older Raspberry Pi boards.

Fixes: f5b398d1ff53 ("dts: update to v7.4-rc1")
Cc: Andrei Lalaev <andrey.lalaev@gmail.com>
Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
Whether the firmware leaves the USB domain powered has not yet been
verified on hardware. If it doesn't, we should disable the DWC2 node,
until the driver is ported.

Andrei, can you check?
---
 arch/arm/dts/bcm2712-rpi.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/dts/bcm2712-rpi.dtsi b/arch/arm/dts/bcm2712-rpi.dtsi
index 1ee16ba527f1..9da7b2113763 100644
--- a/arch/arm/dts/bcm2712-rpi.dtsi
+++ b/arch/arm/dts/bcm2712-rpi.dtsi
@@ -12,3 +12,7 @@ &clk_uart {
 &sdio2 {
 	status = "disabled";
 };
+
+&power {
+	barebox,allow-dummy;
+};
-- 
2.47.3



