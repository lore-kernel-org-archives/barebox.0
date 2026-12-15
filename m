Delivery-date: Tue, 15 Dec 2026 15:14:08 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTI8-002F03-2Z
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:14:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 47ED4201F1A
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:14:08 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2C3xkTUL;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Cm4nAqhm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344048;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=eZT9+HjvH2YCikiVkdhk+KB/VyyDHliobf3PW/GjHwY=;
	b=FyeCNUeUsslOB7B43pT84gAE0CCu0dlcvMhmigWLPZrYkc3DmUFdvOzlQOQOZ25XaWb+Ol
	vTAEJpz09451ZU0RPWJBqDjsdnXN0MsLGrXm6B6llpp0fxJciY20TLJxr4/L8xbBNnriZY
	9J2az7f/HpX0Eo71qY0fAza7EauSR1GW9Icfs4qdejR2lv/Gl6PipSrBvm+j6N1h13lmWU
	LMDVeGEglWBlKORY1gkJZW8HzIS+HPBFml1En77l1cgvi8R7neooGWicKjrbbAbrdAmCd0
	4gzYSw1mMSiQZMVVsinFHxITfgo5dhUg9CzEfs8fA/p+oB++FFk0nPAVJXMstA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2C3xkTUL;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Cm4nAqhm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344048; a=rsa-sha256;
	cv=none;
	b=bMpM11zBgvK9ss0s3YzQaclOeTwk90MAbTEx3RLUGeD1tzP2L02eWoFag+E4916zcdP7lK
	r3qwcwf8DnzNOy+7ZqU576vH9I+A+oFOadQsaLuKTCVO+mPTA2VQ9PFxGLDslwt5jx/FxR
	IfspFqpGe6GL2fS2oLCZjh51vOuUCtWzMDWjvWX/wYMyP7bbEIjjRrJNN4DwhggpvXA3On
	IgVhgm1wennjwrPwVKEUCAShpgILFpJHgacAsUmibWf6nKUzLvAW5iicsNPiZm0jEbOAIW
	jk6oCZF2EnDFctAm3yIxAQ8cSdDtUsU6oC5ihlmiCdb8sheDx9riEcgGV7uqQg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eZT9+HjvH2YCikiVkdhk+KB/VyyDHliobf3PW/GjHwY=; b=2C3xkTULpFR1ie
	3cEONPMGmBNy7oQL7/9Eokg11IpCnshn1Ff6XauOgOTJHC9PPTYwY55QZEIHFmuVU9b4TraLLG8B+
	x5ZHkVioCPjNF5saYhuSQnP5tkh9wXXxBO9VaTmJkGf5+sfpD6onY/5mYLpIEqogEi7TD1E2gDDh8
	5xgHwI2LjsNb/u8ty1zn/96+n3BuDIuBpbi/r748nHuzfDT7MjxtZlxcdN2zyfzvpkh2OxO9UX2bn
	Ia5+HX0x3AGsWrs0Nvw0QAg/5cjOOugX+xvlj6xiIsFPhSUaBVrZSJZxaTdIy8xTA8TGhpsrnS9pk
	H2sH4c8AlhCs710A3Szw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF1-0000000Amsw-47F1;
	Tue, 15 Dec 2026 14:10:55 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEx-0000000Amlf-1GS4
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:54 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso7131101fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343849; x=1797948649; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZT9+HjvH2YCikiVkdhk+KB/VyyDHliobf3PW/GjHwY=;
        b=Cm4nAqhm7gyZTL7peFfC/4u+ooqED5iu/nlnsRaK2ymhK7jlYUzvAcMkSaWQeO6aWY
         8qNwHO6nVgBXMEjhTkWzXxO/qnR+iiGClOVtJF9IkuLm+vmj3kqKAAMf+juVGQxyvcQ9
         c6/BfiCQz2AJPHUlNwH2MW3YNLd4BFwP8sha7DI5x0WhEESLDY2FDeZiSYo13nP2KyaC
         JpOa1C9t+oEso9WrcRD/ptL6WuHn9pEZVVdq3+1PmP2sV2yu4/S+SeTq8aYAS18sTyHG
         cZiyN2dTINUqMAo0t0CnkHpTf+bAgFoXR7ObVi4HwPNRkBU2LZ0/mMgOIuQzh3R/PhXb
         SKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343849; x=1797948649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZT9+HjvH2YCikiVkdhk+KB/VyyDHliobf3PW/GjHwY=;
        b=E/9Qr5cKlcT/J2KoMZXtu9vk0V2I901ukcoBld+MPBhyE6m3Q2kfxlgcUckFYmbhIJ
         z5jpjkHarx2SEUokC5n3O0ffm2e4NFguwcU8car9Ot4F15SisGCnFNpB2CUcCP8/+O7r
         Y6pBabVsPB5h3JGB/sJhjB3e68haz3YTDf1kv7lBIg7D3EyTzTinwK+nCOre+4VVh74p
         Lt3yU3qcGo5HSJv0oUMbEjpoIe+cBVFHMnKDbqJLMMkweeXmShcvbU8vEGCh+YrikMpd
         btoOtyu6d6mNtSRc8//PAy/ATeuVtfT0jYPtZ8Z24Cpk8n8ZEM3WgtTdnBThWgy9ht9e
         homw==
X-Gm-Message-State: AB4q+uFPCy6hRjoojX1olyISA2sI26zcp9Y0lRIe+iIr+qncfSE5240R
	HSxMgJCz6TC57D8kJYxdrrUvR33OG/NRwBN7ewd6PItXs9q8KU1vE2EIjtMQzyDh
X-Gm-Gg: AZFdTZfVutHHD74jV5WHEl+rgxdARCuHcw/G9lFstKoBjDD/FsGEX2rMQ8S/cYns0Ww
	WWGHlR+58Vih8vkwO9R3g7VolXiwjvxZl/n7eKDHYJ0rz4gSNbEYKIab0A2BqQR2AzOcjD+XvJv
	gv5cDT/XEOMGzWqkO8+A+sd+rxafa4gohuEAurWffkjKuX+/5FXS6/KlFEC7tUC7zJeNkGe2tz7
	GtrmJe84U7Sgja6XswVhNhTEA50CEYY2H2ZpQOAZ1HL/V+CQ0eEFc6AXIfTReFzpK4y8SmQXEeW
	X8uOnxmD0Wpuix7km6iU1aUOCj4Sx+GDx0Il6tp8VeLr69R5Z6NjfL0aivy9XsiFvkeBM7NzMF0
	BHUWQDHCNRfQfDwN8gxcmx2FsUU3k6YQJX2qmCDvfIlDYlHwSCPYMZd35KtNFKSYsNwdYZ0g1mY
	NTC0B1TyjjzUICEEC/kGPWwRMylRud8tR/KcKqtOc9+worqeZsTNzhFsh7+UncufU0rwMyMRffs
	+jVRDHrRi2uaCWnPZeUB8rl+PF67jNXrOxtuAiY2utSRDT0YpyFMCs/V0LMFbv1w4jAY4ENF6nV
	FeejV5V+YVTtua1dIOBcjBUxOvBPvZ7Vf+miUBbLR5iqdy0yIr83AOKWPRGwIrLVZik/HzWRvqK
	7AkFwMj1Musl9288=
X-Received: by 2002:a05:651c:b24:b0:3ac:dda0:efdc with SMTP id 38308e7fff4ca-3b4c294d0a9mr27298041fa.16.1797343849171;
        Tue, 15 Dec 2026 06:10:49 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:48 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 07/17] ARM: mach-types: drop machine types of removed boards
Date: Tue, 15 Dec 2026 17:10:26 +0300
Message-ID: <20261215141036.2225194-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061051_445547_D69A2F9A 
X-CRM114-Status: GOOD (  16.50  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The machine_is_*() helpers are all defined with a CONFIG_MACH_*
    guard where the helper is empty when the board is not built. A number of
   the guarded symbols no longer exist in the tree at all, so the [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:230 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 47ED4201F1A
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::230:received];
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
X-Stat-Signature: 43ug8begaxxtp1s791snqy3h8xb7gtc6

The machine_is_*() helpers are all defined with a CONFIG_MACH_* guard
where the helper is empty when the board is not built.  A number of the
guarded symbols no longer exist in the tree at all, so the corresponding
machine_is_*() helper has been unconditionally 0 for a long time:

  CONFIG_MACH_ARMADA_XP_DB, CONFIG_MACH_BCM2708, CONFIG_MACH_CCWMX53,
  CONFIG_MACH_CSB337, CONFIG_MACH_MX51_BABBAGE, CONFIG_MACH_MX53_LOCO,
  CONFIG_MACH_MX6Q_SABRESD, CONFIG_MACH_OMAP3_BEAGLE,
  CONFIG_MACH_OMAP4_PANDA, CONFIG_MACH_PCAAXL2, CONFIG_MACH_PCAAXS1,
  CONFIG_MACH_PCM051, CONFIG_MACH_PFLA03, CONFIG_MACH_PICOCOM1,
  CONFIG_MACH_VAR_SOM_MX6, CONFIG_MACH_VMX53

Remove these dead blocks.  Two callers have to go as well, as their
conditions were compile-time constant:

  - at91_ether: the CSB337 MicroMonitor workaround for the "wrong" endian
    Ethernet address order is unreachable, keep the regular word order
    and drop the now unused asm/mach-types.h include

  - stm32mp13xx-dk: the early return was never taken, drop it and the
    include

Note that MACH_TYPE_OMAP3_BEAGLE stays: the beagle board uses it, and the
OMAP3 board support selects MACH_BEAGLE, not MACH_OMAP3_BEAGLE.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/boards/stm32mp13xx-dk/board.c |   3 -
 arch/arm/include/asm/mach-types.h      | 192 -------------------------
 drivers/net/at91_ether.c               |  25 +---
 3 files changed, 5 insertions(+), 215 deletions(-)

diff --git a/arch/arm/boards/stm32mp13xx-dk/board.c b/arch/arm/boards/stm32mp13xx-dk/board.c
index f2cf995e16..dc8bbe9966 100644
--- a/arch/arm/boards/stm32mp13xx-dk/board.c
+++ b/arch/arm/boards/stm32mp13xx-dk/board.c
@@ -3,12 +3,9 @@
 #include <driver.h>
 #include <init.h>
 #include <mach/stm32mp/bbu.h>
-#include <asm/mach-types.h>
 
 static int stm32mp13xx_dk_probe(struct device *dev)
 {
-	if (machine_is_pcaaxs1())
-		return 1;
 	stm32mp_bbu_mmc_fip_register("sd", "/dev/mmc0", BBU_HANDLER_FLAG_DEFAULT);
 	return 0;
 }
diff --git a/arch/arm/include/asm/mach-types.h b/arch/arm/include/asm/mach-types.h
index 0baf9b4baf..396986da53 100644
--- a/arch/arm/include/asm/mach-types.h
+++ b/arch/arm/include/asm/mach-types.h
@@ -89,18 +89,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_versatile_pb()	(0)
 #endif
 
-#ifdef CONFIG_MACH_CSB337
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_CSB337
-# endif
-# define machine_is_csb337()	(machine_arch_type == MACH_TYPE_CSB337)
-#else
-# define machine_is_csb337()	(0)
-#endif
-
 #ifdef CONFIG_MACH_SCB9328
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -185,18 +173,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_pm9263()	(0)
 #endif
 
-#ifdef CONFIG_MACH_OMAP3_BEAGLE
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_OMAP3_BEAGLE
-# endif
-# define machine_is_omap3_beagle()	(machine_arch_type == MACH_TYPE_OMAP3_BEAGLE)
-#else
-# define machine_is_omap3_beagle()	(0)
-#endif
-
 #ifdef CONFIG_MACH_AT91SAM9G20EK
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -245,18 +221,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_qil_a9260()	(0)
 #endif
 
-#ifdef CONFIG_MACH_PICOCOM1
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PICOCOM1
-# endif
-# define machine_is_picocom1()	(machine_arch_type == MACH_TYPE_PICOCOM1)
-#else
-# define machine_is_picocom1()	(0)
-#endif
-
 #ifdef CONFIG_MACH_AT91SAM9M10G45EK
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -329,18 +293,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_tny_a9g20()	(0)
 #endif
 
-#ifdef CONFIG_MACH_MX51_BABBAGE
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_MX51_BABBAGE
-# endif
-# define machine_is_mx51_babbage()	(machine_arch_type == MACH_TYPE_MX51_BABBAGE)
-#else
-# define machine_is_mx51_babbage()	(0)
-#endif
-
 #ifdef CONFIG_MACH_TNY_A9263
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -401,30 +353,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_pm9g45()	(0)
 #endif
 
-#ifdef CONFIG_MACH_OMAP4_PANDA
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_OMAP4_PANDA
-# endif
-# define machine_is_omap4_panda()	(machine_arch_type == MACH_TYPE_OMAP4_PANDA)
-#else
-# define machine_is_omap4_panda()	(0)
-#endif
-
-#ifdef CONFIG_MACH_ARMADA_XP_DB
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_ARMADA_XP_DB
-# endif
-# define machine_is_armada_xp_db()	(machine_arch_type == MACH_TYPE_ARMADA_XP_DB)
-#else
-# define machine_is_armada_xp_db()	(0)
-#endif
-
 #ifdef CONFIG_MACH_TX28
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -437,30 +365,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_tx28()	(0)
 #endif
 
-#ifdef CONFIG_MACH_BCM2708
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_BCM2708
-# endif
-# define machine_is_bcm2708()	(machine_arch_type == MACH_TYPE_BCM2708)
-#else
-# define machine_is_bcm2708()	(0)
-#endif
-
-#ifdef CONFIG_MACH_MX53_LOCO
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_MX53_LOCO
-# endif
-# define machine_is_mx53_loco()	(machine_arch_type == MACH_TYPE_MX53_LOCO)
-#else
-# define machine_is_mx53_loco()	(0)
-#endif
-
 #ifdef CONFIG_MACH_TX53
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -485,30 +389,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_ccmx53()	(0)
 #endif
 
-#ifdef CONFIG_MACH_CCWMX53
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_CCWMX53
-# endif
-# define machine_is_ccwmx53()	(machine_arch_type == MACH_TYPE_CCWMX53)
-#else
-# define machine_is_ccwmx53()	(0)
-#endif
-
-#ifdef CONFIG_MACH_VMX53
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_VMX53
-# endif
-# define machine_is_vmx53()	(machine_arch_type == MACH_TYPE_VMX53)
-#else
-# define machine_is_vmx53()	(0)
-#endif
-
 #ifdef CONFIG_MACH_DSS11
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -533,30 +413,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_beaglebone()	(0)
 #endif
 
-#ifdef CONFIG_MACH_PCAAXL2
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PCAAXL2
-# endif
-# define machine_is_pcaaxl2()	(machine_arch_type == MACH_TYPE_PCAAXL2)
-#else
-# define machine_is_pcaaxl2()	(0)
-#endif
-
-#ifdef CONFIG_MACH_MX6Q_SABRESD
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_MX6Q_SABRESD
-# endif
-# define machine_is_mx6q_sabresd()	(machine_arch_type == MACH_TYPE_MX6Q_SABRESD)
-#else
-# define machine_is_mx6q_sabresd()	(0)
-#endif
-
 #ifdef CONFIG_MACH_TQMA53
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -593,18 +449,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_cfa10036()	(0)
 #endif
 
-#ifdef CONFIG_MACH_PCM051
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PCM051
-# endif
-# define machine_is_pcm051()	(machine_arch_type == MACH_TYPE_PCM051)
-#else
-# define machine_is_pcm051()	(0)
-#endif
-
 #ifdef CONFIG_MACH_HABA_KNX_LITE
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -617,42 +461,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_haba_knx_lite()	(0)
 #endif
 
-#ifdef CONFIG_MACH_VAR_SOM_MX6
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_VAR_SOM_MX6
-# endif
-# define machine_is_var_som_mx6()	(machine_arch_type == MACH_TYPE_VAR_SOM_MX6)
-#else
-# define machine_is_var_som_mx6()	(0)
-#endif
-
-#ifdef CONFIG_MACH_PCAAXS1
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PCAAXS1
-# endif
-# define machine_is_pcaaxs1()	(machine_arch_type == MACH_TYPE_PCAAXS1)
-#else
-# define machine_is_pcaaxs1()	(0)
-#endif
-
-#ifdef CONFIG_MACH_PFLA03
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PFLA03
-# endif
-# define machine_is_pfla03()	(machine_arch_type == MACH_TYPE_PFLA03)
-#else
-# define machine_is_pfla03()	(0)
-#endif
-
 /*
  * These have not yet been registered
  */
diff --git a/drivers/net/at91_ether.c b/drivers/net/at91_ether.c
index e6d9e5ab98..0398e53cb1 100644
--- a/drivers/net/at91_ether.c
+++ b/drivers/net/at91_ether.c
@@ -18,7 +18,6 @@
 #include <mach/at91/hardware.h>
 #include <mach/at91/at91rm9200_emac.h>
 #include <mach/at91/board.h>
-#include <asm/mach-types.h>
 #include <linux/clk.h>
 #include <linux/mii.h>
 #include <errno.h>
@@ -254,25 +253,11 @@ static int at91_ether_set_ethaddr(struct eth_device *eth, const unsigned char *a
 {
 	int i;
 
-	/* The CSB337 originally used a version of the MicroMonitor bootloader
-	 * which saved Ethernet addresses in the "wrong" order.  Operating
-	 * systems (like Linux) know this, and apply a workaround.  Replicate
-	 * that MicroMonitor behavior so we avoid needing to make such OS code
-	 * care about which bootloader was used.
-	 */
-	if (machine_is_csb337()) {
-		at91_emac_write(AT91_EMAC_SA2H,
-				   (adr[0] <<  8) | (adr[1]));
-		at91_emac_write(AT91_EMAC_SA2L,
-				   (adr[2] << 24) | (adr[3] << 16)
-				 | (adr[4] <<  8) | (adr[5]));
-	} else {
-		at91_emac_write(AT91_EMAC_SA2L,
-				   (adr[3] << 24) | (adr[2] << 16)
-				 | (adr[1] <<  8) | (adr[0]));
-		at91_emac_write(AT91_EMAC_SA2H,
-				   (adr[5] <<  8) | (adr[4]));
-	}
+	at91_emac_write(AT91_EMAC_SA2L,
+			(adr[3] << 24) | (adr[2] << 16) |
+			(adr[1] <<  8) | (adr[0]));
+	at91_emac_write(AT91_EMAC_SA2H,
+			(adr[5] <<  8) | (adr[4]));
 
 	for (i = 0; i < 5; i++)
 		debug ("%02x:", adr[i]);


