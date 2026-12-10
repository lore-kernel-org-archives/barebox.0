Delivery-date: Thu, 10 Dec 2026 18:47:26 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbiEo-000bAO-0y
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:47:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id ACF5A2019BD
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:47:21 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=OA1EYHai;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FNpktRwu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796924842;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Zxn5e6ksF5dqT2EdOxt4bAD9rMAX3QStAYqocBh97Jk=;
	b=UOtDXJzAOJmhcyx/Zu3FwU7Bq/Bkp+BoExkSjTEj3oZ04iitB9KpGsaNNvpbgwu9GkKsmO
	Y9PNqQPWw1QaG4oxAkfUDdmdfX7TkZUlyA2/HplNm7rkeS2tHtE71+faw24D0djCYQYekP
	++W46xm6XWisXQ5lPZV6euXYhOWBfB9hHFKsvqCFnlM+6x6Qcb82PFf0/OIa8D3WJtNYNl
	pFOV36qBtYhbFM5y49CZSXziAdCMwotD+SKTL1Jm57Ttu5gIer+Am85P86W3Z/lhddXjC1
	WrJbCpkk0Rm3s+epkRZdszgN+iQA2/CzB9zQGler0B0CcWn1PEfW8EzMVMzmxg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=OA1EYHai;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FNpktRwu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796924842; a=rsa-sha256;
	cv=none;
	b=NdgaNUCYrFOE/NJFadc1Ej80vQ2wmMlsCFrV2najMbMtQU5KC/Hafc+7FmMt0SDtTtbMfA
	eDgUWtE0WRofYZiMzxIpb1swqytxMAMNah8m/1++PdaxmunNHlQH5tw7/24izni7+yRc70
	pQP61thJAQ5kd+k5eCJsBVxexV04/lPnaYGyJkCz5gelgpRPBVQZ8D5txa0HYvFlrjFu/6
	bfrzOjYIX/FZCwiS2HkRGJbywFhGSxxvHdByleRY1FZleMjAfnVSjZLdIxEVx3RV6VAN2e
	5ce5EqoSrq9/DFVVbyj6Tqzd4xabx/x95U3hbODTtiMf+hnfqunwej7rw5CUKA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zxn5e6ksF5dqT2EdOxt4bAD9rMAX3QStAYqocBh97Jk=; b=OA1EYHai2at7si
	oKA10pjaWiMqkwu+/SFbEWEKb8XQoflI95ZH0Y3G85pTqduDs09lDXhonM5jmlXWdnPA/uh5vxNQh
	RGH0Ue90bLobcMwRryDNZwWLH7RpuyY6fMv6gEtevYwR9FvYnb8quHclW3eJhY5PhobrQoUamiHbZ
	BFgxmVImgszsdMZuM9tvfY0Nb1mi4vjejGAYmmZpAt1zDHc4Q/4ZDC7JINWid/D9pKzYL5JhbDrrF
	AvTzMRvARLAH/wSUol5b6ZRPUZO4PJXDbHaR1vjTe1p5p5klJD7WByAQtW7ZENPQLIxjnxYlWD3YP
	Y6EyUudsEXZ/DoEoD2rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgj-0000000G61y-1bwG;
	Thu, 10 Dec 2026 17:12:13 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgf-0000000G5zJ-3Qo3
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:11 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3b040694fe2so448871fa.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922728; x=1797527528; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxn5e6ksF5dqT2EdOxt4bAD9rMAX3QStAYqocBh97Jk=;
        b=FNpktRwuVGH7AjwEOa4BpATxGV4a8OjbN4L1eWcLt2oJIRoY/vQJXI2ymmZb1jpPYh
         pyH+DyzI0bCu2ewi4PPhpxWt0W7tZkPnE3knw/lATOGh7GcKAvxYgHmrTYavcE+Jktpu
         Kw/e2lLvVn+Sjz9Xjjw3MNiSk7QSkOlU1iYPwzhJnsfd4RgXnYbz4nPEhIJfWqm5smAS
         k2UXKEdGMKyTumt1fsVkMUqZc3QEKNMAYJxa2+lVE1citgGNlpqGjOQ7MLZ01WIe+2Th
         T+VFtoS23wNKyaUkE2CsYP0RNwBQHAsPvgQZSOFPV4UCcxcmP+BKv5CiTtpAgmNcNYv+
         4WQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922728; x=1797527528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zxn5e6ksF5dqT2EdOxt4bAD9rMAX3QStAYqocBh97Jk=;
        b=VM6JrYyS29em97Hatn3VSApszmShyvy1ioU28NqaWy+27D6dhWTuBEa+mJdazcJAL9
         DOfkua82dvFi3JC2kumYuKa8b1b7m5jwWyaor4AuglS5YEAsW1M9m29z0pxSAiQSIOys
         B2s+uJr91rDk1SXXwCw+HEAhkyQevrDh8gxBQ4WZk2XWRY8y5lSTpMp9d0oPVbQBFm/y
         YWCJKU7G6+UB2gcJkp+46BhB55XqseIsweGf85E4hlqQuQ6QUGqr3Uq936O5E7PS79a4
         EeEEtt13FpN3Vs/aks43/ZBzrWGznMUDlJUoT2DVOlC3jgJYCSsVG58ReEOlZCVbW3B5
         /i8g==
X-Gm-Message-State: AB4q+uHulYseURunAeE08+ZQm/KbBKVbCCJVrx//eKK0B2N3W5U1BuQc
	CNM43fmqeCeWuLReVIudbfOMUZVbbPKoFpIfFaKfVYVkcWLwFpjq5wJhOYjbY+xE
X-Gm-Gg: AZFdTZesKUcfg1X3FI3BC9+NkJFMSRhowCdvX8myyyWhEGRRnCzMT4m51zKTedX8D43
	1zCi4xYmpOdHHb8lGMTh/x4DYY2p5U31GxF3034W3TCQWsrBub3RB1xJ0aZIy/86xadcjz3VjMt
	Crhru9rNVP6+SdrvAdDP9dsyA+PaYt4nQI+hbp7SWNjuwSHPoN2SaPpdiLmnyhYmyAPGBTXjtP6
	ZaF9CXDq6j0iXaQq4fo+6BqckLqKH3P4Aaa9/ooNgcSQMYGTTWsyexOwRo7UpcJ1f0q3wy1vbzi
	Jo9T3wMgqb+/wS6atFMYvzHFIyUWquTLJj9cP6l7K6wrHfeAF7dGgjB2vFf6B2BN7HKPpjbQ0Pv
	lf9PiXgSIX/3LWMHJhMlEAqqaVTlgmMJTzg23HYJoUW3ANkluUx89q5rnIe6YCpf9VsgQomRTmk
	AZmVP7Eg02rOBuzpDYx2dShyAjEx2eynV7sCqMrTF3dgMHJY4bfq2osV2CUcwQqi9XDtUczRoDm
	9v6nblzdcZseGW2WVhtJembkkTrvQ0yOhh1cbqW34apMzEJeM8fxjvuETNlbYYk/uTArmMlUXHq
	bWKLLsuVV5PDq0FaOdTsXxdjVgkrWF1pfA==
X-Received: by 2002:a2e:be88:0:b0:3b0:40af:b701 with SMTP id 38308e7fff4ca-3b04461d310mr20180771fa.1.1796922727280;
        Thu, 10 Dec 2026 09:12:07 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:06 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 02/10] ARM: clps711x: map the CLEP7212 NOR flash with virtual-reg
Date: Thu, 10 Dec 2026 20:11:49 +0300
Message-ID: <20261210171157.1073216-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091209_906035_57CA37C0 
X-CRM114-Status: GOOD (  20.53  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The CLPS7112 bus maps the four chip selects at the start of
    the address space, so the NOR flash of the CLEP7212 lives at address zero,
    which cannot be used as an I/O mapping. The board code worked aro [...] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22c listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: ACF5A2019BD
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22c:received];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	DBL_PROHIBIT(0.00)[0.0.0.0:email];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: pi1fn4zwigrgeu3bb3wxxb1wiqnrmep8

The CLPS7112 bus maps the four chip selects at the start of the address
space, so the NOR flash of the CLEP7212 lives at address zero, which
cannot be used as an I/O mapping. The board code worked around that by
rewriting the ranges property of the bus to point the first bank at
0x90000000, mapping that window with map_io_sections() and restoring the
original ranges through an of_register_fixup() before handing the device
tree to the kernel.

The generic virtual-reg property does the same without touching the
device tree: of_platform_device_create() remaps every resource of a node
that has the property and stores the new address in the resource, which
happens after the MMU is up and thus can use arch_remap_range(). Add the
property to the flash node and drop the bus remapping code, that is
clps711x_bus_map(), clps711x_bus_patch() and clps711x_bus_fixup().

The bus probe stays, it still programs MEMCFG1/MEMCFG2 and populates the
bus. Linux ignores virtual-reg on ARM, and the device tree is no longer
modified at runtime, so the kernel still sees the original layout.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/dts/ep7212-clep7212.dts |  1 +
 arch/arm/mach-clps711x/common.c  | 74 --------------------------------
 2 files changed, 1 insertion(+), 74 deletions(-)

diff --git a/arch/arm/dts/ep7212-clep7212.dts b/arch/arm/dts/ep7212-clep7212.dts
index a0ba14c498..6f924ada2f 100644
--- a/arch/arm/dts/ep7212-clep7212.dts
+++ b/arch/arm/dts/ep7212-clep7212.dts
@@ -34,6 +34,7 @@ &bus {
 	flash: nor@0 {
 		compatible = "cfi-flash";
 		reg = <0 0x00000000 0x02000000>;
+		virtual-reg = <0x90000000>;
 		bank-width = <2>;
 
 		partitions {
diff --git a/arch/arm/mach-clps711x/common.c b/arch/arm/mach-clps711x/common.c
index 6f2d5832f1..bea23f8388 100644
--- a/arch/arm/mach-clps711x/common.c
+++ b/arch/arm/mach-clps711x/common.c
@@ -5,13 +5,8 @@
 #include <driver.h>
 #include <restart.h>
 #include <asm/io.h>
-#include <asm/mmu.h>
 #include <mach/clps711x/clps711x.h>
 
-#define CLPS711X_MAP_ADDR	0x90000000
-
-static u32 remap_size = 0;
-
 static void __noreturn clps711x_restart(struct restart_handler *rst,
 					unsigned long flags)
 {
@@ -46,71 +41,6 @@ static __init int clps711x_init(void)
 }
 postcore_initcall(clps711x_init);
 
-static int __init clps711x_bus_map(void)
-{
-	if (is_clps711x_compatible() && remap_size)
-		map_io_sections(0, (void *)CLPS711X_MAP_ADDR, remap_size);
-
-	return 0;
-}
-postmmu_initcall(clps711x_bus_map);
-
-/* Scan for devices that start at zero address and maps them
- * to a different unused address.
- * To start the kernel, a fixup is used that rewrites the address
- * of the patched device to its original state.
- */
-
-static void clps711x_bus_patch(struct device_node *node,
-			       u32 compare, u32 change)
-{
-	const __be32 *ranges;
-	int rsize;
-
-	ranges = of_get_property(node, "ranges", &rsize);
-
-	if (ranges) {
-		int banks = rsize / (sizeof(u32) * 4);
-		__be32 *fixed, *fixedptr;
-
-		fixed = xmalloc(rsize);
-		fixedptr = fixed;
-
-		while (banks--) {
-			u32 bank, cell, addr, size;
-
-			bank = be32_to_cpu(*ranges++);
-			cell = be32_to_cpu(*ranges++);
-			addr = be32_to_cpu(*ranges++);
-			size = be32_to_cpu(*ranges++);
-
-			if (addr == compare) {
-				addr = change;
-				remap_size = size;
-			}
-
-			*fixedptr++ = cpu_to_be32(bank);
-			*fixedptr++ = cpu_to_be32(cell);
-			*fixedptr++ = cpu_to_be32(addr);
-			*fixedptr++ = cpu_to_be32(size);
-		}
-
-		of_set_property(node, "ranges", fixed, rsize, 0);
-
-		free(fixed);
-	}
-}
-
-static int clps711x_bus_fixup(struct device_node *root, void *context)
-{
-	struct device_node *node = context;
-
-	if (remap_size)
-		clps711x_bus_patch(node, CLPS711X_MAP_ADDR, 0);
-
-	return 0;
-}
-
 static int clps711x_bus_probe(struct device *dev)
 {
 	u32 mcfg;
@@ -123,12 +53,8 @@ static int clps711x_bus_probe(struct device *dev)
 				  "barebox,ep7209-memcfg2", &mcfg))
 		writel(mcfg, MEMCFG2);
 
-	clps711x_bus_patch(dev->of_node, 0, CLPS711X_MAP_ADDR);
-
 	of_platform_populate(dev->of_node, NULL, dev);
 
-	of_register_fixup(clps711x_bus_fixup, dev->of_node);
-
 	return 0;
 }
 
-- 
2.56.1



