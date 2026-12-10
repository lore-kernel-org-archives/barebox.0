Delivery-date: Thu, 10 Dec 2026 12:38:44 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcU0-000Ut0-2V
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:38:44 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0627C201838
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:38:44 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HW3F0wg1;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M3bDGmtg;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902724;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=R3VHdxGFXbo9jqdi629WLHb3WCYAidZ2jEq5ukT3pgw=;
	b=IqIKVMVX3h3EGQXgH5ySdRS9CtFDHa5E8Ewc+uLV9Y1SnpnTXYApFQEUxajQpmICG7lXX0
	CPecKHXmeIGetpXFfsdBnM7vXVYkYBhLZACae23N1vlmGqClCqTdc5g8oS0LdhEZgI5WZV
	ifaDvKRpaPpKO2GWB4T6y8dpVjtoZfA2gi4CCkZfPgYMcC2YQZkJC2+XdKe5tFf3S2rKmu
	GR9jtkaQFYcgoqmPHn2mnNaxU9IP8ceho04vZ2AKB4gvwX4nEffRe5vyebrBSFRB12rsYl
	19Q2a16hGa/6BN/AAEST9l7M9LuK4ZqXjoFjonsV3UKEasIjfY5toJy8H3S8ZA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HW3F0wg1;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M3bDGmtg;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902724; a=rsa-sha256;
	cv=pass;
	b=GQWjJgf0heqmTUXWttZ3rMJ4KQjx5quXninWPRx8t706RQRscUUvuW2GZLqDEmUlvi9e8H
	ydgWUnP+rzCwj4W6HCt8Qoiwvg2jyUisNnnBmtGDN2Tcd9U69h0r2ENOlMOKglmQoC6ob9
	lniwihIAIZkF2lcY+Ya0GQPz9tjATAxOB8q21rs06O2sW1xYd4ynkMgM14YS6Z2RnNnIdA
	/XjZAc+zuii1L6EQ/qt555UsxycZpRfMAswiELhbRP9CdduzHaaZIHf5aln3/0V01d13yB
	6kgskpxrxAELExxeQb9idnkSd0W1Euo7vfc0ilF96x0gxSusH52eSMuyhAUVcg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R3VHdxGFXbo9jqdi629WLHb3WCYAidZ2jEq5ukT3pgw=; b=HW3F0wg1ErJGba
	dX2IFThGHmxxgZUAR0EnbxtjZC1Fll//RZrqE6LbPPuXMK6Y9uTpOBi5TSm1uV+HDqXUStU1XHuS8
	A8v87br749i3tlq/ZZysanLdSX4J5aUlnricOPR3T3zn7i8Bc4wH5bPgLd3ax5PmKBvooiaJLO4No
	zTHDtSYdUeMndD/WkffllRmapDelT2IWWe+6sqWPhhDIO1Ifx7KZI/zyg2RuWgrB5NtsChohZD+YU
	Kr0KV4Cw2DiV+kpg8LeYzOU8PGkHUpI9EqCIHFNJo8jeZGQMkY69NvFwq34wBE2D4Bt54VYVoZDKC
	nbm1+YXOq18ATKjO3BTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjUr-0u5X;
	Thu, 10 Dec 2026 11:26:05 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHh-0000000EjRN-3Eye
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:04 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 48271205C62;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R3VHdxGFXbo9jqdi629WLHb3WCYAidZ2jEq5ukT3pgw=;
	b=M3bDGmtg6sTmk1zeDJ9tj5jKA7ugopopCFFkXmve0wkQkW8EEMSyl7SafoOChr+sDd2OUm
	pLnGxAzvrou/hKM8VGcYwQFgnOphJ2qyP21EZMhk7Lq8YApm+4ZN6jymtx0g+MuRkYB4DT
	JRLLX0cs/F0+DzUqdLtzqse074cdm9tdYGVI2ayxl7Kq+x+85WRGq4FsscyB37JgQxA9AH
	yowKedMGzDS7FIwGHkcIHBYdT1QrtMTiGlh1FWfqHSAk8E6YTHqxAA6QlN90CVXIfNZ7Y1
	APr31cQUYNTGIxktOPvLeRTfivFFhrC5t3wC82mfntR8FJCbDSS+bhWVkJxLhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R3VHdxGFXbo9jqdi629WLHb3WCYAidZ2jEq5ukT3pgw=;
	b=KDFwyZ3wdT7sUU6h71WQLGXQFI3sq6v6F/DdNXrxMiEAzTjIXiBYanckVDrgC+1aUSRIYp
	94Cq1qFI14jQow9En/DEqJOAdFqov1SwFkRiqwu7KjbL0nlNKYyPGSDL/Tb9xUjr3zjghA
	3LSujxRceV/QToKqNxldhLBm5RHCUWiEaavM1RqSokv4e0nY+z8nJEq6gGQcJ/ga/gzBv4
	P3gNSC6xfm2DLukecYAO4Y4iczW5kniAyAucGTgYMemdzHx86CwGRXVL6muDTIo/lNN1Xx
	RaN0RsGxzAKE+jcVJETknAYEhQNTcr7qu8X3FRvj+9z6W7SUw9laJUzh67Nflg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=PQj789ZbJrNfOOMT++AIfiJl7jFU2d2nEdT/ejfX2oayOz4jxM/kdo4dxcMO1iAGJ4QpIR
	u8C1EJqljOEAP3V4UEmqK4c2Y/EtQBVPS+B7FtoyF+B1LuI3+rm0nTl26E+VB8J+eV3JLF
	aoWtraRfUwtmgqzrHFNHr7hOVRoI+8+himUBxkFyKBqRTP+Xw8EJt0H4ZPrc4FPjMQFbaL
	/JtgEhmKDb4VDa9agH2GHB6w7us3at3pBi9E61ZNEYCUm7GaGl7OaXQsNIGyT9difK5zJl
	1N1hrg14E6/2Z+j9mpN1JWpgQFnsuGXHTjNz+aY9LJn5lNJRR730g/1gqNk4Pg==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:21 +0100
Subject: [PATCH 01/12] ARM: socfpga: debug_ll: access the UART with 32 bit
 on all SoCs
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-1-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=BwUdeBZVhodij297wUosujsNAAqDZOXhaHpaJ7qfmY0=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj3NUlUZ9wiaZspS/jDv23vjx66S2RcO5dX73ZwRu2
 r3nTtz7jlIWBjEuBlkxRRaVhRV8oh4fPCOniXDBzGFlAhnCwMUpABMx5mL4n3GDNffM5v8zrvCf
 sz1/6tZt9tQVZW/Pr7t8+iNL7Hm74iUM/z0M9TZXH7+xOXFKlvjLZf72kqqa6x3szlv3dGysV1g
 XzQMA
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032601_973477_81B2431C 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The low-level UART of the Cyclone5 uses byte accesses, of
   all other SoCFPGAs 32 bit accesses, chosen by CONFIG_ARCH_SOCFPGA_CYCLONE5.
    The byte accesses are left over from the custom UART code that was [...] 
 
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
X-Rspamd-Queue-Id: 0627C201838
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
X-Stat-Signature: xr3wohdufgzo58b9rw7t6p5mck834xsm

The low-level UART of the Cyclone5 uses byte accesses, of all other
SoCFPGAs 32 bit accesses, chosen by CONFIG_ARCH_SOCFPGA_CYCLONE5. The
byte accesses are left over from the custom UART code that was replaced
by commit 6c559cbe2174 ("arm: socfpga: replace custom UART with ns16550").

The UARTs of the Cyclone5 have 32 bit registers as well: its device tree
says reg-io-width = <4>, and the ns16550 driver of barebox proper
accesses them with 32 bit already. Do the same in debug_ll for all
SoCFPGAs, so the access no longer depends on which SoC is enabled. With
the Cyclone5 and the Arria10 in one configuration, the Arria10 got byte
accesses.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 include/mach/socfpga/debug_ll.h | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/include/mach/socfpga/debug_ll.h b/include/mach/socfpga/debug_ll.h
index 3d69d87545..f10e6910ff 100644
--- a/include/mach/socfpga/debug_ll.h
+++ b/include/mach/socfpga/debug_ll.h
@@ -13,17 +13,7 @@
 
 #define UART_BASE			SOCFPGA_UART_BASE(CONFIG_DEBUG_SOCFPGA_UART_PORT)
 
-#if defined(CONFIG_ARCH_SOCFPGA_CYCLONE5)
-static inline uint8_t debug_ll_read_reg(void __iomem *base, int reg)
-{
-	return readb(base + (reg << 2));
-}
-
-static inline void debug_ll_write_reg(void __iomem *base, int reg, uint8_t val)
-{
-	writeb(val, base + (reg << 2));
-}
-#else
+/* the UARTs of all SoCFPGAs have 32 bit registers (reg-io-width = <4>) */
 static inline uint8_t debug_ll_read_reg(void __iomem *base, int reg)
 {
 	return readl(base + (reg << 2));
@@ -33,7 +23,6 @@ static inline void debug_ll_write_reg(void __iomem *base, int reg, uint8_t val)
 {
 	writel(val, base + (reg << 2));
 }
-#endif
 
 #include <debug_ll/ns16550.h>
 

-- 
2.56.0



