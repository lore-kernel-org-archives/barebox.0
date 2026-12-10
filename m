Delivery-date: Thu, 10 Dec 2026 12:26:33 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcID-000UhX-31
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:26:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 56D51205C64
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:26:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tzigoaYn;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=HiTtK4+N;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901993;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=54LevSFkaBhIHMi3r+E1OOaPY6iC9VNffuuTBfW7u/k=;
	b=ETNmW41VNTVFNMV9Wmr0IuG5h1hN9lgfBIeslCCbXa6SmbIeP9s5SkjBT393lnPOsGpZ+Q
	p45OggZUcPE8EMrnsU7yibSrtoJ9dgD8mDxyrO8ZspbLBeOLx0sJCn6FYmoOGe2Zo+aw+c
	hFKruamGKzN4RvJnUUt9vxpEgJyhMmc+fDVJxD7+gpq71XcT7Kofwl1bbvzd1LPBXenwQC
	jJLlJD2GIbuoChUrQqLPZ0nE85qv/y7MDs6BTlJPH/hWE4gFEFF57jHqFvKrz7KfxUvpTL
	UThyC/2cL8zVCLXs0zXfnxriaRwSrw9ycXtO91l1lfoTwybKEj9U1obSWfA3Qg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tzigoaYn;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=HiTtK4+N;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796901993; a=rsa-sha256;
	cv=pass;
	b=AjMtKmSSaXMk0BINV3x7zjG7iU3wLvGxlOxffI2vo85K/Q1unosr6zUShSlAU3KYAwyDsE
	2Qv+P01rIOg4lTKOHPD0B5aLiVnqVwFrsCYT80kS5459zd6cX1ECGHERiSJgKgc09JGlun
	xpPjZ1SRXHK5byXGHVH6VQs9svj3DhELDgFZ/lZ8iqVHKRKyEr5dPw7cc33cmCq4gBzgMq
	Cc0fl9MqwNQ4R6qWP/q2+V7rGeCHlPySo5DQv5E1YSRsxAzx97brJEIt4uwONBFWy9TcXb
	sGPJhx9LNg6zugOSpDCph1Y9QqMG9wGLHOMNna6Pg2tyV5RQ6WwZo8G57kb06w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=54LevSFkaBhIHMi3r+E1OOaPY6iC9VNffuuTBfW7u/k=; b=tzigoaYniWRv1D
	N3JstzqW0MkTj4uY+1gvXMMO3f/+7WfyBi/Oa1V1l+qrS7JEjPoBvIhEZyNpCdzUr+fMVQmme+slz
	F1Fnq+XmXtwQY9eEHnljqUGl4G/XSsKQb/XeI3dBGzs/kk0HzwA3vMOuhDUWBdnt3iZBMg+lrBi0w
	k0jzyM/Y8T1VY/SIRgRUZ9Cw8HzI3zp9/YKdK4MlzZBr7azvNM+Bi/kP5VL9CBZQ7sv+Gnj+1ekUh
	CEjObYwVSSZOlgH1xs3UNzC0TWDxXha6HffQxcrGp5l12Ho92ml8l8OV6hqJ4K04qxijWL6+4gF9W
	fs06/47ak6UZaMmK1SbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHp-0000000EjZd-2gJF;
	Thu, 10 Dec 2026 11:26:09 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHk-0000000EjT6-2IGL
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:06 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D67AE205C25;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54LevSFkaBhIHMi3r+E1OOaPY6iC9VNffuuTBfW7u/k=;
	b=HiTtK4+NxzPIpvPxhMXTl0ou/WyFbw37KFQXKRstf17H1olzQ2+PlaqWOtN6jG8DDUdJRf
	sMFXv+oxwl2+0AVW2C+aTmazWsMpag+B+3MNkBjleqYElUgz2ZuE5Hd13XzD+RhEE1X7Ok
	G0qzFDcpfzxKo1dJ4F1oG7F9qT0JoMYa/pGl8y7gyw74FnC9+UfQ4BZGhdJWiR1FbORNlU
	9Ea92UCFPtOtMpOrveEsa3AZvybWDeTQTcdznPmcW2lA1klNFbkUVyoaWvtk4lc1jXzEkB
	CL62lIjoPqVNMwAXZf91YZDCJP6Cz7G99p+OK/MkJkM76Xr3fZhfAyUZaqNGIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54LevSFkaBhIHMi3r+E1OOaPY6iC9VNffuuTBfW7u/k=;
	b=RTdPbK7RVx92SyNvyrsay3bxR8gVrqGQH5Kn7ytVeI1keJTr+U3hA3o3d9gX/PeLD5xVfm
	yAZ0Sois//STgLYmFL8aSWsSst7a4F1a+pusuy6gFG76bkv8vzLfXbVng15kH4vz1iZfAy
	NFcO9G2LYTJNe/MkQ413LGP7T5XtDKj+WLe1XJ+TTO+cgyUe2YkOc71B1/pHmxNB8KgArU
	+at1jWPTAJPKP2RvVfLTvd7SUkelo/Txg80hQufBt6dLFsGeZK9d2rfb8LdXgTDPzu7L+8
	V7Ib4pPbeX/SbELqNSW4UxWb4eGilt1kiS7XbMVt2OPL+9UGui06MhS5jvxt3Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=JchHsYpSep1OFdxJSJZ1P9339kvIV/0nptZxEC2qT7iQQRCrhhDF0AW5/Y48oCeSdJcEQj
	81/+4/4ESs2KEPUSJvvtQUcDgmxZEDthYX+wBCoK6CbyC3VBfLwt7OPxyxmbAxNq4fcW+P
	U/XHulXSk2oA2F9msXRQrDJcSUKTCcD+iFfbp5IFq+USbqxGOLPiC+lPDpmBZsQIE/q4z+
	PWM2omzQRcy+EKfkrYgFDZODUmGjTUP9Ba1biJUYIs+EgQs2/rtFm9QGhWn/C4KGdu6uyY
	mipGkthmDSRvCdDDw7ENAjdqeLuUmkqLf5VIitkeYSHl+9VoMJQcASa8pLdp5g==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:26 +0100
Subject: [PATCH 06/12] ARM: socfpga: provide the UART helpers without
 DEBUG_LL
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-6-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2946;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=+65xcCIJXV9Y4RzaP5AWuSJVKcFWnF3IXeE/b08VrEo=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj8uTBoWd3W7mG/MFXN3cLkY6v9mQk9jqJygnPkVa1
 o7xzb+OUhYGMS4GWTFFFpWFFXyiHh88I6eJcMHMYWUCGcLAxSkAE7ktzciwVdQl5qHhNqlCg9ev
 NSq/76nV8UyZtPS1JctsRY0LwZobGRluHN31bXuRR+SzHa8UWLsPGFtLSQnN7dz9cKGrwvoH1hV
 MAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032604_750076_E48E40E7 
X-CRM114-Status: UNSURE (   8.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  socfpga_uart_setup() and socfpga_uart_putc() only exist with
    CONFIG_DEBUG_SOCFPGA_UART and are empty stubs otherwise. So the PBL console
    the Arrow AXE5 Eagle registers with pbl_set_putc() stays silent [...] 
 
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
X-Rspamd-Queue-Id: 56D51205C64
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
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: hcjed4q4c8pxmzgd1939dw5u8nxhkxaf

socfpga_uart_setup() and socfpga_uart_putc() only exist with
CONFIG_DEBUG_SOCFPGA_UART and are empty stubs otherwise. So the PBL
console the Arrow AXE5 Eagle registers with pbl_set_putc() stays silent
unless DEBUG_LL is enabled as well, although socfpga-agilex5_defconfig
enables CONFIG_PBL_CONSOLE without it.

Provide them independently of DEBUG_LL, like the i.MX UART helpers in
<serial/imx-uart.h>, and add socfpga_uart_setup_clk() for callers that
know the rate of the UART clock instead of relying on
CONFIG_DEBUG_SOCFPGA_UART_CLOCK. Only socfpga_uart_setup_ll() and
PUTC_LL() stay tied to the debug UART.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 include/mach/socfpga/debug_ll.h | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/include/mach/socfpga/debug_ll.h b/include/mach/socfpga/debug_ll.h
index 9b9fc7032b..bedeb956a5 100644
--- a/include/mach/socfpga/debug_ll.h
+++ b/include/mach/socfpga/debug_ll.h
@@ -22,10 +22,6 @@
 #endif
 #define SOCFPGA_UART_BASE(num)		__SOCFPGA_UART_BASE(num)
 
-#ifdef CONFIG_DEBUG_SOCFPGA_UART
-
-#define UART_BASE			SOCFPGA_UART_BASE(CONFIG_DEBUG_SOCFPGA_UART_PORT)
-
 /* the UARTs of all SoCFPGAs have 32 bit registers (reg-io-width = <4>) */
 static inline uint8_t debug_ll_read_reg(void __iomem *base, int reg)
 {
@@ -39,14 +35,26 @@ static inline void debug_ll_write_reg(void __iomem *base, int reg, uint8_t val)
 
 #include <debug_ll/ns16550.h>
 
+/* for the PBL console as well, so not only with CONFIG_DEBUG_SOCFPGA_UART */
+static inline void socfpga_uart_setup_clk(void __iomem *base, unsigned long clk)
+{
+	debug_ll_ns16550_init(base, debug_ll_ns16550_calc_divisor(clk));
+}
+
 static inline void socfpga_uart_setup(void *base)
 {
-	unsigned int div;
+	socfpga_uart_setup_clk(base, CONFIG_DEBUG_SOCFPGA_UART_CLOCK);
+}
 
-	div = debug_ll_ns16550_calc_divisor(CONFIG_DEBUG_SOCFPGA_UART_CLOCK);
-	debug_ll_ns16550_init(base, div);
+static inline void socfpga_uart_putc(void *base, int c)
+{
+	debug_ll_ns16550_putc(base, c);
 }
 
+#ifdef CONFIG_DEBUG_SOCFPGA_UART
+
+#define UART_BASE			SOCFPGA_UART_BASE(CONFIG_DEBUG_SOCFPGA_UART_PORT)
+
 static inline void socfpga_uart_setup_ll(void)
 {
 	void __iomem *base = IOMEM(UART_BASE);
@@ -54,11 +62,6 @@ static inline void socfpga_uart_setup_ll(void)
 	socfpga_uart_setup(base);
 }
 
-static inline void socfpga_uart_putc(void *base, int c)
-{
-	debug_ll_ns16550_putc(base, c);
-}
-
 static inline void PUTC_LL(char c)
 {
 	void __iomem *base = IOMEM(UART_BASE);
@@ -67,7 +70,5 @@ static inline void PUTC_LL(char c)
 }
 #else
 static inline void socfpga_uart_setup_ll(void) {}
-static inline void socfpga_uart_putc(void *base, int c) {}
-static inline void socfpga_uart_setup(void *base) {}
 #endif
 #endif /* __MACH_SOCFPGA_DEBUG_LL_H__ */

-- 
2.56.0



