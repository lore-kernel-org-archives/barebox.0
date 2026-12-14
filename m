Delivery-date: Mon, 14 Dec 2026 15:15:34 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6py-001udF-1D
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:15:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D48F020065B
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:15:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2aEA7ylD;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="P8R/lSHS";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797257734;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=FQ3Y1Y5Yo0a3ChK/9im+GoJNS1EBJT+y1z+lBKiDMk4=;
	b=bkSle811rMGMnObPprkvsnFmLAl/WEhFDOCD0ZVi0VLKPunIZNrVrEL1P1h0iqb1oZYfx4
	q+1kJQlL/EX050GRr10YjCF+HDmZjNcxPjxsHDvftytFvql6dbPvkT5VDmX6trRY6tjxUQ
	/fOmcq2DPfbaeKOnJWTP5o8R2NcfP5rKFnw9SKMvjmZdlO7CIMIu/h8RCshR3cW4/bRxex
	qNG73hYVy4Y1xUcV1Ckkhboxi60hdq+YUd87CSenF4o9YtGlqXCpuSdfqzWMCA6wx4zRdB
	t5ZHWzm3ooa2eyTpqCCJ2OK5uPGpnhPvkv9w7cvLnMqtPPHRuPtSqo7T/lBjLw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2aEA7ylD;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="P8R/lSHS";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797257734; a=rsa-sha256;
	cv=none;
	b=QHbNdjX9Be6TiBwqC3rbr1H/oFn5VHLVbX26RDhB+sU0H0AGjHhzoPQ9nw72qN1bvcaTzv
	YfiUDy2woTDSoTg/klLklzU/SQWZvjq0oF3ZlZgSxc9XGwXR8syk0ch9yXpca/PP06jBwz
	9GAA+f83lPK7QiSgt7vnxCOII0rfEdn0uZgqCv+qii105iAJFtABYU9/XEShMF/o/SyD2V
	yR2MrmwQcEpv//5FXO/b0nErhATVOUYhQkXm7xChXH6eYBF/qLk9fdF4rUhQyYInN8PL9n
	ShZxuYGwpJNnWC4+XCj7X5JMutehBLbnRC96tAeToydQ3kKosaOZH/54tBjchg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FQ3Y1Y5Yo0a3ChK/9im+GoJNS1EBJT+y1z+lBKiDMk4=; b=2aEA7ylDlfEUn3AlNLgDxeAk5L
	I1FGFX4aZsOZ24k+Gg+lNPsVuzDSKvZe4Sv3P6zbhx/X88W9qwjEjnQPzYvaGbc3i7Wg8prToX6+8
	/0jYkS/9arcLV1JqmaF1K6n724On5i9Qrjs2WNYVQVgxKmaW7RegpfLoaJXabajNZuUXjoAwgLfYP
	UNHZB5UC01mUseOn2sKetOcyXMaxWWxqOI0V7lBQmCczbWnpkjh5YFRmOytcLpygQuYYgKL5n4T1V
	2Rsn/1MZ92eRU4pBYzMGR+rrTXpTmgxPnV8ZoHBw54emmU5PO4M+l35J7jK0r3xJZpVR/fptIJkP/
	ATB5R1aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6op-00000007n6M-2Or2;
	Mon, 14 Dec 2026 14:14:23 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6om-00000007n5W-0vEe
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:14:21 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so41560055e9.1
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257658; x=1797862458; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FQ3Y1Y5Yo0a3ChK/9im+GoJNS1EBJT+y1z+lBKiDMk4=;
        b=P8R/lSHSTjA7cCxWnEq+HG7G2dJy/rOU9K4D0+WWtpL3clzu8drvzPj0p5baLjEY2s
         WO9MkWc8mqnzvgtulvvKNexeV6BCMmtlL/eNxJH2GdKAzR3dblgMcZ/+mRQWl2D3MKFz
         VP3fw/B+hrjQMMYY8WGC6HrvQeWPig0CAcPCrf6t+r4cnPX80oSxh+DhJuAVBJ1m3sEg
         1m1NkzfRXovGiRGzh05Eked/Aux50jgj5rAoMHUwSiN7ouqSLVZ60ODBV6EZqw79VA10
         emoXVi/CVbrPc2SL5LNWjfECXvSlxma33veD9LxNlPaGy23o9GfstFITZ7Vs5v8cvkeC
         GRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257658; x=1797862458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQ3Y1Y5Yo0a3ChK/9im+GoJNS1EBJT+y1z+lBKiDMk4=;
        b=qIHrca8Ik6Rh7OWa0caJDzNFyCA7VWdO2s9rZrb0/RWS5QN6BKOiEDAFWZT2dVdNVs
         jN2b94MRNZtB7jM1qeE/VMoqwD8zLOBJGcWYX/Rhcbrlp5Oy22fVs79h60NfXLzrBQVv
         wMFR73Uv3TdmHyyueNmrGQUdWyOrhXcS+WmEuTKrQR14QZbeiLMQ41ReHMYLV33pzhRe
         KAn8w3jKiIuecO/AcHVeA1hs+3grlBXhfRq2HcM07hkOVOlJ6/fMxh3OCAZ8281+2goj
         9M8FztHdKdBf2eG6U5K40n7SJf7Lcv8qx0+rNnYzLJ8bu1TWO/vrI8fPQY2eZRWLOaLm
         0ZZQ==
X-Gm-Message-State: APuU4Z8uzsY0JxO2rJLs/dozBeszgftI+Af2fNAoUVFM1QzfhpjC+79y
	fU6D/efdPsWYdB8VjNIMZqCLN0XWHxZLIjkaALtFCyBoajuQQZY8LaNI1Ob7qEIiOkc=
X-Gm-Gg: AZFdTZcFc3YCFkuWFexUG5GlxbRCuvAHNVOZvDaBrREbDn/to9jJMFw+X0vkXBrH1tU
	NQRx7/+LmUQO9DeuU2JNIx5+BTLZKj6+TaaH7LMXWy/Tfs9BRdx0YAGSWttcur4TNRYfW879xtp
	v8z4rEAstUtXTkbMJSxTDKDb6a/KROGICUHMXii0M/yjJ07+RJ1s9tufiTVTAkw0ovrtKidtpTA
	hm2UvYV3rwYfkqoOUhgSCyxwstwop+lqkC1SDykMaMUbJESDSSmznUB2mQ3vmkK0uWMgN1cxIk8
	6rXxl3iDn0+uLO4JjPu10hFNBVK149LwqH9QrfRtnQCSQC9oOXqUopbI2X/hRvooOA2IF3RmQkX
	vttOXbt7j2t/8b2B0OPC5lk9E/sJMYtarv8I8GngiQqFdfwuZ6GGTNKT4wO9IttKaYuHgohejcG
	biqV+YVvSJHkahmcHCtNaaKKtRnLqt48BH1mh1hDM79UigcQSpQOPnaRqWvLKIstHSDD0wkllPl
	lZMqBEe0F8VtE/MQYdm0i1UvmBJeOpqJeSQePwdb1aKF14jiObtfr0nV1sr4qF2UsHSNjTVRyR7
	UshAGLI6JZtOlmOsPbdrG3dDpX2B8jQTpJSL+/kHTtTRTWSPRos0pY7Q1pLV89687mC3Pg==
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr109168645e9.11.1797257658142;
        Mon, 14 Dec 2026 06:14:18 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm1364975e9.6.2026.12.14.06.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:14:17 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/2] phy: sort the Kconfig and Makefile entries
Date: Mon, 14 Dec 2026 17:14:06 +0300
Message-ID: <20261214141407.395514-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061420_272041_1A7F94D4 
X-CRM114-Status: GOOD (  13.06  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The symbol order in drivers/phy/Kconfig does not match the
    one used everywhere else: GENERIC_PHY_MIPI_DPHY and USB_NOP_XCEIV come before
    PHY_STM32_USBPHYC, and two source lines sit in the middle of th [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32f listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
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
X-Rspamd-Queue-Id: D48F020065B
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32f:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ntnb781n9z7rxr47opg1jyufhf53p5mk

The symbol order in drivers/phy/Kconfig does not match the one used
everywhere else: GENERIC_PHY_MIPI_DPHY and USB_NOP_XCEIV come before
PHY_STM32_USBPHYC, and two source lines sit in the middle of the file.

Sort the symbols alphabetically and move the sources to the end, which is
how the other subsystem Kconfig files are organised. Do the same for the
Makefile, ordering by object name as the generic PHY support in Linux
does, and align the rockchip entries while there.

No functional change: rockchip_v8_defconfig produces a byte-identical
.config and image before and after, and imx_v7, imx_v8 and stm32mp still
build.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/phy/Kconfig           | 20 ++++++++++----------
 drivers/phy/Makefile          |  4 ++--
 drivers/phy/rockchip/Makefile | 10 +++++-----
 3 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/phy/Kconfig b/drivers/phy/Kconfig
index 6b33648088..cc46a9bfa9 100644
--- a/drivers/phy/Kconfig
+++ b/drivers/phy/Kconfig
@@ -24,16 +24,6 @@ config GENERIC_PHY_MIPI_DPHY
 	  Provides a number of helpers a core functions for MIPI D-PHY
 	  drivers to us.
 
-config USB_NOP_XCEIV
-	bool "Generic USB nop phy"
-	help
-	  This driver is to be used by all the usb transceiver which are either
-	  built-in with usb ip or which are autonomous and doesn't require any
-	  phy programming such as ISP1x04 etc.
-
-source "drivers/phy/freescale/Kconfig"
-source "drivers/phy/rockchip/Kconfig"
-
 config PHY_STM32_USBPHYC
 	tristate "STM32 USB HS PHY Controller"
 	depends on ARCH_STM32MP || COMPILE_TEST
@@ -48,4 +38,14 @@ config PHY_STM32_USBPHYC
 	  between an HS USB OTG controller and an HS USB Host controller,
 	  selected by a USB switch.
 
+config USB_NOP_XCEIV
+	bool "Generic USB nop phy"
+	help
+	  This driver is to be used by all the usb transceiver which are either
+	  built-in with usb ip or which are autonomous and doesn't require any
+	  phy programming such as ISP1x04 etc.
+
+source "drivers/phy/freescale/Kconfig"
+source "drivers/phy/rockchip/Kconfig"
+
 endif
diff --git a/drivers/phy/Makefile b/drivers/phy/Makefile
index 0f903c28f4..1748cbda9b 100644
--- a/drivers/phy/Makefile
+++ b/drivers/phy/Makefile
@@ -4,8 +4,8 @@
 #
 
 obj-$(CONFIG_GENERIC_PHY)		+= phy-core.o
+obj-$(CONFIG_GENERIC_PHY_MIPI_DPHY)	+= phy-core-mipi-dphy.o
+obj-$(CONFIG_PHY_STM32_USBPHYC)		+= phy-stm32-usbphyc.o
 obj-$(CONFIG_USB_NOP_XCEIV)		+= usb-nop-xceiv.o
 obj-y					+= freescale/
-obj-$(CONFIG_PHY_STM32_USBPHYC) 	+= phy-stm32-usbphyc.o
 obj-y					+= rockchip/
-obj-$(CONFIG_GENERIC_PHY_MIPI_DPHY)	+= phy-core-mipi-dphy.o
diff --git a/drivers/phy/rockchip/Makefile b/drivers/phy/rockchip/Makefile
index 4a2173fd69..4514d12ff5 100644
--- a/drivers/phy/rockchip/Makefile
+++ b/drivers/phy/rockchip/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
-obj-$(CONFIG_PHY_ROCKCHIP_INNO_DSIDPHY)	+= phy-rockchip-inno-dsidphy.o
-obj-$(CONFIG_PHY_ROCKCHIP_INNO_USB2) += phy-rockchip-inno-usb2.o
-obj-$(CONFIG_PHY_ROCKCHIP_NANENG_COMBO_PHY) += phy-rockchip-naneng-combphy.o
-obj-$(CONFIG_PHY_ROCKCHIP_SNPS_PCIE3) += phy-rockchip-snps-pcie3.o
-obj-$(CONFIG_PHY_ROCKCHIP_USBDP) += phy-rockchip-usbdp.o
+obj-$(CONFIG_PHY_ROCKCHIP_INNO_DSIDPHY)		+= phy-rockchip-inno-dsidphy.o
+obj-$(CONFIG_PHY_ROCKCHIP_INNO_USB2)		+= phy-rockchip-inno-usb2.o
+obj-$(CONFIG_PHY_ROCKCHIP_NANENG_COMBO_PHY)	+= phy-rockchip-naneng-combphy.o
+obj-$(CONFIG_PHY_ROCKCHIP_SNPS_PCIE3)		+= phy-rockchip-snps-pcie3.o
+obj-$(CONFIG_PHY_ROCKCHIP_USBDP)		+= phy-rockchip-usbdp.o
-- 
2.56.1



