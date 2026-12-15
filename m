Delivery-date: Tue, 15 Dec 2026 16:32:17 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdUVl-002G11-12
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 16:32:17 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AC5ED205A9A
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 16:32:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="qM7MK/Ra";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wZhisy9C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797348733;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=iqLDOyHgwJhM4kuD+kak9dk9ZoQsyVl/YfqXHlCEiDU=;
	b=LNTP6xuoiiAdxhccZjgq9gTBH1l4H2OoNhuNSIPNrY/Kvaw2Z/15rKQmLFPC25XH8gkjLn
	02JUIyf52XWkYNAi6et9irR0R0hSAGNjcLhcP1lck23JwcWerrHcf2R2GidTbqcFn/0LJD
	n/FxVcPjrL3WD69ZQImC9vrfyT9X1fbqe50Ju9daPBn5SQc6MLlihftbaKTL0iWwoDoL7x
	7zX5pa1JvzxkNIwyIYQmnxaTjrnQLFG88DFxwvAbL1E265lVw1T66BMwdYXSWixmbVCVMD
	D/RX5RJOPM+bWFm/DDr8uIXBvCnPYv9S8iiaQfuiHc3gJhLh8+pPcLNjG9uU0A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="qM7MK/Ra";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wZhisy9C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797348733; a=rsa-sha256;
	cv=none;
	b=b9uqMDxddtPsJ9uWLxz7355sG2MHCnZVZkdkb9UbbEgQ34QSUZ/TJHvqZmxARxMujRgJg/
	uPi1//rAwL436IgRE4m+sf0qQOvTeOwiG6rj/HcwgT+6POKR5550Da7GVdHXVep4WVxumw
	TFOBrcdX3XqqCFlROLTrEU2ZuuuEI8NCkhDLVfzkP9i3pBOPn/HBHepdmbOXEbHn1t308+
	WjJKNwAs/2w+/B370pqL/1XQLs8oE1oArYlT9H01K4ZwGcm/0LFpSAe4ZhLhd0V3oVuH2M
	4n0CedNkTAanZUgZlS4DTw/5uH2pjfVo5obZSe6SfLoAJ4lOYUdX2sKmtnHjCg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iqLDOyHgwJhM4kuD+kak9dk9ZoQsyVl/YfqXHlCEiDU=; b=qM7MK/Ra2nKvnC
	WtimtFKq/Hqwsy/g2xLx3ok8JaXKg+94GRObKMPWLvAz0caRfFqf2yEfabxF0l4eiTVW8DKsVikSV
	UJYV+qMm/UX7rGhIB5wZ7ltCwNUlH1AhEnGDNgw88kwaWgFU3rzHQmbfEyGCOv6Ty+ZDH98bFACC5
	RI4+VFJBuWpLU1/k2aYnuN3m/2uh0ga3OAEZZ1WuAE81U6flbtO3X0LnKQ/z9VV9feH4L6lt34RJ3
	wxaeC/108lO//Ch4wFCkzCsTCADmI3sPNNjaSZlf3OYRRYDSWcSp6a1KRkyCLwarrS4de7V5GCktM
	pj0zM38CE+6v8vSb6NQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEz-0000000Ampe-2gAz;
	Tue, 15 Dec 2026 14:10:53 +0000
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEv-0000000AmiZ-1Ppe
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:51 +0000
Received: by mail-lj1-x231.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so8172661fa.0
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343847; x=1797948647; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqLDOyHgwJhM4kuD+kak9dk9ZoQsyVl/YfqXHlCEiDU=;
        b=wZhisy9CBjClPfHASnZQpO9JZdE6DGvtsSPworc9y4GDwl7+Qzk6SCzMXljOO7qlyL
         fwdKWXbjUtyuik5/aGRTfO8ZKcAabbSDrb9leain3JmhrAgACGZE1oeFcaINtiFDlOxK
         ZRAN3DCDDZ5ZtAEhp5AmgHZPYjnWwE3egr7RhX8dFYK7UYJy09caGGoNAXCCw9/21N0L
         X908aYphidirXxmkz7AkUtyh/q+dVC465g5Ug3A7cW2Br3MVj9lUWeuLgaXH9EEvv692
         jTbaep0MmiLoGePNL+sHrcArSclaFivWN703j+Tn4isWToCrs7upjrzfyTPeTPDY/V3Y
         ktxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343847; x=1797948647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqLDOyHgwJhM4kuD+kak9dk9ZoQsyVl/YfqXHlCEiDU=;
        b=CfX4x7w78yi2cUMonky4jEzzcW4L6JQA8uaS1Ldmk5WU1lwh3FKw1dgHBb/GQIoCtx
         jO74Px+kPaeY0m4VKsUGg+syCmgJGWr7++6Osb1hGA+EYou6Aqu/yAixuZgbiDUv0n12
         s2ACHX/o5rvCfK6lC2rGazO3UEuaEk/rpT5WnFwi39BNh5l7faE8WzTQKFbK1C4z4VEj
         v37IPH1SQN3HcfORLcDVf3j4/4JEFcctd+phvUF0DIU2ys4/ES+UZ6sm2R2yYZ9+SDxw
         PKQMMXHIFWKf/4+14KTG9sbPMFqa+aF+xcKodVgBPEDrkwcrHFLYry8C1fPXWty/7XuA
         AIxg==
X-Gm-Message-State: AB4q+uGrgsjVlQjGxMDLOCxSetl/IsryFMoD96AJFo14OQXUTU6407jH
	LffOrQ3BAsDSHhpmtYziNI/lPzkcAGj+ack/xmfxEKGPKaeewk89uH/g//MjKQxP
X-Gm-Gg: AZFdTZeyvEBUtNiD8aRT9hBKRmMC+P+c+dJtM1WblmEEm2IcJayJRmAerq2ZLpEa1/Z
	FhCjNDvJtfHOSpNRQ5Y+dkOegoIkb8f+ntrHG0lOE4e/J7I6hgO68FQa7OM9XzSysTjVOxVUgi3
	8hHOnto+n0IBZ6/RLaiWu6/s31q7XhkSGkUJ5vNhiac9OIGGN59Lzfj8ZlKB+bUspz3HirlYdbJ
	JPk+dV7pDwnVJeootDhAuXdCnGy/I7ZJhFo7/8BWmGzUBv6lljVLhSP5iGI5lbEiD5lJkjDEmmG
	1nxc32ja6L1xK/j8sfFMC6U9deyjQXkYLHo21lT8ATVWhf83QVPcCCrLkB/MbPFsjwWzR93eEq2
	nLfZNkjrLpy7n63L7z6xAUi8L0VP1sPsII6aVQKsjZam52ioI0bg8uRW0cjC3EnQqFsUGt47ndw
	oPpO4bQ8paxZEDF7ZMwn430O9rH4UhlMJOeJjgDy9wXkBo/rOR8PKVVYWc7Z/bjcI0q9UNIxdx1
	q1/Ak0LrhQbbDdlxjSkRSye+TXP9SsEx4vwy96BUwracew2LOAtiY97Ivztc+5rKkYUGlSYCla+
	FB+2zQJQxKbs6uKsbBKaiV5Oi5D0Xzzo09HJgIpj4NfblJgRun4qv0aOeg/gmBpWID1QEvL6yr/
	ObOFidXWjXV6PLZ3NAOith1fuwsHPfZauQeP3
X-Received: by 2002:a05:651c:198a:b0:3a6:7094:b41d with SMTP id 38308e7fff4ca-3b4c1f9416dmr26824951fa.10.1797343845966;
        Tue, 15 Dec 2026 06:10:45 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:45 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 04/17] ARM: uemd: remove the UEMD clock source driver
Date: Tue, 15 Dec 2026 17:10:23 +0300
Message-ID: <20261215141036.2225194-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061049_407649_F84D8D5E 
X-CRM114-Status: GOOD (  16.94  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The UEMD architecture is gone since a2993bc65e ("ARM: remove
    uemd architecure"), but its timer driver is still in the tree. It is only
    selectable through the no longer existing ARCH_UEMD symbol, the m [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:231 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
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
X-Rspamd-Queue-Id: AC5ED205A9A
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::231:received];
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
X-Stat-Signature: bwjrg5x1q4ss5c7upk8k8dqhya7x4ngk

The UEMD architecture is gone since a2993bc65e ("ARM: remove uemd
architecure"), but its timer driver is still in the tree. It is only
selectable through the no longer existing ARCH_UEMD symbol, the
module,uemd-timer compatible appears in no device tree, and the
driver cannot be reached otherwise.

Remove the driver together with its Kconfig and Makefile entries.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clocksource/Kconfig  |   4 --
 drivers/clocksource/Makefile |   1 -
 drivers/clocksource/uemd.c   | 119 -----------------------------------
 3 files changed, 124 deletions(-)
 delete mode 100644 drivers/clocksource/uemd.c

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index e16eeb4d51..eddd1776c0 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -52,10 +52,6 @@ config CLOCKSOURCE_ORION
 	bool "ORION clock source" if COMPILE_TEST
 	depends on ARCH_MVEBU || COMPILE_TEST
 
-config CLOCKSOURCE_UEMD
-	bool "UEMD clock source" if COMPILE_TEST
-	depends on ARCH_UEMD || COMPILE_TEST
-
 config CLOCKSOURCE_ROCKCHIP
 	bool
 	depends on ARCH_ROCKCHIP
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index dd6d8f9a47..a4d47c3971 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -7,7 +7,6 @@ obj-$(CONFIG_CLOCKSOURCE_EFI) += efi.o
 obj-$(CONFIG_CLOCKSOURCE_EFI_X86) += efi_x86.o
 obj-$(CONFIG_CLOCKSOURCE_MVEBU)   += mvebu.o
 obj-$(CONFIG_CLOCKSOURCE_ORION)   += orion.o
-obj-$(CONFIG_CLOCKSOURCE_UEMD)    += uemd.o
 obj-$(CONFIG_CLOCKSOURCE_ROCKCHIP)+= rk_timer.o
 obj-$(CONFIG_CLOCKSOURCE_ATMEL_PIT) += timer-atmel-pit.o
 obj-pbl-$(CONFIG_CLOCKSOURCE_ARM_ARCHITECTED_TIMER) += arm_architected_timer.o
diff --git a/drivers/clocksource/uemd.c b/drivers/clocksource/uemd.c
deleted file mode 100644
index 283fb6d4aa..0000000000
--- a/drivers/clocksource/uemd.c
+++ /dev/null
@@ -1,119 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2014 Antony Pavlov <antonynpavlov@gmail.com>
- *
- * Based on
- * https://github.com/RC-MODULE/linux-3.10.x/tree/k1879-3.10.28/arch/arm/mach-uemd/clocksource.c
- * (C) 2011 RC Module, Sergey Mironov <ierton@gmail.com>
- *
- * This file is part of barebox.
- */
-
-#include <common.h>
-#include <io.h>
-#include <init.h>
-#include <linux/bitops.h>
-#include <linux/clk.h>
-#include <linux/err.h>
-#include <clock.h>
-
-#define TIMER_LOAD		0x00
-#define TIMER_VALUE		0x04
-#define TIMER_CONTROL		0x08
-
-#define TIMER_CTRL_ENABLE	BIT(7)
-
-/*
- * TIMER_CONTROL_PERIODIC:
- * The counter generates an interrupt at a constant interval,
- * reloading the original value after wrapping past zero.
- */
-#define TIMER_CTRL_PERIODIC	BIT(6)
-
-/* interrupt enable */
-#define TIMER_CTRL_IE		BIT(5)
-
-/* Prescalers */
-#define TIMER_CTRL_P1		(0 << 2)
-#define TIMER_CTRL_P16		(1 << 2)
-#define TIMER_CTRL_P256		(2 << 2)
-
-/* Counter register size is 32 Bit long */
-#define TIMER_CTRL_32BIT	BIT(1)
-
-static void __iomem *timer_base;
-
-static uint64_t uemd_timer_cs_read(void)
-{
-	/* Down counter! */
-	return ~__raw_readl(timer_base + TIMER_VALUE);
-}
-
-static struct clocksource uemd_cs = {
-	.read = uemd_timer_cs_read,
-	.mask = CLOCKSOURCE_MASK(32),
-	.priority = 60,
-};
-
-static int uemd_timer_probe(struct device *dev)
-{
-	struct resource *iores;
-	int mode;
-	struct clk *timer_clk;
-
-	/* use only one timer */
-	if (timer_base)
-		return -EBUSY;
-
-	iores = dev_request_mem_resource(dev, 0);
-	if (IS_ERR(iores)) {
-		dev_err(dev, "could not get memory region\n");
-		return PTR_ERR(iores);
-	}
-	timer_base = IOMEM(iores->start);
-
-	timer_clk = clk_get(dev, NULL);
-	if (IS_ERR(timer_clk)) {
-		int ret = PTR_ERR(timer_clk);
-		dev_err(dev, "clock not found: %d\n", ret);
-		return ret;
-	}
-
-	/* Stop timer */
-	__raw_writel(0, timer_base + TIMER_CONTROL);
-
-	/* Setup */
-	__raw_writel(0xffffffff, timer_base + TIMER_LOAD);
-	__raw_writel(0xffffffff, timer_base + TIMER_VALUE);
-
-	mode =	TIMER_CTRL_32BIT	|
-		TIMER_CTRL_PERIODIC	|
-		TIMER_CTRL_P1;
-	__raw_writel(mode, timer_base + TIMER_CONTROL);
-
-	/* Fire it up! */
-	mode |= TIMER_CTRL_ENABLE;
-	__raw_writel(mode, timer_base + TIMER_CONTROL);
-
-	clocks_calc_mult_shift(&uemd_cs.mult, &uemd_cs.shift,
-		clk_get_rate(timer_clk), NSEC_PER_SEC, 10);
-
-	return init_clock(&uemd_cs);
-}
-
-static __maybe_unused struct of_device_id uemd_timer_dt_ids[] = {
-	{
-		.compatible = "module,uemd-timer",
-	}, {
-		/* sentinel */
-	}
-};
-MODULE_DEVICE_TABLE(of, uemd_timer_dt_ids);
-
-static struct driver uemd_timer_driver = {
-	.probe	= uemd_timer_probe,
-	.name	= "uemd-timer",
-	.of_compatible = DRV_OF_COMPAT(uemd_timer_dt_ids),
-};
-
-coredevice_platform_driver(uemd_timer_driver);


