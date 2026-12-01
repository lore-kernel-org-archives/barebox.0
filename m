Delivery-date: Tue, 01 Dec 2026 12:39:56 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMDE-005CSP-0j
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:39:56 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 98B84202859
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:39:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fH+XWC6P;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=YaI+nCWS;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125191;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=LkOoDiAjQOdSj7y2pMQFsipiA8P2AiY0X31kTm5vVx4=;
	b=T7EKwaajChxWJRnLSqTUB+vt1ZgLqvjHsiYVjxQwOBtRsijdSjuMXH4Cvq0LtBhKiiLcQr
	C6z6lRDNdvphxfYbJ7ncAF//BVELrZ0Qk3gLgrWdgXeJ44pnfpKUyWWF3VBwCEafWY8cg4
	F9dwL1VyN5dd27F1nLqlX8KXu4t0SOc9abQ+ZFdXcFGDV5KDw6lHAw5F4jrNucjGL003AU
	u2O+4b7SWtCDq5jkuCokmWKSNsI707r8oeIWS36NdP5VbGjtIY+5fxq30kPjfy5ZH/3tYz
	uZCNBo6+vDqmI3JPDktMukMB17qsqhuHrsHX5VrYlvv4Vqzz7sxNwCNW+AKgZw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fH+XWC6P;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=YaI+nCWS;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796125191; a=rsa-sha256;
	cv=pass;
	b=D+8gXpP2ztSHQ428Xbd0tejZPioVbd8y9ZzZonMopN0hC4h8V8rPaKI1LxKYjSkQ0awAJE
	oUG3M38H6iM/NfqHnxPcz3ylsVox3VDdkm8W4NacUiCW9InwAgzhln8BWfHMyo9CTLSIxr
	g3LTHPGsgm4nbD/N5+mwrkqG5MrvJDnNaUGOK1X0HEHASyvL6Lv7g4tnrGbgkT1YDe0KRq
	o/TwUIBzhIzUJ3t93gPZ5o0vCXGacHB5NRScinQDoFDJpsdWk4dyAP3y2C+Za2FAVlzjbI
	rXeO59XXCkWhb+tk+6OI5GmX/FicDgmjITMh8VRKWJ0tPNpgAiHIvvjdcfcynw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LkOoDiAjQOdSj7y2pMQFsipiA8P2AiY0X31kTm5vVx4=; b=fH+XWC6PONje/ZdslLOsKVyiGL
	6CUxRxxB/NSy8L2O5hxYdnSjlfoqVlES82FmFnZumahCBJWVHzsef3Qn7jJiy0c9hzNreccCWDsvp
	rcGQRMXVuoXtFKWZIfTz0DDcYdgqIuVOOOYcgfUheN2JUnKeyvGYEQJ8ZYVTiLN5ylIrvDX6mC1IJ
	AmDvDSMl8JsgQbW70fl9cWjWLfDs1Ld/AcTL8Mib/6JbST9cOM/5WALk+hzr4GWRZ/9eATaKKAjTk
	JMlJo+ll7GVxN+TT+Nvhhjya8eMpfaua70aP+1MnbS1tvXoEh0KAB9EEMda5JwsBQVPFzMVQn8mxv
	S1YSQVgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMC2-00000007cuy-1F8e;
	Tue, 01 Dec 2026 11:38:42 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMBz-00000007cse-03Ju
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:38:41 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A6329200EA6;
	Tue, 01 Dec 2026 12:38:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LkOoDiAjQOdSj7y2pMQFsipiA8P2AiY0X31kTm5vVx4=;
	b=YaI+nCWS+6F8dkz2RudqHY9R0pdoeIlNAJs26lbdU2klpd/FZKILUAQpwxiWUlWsD5uBCj
	DL5LrDjnNgE8DDAAKeMNbBZ1M8QximDhflX0ENmweUxz+C8fCn57801GDmFIM6ob9imRp5
	dQPUigb8LCtmW7RRL0RV6fqzSBn/0PGe3nXFO5KTS84RjT6tgqNAu3+5IU17MOfSI7vsZ7
	tq9bygZR21whciIyrrx2BWCJZwEx2D1uMEBxkrXkVw5z6XTc8rFH2i8RFW+4Aa1t6wy+TI
	yEUi7Op4mN7aLxgW3xA+946GSJw7Gp31gKQ8xWb5Wugxr9CJSqJ/15YcPyivxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LkOoDiAjQOdSj7y2pMQFsipiA8P2AiY0X31kTm5vVx4=;
	b=Ydq/R1y5pscLhp47UStPPDFxLsPsZu4Oz6UQKucBFsT5cnpy/do781GgCWjoZ46/AWwubC
	+EJI0wiCltFJBVN6PunaI6xX9fSq1xHZwi1c690AhLeIc0FaTK3QGxqgIYDLk1Knqj3YDU
	bpHGOXWIVQVJZjgQxVlS9QFsSogt0ZnyX0I4uNlo5snaU1aLm/wRvdlJziIcm7RcXPd0xl
	nPzHZ1Fx5h63Ob5U2mPJhsONfdg2oTgMsKxH8rTHpvYEu6otElJ6vVOoyrcwSZm4MvfOBw
	jZkvV21+fL1KZt4DDUZe6uZ4oKSPWqs0c59zjkUHAf//mOwmMqFx/zWkjO8s1w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.tretter@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796125112; a=rsa-sha256;
	cv=none;
	b=ZpXSaFq2o07DmN/upxF+3tiK2Q+rKvxyyKkSCnLVHs6WDjRryIllOF+4zPOHWmYNnVnX1k
	c3Cz0GS6PJOHvKpKu7vXwoLpu0xZoK0SmA2ja0vIUwOe/Nl+T312jbltMjejueDilCW7uw
	tp9Quq2o0y+fdG0UcC3PDRmujWenjWGKrT1IOK3YN2ToW4JjJsv/FMus1x9xFR0UvGLGi+
	mwHB+SGWqhNeEI/5IaqA7usW6e1WmTHv9HasWzTdIkCl+knXuzT48Lpfg7VBrx8MPIBNTt
	1+fd1IW33K47Iba0YMiEZCNaMhVLY7VwJDtMuf3xrMqmb+rvvnEe9tm/XjyHFw==
Received: from dude05.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::54])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.tretter@pengutronix.de>)
	id 1xYMBs-002M13-1w;
	Tue, 01 Dec 2026 12:38:32 +0100
From: Michael Tretter <m.tretter@pengutronix.de>
Date: Tue, 01 Dec 2026 12:38:28 +0100
Subject: [PATCH] arm: socfpga: simplify soc64_set and fix types
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-socfpga-agilex5-cleanup-v1-1-3d5eabb7457a@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIALOxDmsC/x3MQQqEMBAF0atIr20wwZHRq4iLJvOTaZAYEhRBv
 LvB5VtUXVSQFYWm5qKMQ4tuscK0Dbm/xADWXzXZzg7GdobL5nwKwhJ0xflht0LinrjHOHyNHcU
 DVOuU4fV8z/Ny3w9kfy2faQAAAA==
X-Change-ID: 20261201-socfpga-agilex5-cleanup-4e968129afee
To: Sascha Hauer <s.hauer@pengutronix.de>, 
 BAREBOX <barebox@lists.infradead.org>
Cc: Michael Tretter <m.tretter@pengutronix.de>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033839_203604_BD2FD797 
X-CRM114-Status: UNSURE (   9.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  There is no benefit in checking the mask and conditionally
    calling writel instead of delegating the write to the clrsetbits_le32 macro.
    Remove the conditionals and always call clrsetbits_le32. Since the function
    only handles u32 values anyway, change the argument types to u32. 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Stat-Signature: 3tmqk5189pah9ec5tfg6kiwgwtfbn8cr
X-Spamd-Result: default: False [-60.81 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_MED(-0.60)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::54:received,2a0a:edc0:0:c01:1d::a2:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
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
X-Rspamd-Queue-Id: 98B84202859

There is no benefit in checking the mask and conditionally calling
writel instead of delegating the write to the clrsetbits_le32 macro.
Remove the conditionals and always call clrsetbits_le32.

Since the function only handles u32 values anyway, change the argument
types to u32.

While at it, remove the debug message in soc64_set. The function is
called with hard coded values, which are set from the same file. There
is no benefit from having all values printed in the debug log.

Signed-off-by: Michael Tretter <m.tretter@pengutronix.de>
---
 arch/arm/mach-socfpga/agilex5-secreg.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/arch/arm/mach-socfpga/agilex5-secreg.c b/arch/arm/mach-socfpga/agilex5-secreg.c
index 042ba10db71c..5358eebf3a49 100644
--- a/arch/arm/mach-socfpga/agilex5-secreg.c
+++ b/arch/arm/mach-socfpga/agilex5-secreg.c
@@ -8,27 +8,16 @@
 
 #define BUILD_SOC64_WRITE_SECREG(name, addr)				\
 	static inline void soc64_write_##name(const int offset,		\
-					      const int val,		\
-					      const int mask)		\
+					      const u32 val,		\
+					      const u32 mask)		\
 	{								\
 		void __iomem *iomem = IOMEM(addr);			\
 		soc64_set(iomem, offset, val, mask);			\
 	}
 
-static inline void soc64_set(void __iomem *addr, int offset, u32 val, int mask)
+static inline void soc64_set(void __iomem *addr, int offset, u32 val, u32 mask)
 {
-	u32 set_mask;
-
-	if (mask == 0xffffffff)
-		writel(val, addr + offset);
-	else {
-		set_mask = mask & val;
-
-		clrsetbits_le32(addr + offset, mask, set_mask);
-	}
-
-	pr_debug("%s: set 0x%p = 0x%08x & 0x%08x\n", __func__,
-		 addr + offset, val, mask);
+	clrsetbits_le32(addr + offset, mask, mask & val);
 }
 
 BUILD_SOC64_WRITE_SECREG(ccu, SOCFPGA_CCU_ADDRESS)

---
base-commit: 2cdf9539292f7f76b8d8b241913f6eebc3041324
change-id: 20261201-socfpga-agilex5-cleanup-4e968129afee

Best regards,
-- 
Michael Tretter <m.tretter@pengutronix.de>



