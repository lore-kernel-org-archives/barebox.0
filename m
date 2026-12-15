Delivery-date: Tue, 15 Dec 2026 15:13:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHz-002Eze-04
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 81DE0205C73
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Ywm/gYYM";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XlEcObiQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344038;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Ic1iTmwa7Ueakz+jsU7eGaOtV5qaolUXWr7SLKtZ4G0=;
	b=OxcglkaNxFxQFpcnkrQ0BPr7XWCjE5Tn3Gp5GORdssXHurlBY9qEOts22as3nqzAlTDEG+
	qIfHcVQEuxCAbc2bw0YRkQ92sFi7uEGV7RWWOgwHbtvJ6xM5PpgFNspD95E/l945fptEKn
	b/xshvgFeDvMK988H9bv68megxyQ0O3rb0W6LKNlMIxgYFJrUu4tI3FJO8ex2zagGXBpUy
	iX5Tdc/nDzF1oKRQaVLdTAVmNJASUKA5aeSvLRjZZu3RpqOrpTxkHzsWJsjgqh0sMdi0iD
	9ulbp6Zm+jDTyXMqdB8VBiO45PqsgkJlfqq5sgtohQizPSRRqOic8FMh3gOJTg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Ywm/gYYM";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XlEcObiQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344038; a=rsa-sha256;
	cv=none;
	b=fLKKafOUVJbHBb1ZUfBtqKelzcmXVnXZmOZzzzdkGwltwDUrPWnVsK9+mqnpU9KHSdmVFV
	+38q0hZaoL9M0tYzdZYK+Tn2oe8u2B/w/UOT/6BtqSF+2l1CKpVxarboom77W6qC989A5B
	LQ5QLg0C6pB292wSzs/RM7KU3q5wLQeCtgaH964k2cEkO4ra5D+JmjhZ4ZY5lJklfALoLh
	yrYt+IYPL0xh7kUsQhpDgsYCikQv4StDx1+jZKqdhRLvq4W/VhatxIygtObqznNkSL8RRN
	6ZC2X65+N32TGa4//ue4zDqJUjfdCcznNOye4+A5CT2TYDV1DsAMiTpJFKyvGw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ic1iTmwa7Ueakz+jsU7eGaOtV5qaolUXWr7SLKtZ4G0=; b=Ywm/gYYMID5HAm
	CYJtofIc17LLlu/ezq00zlssoHitY07D0z+dOHuWc5DRSEqISpD6XMZpBM5RaD5b2lScs82RyOiBK
	aBlahP/tHPpQGRinME0oyVC7aFzQEGoqUWJiLa++eFwQcvEJr5J3dV7Hs+HQA5gBkaos7Fq5OAkke
	eQktKJvSrYEWu6FujvF7XTqNip6O8LnITxet6HMqMSZyMUSN4eedQ0nuuCN30v1/l4Oz538n1wn1j
	1mT/Mg85JP448IHi/4rZmmy+gcfKv1ruifYgPSXZ5oXT0Ib7xM9GAkq+FXWUmogICLxaXbIkTkVOJ
	ow2DW/1XkWuvOi19B+KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEx-0000000AmmX-0xAA;
	Tue, 15 Dec 2026 14:10:51 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEt-0000000Amhg-234l
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:49 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so6696001fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343845; x=1797948645; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ic1iTmwa7Ueakz+jsU7eGaOtV5qaolUXWr7SLKtZ4G0=;
        b=XlEcObiQXEnZodOWUZbQDAwNLXr7g6MRxtpecJWif5kk6P9RkkzqygvN497Z7mIuzD
         6mvWUozL/XYfm4NEli8napifKYfInmpVcaZPwTC1XSQU6EKZDkqt+cX0FRRzGvuH1Bmh
         ndThq4J3PYv1su5AFh+uzyhWEkB8wWN/6CVN++6eKQ+BlCbrO5dJFqSFb1oKiNwfvF6U
         vIFX8+J23d7e337oNU7Ggx071mfUJOU3EWCXmttBsqbhs1hVG4zHmavgB0UW8v8dt8ex
         71FMIPgjaCSbLY/9pDc0HrXu6Lr1bz6jzf2pxnkuZraFtQ0vm8EeJFxecKtR9Mlr0EV7
         d8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343845; x=1797948645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ic1iTmwa7Ueakz+jsU7eGaOtV5qaolUXWr7SLKtZ4G0=;
        b=zchfFYGBhtLKJePkkZen/q4fTS+ss9mTzVHvNmucTAhrG14hYGSWTh5wL1Jb+nmxGo
         eqLAhUgw+0sMcH4s3oSKOg1A6hfnstUglMcyQ6N+CL2BhymLtQw2paiLEHo9Ku6GKKsj
         pyNK57gjoGV7Hk1B6kuhpdIBJIURisaq28nQhnoYQhIgcVNJ8GzynHcTWU+9zxkV5ZKO
         EV+Xw7bnc8CP6hSMxcV+Xb4qNq4eBdpnb3nfrGv0yWMyYmXJxoQ+xkBSV3XKf/KiPhsk
         kopZtn597mV20JEY4BpKQnAOUV+Qc9sT/39h3WoZ6yx6hQgBucMnTz4aLHD21R68WATR
         MDHQ==
X-Gm-Message-State: AB4q+uF6ciIAzbw9uV9+CIEUP0tJ++9Jsqx+MliongBR3qZsc49N/IZh
	HSMitRVq7f+xuuf/4dNzRN+CwtXOhXmGXg3E0/1qa9p3L9J64IcPhG5DLOTQ6mCb
X-Gm-Gg: AZFdTZckltN4/ShK1g8HAnpMHlLfb9+pUVY9ZrvqL4K0AGT++8DS8GnsulLre0a0kCl
	8CMl5GqAKu2p1I9N7b2yyV+cQ3XxKmBar/k7gRo1VZ0BSgQVObdk5NDIt59tqSNd8tyLtRwBQer
	xvgj2GjfL83t9RhFqwoP2CAPIyd9o5g5qLd1Gjwrxnepy6S2CultMIYcJpCaRXKGAfZMEhfi9pA
	PPPITMOjXPqph0oKfThnZw2ti+WSP83aFyl7BC59Q1OZAEBA0apVX4w+L2ULIz9a5BQuWlpe3zX
	VKx2NKraavjHuqMtFgtLCKjeXXx9/xCCcYVVkERUpXWTOLKqEBrjEbQKj4LqnOodlxYb2POLG7m
	l+e30yrHkP8zDW5jwQfe+XQ5C5H4EnEv+jSp4liUD7n/jNTqFZWmh6AhcSRQiGRoIMbK3XjrIpc
	/gsoDNDZ/sQ/5lyKpHVuOIt1LxOPweKTLLtC0Lsp1H6CMudrUvPKeoZgf7urtaUX+ZlFFtk9nH/
	YqkPbhTQgJSdVMha1EcyRwZkO64/wJdaANrzxzVBvuil3ylm+8soF/uA8j8tgJdVATdj0I7laBc
	NpvM2SwE3ZbDeeG2HnRo1syamXS7n02g+ZILXmFLUE3fr/0LVM2idE5EJWCf5yZ78D4mWnwrSx2
	r/d/ei1u47A1jX1s=
X-Received: by 2002:a2e:a917:0:b0:3a6:636b:63c5 with SMTP id 38308e7fff4ca-3b4c265f563mr24245071fa.16.1797343844952;
        Tue, 15 Dec 2026 06:10:44 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:44 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 03/17] ARM: nomadik: remove the remaining Nomadik support
Date: Tue, 15 Dec 2026 17:10:22 +0300
Message-ID: <20261215141036.2225194-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061047_710472_3A5DA785 
X-CRM114-Status: GOOD (  29.92  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Nomadik architecture is gone since bd8f649185 ("ARM: remove
    nomadik"), but the MTU clocksource and the NAND controller driver are still
    present. Both are unbuildable: nomadik_nand.c includes mach/ [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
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
                             [2a00:1450:4864:20:0:0:0:230 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Rspamd-Queue-Id: 81DE0205C73
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::230:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: tbho78cgmzc77ps8a7o5q3hkq3wju5bb

The Nomadik architecture is gone since bd8f649185 ("ARM: remove
nomadik"), but the MTU clocksource and the NAND controller driver are
still present. Both are unbuildable: nomadik_nand.c includes
mach/nomadik/nand.h and mach/nomadik/fsmc.h, which were deleted with the
architecture, and the NAND Kconfig entry depends on the no longer
existing ARCH_NOMADIK symbol.

There is no in-tree user for the MTU timer either, it has no device tree
compatible at all and is only reachable through the ARM || COMPILE_TEST
dependency.

Remove both drivers together with their Kconfig and Makefile entries.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clocksource/Kconfig         |   4 -
 drivers/clocksource/Makefile        |   1 -
 drivers/clocksource/nomadik.c       | 143 -----------------
 drivers/mtd/nand/raw/Kconfig        |   6 -
 drivers/mtd/nand/raw/Makefile       |   1 -
 drivers/mtd/nand/raw/nomadik_nand.c | 238 ----------------------------
 6 files changed, 393 deletions(-)
 delete mode 100644 drivers/clocksource/nomadik.c
 delete mode 100644 drivers/mtd/nand/raw/nomadik_nand.c

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index a86bb63516..e16eeb4d51 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -48,10 +48,6 @@ config CLOCKSOURCE_MVEBU
 	bool "MVEBU clock source" if COMPILE_TEST
 	depends on ARCH_MVEBU || COMPILE_TEST
 
-config CLOCKSOURCE_NOMADIK
-	bool "Nomadik clock source" if COMPILE_TEST
-	depends on ARM || COMPILE_TEST
-
 config CLOCKSOURCE_ORION
 	bool "ORION clock source" if COMPILE_TEST
 	depends on ARCH_MVEBU || COMPILE_TEST
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index af3deb6112..dd6d8f9a47 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -6,7 +6,6 @@ obj-$(CONFIG_CLOCKSOURCE_CLPS711X) += clps711x.o
 obj-$(CONFIG_CLOCKSOURCE_EFI) += efi.o
 obj-$(CONFIG_CLOCKSOURCE_EFI_X86) += efi_x86.o
 obj-$(CONFIG_CLOCKSOURCE_MVEBU)   += mvebu.o
-obj-$(CONFIG_CLOCKSOURCE_NOMADIK) += nomadik.o
 obj-$(CONFIG_CLOCKSOURCE_ORION)   += orion.o
 obj-$(CONFIG_CLOCKSOURCE_UEMD)    += uemd.o
 obj-$(CONFIG_CLOCKSOURCE_ROCKCHIP)+= rk_timer.o
diff --git a/drivers/clocksource/nomadik.c b/drivers/clocksource/nomadik.c
deleted file mode 100644
index cffe9cdd03..0000000000
--- a/drivers/clocksource/nomadik.c
+++ /dev/null
@@ -1,143 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * linux/arch/arm/mach-nomadik/timer.c
- *
- * Copyright (C) 2008 STMicroelectronics
- * Copyright (C) 2009 Alessandro Rubini, somewhat based on at91sam926x
- */
-#include <common.h>
-#include <clock.h>
-#include <io.h>
-#include <init.h>
-#include <driver.h>
-#include <errno.h>
-#include <linux/clk.h>
-#include <linux/err.h>
-
-/*
- * The MTU device hosts four different counters, with 4 set of
- * registers. These are register names.
- */
-
-#define MTU_IMSC	0x00	/* Interrupt mask set/clear */
-#define MTU_RIS		0x04	/* Raw interrupt status */
-#define MTU_MIS		0x08	/* Masked interrupt status */
-#define MTU_ICR		0x0C	/* Interrupt clear register */
-
-/* per-timer registers take 0..3 as argument */
-#define MTU_LR(x)	(0x10 + 0x10 * (x) + 0x00)	/* Load value */
-#define MTU_VAL(x)	(0x10 + 0x10 * (x) + 0x04)	/* Current value */
-#define MTU_CR(x)	(0x10 + 0x10 * (x) + 0x08)	/* Control reg */
-#define MTU_BGLR(x)	(0x10 + 0x10 * (x) + 0x0c)	/* At next overflow */
-
-/* bits for the control register */
-#define MTU_CRn_ENA		0x80
-#define MTU_CRn_PERIODIC	0x40	/* if 0 = free-running */
-#define MTU_CRn_PRESCALE_MASK	0x0c
-#define MTU_CRn_PRESCALE_1		0x00
-#define MTU_CRn_PRESCALE_16		0x04
-#define MTU_CRn_PRESCALE_256		0x08
-#define MTU_CRn_32BITS		0x02
-#define MTU_CRn_ONESHOT		0x01	/* if 0 = wraps reloading from BGLR*/
-
-/* Other registers are usual amba/primecell registers, currently not used */
-#define MTU_ITCR	0xff0
-#define MTU_ITOP	0xff4
-
-#define MTU_PERIPH_ID0	0xfe0
-#define MTU_PERIPH_ID1	0xfe4
-#define MTU_PERIPH_ID2	0xfe8
-#define MTU_PERIPH_ID3	0xfeC
-
-#define MTU_PCELL0	0xff0
-#define MTU_PCELL1	0xff4
-#define MTU_PCELL2	0xff8
-#define MTU_PCELL3	0xffC
-
-static __iomem void *mtu_base;
-static u32 clk_prescale;
-static u32 nmdk_cycle;		/* write-once */
-
-/*
- * clocksource: the MTU device is a decrementing counters, so we negate
- * the value being read.
- */
-static uint64_t nmdk_read_timer(void)
-{
-	return nmdk_cycle - readl(mtu_base + MTU_VAL(0));
-}
-
-static struct clocksource nmdk_clksrc = {
-	.read	= nmdk_read_timer,
-	.shift	= 20,
-	.mask	= CLOCKSOURCE_MASK(32),
-	.priority = 60,
-};
-
-static void nmdk_timer_reset(void)
-{
-	u32 cr;
-
-	/* Disable */
-	writel(0, mtu_base + MTU_CR(0)); /* off */
-
-	/* configure load and background-load, and fire it up */
-	writel(nmdk_cycle, mtu_base + MTU_LR(0));
-	writel(nmdk_cycle, mtu_base + MTU_BGLR(0));
-
-	cr = clk_prescale | MTU_CRn_32BITS;
-	writel(cr, mtu_base + MTU_CR(0));
-	writel(cr | MTU_CRn_ENA, mtu_base + MTU_CR(0));
-}
-
-static int nmdk_mtu_probe(struct device *dev)
-{
-	struct resource *iores;
-	static struct clk *mtu_clk;
-	u32 rate;
-	int ret;
-
-	mtu_clk = clk_get(dev, NULL);
-	if (IS_ERR(mtu_clk)) {
-		ret = PTR_ERR(mtu_clk);
-		dev_err(dev, "clock not found: %d\n", ret);
-		return ret;
-	}
-
-	ret = clk_enable(mtu_clk);
-	if (ret < 0) {
-		dev_err(dev, "clock failed to enable: %d\n", ret);
-		clk_put(mtu_clk);
-		return ret;
-	}
-
-	rate = clk_get_rate(mtu_clk);
-	if (rate > 32000000) {
-		rate /= 16;
-		clk_prescale = MTU_CRn_PRESCALE_16;
-	} else {
-		clk_prescale = MTU_CRn_PRESCALE_1;
-	}
-
-	nmdk_cycle = (rate + 1000 / 2) / 1000;
-
-	/* Save global pointer to mtu, used by functions above */
-	iores = dev_request_mem_resource(dev, 0);
-	if (IS_ERR(iores))
-		return PTR_ERR(iores);
-	mtu_base = IOMEM(iores->start);
-
-	/* Init the timer and register clocksource */
-	nmdk_timer_reset();
-
-	nmdk_clksrc.mult = clocksource_hz2mult(rate, nmdk_clksrc.shift);
-
-	return init_clock(&nmdk_clksrc);
-}
-
-static struct driver nmdk_mtu_driver = {
-	.name = "nomadik_mtu",
-	.probe = nmdk_mtu_probe,
-};
-
-coredevice_platform_driver(nmdk_mtu_driver);
diff --git a/drivers/mtd/nand/raw/Kconfig b/drivers/mtd/nand/raw/Kconfig
index b6c6e62731..0155b4c573 100644
--- a/drivers/mtd/nand/raw/Kconfig
+++ b/drivers/mtd/nand/raw/Kconfig
@@ -149,12 +149,6 @@ config MTD_NAND_ECC_SW_HAMMING_SMC
 	  Software ECC according to the Smart Media Specification.
 	  The original Linux implementation had byte 0 and 1 swapped.
 
-config MTD_NAND_NOMADIK
-	tristate "ST Nomadik 8815 NAND support"
-	depends on ARCH_NOMADIK
-	help
-	  Driver for the NAND flash controller on the Nomadik, with ECC.
-
 config MTD_NAND_DENALI
 	tristate "Support Denali NAND controller"
 	depends on HAS_DMA
diff --git a/drivers/mtd/nand/raw/Makefile b/drivers/mtd/nand/raw/Makefile
index 38c7cc809d..08057e48c7 100644
--- a/drivers/mtd/nand/raw/Makefile
+++ b/drivers/mtd/nand/raw/Makefile
@@ -9,7 +9,6 @@ obj-$(CONFIG_MTD_RAW_NAND)		+= nand_micron.o nand_samsung.o nand_toshiba.o
 obj-$(CONFIG_MTD_RAW_NAND)		+= nand_jedec.o
 obj-$(CONFIG_MTD_RAW_NAND)		+= nand_bbt.o
 
-obj-$(CONFIG_MTD_NAND_NOMADIK)		+= nomadik_nand.o
 obj-$(CONFIG_NAND_IMX)			+= mxc_nand.o
 obj-$(CONFIG_NAND_OMAP_GPMC)		+= nand_omap_gpmc.o nand_omap_bch_decoder.o
 obj-$(CONFIG_MTD_NAND_OMAP_ELM)		+= omap_elm.o
diff --git a/drivers/mtd/nand/raw/nomadik_nand.c b/drivers/mtd/nand/raw/nomadik_nand.c
deleted file mode 100644
index 1be3021e99..0000000000
--- a/drivers/mtd/nand/raw/nomadik_nand.c
+++ /dev/null
@@ -1,238 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  drivers/mtd/nand/nomadik_nand.c
- *
- *  Overview:
- *  	Driver for on-board NAND flash on Nomadik Platforms
- *
- * Copyright (C) 2007 STMicroelectronics Pvt. Ltd.
- * Author: Sachin Verma <sachin.verma@st.com>
- *
- * Copyright (C) 2009 Alessandro Rubini
- *
- */
-
-#include <common.h>
-#include <driver.h>
-#include <malloc.h>
-#include <init.h>
-
-#include <linux/err.h>
-#include <linux/types.h>
-#include <linux/mtd/mtd.h>
-#include <linux/mtd/nand.h>
-#include <linux/mtd/rawnand.h>
-
-#include <io.h>
-#include <mach/nomadik/nand.h>
-#include <mach/nomadik/fsmc.h>
-
-#include <errno.h>
-
-struct nomadik_nand_host {
-	struct nand_chip	nand;
-	void __iomem *cmd_va;
-	void __iomem *addr_va;
-	struct nand_bbt_descr *bbt_desc;
-};
-
-static inline int parity(int b) /* uses low 8 bits: returns 0 or all-1 */
-{
-	b = b ^ (b >> 4);
-	b = b ^ (b >> 2);
-	return (b ^ (b >> 1)) & 1
-		? ~0 : 0;
-}
-
-/*
- * This is the ECC routine used in hardware, according to the manual.
- * HW claims to make the calculation but not the correction. However,
- * I haven't managed to get the desired data out of it; so do it in sw.
- * There is problably some errata involved, but currently miss the info.
- */
-static int nomadik_ecc512_calc(struct nand_chip *nand, const u_char *data,
-			u_char *ecc)
-{
-	int gpar = 0;
-	int i, val, par;
-	int pbits = 0;		/* P8, P16, ... P2048 */
-	int pprime = 0;		/* P8', P16', ... P2048' */
-	int lowbits;		/* P1, P2, P4 and primes */
-
-	for (i = 0; i < 512; i++) {
-		par = parity((val = data[i]));
-		gpar ^= val;
-		pbits ^= (i & par);
-	}
-	/*
-	 * Ok, now gpar is global parity (xor of all bytes)
-	 * pbits are all the parity bits (non-prime ones)
-	 */
-	par = parity(gpar);
-	pprime = pbits ^ par;
-	/* Put low bits in the right position for ecc[2] (bits 7..2) */
-	lowbits = 0
-		| (parity(gpar & 0xf0) & 0x80)	/* P4  */
-		| (parity(gpar & 0x0f) & 0x40)	/* P4' */
-		| (parity(gpar & 0xcc) & 0x20)	/* P2  */
-		| (parity(gpar & 0x33) & 0x10)	/* P2' */
-		| (parity(gpar & 0xaa) & 0x08)	/* P1  */
-		| (parity(gpar & 0x55) & 0x04);	/* P1' */
-
-	ecc[2] = ~(lowbits | ((pbits & 0x100) >> 7) | ((pprime & 0x100) >> 8));
-	/* now intermix bits for ecc[1] (P1024..P128') and ecc[0] (P64..P8') */
-	ecc[1] = ~(    (pbits & 0x80) >> 0  | ((pprime & 0x80) >> 1)
-		    | ((pbits & 0x40) >> 1) | ((pprime & 0x40) >> 2)
-		    | ((pbits & 0x20) >> 2) | ((pprime & 0x20) >> 3)
-		    | ((pbits & 0x10) >> 3) | ((pprime & 0x10) >> 4));
-
-	ecc[0] = ~(    (pbits & 0x8) << 4  | ((pprime & 0x8) << 3)
-		    | ((pbits & 0x4) << 3) | ((pprime & 0x4) << 2)
-		    | ((pbits & 0x2) << 2) | ((pprime & 0x2) << 1)
-		    | ((pbits & 0x1) << 1) | ((pprime & 0x1) << 0));
-	return 0;
-}
-
-static int nomadik_ecc512_correct(struct nand_chip *chip, uint8_t *dat,
-				uint8_t *r_ecc, uint8_t *c_ecc)
-{
-	uint32_t r, c, d, diff; /*read, calculated, xor of them */
-
-	if (!memcmp(r_ecc, c_ecc, chip->ecc.bytes))
-		return 0;
-
-	/* Reorder the bytes into ascending-order 24 bits -- see manual */
-	r = r_ecc[2] << 22 | r_ecc[1] << 14 | r_ecc[0] << 6 | r_ecc[2] >> 2;
-	c = c_ecc[2] << 22 | c_ecc[1] << 14 | c_ecc[0] << 6 | c_ecc[2] >> 2;
-	diff = (r ^ c) & ((1 << 24) - 1); /* use 24 bits only */
-
-	/* If 12 bits are different, one per pair, it's correctable */
-	if (((diff | (diff>>1)) & 0x555555) == 0x555555) {
-		int bit = ((diff & 2) >> 1)
-			| ((diff & 0x8) >> 2) | ((diff & 0x20) >> 3);
-		int byte;
-
-		d = diff >> 6; /* remove bit-order info */
-		byte =  ((d & 2) >> 1)
-			| ((d & 0x8) >> 2) | ((d & 0x20) >> 3)
-			| ((d & 0x80) >> 4) | ((d & 0x200) >> 5)
-			| ((d & 0x800) >> 6) | ((d & 0x2000) >> 7)
-			| ((d & 0x8000) >> 8) | ((d & 0x20000) >> 9);
-		/* correct the single bit */
-		dat[byte] ^= 1 << bit;
-		return 0;
-	}
-	/* If 1 bit only differs, it's one bit error in ECC, ignore */
-	if ((diff ^ (1 << (ffs(diff) - 1))) == 0)
-		return 0;
-	/* Otherwise, uncorrectable */
-	return -1;
-}
-
-static struct nand_ecclayout nomadik_ecc_layout = {
-	.eccbytes = 3 * 4,
-	.eccpos = { /* each subpage has 16 bytes: pos 2,3,4 hosts ECC */
-		0x02, 0x03, 0x04,
-		0x12, 0x13, 0x14,
-		0x22, 0x23, 0x24,
-		0x32, 0x33, 0x34},
-	/* let's keep bytes 5,6,7 for us, just in case we change ECC algo */
-	.oobfree = { {0x08, 0x08}, {0x18, 0x08}, {0x28, 0x08}, {0x38, 0x08} },
-};
-
-static void nomadik_ecc_control(struct nand_chip *nand, int mode)
-{
-	/* No need to enable hw ecc, it's on by default */
-}
-
-static void nomadik_cmd_ctrl(struct nand_chip *nand, int cmd, unsigned int ctrl)
-{
-	struct nomadik_nand_host *host = nand->priv;
-
-	if (cmd == NAND_CMD_NONE)
-		return;
-
-	if (ctrl & NAND_CLE)
-		writeb(cmd, host->cmd_va);
-	else
-		writeb(cmd, host->addr_va);
-}
-
-static int nomadik_nand_probe(struct device *dev)
-{
-	struct nomadik_nand_platform_data *pdata = dev->platform_data;
-	struct nomadik_nand_host *host;
-	struct mtd_info *mtd;
-	struct nand_chip *nand;
-	int ret = 0;
-
-	/* Allocate memory for the device structure (and zero it) */
-	host = kzalloc(sizeof(struct nomadik_nand_host), GFP_KERNEL);
-	if (!host) {
-		dev_err(dev, "Failed to allocate device structure.\n");
-		return -ENOMEM;
-	}
-
-	/* Call the client's init function, if any */
-	if (pdata->init && (ret = pdata->init()) < 0) {
-		dev_err(dev, "Init function failed\n");
-		goto err;
-	}
-
-	host->cmd_va = dev_request_mem_region_by_name(dev, "nand_cmd");
-	if (IS_ERR(host->cmd_va))
-		return PTR_ERR(host->cmd_va);
-	host->addr_va = dev_request_mem_region_by_name(dev, "nand_addr");
-	if (IS_ERR(host->addr_va))
-		return PTR_ERR(host->addr_va);
-
-	/* Link all private pointers */
-	nand = &host->nand;
-	mtd = nand_to_mtd(nand);
-	nand->priv = host;
-	mtd->dev.parent = dev;
-
-	nand->legacy.IO_ADDR_W = nand->legacy.IO_ADDR_R =
-		dev_request_mem_region_by_name(dev, "nand_data");
-	if (IS_ERR(nand->legacy.IO_ADDR_W))
-		return PTR_ERR(nand->legacy.IO_ADDR_W);
-	nand->legacy.cmd_ctrl = nomadik_cmd_ctrl;
-
-	nand->ecc.engine_type = NAND_ECC_ENGINE_TYPE_ON_HOST;
-	mtd_set_ecclayout(mtd, &nomadik_ecc_layout);
-	nand->ecc.calculate = nomadik_ecc512_calc;
-	nand->ecc.correct = nomadik_ecc512_correct;
-	nand->ecc.hwctl = nomadik_ecc_control;
-	nand->ecc.size = 512;
-	nand->ecc.bytes = 3;
-	nand->ecc.strength = 1;
-
-	nand->options = pdata->options;
-
-	/*
-	 * Scan to find existance of the device
-	 */
-	if (nand_scan(nand, 1)) {
-		ret = -ENXIO;
-		goto err;
-	}
-
-	pr_info("Registering %s as whole device\n", mtd->name);
-	add_mtd_nand_device(mtd, "nand");
-
-	return 0;
-
-err:
-	kfree(host);
-	return ret;
-}
-
-static struct driver nomadik_nand_driver = {
-	.probe = nomadik_nand_probe,
-	.name = "nomadik_nand",
-};
-device_platform_driver(nomadik_nand_driver);
-
-MODULE_LICENSE("GPL");
-MODULE_AUTHOR("ST Microelectronics (sachin.verma@st.com)");
-MODULE_DESCRIPTION("NAND driver for Nomadik Platform");


