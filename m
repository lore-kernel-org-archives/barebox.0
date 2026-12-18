Delivery-date: Fri, 18 Dec 2026 15:14:12 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeYiq-003GMY-11
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:14:12 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BADAF200194
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:14:07 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BT45XEx5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lZMUDjk5;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797603248; a=rsa-sha256;
	cv=none;
	b=ZINsM++hccInVaq9/tp1AMqk8EsrvJXw0NqznlP8Po1L/wvmxTYQeZbLDvDO14UYmV42Ok
	TiU5LnfdoRS+O5jD3iRT40f6Rqo6jGkfMQ2TwqsCvTnEwjJ7J2LZ8ltPfFfrSYkPI7O1bC
	ZIDPffywrFt/WrFz+TwX0m7tDnFP1/pcHPrEdyo0/g8rxj2am+fzl7VThwFpUmFtBarrW+
	vgbEJ6rHlveCgUQLa3B/VvExmPGjB7hpiUhhBiB7SQDxISpQOuVOIiMCTB+v9OU7/+KPJ9
	8qfpyFwF5xzYbofRSok7Loxji1VBOi5uyJGwxNp80qhQ32f35NgsjC/9Tp5m1A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BT45XEx5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lZMUDjk5;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797603248;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=dUipLao0ZovPb69Bz5gN5esSnhgIQvjv4zjGHStCQHI=;
	b=Oh6uvBNeA1NaBdecZkpZ25DLY13jA1/X88ZdfLuLFikznOoFBNhuVR3pL+Ri9rH9I3Gm22
	d3HkiXuGmfxLC7hRSvhfkliakMFOZWEhmOzlkX0ArIEfI+x0x1uMDiMbYeRzuo4gMbhrqZ
	liK4s8Tvt4E8kJpVAVgWsIeylnxYcz1BS9vYUodQX12dBTFwccbg1kXWLvJu0JlM6eL7SW
	EP5qjm7ExEhRxoQ+/s3PN0C69/nFYfduJ2knM+fDPo/shNoobQpb1sLDuNSwqqN8YrXIh2
	28t2x3Zs4sP4xpao2O5gmuhO9+hpuu5s9gt9rTspDWKYcekYRsiM9YYlSXNt/Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dUipLao0ZovPb69Bz5gN5esSnhgIQvjv4zjGHStCQHI=; b=BT45XEx5DdNf+K
	dpG6zLcq9PjWFJloXyIbAKVRJQMuKnKKa23BdaW69xLXq2xv2vrXt1fBaRCctPc8dSxVwV8mINtAG
	RI76pgOe3nitVzp2xJTTh3RX34lMpp4qOwkw2+TSLYcp1Y/WhiuwZs1ZdWjSog6waRYNwSE5C8Qu0
	e/1ztiusKpfG/QufVuYUgcmeBi/nKbOYLBfO/57xnR07rk/86InEa+dsoSoQNEcDsEBAeMEncqIUh
	OmgyqvPEx73bP1yJd1RVTzgo7FMNceJar6SdSZeFvPeTZKTijCc9l1c/LfXKFgu10Bk32/qdRNgVJ
	t+mJZmqiOVeVZ343hA9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwd-00000002ZyV-32go;
	Fri, 18 Dec 2026 13:24:23 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwa-00000002ZtH-25uw
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:21 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a358881793so1256868f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600259; x=1798205059; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUipLao0ZovPb69Bz5gN5esSnhgIQvjv4zjGHStCQHI=;
        b=lZMUDjk5XYhLdmGvPjsV9VIEZTVJC0M7kODm3V/0U2PUV+s+kevnKytTLXobLYlpDL
         0Qa1N6sWwUi2uxak4Ff1+VUxfL4egQGFH7mTU6GNGguTKJqwpA9AwrnNnm5ZDAOhbYdG
         c2shjZYRlCJUUzbm+hQQbtYrrTLlhI2f2vfaaAEhvyLgQogVrCaPKfF+0ejte2NOLXs+
         ZfbwdLY5HIbXG9imWQrX/LC5x8NgBAxkwHSMxNTHjaXaShZSsiqKMDQz5vexmcv3NsgJ
         qXVZQ1b2ImEPdPAsNCYdi1IYIJt7lVG8dP+7Or+9e163dWhVu0g65YCSVhBWIUX1rDGw
         vAng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600259; x=1798205059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUipLao0ZovPb69Bz5gN5esSnhgIQvjv4zjGHStCQHI=;
        b=EsP1xtM8bldZo86qz4/y7bFDP2AWy+4oHgiOw4Pz+tO3AiXP/B4eIS5qO4HEN+x2aO
         RH8IUjMWrXwARqUVO7Hue5bVANKslQskk7TnVCT9099iPslqC1A4RDmAmwLvp8hTHjKW
         5QzdlXZuXm6mQE4ETSwIFVZQzF4ou3eWN4qlyHRP1CxxqrzJupwps0NGbXZIIQJv/j/y
         bH4nvJpuneaYAEnsk6d5WS2gl+/haK2ag3uidvI6rpbVKXT7zOqiHRILbNeqqcNEqps0
         tHYqJ3XN7UE2H5vPgMQCLmj6x5ZATiGkUQ1JT3rKsNpvMsrzxyixtGQ9Lcrt5OP+codV
         lofw==
X-Gm-Message-State: AB4q+uEdRyNfPlcuFEtlR/ON6HRQOmyx/f1VtPqbTwjyPWtpmsDvCZ6o
	NL0FqXhiKnIQ5ssghC5Gq7yeVxokLK+0SMX05SaJRbIEOUOTcxq9rhrBmT+Pvrhz
X-Gm-Gg: AZFdTZcOqQuup6L60YpYWFlfRb+h4T2LRmwtQxiPC82JGJj7aABR6PGtt8yAhiLF4aN
	+3dyjfUxphA66dOxRTjyBeX3+7LocW7lwRPVep0DFXFLZXBu905fG7uoijvS807/pHu3LknvhVH
	GvOiCHmrEtQoBN9vitGLSvUl9/9mJEDXF9CjsDk1I60WrCvW4oDSnyo8hBMOL4VXwMtp4y/rwcV
	19RxHscEy3v3bh2BSDPFbb6tRjWAlxve9oLA1XaNDiW7AnOYGdpwuL4yRiQIvX7ZGtpLlVLKzg3
	fxXkAYpBM0O1mQg1k8rrSonGWCNDYEXgw+UF7lvzfd/4z0Bge3qHYDvEzi59YMlJvGMMbRBkqdY
	KwMJyfF5UGmavYW2aluu4jIJHRmVkkqeyGusF137uZeujy/jXE71YWbvM5VIxdFmz/2OQchPvqY
	KjkhI4ThOuQp8bFn4dIOwiu3eMYaK/nIfN+kgPE49C89Qpmh2XxBdTugR8t8hQ3wwO8X92mC4mb
	XNy4HBSGqCcA3LAEL8dvkLJQY84U91ItuED2lzyy6BDD1a4qOTVk2td6zpWz2zoQvcont8EzILL
	gg6MsOiy2hszUQCzSbau4h8D8bNrYJ0jYSH7UCfQPxxyTeeaZ0OL2r5fDh0o6DSat5WShpM8FAv
	1rGlybixWCA1lK9Q=
X-Received: by 2002:a05:6000:29d8:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ed71b4b0d6mr2608225f8f.44.1797600258758;
        Fri, 18 Dec 2026 05:24:18 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:18 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH RFC 6/6] ARM: implement runtime patching of division functions
Date: Fri, 18 Dec 2026 16:24:07 +0300
Message-ID: <20261218132407.1828293-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
References: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052420_607408_022BA218 
X-CRM114-Status: GOOD (  27.24  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  arch/arm/lib32/lib1funcs.S contains a runtime patch of the
    software division routines into their hardware counterparts, but the corresponding
    Kconfig symbol has never been added, so the code was alway [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:430 listed in]
                             [list.dnswl.org]
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: BADAF200194
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::430:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ws8nt85ew94k91pwfr4hunz9zhniqz95

arch/arm/lib32/lib1funcs.S contains a runtime patch of the software
division routines into their hardware counterparts, but the
corresponding Kconfig symbol has never been added, so the code was
always compiled out and every ARM barebox divided in software.

Port the patching code from the Linux kernel (ARM: 8477/1):

  - the text segment is mapped read-only and executable, so the page
    holding __aeabi_{u,i}div needs to be remapped writable for the
    duration of the modification and restored afterwards;
  - the divide field of ISAR0 tells whether Thumb or ARM state divide
    instructions are implemented, which decides the instruction to
    patch in;
  - both __udivsi3/__aeabi_uidiv and __divsi3/__aeabi_idiv share the
    same address, so each pair is patched with a single write.

As the patching requires the MMU to be set up, it runs at
postmmu_initcall level. Systems without an MMU map their text writable
and executable, so the remapping is compiled out there.

This is marked RFC: the patching writes to the text segment, which no
barebox code does today, and it is untested on real hardware. It also
needs a policy decision for MPU systems, where the text may be mapped
read-only.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/Kconfig          |  25 +++++++
 arch/arm/cpu/Makefile     |   1 +
 arch/arm/cpu/patch-idiv.c | 134 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 160 insertions(+)
 create mode 100644 arch/arm/cpu/patch-idiv.c

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 2100d60808..bcb60ffa37 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -416,6 +416,31 @@ config THUMB2_BAREBOX
 	  your board lowlevel init code may break in thumb-2 mode. You have been
 	  warned.
 
+config ARM_PATCH_IDIV
+	bool "Runtime patch udiv/sdiv instructions into __aeabi_{u}idiv()"
+	depends on CPU_32v7
+	depends on MMU || !ARMV7R_MPU
+	default y
+	help
+	  The ARM compiler inserts calls to __aeabi_idiv() and
+	  __aeabi_uidiv() when it needs to perform division on signed
+	  and unsigned integers. Some v7 CPUs have support for the sdiv
+	  and udiv instructions that can be used to implement those
+	  functions.
+
+	  Enabling this option allows barebox to modify itself to replace
+	  the first two instructions of these library functions with the
+	  sdiv or udiv plus "bx lr" instructions when the CPU it is
+	  running on supports them. Typically this will be faster and less
+	  power intensive than running the original library code to do
+	  integer division.
+
+	  The patching needs to write to the text segment. On MMU systems
+	  the mapping is made writable for the time of the modification.
+	  On systems without an MMU the text is writable anyway, but a
+	  Memory Protection Unit could mark it read-only, which is why
+	  this option is unavailable when an MPU is in use.
+
 config ARM_BOARD_APPEND_ATAG
 	bool "Let board specific code to add ATAGs to be passed to the kernel"
 	depends on BOOT_ATAGS
diff --git a/arch/arm/cpu/Makefile b/arch/arm/cpu/Makefile
index 41980bebb6..b30bcced79 100644
--- a/arch/arm/cpu/Makefile
+++ b/arch/arm/cpu/Makefile
@@ -66,3 +66,4 @@ pbl-$(CONFIG_ARM_ATF) += atf.o
 obj-pbl-y += common.o sections.o
 KASAN_SANITIZE_common.o := n
 obj-pbl-$(CONFIG_ARMV7R_MPU) += armv7r-mpu.o
+obj-$(CONFIG_ARM_PATCH_IDIV) += patch-idiv.o
diff --git a/arch/arm/cpu/patch-idiv.c b/arch/arm/cpu/patch-idiv.c
new file mode 100644
index 0000000000..0368109598
--- /dev/null
+++ b/arch/arm/cpu/patch-idiv.c
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// SPDX-FileCopyrightText: 2026 Alexander Shiyan <eagle.alexander923@gmail.com>
+
+/*
+ * Runtime patch udiv/sdiv instructions into __aeabi_{u}idiv()
+ *
+ * Based on the Linux kernel implementation (ARM: 8477/1).
+ */
+
+#define pr_fmt(fmt) "patch-idiv: " fmt
+
+#include <common.h>
+#include <init.h>
+#include <mmu.h>
+#include <linux/pagemap.h>
+#include <asm/cache.h>
+#include <asm/cputype.h>
+#include <asm/opcodes.h>
+#include <asm/system_info.h>
+
+void __aeabi_uidiv(void);
+void __aeabi_idiv(void);
+
+/*
+ * The divide field of the ISAR0 register is 4 bits wide and located at
+ * bit 24. A value of 1 means that Thumb state divide instructions are
+ * implemented, a value of 2 that both ARM and Thumb state ones are.
+ */
+#define ISAR0_IDIV_SHIFT	24
+#define ISAR0_IDIV_MASK		0xf
+#define ISAR0_IDIV_THUMB	1
+#define ISAR0_IDIV_ARM		2
+
+static inline u32 sdiv_instruction(void)
+{
+	if (IS_ENABLED(CONFIG_THUMB2_BAREBOX)) {
+		/* "sdiv r0, r0, r1" */
+		u32 insn = __opcode_thumb32_compose(0xfb90, 0xf0f1);
+
+		return __opcode_to_mem_thumb32(insn);
+	}
+
+	/* "sdiv r0, r0, r1" */
+	return __opcode_to_mem_arm(0xe710f110);
+}
+
+static inline u32 udiv_instruction(void)
+{
+	if (IS_ENABLED(CONFIG_THUMB2_BAREBOX)) {
+		/* "udiv r0, r0, r1" */
+		u32 insn = __opcode_thumb32_compose(0xfbb0, 0xf0f1);
+
+		return __opcode_to_mem_thumb32(insn);
+	}
+
+	/* "udiv r0, r0, r1" */
+	return __opcode_to_mem_arm(0xe730f110);
+}
+
+static inline u32 bx_lr_instruction(void)
+{
+	if (IS_ENABLED(CONFIG_THUMB2_BAREBOX)) {
+		/* "bx lr; nop" */
+		u32 insn = __opcode_thumb32_compose(0x4770, 0x46c0);
+
+		return __opcode_to_mem_thumb32(insn);
+	}
+
+	/* "bx lr" */
+	return __opcode_to_mem_arm(0xe12fff1e);
+}
+
+/*
+ * The patched functions live in the text segment, which is mapped read-only
+ * and executable. Make the affected page writable for the time of the
+ * modification and restore the original mapping afterwards.
+ */
+static int patch_division_function(void *fn, u32 insn)
+{
+	unsigned long addr = (unsigned long)fn;
+	unsigned long start = PAGE_ALIGN_DOWN(addr);
+	size_t size = PAGE_ALIGN(addr + 2 * sizeof(u32) - start);
+	u32 *code = fn;
+	int ret;
+
+	if (arch_can_remap()) {
+		ret = remap_range((void *)start, size, MAP_CACHED_RWX);
+		if (ret)
+			return ret;
+	}
+
+	code[0] = insn;
+	code[1] = bx_lr_instruction();
+
+	sync_caches_for_execution();
+
+	if (arch_can_remap())
+		remap_range((void *)start, size, MAP_CODE);
+
+	return 0;
+}
+
+static int patch_aeabi_idiv(void)
+{
+	unsigned int idiv;
+	u32 mask;
+	int ret;
+
+	if (cpu_architecture() < CPU_ARCH_ARMv7)
+		return 0;
+
+	idiv = (read_cpuid_ext(CPUID_EXT_ISAR0) >>
+		ISAR0_IDIV_SHIFT) & ISAR0_IDIV_MASK;
+
+	mask = IS_ENABLED(CONFIG_THUMB2_BAREBOX) ?
+		ISAR0_IDIV_THUMB : ISAR0_IDIV_ARM;
+	if (idiv < mask)
+		return 0;
+
+	pr_info("patching division functions\n");
+
+	/*
+	 * __udivsi3 and __aeabi_uidiv, as well as __divsi3 and __aeabi_idiv,
+	 * share the same address, so a single write patches both names.
+	 */
+	ret = patch_division_function((void *)((unsigned long)&__aeabi_uidiv & ~1UL),
+				      udiv_instruction());
+	if (ret)
+		return ret;
+
+	return patch_division_function((void *)((unsigned long)&__aeabi_idiv & ~1UL),
+				       sdiv_instruction());
+}
+postmmu_initcall(patch_aeabi_idiv);
-- 
2.56.1



