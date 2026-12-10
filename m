Delivery-date: Thu, 10 Dec 2026 12:27:13 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcIr-000Uig-2e
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:27:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4B5C8205C25
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:27:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=JHEXrT30;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RwgMQGJN;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902033;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=SqmgqqrG7/ps47Kme0kM/zVLrlQfE0NHGJ7JdLMZjHs=;
	b=fyGU3J38Fs41ugbtWgynC7X7CwRZ80ZGtby07eTWOOypYPEGfhMKmMbcMiOIDEUsdtZQAL
	TBrarW+A7YJt9stZJS/bWetA+5XK61gqzsSKPb3s0AylZ2+3lxIBLhLm/H7/Lt8BeHWPs5
	d0mqoixzJXcunFu5/RUQeTPVKGhzAKQDAvOUXJBZuOi4HaQlMWZ35hOLfR9QYgc/N4nQj2
	QTs76u8aAAjGX9lTDPFM2R+vbiGJvsHdGK+yn7FtLriConNrIFWlRJ9zvoAjHzQBylQaL1
	Oj0rHnRRcECLm9oY4mg4x0D0oGlDOFBKEZHIxSkd03PLeek1ZvLE/1tOprEmqw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=JHEXrT30;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RwgMQGJN;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902033; a=rsa-sha256;
	cv=pass;
	b=fXwVE5Lioz1XgwXL27pILxAqPglXwwSZUFXUhFUw3DpLkIdfOVu5aO4JEpwA4w+IHV27rr
	3YR3+mx6Y2GJKALbur1sJCLj+WdAShYV8/BxkKhY36UE59si/B95f0Z7+zPxFXPN3L94W3
	NtLwGD6+VetRalo2W5TFu/nsaP/cjhlpd4JYMzs7LwbbsXedCypbzgDLIZbcFO/uAJ3MEP
	i3krHVanQ8H3t3Ct+LHCa3uoVP2b+0nQOxG7aW02g5GP9+5yHqzx1c2Jr/NXaH3sV6Bq9p
	3iA6l6KT4SQEUNBqApDvgJ/yGT/ZRBh0rRpgwk7nWhtTAMCx6pop6WoGhLrDwQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SqmgqqrG7/ps47Kme0kM/zVLrlQfE0NHGJ7JdLMZjHs=; b=JHEXrT30S1irTl
	mAX3Gfw4NVQpoZRRkfOeRT1hvyPFa8oYK/mo5lbUkP/M//5xmaHungnpK2+/bKaI2eEdmfEBegFJm
	td4B7NWR2ySUtdz/XN9wpcjg/h1ex7BUvZRv82CIi6WF/GmLBR+yXabJqQIJNufBpVh79q3+pcn0y
	NKM8xiE7WneUTNTHnG1a+ZTrjQW9Y1GeoaRbrYK7uNHkVF3ToUlAcDvYwNGNS8LLZ1GHT+5tIUlFY
	fNi5k1vAcgT/24M5a4rAu32eyVNZ+5OZaFrTN5S2m5oM2UVrtQrY5wEMO9F+LKkJX6D9OgLSZ8D0s
	g/uVk9yDnkHFzHEfgtBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjUj-0Zce;
	Thu, 10 Dec 2026 11:26:05 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHh-0000000EjRO-2RZi
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:03 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 64710205C64;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SqmgqqrG7/ps47Kme0kM/zVLrlQfE0NHGJ7JdLMZjHs=;
	b=RwgMQGJNvCWCyBZXGFB6mO/gylxJ2bR70utClWEV/Qq6igj3Mp5imXzMlMaVxM5D7DdFO1
	vWtVe4BWp2IoErrF3/T4psOErC1ZmygCMh6qW06uVN3966jenSt9R4djMNavl2OiZMuSpc
	k+afmw1uwFOWShyuuTql6hV9quBXPPcotX3p2vw6//3oMtAuhSOr14PUumyI/REgTkPe/C
	FDC+nz7pV5bXey8PTx6BHFBYFdIt0H4eKvsyLs823jZMiKelvTzk5wE2bGyyRag/9b53Tt
	UPBwlINTz41JhqzTjXjG1/ABnCrAF5tHg9Ze3ln25o5EP5g+SQBO4PRhPSltIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SqmgqqrG7/ps47Kme0kM/zVLrlQfE0NHGJ7JdLMZjHs=;
	b=Cc41hlHZSEp0LbJtqAVlCD1g1PRs32xB/rcqCQBJdzSGLHvyIUYP0r9A5t7GoOSbFxMadk
	cSKmdfbBvOIkprtuM4aUDwYwO3suyjleptnSVtmtZI5Y4jEY4c7nWNKvKj+O0fYXV53ase
	vaf6W1/ucN9jcYjtA5veyNykrTgUtKzwd8JXLSG1z7IbYx1K/fFt+RCbmZ7Y/463UDLGt1
	D+af5gR1EKYoIwSzbbqNXdlrft66fnj0c0wgk1qWFlXYF0xoj7ESTZ7SjbifqvByxJdXkm
	xjsuNi1tqUtH6Wiw7zI4qDe3thmmi9czlQRi1/HTVqQ9CbWO+klxw2durCJe2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=FjbdjqdIbz5RH20TcHPNDS8Ls0PQ42Ju+qu8jXiIqFWgzE1recdBhbX6fBSSNE4uoXXS0k
	AHRwiYpqig2071Y3oybRBVmQ6Y5DVXhDDGse6YuvFHYOT5VcPj/DOhrGMRZ+/8Ldq/MEGp
	JpBaE55Zg0knlrWaMn9XuFPYV7nEthnpohVPbHEO0cen55Xm4jQxPLR/zTO13TRR8x3D2Y
	qHbCjrF0Sc2Hls25cOJbUeQ6AptIr2CH+Ea4W0Gab7NbXwCCwJorz68ZiOPcqsvKwWFxJA
	tQKF7Co0y2GSmNl/eALM7E6ZdsveAwtBlWVT48NsUd49IvOJXYgCiCvFEg3h9g==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:22 +0100
Subject: [PATCH 02/12] ARM: socfpga: debug_ll: take the UART address from
 the registers of the SoC
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-2-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1881;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=Qt+oRo3Qlp957QkPXBT85h/vfMIU/R6oIuw9zebdCPs=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUjzPDLLPWH9YeS418bh9iiYpY9UBZzH+ni+fv/kUrp
 m1/3eDcUcrCIMbFICumyKKysIJP1OODZ+Q0ES6YOaxMYEO4OAVgInd/MDIsZq2p77sgvaHMXWPZ
 3kYnpTf/I8W5jNYkN623rnd9cuAuw2+W1Busf1U/LO8I3/X1Xmz87NppNxkcd9pa+5tbRsuYlvA
 DAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032601_784838_D080339B 
X-CRM114-Status: UNSURE (   9.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Since commit 729315bd487b ("arm: socfpga: get rid of UART
   address for low-level debug"), debug_ll takes the address of the UART from
    <mach/socfpga/soc64-regs.h> on all SoCFPGAs. For the Cyclone5 and t [...]
    
 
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
X-Rspamd-Queue-Id: 4B5C8205C25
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
X-Stat-Signature: icc8x5jxdydhe5cp74647m9ui91xkzks

Since commit 729315bd487b ("arm: socfpga: get rid of UART address for
low-level debug"), debug_ll takes the address of the UART from
<mach/socfpga/soc64-regs.h> on all SoCFPGAs. For the Cyclone5 and the
Arria10, that is the branch for the 64 bit SoCs other than the Agilex5.
Its UART0 at 0xffc02000 matches both, its UART1 at 0xffc02100 only the
Arria10: on the Cyclone5, UART1 is at 0xffc03000, and
CONFIG_DEBUG_SOCFPGA_UART_PORT=1 wrote to nowhere.

Take the address from the header of the enabled SoC, cyclone5-regs.h,
arria10-regs.h or soc64-regs.h.

Fixes: 729315bd487b ("arm: socfpga: get rid of UART address for low-level debug")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 include/mach/socfpga/debug_ll.h | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/include/mach/socfpga/debug_ll.h b/include/mach/socfpga/debug_ll.h
index f10e6910ff..9b9fc7032b 100644
--- a/include/mach/socfpga/debug_ll.h
+++ b/include/mach/socfpga/debug_ll.h
@@ -4,9 +4,22 @@
 #define   __MACH_SOCFPGA_DEBUG_LL_H__
 
 #include <io.h>
-#include <mach/socfpga/soc64-regs.h>
 
+/*
+ * The UARTs of the SoC, as CONFIG_DEBUG_SOCFPGA_UART_PORT picks one: with
+ * several SoCs enabled, the first of them, as the defaults of the port in
+ * Kconfig.
+ */
+#if defined(CONFIG_ARCH_SOCFPGA_CYCLONE5)
+#include <mach/socfpga/cyclone5-regs.h>
+#define __SOCFPGA_UART_BASE(num)	CYCLONE5_UART##num##_ADDRESS
+#elif defined(CONFIG_ARCH_SOCFPGA_ARRIA10)
+#include <mach/socfpga/arria10-regs.h>
+#define __SOCFPGA_UART_BASE(num)	ARRIA10_UART##num##_ADDR
+#else
+#include <mach/socfpga/soc64-regs.h>
 #define __SOCFPGA_UART_BASE(num)	SOCFPGA_UART##num##_ADDRESS
+#endif
 #define SOCFPGA_UART_BASE(num)		__SOCFPGA_UART_BASE(num)
 
 #ifdef CONFIG_DEBUG_SOCFPGA_UART

-- 
2.56.0



