Delivery-date: Tue, 15 Dec 2026 15:21:56 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTPg-002F5D-1n
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:21:56 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C91DC201F1A
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:21:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Oa0n3aTE;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=scIaJ49S;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344516;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=k/uR2/gdAwqLmvqT48tkiurd9x/DvTqYfAieqnkAHDk=;
	b=brtI7zOaPUqc7WJ8xnV+BdkwRn5Ck1RFiqMZ7qEn+mqgsTSGr17o0AAlc3bLcR/rsMeQay
	86zwbs1GzIA0L0ZKUDVuDXrSMgoaVqTku09McRDLX03hKojehO2uTJSumAiwCsNc3Cpn1x
	hPRqumwzKEeo3p7AKzRdQjI0HSFy01IPNQ9HAmOygk+OKPnl+N/3g16FRFYaIf8f15OjoK
	q7h+Lylb0s1XBn846MV0IAXs5ryfwypQNnH1JhsB55fFvvVfOW44kBcPEKwm2w7i31wjm9
	beZAVjUrbFRvpBAZtSLoc/pQIsm09D8gxepI/KSK10965MxWsKeqFRYkZh3+qg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Oa0n3aTE;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=scIaJ49S;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344516; a=rsa-sha256;
	cv=none;
	b=MUTJafTrcJzC9iu+DPEJGpWtLLg8ElMml85vSLta0ywYnEWEQKa6gsrveZGUVu3fjzyNp1
	PDnATHXxygPsr7zXCYqn1CzCDYmgXLNQqsIX+BKF9Dz4/a0F0JHiqZw/cvJWqLfA7JwClX
	2b5kw5/7JX2UbI16UEzfYzug4YtLmiQd67s1sx5uD3LovvhTJnQ3Kg/J+1FoVQzw5WjmXz
	Hh+j8PGB2WPVNzIRNN3UW8z/Sr1FWhymHMXDzVHtSOTefewAnNLGIyi6E2UhPE5S+MB6WC
	0bvtX9tlHG9oCoBoBLzag3G24E/Tj895EB2AmtTJo4btkMudaBe5iHWHNF/PUA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k/uR2/gdAwqLmvqT48tkiurd9x/DvTqYfAieqnkAHDk=; b=Oa0n3aTEO93Bqz
	X9tTPTPF8aGJAN4wuuAEbvuyI5UgnHAk66q+hFQ/OExah9aQK0FyznJc7XFmZvaDGlCEB5CuDVAPg
	fIPjASiFVzMvY3K+i5V+/7MBOR+YnJNHG/kTolfFYCYsrcPhgMB/7p+DHdzTuHyD0JOSeWtvGEFhi
	dodrH4tDpimeVAhF51ET0RNzrCD595LedslZvO1PjBlz6ZDnGJ3e/keo3v7FmN8Uo2FRXgBMeleHC
	fae4xYB067T1yPSUTHzK7nJP/NqHwdF4XT+ZH0wRHbwb0JOVsmYOZIL6PCJBK/N+aPhBocLuRu/23
	KH8zjfKi7rxtnopWKsbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFD-0000000An3m-1ZRd;
	Tue, 15 Dec 2026 14:11:07 +0000
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF1-0000000Ampm-0kvR
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:58 +0000
Received: by mail-lf1-x129.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso532358e87.0
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343853; x=1797948653; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/uR2/gdAwqLmvqT48tkiurd9x/DvTqYfAieqnkAHDk=;
        b=scIaJ49SluzL7PowEXfRsU7Eas6hbuK7MODsL+9RT/Xc4MIk0YLErA5bTSWfuNGxji
         NdISNBx9n4A+/bRMf7Cy0daPwBU6+pn2HcrW6krFB9qYmsSzLoRjzi8W9iG9zMR+xZrn
         4tJUAaqLCgdSF0DEIPGb/R0ykSN/GqIoxyYAPDwe12bhDfWJ2E12KlQiTUUC/yg0NQdt
         4L8/kHYtksLYXCi7NsDQ5N1rwYkZj78jhf2JnzdQ94pKxDSrvTiwtJVssA5V2G1w0Qqk
         6FSs9sa9Hx60/sV2r/ZmuZrIcQcYgRvINyBbeg/zuRqmKPI4/8tnXokcVJqUiI2lIGX5
         th8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343853; x=1797948653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/uR2/gdAwqLmvqT48tkiurd9x/DvTqYfAieqnkAHDk=;
        b=XRdM5bpZ80fZI1eSXjCmt6sCZdjt/ncZ4eaqGFSVrZzGmc952loSnlTdhz6wE1iSI5
         Ox/AMBukzU0ay57QJzoIwQ1V7qjb4APGBHp9cu/Pxz9fVlYz/hxow7yA0qh5GyBZW5Tx
         jbIVBXdXWf5Q1S98nNNyepPFwQtX7ZzWxHzpSyjhl9/3UFBCQhBBlEnXPj+zveI1tEX8
         X7r/AYIBF3B6d/NwYAkoecyHdiqrQZfB6LcUGtSzmEo7QyPA2r0aBTRM3YzGPsnpTv1v
         ISUNoiAO94Q1xYJ0ByGSlX/NTDMQPmDLZiUD1q4loon87hDhrMC0vpv3IluhJ2T+bBNL
         PJ5Q==
X-Gm-Message-State: AB4q+uGDr3sCqsC5W+QqS7b3+ey2g95flJjviPppaLQdWLkFmzYPfivg
	jlvVKHd1ihcNcVt6eCBSMVxz/dS3ZicRqPmkEps4sOYhjzmv+1TSUkPu4kCgj0Ea
X-Gm-Gg: AZFdTZe5ZkFUy86LxdMaciNi565hk5df33B24c3zqK1dXfSgxvQkLX/PHuoigPrn3bd
	0YPP2faw1RSnNh1YjssthjaUWjiwUli9fcErUVvy2aVpAfeNxnySOUSmjIXP8VlK3hwtgblPA5m
	RxI6Z9tDAhWatA1gYmWP+aFxYXi7vuvs5TGrh7g9OMczpvP+OJu+DqQV31EeA/ePQM+3Xo6/Ehh
	ZdlwLfsql/fr3Axad12dIzWb6+HBqUWm3CETf5GrOAfuoUovP25Pjxmb4hx7JeQOIylzLaFPgQw
	QNirzoaLq7+WLZSMykPN4NHFY+QqbWR+t6zy9Nd7oykOPl+VdWzPBP93Q/q0gPIt7mM7YXdi+mA
	Plaw+o7NLm5hBRhCSCbYQx2oAoRLoA1C7bq/Ty4fDefsQNpVaw3JA/5fpJhXdZ5cTzTE+vX/inn
	92sq+izUCnmI/fTPE8KN1aPcKTwt6wOj935dnk9r283krYB6/ezl4Kw0BdXkZ6ULIQuLjxKzOrv
	v9grhWJUwxzd27HGXGD1zqAvjjljDrPAqjHN91+Gg3bYmiAdkJqKJ0mQEj3dg7ipg57lmP5ZNs5
	AdyrnwVLd4hp7xwEfGsDwPbvVDaOJARr+3iK0hJ9w9davVgKzGIoVckWmN4sjSlliI8AjoB4EzY
	wInRFI6hiJ8wsaRs=
X-Received: by 2002:a05:6512:2552:b0:5c0:a67:e7d1 with SMTP id 2adb3069b0e04-5c53f0c1bf0mr701744e87.12.1797343852686;
        Tue, 15 Dec 2026 06:10:52 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:52 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 10/17] ARM: OMAP: delete the unused mach/omap/intc.h
Date: Tue, 15 Dec 2026 17:10:29 +0300
Message-ID: <20261215141036.2225194-11-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061055_238288_1FE2CB21 
X-CRM114-Status: GOOD (  14.95  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The header only provides the INTC_* register offsets of the
    OMAP2/3 interrupt controller and the INTC_REG() wrapper around them. No file
    in the tree includes it, and INTC_REG() cannot even be expanded [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: edgekey.net]
                             [URI: ti.com]
                             [URI: akamaiedge.net]
                             [URI: omap.com]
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
                             [2a00:1450:4864:20:0:0:0:129 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: C91DC201F1A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::129:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: kyz7kehzq5ae4ek6me1717rux8zwg31f

The header only provides the INTC_* register offsets of the OMAP2/3
interrupt controller and the INTC_REG() wrapper around them.  No file in
the tree includes it, and INTC_REG() cannot even be expanded anymore:
commit 95f411219136 ("ARM omap3: Add change OMAP_ prefix to OMAP3_ for
registers") renamed OMAP_INTC_BASE to OMAP3_INTC_BASE, which the macro
still refers to under the old name.

The registers are not used by any board either: barebox configures the
interrupt controller through the device tree, so drop the file.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/mach/omap/intc.h | 50 ----------------------------------------
 1 file changed, 50 deletions(-)
 delete mode 100644 include/mach/omap/intc.h

diff --git a/include/mach/omap/intc.h b/include/mach/omap/intc.h
deleted file mode 100644
index 6c53528db2..0000000000
--- a/include/mach/omap/intc.h
+++ /dev/null
@@ -1,50 +0,0 @@
-/**
- * @file
- * @brief This file contains the Interrupt controller register defines
- *
- * Originally from Linux kernel:
- * http://linux.omap.com/pub/kernel/3430zoom/linux-ldp-v1.0b.tar.gz
- * include/asm-arm/arch-omap/omap34xx.h
- *
- * (C) Copyright 2008
- * Texas Instruments, <www.ti.com>
- * Nishanth Menon <x0nishan@ti.com>
- *
- * Copyright (C) 2007 Texas Instruments, <www.ti.com>
- * Copyright (C) 2007 Nokia Corporation.
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of the GNU General Public License as
- * published by the Free Software Foundation; either version 2 of
- * the License, or (at your option) any later version.
- *
- * This program is distributed in the hope that it will be useful,
- * but WITHOUT ANY WARRANTY; without even the implied warranty of
- * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- * GNU General Public License for more details.
- */
-
-#ifndef __ASM_ARCH_OMAP_INTC_H
-#define __ASM_ARCH_OMAP_INTC_H
-
-/** Interrupt Controller Register wrapper */
-#define INTC_REG(REGNAME)	(OMAP_INTC_BASE + INTC_##REGNAME)
-
-#define INTC_MIR_0		(0x084)
-#define INTC_MIR_1		(0x0A4)
-#define INTC_MIR_2		(0x0C4)
-#define INTC_MIR_SET_0		(0x08C)
-#define INTC_MIR_SET_1		(0x0AC)
-#define INTC_MIR_SET_2		(0x0CC)
-#define INTC_MIR_CLEAR_0	(0x094)
-#define INTC_MIR_CLEAR_1	(0x0B4)
-#define INTC_MIR_CLEAR_2	(0x0D4)
-#define INTC_PS_SYSCONFIG       (0x010)
-#define INTC_PS_PROTECTION      (0x04C)
-#define INTC_PS_IDLE            (0x050)
-#define INTC_PS_THRESHOLD       (0x068)
-#define INTC_PS_PENDING_IRQ0	(0x098)
-#define INTC_PS_PENDING_IRQ1	(0x0B8)
-#define INTC_PS_PENDING_IRQ2	(0x0D8)
-
-#endif /* __ASM_ARCH_OMAP_INTC_H */


