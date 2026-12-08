Delivery-date: Tue, 08 Dec 2026 09:23:51 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaqUJ-007apg-2w
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 09:23:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 20D19205BD6
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 09:23:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=bAw35BjP;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=GqHxi1pk;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796718231;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=GsMlW1RnOvvs2hXMMoE7w5ymipsFkBokqZaKh38aEPU=;
	b=aC6r/ge0Rc7WP1QqL728HxlHjfvKKHI1EnCfpDiYthrKzJjTa5CTzDgVTqjYHeaHfbjmdJ
	jMdsfhovHKrPwA/c0sGjkin4SaYnSJAjLc89Jdtjcd7Ssss026X1VmGOTQ4qG9qu9hATOY
	/H/EkMfqKbL00kYSFDBIM2CzgWNED7WSO52z5jkNEksMFddinNaVQ1qxD++69CCaYgK/LQ
	zBFGuVxLAIdseSofvF4tYV8f9+JTRBXgJ/AqpxKKVABsdKgvDeo3jRlQQ3at8kf5Aj+0K6
	xKVCYZOONe/iAbmJhciw3KFZrzB5yLBi2+b2FZT74f0zrZB1kKbnS7nf7mnG8g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=bAw35BjP;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=GqHxi1pk;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796718231; a=rsa-sha256;
	cv=pass;
	b=XZwjBUW0pp+W2lDUsCUTM5o+R3SA3+6z3BfOpRNiP47EQNwiwcfdrQ9UqKTk10JfXlRBTO
	azQriqrMn7bspQ9lExci+fZu4qU7xSU27qLSsasVId9o6UEwb3aonvM1oxpLJ4pp6zAaYl
	4zp7kbD1l5WPluLa7tGFQacKnbvecOyfaMIoOZF/v16zeieDvUuLEefz8IH2I3/bEn/F5r
	pGakFOjdeBV1hN7YinwlefhGPbzcUfrhA+SNCus4orqFV7mEaaSs+80JlQbKO9chPEHc7x
	cviw1s+Dbr1PCjd5rPwnyEr8xfYclffU4D1K5sx0B9RvkwXjVpiQ72hK548J7Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GsMlW1RnOvvs2hXMMoE7w5ymipsFkBokqZaKh38aEPU=; b=bAw35BjPkrKHDI
	YeJJULco0YS8B+71r1HKIw07S9oJFEWLmYQh9BHcw9AWKtqohFW3eLCjAM3RamDFQqQJDZ8CahXiW
	YRHlgAOLPoc3VCmbqrXylVuT/vbzQ9aTX/SyxLoDEUTWotBtpWVr/Msm727uAMVgb7crveXIqrqLk
	02B97Kx5DlXuP+NjrtuXqzdg8mLPvxEqmnQOeNPfs7FfIm2/zdY8LZI8poGqZd5WyyH8DKygRIPKV
	S7QSkW+hWCKgg6xl2H2QyBwRsCZ3nqKE36etjEfc2gLkWpksvI2CtYCkZlqKxh3MQ+ehtIyMSeZAa
	a8awuzw2j0z/6nC5dCgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqPo-00000008TSz-1Kbg;
	Tue, 08 Dec 2026 08:19:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqPl-00000008TQ2-1eF1
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 08:19:10 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 75D78201ACF
	for <barebox@lists.infradead.org>; Tue, 08 Dec 2026 09:19:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GsMlW1RnOvvs2hXMMoE7w5ymipsFkBokqZaKh38aEPU=;
	b=GqHxi1pkT+W9x9g457IrB7NB3GtEfdCTfsDMIw9Kid1z6AAikVR0RK3ADxkYRFRIgvQVHw
	3MPQhsY+ZWGtNNIf37P4PAH81EP9jwEoSNr9AyS3l+Q05Et546qWREGIDJbK8A+PomFOb+
	oDyteBDMU/t0/C/rS4d1ULzwfxxAjKLirTzz8ecfQq+YAXvxiZysFNPN2Im5zEa8qfWNLH
	e61cPtklUU7l31XVwWOMYYEFpREAOAzUmh3q9ZIuLX+Cej9t2Atfp0TcqCNVsmkLfBSWfu
	wEjYqdmSEJ6C5jVQx9gmhTkH2xdzM61S0fcbv30N0jlnZJHHwaWEW8ORuWjd1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GsMlW1RnOvvs2hXMMoE7w5ymipsFkBokqZaKh38aEPU=;
	b=WtIHbYk5nlmCKNXvjie4cQuYzyQJUG5E+XoYiNBmpEuwfcjuq11xlPWPj/WHefdsPgE/VU
	fF0J5yXaNOBp2CFNWo85mO/511GraMETncUvw8j/0Vpt55fLphgmOnra7k+z/KSqiyPvyl
	cRBxDjFc2lgXAhyLqX4+eiBfpNEJWxeWzLYDvt6zm27GZJsCnai+mWSU/r/vvwyzJ2T2AM
	5Pf9sd8+YqGBDD0bRCE/xeh8tgIqQhdxzlQ047rUt35RKMOdBl2bEdyePhaH7GY/7XmKTS
	vtNJFjgh7MxUH4JGBJkYKU1eCTNeohbdSE/QzEqKO3fn0pSzvYFD/UmTNj19Og==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796717947; a=rsa-sha256;
	cv=none;
	b=UjFtGSd+UHtbc8JCbAFXaF8TyfE/7JfV45e+gK7TzCs61D7T2Z116lSQw6wuLe5attZ0QD
	ARsUI85f0ZTALOltGXE1sUfOpUSnajTFp0T0GlBhaDk0WO+4fKUjPB/N6hATFxlnSPFDPp
	u9wG+n95YV59EPeup/4WaDoPvHXP675JxYdKy1qA2fgaYBsW3CKPTMjnKrSIuWyPCnIP3K
	UE65g5EBjoQ9YI/PcInAyAkELGN6j7PRpRQEmhEI7GiOEMIoNOikHMqu4rsJjomMDDl/u2
	IJNd9LV6+S2nJUwz95sl+xcr+x5up4fTRRK+wtoZeplD3IRqpaA3C46hJfnYjQ==
Received: from dude06.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::5c])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.felsch@pengutronix.de>)
	id 1xaqPj-003O0J-1B
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 09:19:07 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: barebox@lists.infradead.org
Subject: [PATCH 2/2] mci: set the default cdev name to mmcX
Date: Tue,  8 Dec 2026 09:04:49 +0100
Message-ID: <20261208081444.2240770-2-m.felsch@pengutronix.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208081444.2240770-1-m.felsch@pengutronix.de>
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_001909_606748_AA29ACCD 
X-CRM114-Status: GOOD (  11.11  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  All current MCI drivers are OF based except for the new sdhci-pci
    driver. Most OF-based systems have aliases for their mmc controllers, so
   mci_of_parse_node() sets the name to mmcX. Because the PCI driver has neither
    an OF alias nor an OF node, the default cdev name falls back to diskX. This
    naming scheme dates back to the early barebox codebase and is far from optimal.
    
 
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
X-Stat-Signature: 5bxqigwwdogzqin7rwugmpu86h8gpd43
X-Rspamd-Queue-Id: 20D19205BD6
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
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:c01:1d::a2:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_IN_DNSWL_NONE(0.00)[2a0a:edc0:0:1101:1d::5c:received];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[m.felsch@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TO_DN_NONE(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000]

All current MCI drivers are OF based except for the new sdhci-pci
driver. Most OF-based systems have aliases for their mmc controllers, so
mci_of_parse_node() sets the name to mmcX.

Because the PCI driver has neither an OF alias nor an OF node, the
default cdev name falls back to diskX. This naming scheme dates back to
the early barebox codebase and is far from optimal.

Rename it to mmcX instead, as the hardware is known to be an MMC
controller. This aligns with Linux, which registers PCI-based MMC
host controllers as mmcblkX.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 drivers/mci/mci-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mci/mci-core.c b/drivers/mci/mci-core.c
index 2aebc4ff1e5a..c2789daf141e 100644
--- a/drivers/mci/mci-core.c
+++ b/drivers/mci/mci-core.c
@@ -3148,8 +3148,8 @@ static int mci_card_probe(struct mci *mci)
 	if (host->devname) {
 		mci->cdevname = strdup(host->devname);
 	} else {
-		disknum = cdev_find_free_index("disk");
-		mci->cdevname = basprintf("disk%d", disknum);
+		disknum = cdev_find_free_index("mmc");
+		mci->cdevname = basprintf("mmc%d", disknum);
 	}
 
 	if (!sector_buf)
-- 
2.47.3



