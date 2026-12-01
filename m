Delivery-date: Tue, 01 Dec 2026 11:38:53 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYLG9-005BaP-2E
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:38:53 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DC1362027E3
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:38:52 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jU52ksvc;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=C7PpCLU+;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121533;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Lho9+9xqPU7gHlSI/J8YB0k9egXl8N1hp4tevDQnrqA=;
	b=OwfffV1BptTGBLaJk9UbqZHGORBGxIenR+ujUnRZWWAW3vAIDW2wjRKaPhPtIEnxX3geZA
	m7bPd6p7h28vJrngHjpkn2Cx5lohWN2BaULmD19o7PG86JhnYGG5JkjpJEWPf+ErsIMgua
	ROkugmndwf8Idcs3P3E8NB+GKxt9zDKm9r4giYgQ/cIS6aCavuvzTD2dSgDTcS1jGKC/Xl
	Eqay7uOO86mDmdwYG7BJz/s+yDv2cF0HJpWCmiR6fR7aUyC0FzKWXOrzGn8406/+rUxGm6
	Z8i2N+4QBPkgVWsxZXM0TQjIuSRKJ0CFcYPjg2sS2W25Ni3l8UEcWgN77YzATg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jU52ksvc;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=C7PpCLU+;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796121533; a=rsa-sha256;
	cv=pass;
	b=K499Mi/CSUy+56jsDAz/+QmBXUU73alPOXu8PlIHDOOjZWqDgSFvXYbxwN94mYT9gQLu6g
	dzhU5Jef4SqJ78URhfpYl1O4LOHqIg9SWSVKkvUnuKyP1AZilRuxx/xoA9YC7JDhO25O5i
	G+gjJxKknbVPzpEUQDWOh54fCN/ivdU/ELSHTeHHIK0Pw4aDnoHI8p+kygSbiNwBbtYlWe
	wHRzjCRXfwP+7dDhwvjwbINzfHgbV3byGCsUaRSgs6dSW/CF2ISDL97PIquxTPneQc2tW3
	P+iJ5m/TSPFfiRMyYYmerRoZ3PTUuaSni5HF7yZ2Bxrtu9TObDQMuse/8OYbgA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lho9+9xqPU7gHlSI/J8YB0k9egXl8N1hp4tevDQnrqA=; b=jU52ksvcn5qxfg
	97ef7VvVBqqg/KVuvb4/ijsVaM9q2NtZvgomzfLxu2NcHnuxPpOeBqQb59fe8Aw1DFnbttD9TP2Bo
	YOuoniHCS5HuGs92adOyVWisnoA9DoYJYXdKb9wEIp72BR/AgInnS6ZNpyi7sMmdIBwBDY5+FvleM
	UUWSSLJSOi6ODaWuBX+M/RvS8v3QXm8odq4CJT6AHekuEu+VGP3jpR6veceCZuxH6BK61TFF5E+Kl
	B9srCK9sRI4V4XvUce1+3UygzS576NbWvRxkospiIGpuNPbZkyJW2L+5WIGC5q7brMEUfKbP8vf19
	NUY4ehbR213t9JFwzv5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLF2-00000007QVl-1Otw;
	Tue, 01 Dec 2026 10:37:44 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLEz-00000007QUH-2mML
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 10:37:43 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D17EC20200B;
	Tue, 01 Dec 2026 11:37:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lho9+9xqPU7gHlSI/J8YB0k9egXl8N1hp4tevDQnrqA=;
	b=C7PpCLU+u86nAq+oXX9Qy0HH6WuqRUcyWsOCeaR144UrMIUWiVGF53Nz9UENcKdCX1W5H5
	J3WvS4XZh1221GJFw4RCkeftE8/OH7oz/Q9BOE1gVAKN5qCl5maKjvE35YUfhJ7zoXXT6C
	qB4MrlIbQHVdNuJJeS7nA/WHoEgwW1F6e4rFqGtaPvBsbk2yAnBpNo1hQ2HytD9dh+qx/X
	9OCNrzNLYnPirOdU/oHHAS2ppFO5CtIy7BYMJJo8kqkTSDNUo97qnupDV1kgMFzliFetAy
	vErP8/AD+DCHfbFpp50qxae+PGNh5hs7ifGpY/Fmw2DyZkGdvH1qKgJhXzxPzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lho9+9xqPU7gHlSI/J8YB0k9egXl8N1hp4tevDQnrqA=;
	b=VpQBVrIx/K7VANWr2mdvrPanzP80mMugdEtoTqVcmzCNvbDyfz5hYxTu7rYx04QppSgi+w
	WLJsVAI4izCNSNzUCJjjJ0vQgm8ejIWrln3b4H5k8TK1+29MZMyvoe8595c9rZWrgxp766
	fAXVYO2ncZs6Vgj/j4AbQbCcSGMcm12eIALA7650g2LBVuImLOEKL2sWCWzmMyGvJFbYKM
	XTDvbjhwBIOiK3jRGPec8vZO0V0VPzKmLCdm9EtJjFMIHKzCfLYcqNG85rC4eKxpNltKZF
	6kvdi/gLFJVDZLOXNcpmK+Fy6fMxCzO0oUOwt1IERE4Ol8NGC5Q81B+35RE5rA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.tretter@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796121457; a=rsa-sha256;
	cv=none;
	b=FNu5actcaR1iomZTskYykSa8TNKTBtySC5X/Vp9wVIOrASk5Q8aNcTTkA9L/SxQ9WuVWgK
	qPFquJ7k0V9MzCCzvTOwsuNFFUzdrPiByqMbCtvNlRHUvc6aK6VtkpuiY/1J4yI+4r0SNd
	6aO1XCq9L9x00Dzlz1rT71MXxUH6ivTTG2ilmgmQoHej+sMLeeBWRBXLT7AXmGL6GvLec7
	hcZeYb5u1Z47DnwunpO6SUGIKsiNrNHoG1ckyGHm7zhgOzJ361W1bMABnpJbdeClBtw5Ct
	XPEXqPHQYlBvweVgKdx6BcRS6M0pMw2olqD1UQE1fCcyS4De4MH+Y4UUuc+9rw==
Received: from dude05.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::54])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.tretter@pengutronix.de>)
	id 1xYLEv-002LdU-2V;
	Tue, 01 Dec 2026 11:37:37 +0100
From: Michael Tretter <m.tretter@pengutronix.de>
Date: Tue, 01 Dec 2026 11:37:35 +0100
Subject: [PATCH v2 1/2] arm: socfpga: mailbox_s10: add certificate
 validation
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-socfpga-agilex5-verify-ssbl-v2-1-36f8f7d9a724@pengutronix.de>
References: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
In-Reply-To: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
To: Sascha Hauer <s.hauer@pengutronix.de>, 
 BAREBOX <barebox@lists.infradead.org>
Cc: Michael Tretter <m.tretter@pengutronix.de>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_023741_861912_A5C924F4 
X-CRM114-Status: GOOD (  14.98  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The SDM firmware is able to verify a certificate in the proprietary
    certificate format against the programmed root key. Add a wrapper function
    for the MBOX_VAB_SRC_CERT mailbox command to be able to verify a certificate
    more easily. 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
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
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Stat-Signature: t9oagnu13qg44etiunmhgbhkerfwuhox
X-Spamd-Result: default: False [-60.81 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_MED(-0.60)[2607:7c80:54:3::133:from,2a0a:edc0:0:c01:1d::a2:received,2a0a:edc0:0:1101:1d::54:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[m.tretter@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[m.tretter@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: DC1362027E3

The SDM firmware is able to verify a certificate in the proprietary
certificate format against the programmed root key.

Add a wrapper function for the MBOX_VAB_SRC_CERT mailbox command to be
able to verify a certificate more easily.

Note that the certificate has to be passed in a slighly different format
than what is produced by the signing tools provided by Altera.

Signed-off-by: Michael Tretter <m.tretter@pengutronix.de>
---
Changes in v2:
- None
---
 arch/arm/mach-socfpga/mailbox_s10.c | 53 +++++++++++++++++++++++++++++++++++++
 include/mach/socfpga/mailbox_s10.h  |  2 ++
 2 files changed, 55 insertions(+)

diff --git a/arch/arm/mach-socfpga/mailbox_s10.c b/arch/arm/mach-socfpga/mailbox_s10.c
index 1cf92813b5a7..11804969c29f 100644
--- a/arch/arm/mach-socfpga/mailbox_s10.c
+++ b/arch/arm/mach-socfpga/mailbox_s10.c
@@ -287,6 +287,59 @@ int socfpga_mailbox_s10_init(void)
 	return 0;
 }
 
+/*
+ * The SDM firmware apparently has an off-by-one error when verifying the
+ * certificate. The passed address must be one word before the actual start of
+ * the certificate, otherwise the firmware reports a 0x80 error with response
+ * set to 0x2. If the first word in the buffer isn't 0, the firmware reports a
+ * 0x3ff error code.
+ *
+ * Therefore, data has to start with a zero word and the actual certificate has
+ * to start with a 32 bit offset.
+ *
+ * The downstream U-Boot and TF-A allocate a temporary buffer, and copy the
+ * certificate with a start offset of -1 in the source buffer. The
+ * documentation in U-Boot and the TF-A seems to be wrong.
+ */
+int mbox_vab_src_cert(void *data, size_t size)
+{
+	int ret;
+	u32 *buf = (u32 *)data;
+	u32 buf_len = size / sizeof(*buf);
+	u32 resp_buf;
+	u32 resp_buf_len = 1;
+
+	ret = mbox_send_cmd(MBOX_ID_BAREBOX,
+			    MBOX_VAB_SRC_CERT,
+			    MBOX_CMD_DIRECT,
+			    buf_len, buf, 0,
+			    &resp_buf_len, &resp_buf);
+	switch (ret) {
+	case MBOX_RESP_STATOK:
+		ret = 0;
+		break;
+	case MBOX_RESP_NOT_ALLOWED_UNDER_SECURITY_SETTINGS:
+		pr_warn("Authentication bypass\n");
+		ret = 0;
+		break;
+	case MBOX_RESP_AUTH_FAIL:
+		pr_err("Authentication failed\n");
+		break;
+	case MBOX_RESP_UNKNOWN:
+		pr_err("Authentication not supported\n");
+		break;
+	case 0x80:
+		pr_err("Authentication command specific error: 0x%x (0x%x)\n",
+		       ret, resp_buf & 0x1ff);
+		break;
+	default:
+		pr_err("VAB_SRC_CERT failed: 0x%x (0x%x)\n", ret, resp_buf);
+		break;
+	}
+
+	return ret;
+}
+
 int socfpga_mailbox_s10_qspi_close(void)
 {
 	return mbox_send_cmd(MBOX_ID_BAREBOX, MBOX_QSPI_CLOSE, MBOX_CMD_DIRECT,
diff --git a/include/mach/socfpga/mailbox_s10.h b/include/mach/socfpga/mailbox_s10.h
index bc0fd97ff0fc..abe770b8128f 100644
--- a/include/mach/socfpga/mailbox_s10.h
+++ b/include/mach/socfpga/mailbox_s10.h
@@ -186,6 +186,8 @@ enum ALT_SDM_MBOX_RESP_CODE {
 
 int socfpga_mailbox_s10_init(void);
 
+int mbox_vab_src_cert(void *data, size_t size);
+
 int socfpga_mailbox_s10_qspi_close(void);
 int socfpga_mailbox_s10_qspi_open(unsigned long *master_ref_clk);
 int socfpga_mailbox_s10_qspi_get_device_info(u32 *resp_buf, u32 resp_buf_len);

-- 
2.47.3



