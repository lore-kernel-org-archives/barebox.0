Delivery-date: Wed, 09 Dec 2026 23:43:18 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbQNa-000Irp-1E
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 23:43:18 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BD840205BC2
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 23:43:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="u/f4O87L";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=bxSgZD8A;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796856194;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=gByqIZs0rPLsDM9IigwkincI+jTlzGTn9rtevLvBFAE=;
	b=alN4WYb2hSSxHxL+5P9oV9tg9+AJZnXygdSpHFfptj/YKDw0lAggCL5rj5L2TlvhJtb9CK
	CyaWucBHpJsEaw+yGEEudRE69R5VFubcFAQgo5v9Bw2OSeLjUjEq1QCsOSeZUexFZmSIyE
	eBolevlhq5HYMhLstYDTRgLnw4OHvUIVrc8ktN/SdgJzXwNgTODDbFKnMiP2EtjbyXVxux
	3A/mRco3upC+zSeylW1jS5E2+UbIsS53Xz/80JVUgkKkLfK1bLWPe0EycuJqDFg5mv6HjM
	/++Pny8N2kaiZiBKdtfm6aEObkuggHoBiYZG2BA+q+4MqoduR8RoGeMU05ae7Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="u/f4O87L";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=bxSgZD8A;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796856194; a=rsa-sha256;
	cv=pass;
	b=cwWX8IWg/7Gk1kBUoPD1hQnir3Du5UVNuvr50n6iGgV0V4yxOyNCNhn2wkQHjHkWs5rkNo
	8rbnMJFF9G+Eofjnrh+ppAO0XHrDHFmvfK7nI0mQRDQ8DO4gvsNOS7da4VixX3K3ioZQyI
	tpR50nDS4aBPilVvJ9FZtikYIkIEY6kS2AVM72DSoyMee3HY4Ta/8ROIN8sYSp+rxUF/0+
	8BNo6KorxfqTLM2Yv77JP48IjdQ0/FWN7bmJ/1s2B9xvc0xWg6yvo7iPlvSu2kCBlkCCa7
	UPJ5OWMrMuKUhp2ZJzzTrHdISgWAnRDPEIqYLRIkIuKpSD+ROvKLdFt+DX9Ofg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gByqIZs0rPLsDM9IigwkincI+jTlzGTn9rtevLvBFAE=; b=u/f4O87LJa81FpSk7UdjwQ3XbX
	oGEmpIKJOS7EAU+M18CpKssq20LIS+FiMcJL1aYEa4VRPdJdrfouZ5lR2jcSFM9YjqZztu4NTbYgu
	PMOV9fJ3rs9YaY2bHoQLPFrpoJ3n7nZN6jOU6QSdtePvoXWeVxPXsbBoJNk7+F1p+2VXdKnbiNtJV
	KjmlK7L1UWV5KvXhmJyAEBmp0QK2rb6h6mrVUHfWbF74Glv9FoSyNXHapOlMhswEfBZbN1y1Qc3Sh
	ter52s6i4WMOCCXoHtRjfwqDF0/xSCrC4Rgyti9WRbv6GThfb134SMPDMHjiBB+5beed9ID6BjlMD
	TJfHIZKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQMC-0000000DP2x-29LB;
	Wed, 09 Dec 2026 22:41:52 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQM8-0000000DP2e-1UXV
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 22:41:50 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2544B202BA2
	for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 23:41:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796856100;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=gByqIZs0rPLsDM9IigwkincI+jTlzGTn9rtevLvBFAE=;
	b=bxSgZD8AnEbF5kKp5aP4E6Si8wbV5Yrwh9NeCwg8d8rcAALZWSoXxVx09B5EQ+CZVGfLUZ
	1Wpp4uB4z5nonwpunzirA+ccbSlHoRK9CjjHv2c+XaerUbhnR3Afkpnpi4KHsJAy4lCnRp
	NUFltp3Dq+2GIzgrqtFrL1GCwm6+Gqy/RmTElJl4IniTrqcsjJCnjcTKrV3RAMrT0ky+hO
	B3DVft9ML0o/cjNezCa/TVVWzCeVd+fw+CgWom1VBQuqcAoHK0pj1AewBjhs1loWOwR7kZ
	T3cETU0hAUGBk66LuLqgin69BiS9bHJkOSooFXmTKklWx+P3wYYKEvxo/lX3wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796856100;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=gByqIZs0rPLsDM9IigwkincI+jTlzGTn9rtevLvBFAE=;
	b=X1nbAOBPvE62t/Wn/my+Z8mnaDzO0acOxhlTOacPV8QiW41IOY9StUQwIqyoRcxwvrQdwY
	HuUcbdRUaNIllS0f97uFgFrtxDJCLZYJIawuUU+N8I/0yOz7C5Tr63DwaRqR4yZnqFMAhL
	6R3SPjJcNerk+Cufc46SaMp2sz4vXunb3YgdIFwvfREC5vVi8/A6nWy62N2iM7w3BkNI3v
	mcNf3u9UbgdoLHB+FLoVzcd2GxokE3FQY3eaSr1RtsWP/Ema+9YGqzYV714Mm2dFl5qjwP
	WKaFkZxFCPH81m9NveBaDlxQbbQHKnXIYpmNa9d7aLB26AhgUkhGOu3oYKHzCA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796856100; a=rsa-sha256;
	cv=none;
	b=MwwavApqZejuynTpC636DPuCFDC9iGa6F7xT5thJ/ShxrSfwBtl3kc2EJge6cDZTpuFbGv
	lO4DDh3tauwTrRF8LiAdW9tG/nwrYAZlsTcynNn7D7QJfZ6U4qy0kVZLzfRrAIL0E4q3J6
	YAQUNAXWg2f/PKRJYWZ+LhsCdmf5e3JjFlXlz6AtR9mQuM4nbiZLcdtxgM4NHSmNPJTXSF
	QULTwC+AJ9lJ1A8SEj8GLDJh18zLO9QJ1atSch2cw7XAJzqdKD132c5ebuT6fH9xJ9Ev6y
	hoga95uAsJYK2/aTDmE6g1W21swOA5+xPPkA3DIDc6aL9aihpOCYEyrIy6gIDA==
Received: from dude06.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::5c])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.felsch@pengutronix.de>)
	id 1xbQM0-0008Zy-07
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 23:41:40 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: barebox@lists.infradead.org
Subject: [PATCH v2] eeprom: at24: verify that chip is accessible during probe
Date: Wed,  9 Dec 2026 23:39:50 +0100
Message-ID: <20261209224135.3100008-1-m.felsch@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_144148_866886_476DB441 
X-CRM114-Status: UNSURE (   9.94  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Perform a basic sanity check to verify that the EEPROM is
   actually accessible by reading 1-byte. Linux does the same sanity check for
    all non-ACPI platforms. Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
    --- v2: - Link to v1: https://lore.barebox.org/barebox/20260218124307.2358552-1-m.felsch@pengutronix.de/
    - Don't cast at24_read() errors into ENOD [...] 
 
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
                             [URI: barebox.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Queue-Id: BD840205BC2
X-Rspamd-Server: mx1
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
X-Rspamd-Action: no action
X-Stat-Signature: s1hqj1ykcjhzndu5ktacn68gzro8oxwb

Perform a basic sanity check to verify that the EEPROM is actually
accessible by reading 1-byte. Linux does the same sanity check for all
non-ACPI platforms.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
v2:
- Link to v1: https://lore.barebox.org/barebox/20260218124307.2358552-1-m.felsch@pengutronix.de/
- Don't cast at24_read() errors into ENODEV

 drivers/eeprom/at24.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/eeprom/at24.c b/drivers/eeprom/at24.c
index 06a2a4b22697..acd7aac6e4ae 100644
--- a/drivers/eeprom/at24.c
+++ b/drivers/eeprom/at24.c
@@ -373,6 +373,7 @@ static int at24_probe(struct device *dev)
 	unsigned i, num_addresses;
 	const char *devname;
 	const char *alias;
+	u8 test_byte;
 
 	if (dev->platform_data) {
 		chip = *(struct at24_platform_data *)dev->platform_data;
@@ -487,6 +488,11 @@ static int at24_probe(struct device *dev)
 	at24->nvmem_config.size = chip.byte_len;
 	at24->nvmem_config.id = devid;
 
+	/* Perform a one-byte test read to verify that the chip is functional */
+	err = at24_read(at24, &test_byte, 0, 1);
+	if (err != 1)
+		goto err_devfs_create;
+
 	at24->nvmem = nvmem_register(&at24->nvmem_config);
 	err = PTR_ERR_OR_ZERO(at24->nvmem);
 	if (err)
-- 
2.47.3



