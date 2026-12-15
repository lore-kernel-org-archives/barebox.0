Delivery-date: Tue, 15 Dec 2026 15:23:54 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTRa-002F6W-0v
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:23:54 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 8980320297B
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:23:53 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Jjfmp5a3;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=usUxGn42;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344633;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=1wZ/jlw2QpsW4bKTsiqE6Ts/19eTrhDgHJUjsP0FL5o=;
	b=H5AkUXNQP36wo3JpROq4dtUB05Wbu/QDgaBhVWVjZZM8a3DXEVwoMSOIYsp+IpAKbu9fuQ
	HqjyuSaPfvFo8jvx9sYbboLmTd1VUT5PjnHKScC5dQKsPYcnaoEweqgQhED8NA4euDH5gU
	A9GC3phtUUgH5OJ1URdzRfu2tVFvOgidBHM6InbZjW5ivYspV6T/ntse3Vzf+tp5SZ5UEf
	sJGtsTv0QAgXtXf7AQqA74Hb/MxyYaxWJU3z2cNkh4VibhV+mBvuGUClTxBHLul0MeiiKS
	Nl8IbT2N1FiJR8sAYYhgU4LcQEM3bqVufBDi+nY5q0EKWJTqq1bp3qj08gz2Og==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Jjfmp5a3;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=usUxGn42;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344633; a=rsa-sha256;
	cv=none;
	b=bJLJ8vcVOpYy0WiAb23nTcX3qFofMroQ8C1HLZEbGFOtUeIQKrkP486b8kcGxt2sGnwpB/
	n+Rt9LQ+vSw0sJX4sePtDJaKp6E1sCLe+CEmqkR3nzNuGUanwzVARvI/er3Vt5W8wl17az
	cSck2sr7RoJawWyrnZTy6XTzUfy9Rz9flCqYqAmmJcIw6LYCpg/RVfHwgMUN2tS9HXrsMb
	EJVLfEQo0LnHo/SR8rvM3Fc7AoSo/radG+RN1K1Pd722lyirPZABIxbAnJLyVyFxw/oYFN
	0R6fTpN/bcTl1j5bLMGRd7fBgcJ2vdL0Hq9Q4M7I1ojNloU4I+mhfUrZ/zzMUg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1wZ/jlw2QpsW4bKTsiqE6Ts/19eTrhDgHJUjsP0FL5o=; b=Jjfmp5a3S6U1IU
	WdnwvxBN7EQIDPAH5CCC+yK76qix9YGMf0aMUlGiNmVW+PVbtTaUvpYqoP+wYVutRCqyzGS20JMry
	mZz1rkbL0f1G/fVtbvEll6aRJHDg5Z10+XYicwvR4CbavZEvvsQU+uWutC3JCXO4dWrNE6dh5N/HA
	RIhQhVADktWFaaYIKim+2oORbIJmjczAXhZDvmTttmatQ7zqrlmxidxSBpcHsF6P1wvtjTKTILKu9
	fBQ8Ffice8SJZZ720dsA9MP/PhPfSzRyqyAspmewp7VJ9YDVjrfkTzQlT4p7pc+V1nk2bKP8Ive2e
	YpC+LRPkNmVmICz/1uXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF4-0000000AmvV-16QO;
	Tue, 15 Dec 2026 14:10:58 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEy-0000000Amn3-2tQC
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:55 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so8421571fa.3
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343850; x=1797948650; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1wZ/jlw2QpsW4bKTsiqE6Ts/19eTrhDgHJUjsP0FL5o=;
        b=usUxGn42AmXUwRmAqrnUproFF5A2hpbuecRJfZgWFIxZs4klzj361xdKu6dntRPJv1
         Ia0KWvYsf5xkmBSzCU+tt94PhAIciMj9KS2VqsNTBiroCabfB99JoExjRGVsNCQi9Q90
         mGNWYd+Y9eP5NekkDB5jmFUoD+0iD1OlayvAnRW1JVCr6+IRZhCvBHq9vxV84EDoTfeq
         RbMiOA5THdcjG6L7svlMel0vE+U74m1+LgcCQ4watOi28UmK7Q+puthzQRnCU8PYoo57
         VqSJA2K19ibWTBTHsFHN9fBcvAuykh9RvjbyixYckdF5JvblCpnp47xmTuoBpmRE+UAQ
         WiJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343850; x=1797948650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wZ/jlw2QpsW4bKTsiqE6Ts/19eTrhDgHJUjsP0FL5o=;
        b=kAJo4YMdc9UKY1snfjc/aZxjs3AUBtBRtm6CU2Q7Q/QeSVn7FYgRiPlQmLv34WADrJ
         H+MegcRHcA9TTaNMVdSU/eeJ2VrjJ0mDNk+mL3r6IT37AHhESCH6aJ6B0aTEPh2fnpzm
         EvrqcUwOOsvsUEqNVEbBkfyItF9PHbRdbwL56hl7eBzroq1lsk9ifJFSXiDOimxtke4L
         PYaEQLxbntTbEmX30wIJ0KUbwXZTgV4uoen3+VrvGtKJWRuSKaRa+jUkRptVCoPhQds9
         mMi61LTfyQ8strwxRBjuCzR8IuYYfWFfyggqPLJJ0zw7BPBeixenxZXbHt2ZMRl+qDVn
         8Qog==
X-Gm-Message-State: AB4q+uHX7tEKrFHA+ONSK0/azXxprs/UrqW9Wyrp4ey8Q1Ca+0GuWy0G
	TukwiLWzkUmEVvOFY8AK8HUQD3kpl+gezuL8LdTokmcmFko8zPSZzCvwVZqyIub2
X-Gm-Gg: AZFdTZcseJZDUHFcQcvnt57Q3/JAN/sLIdKVuHmH6zU1iQqLcEN+Prensuqyr2KKyFk
	guJ0xFIs6hclm6S4qgvpPKvp2WXaCRHkbGezK83n65Gkmoqb47qAfZWUAaQe5WwR90uuhWl3jwA
	VYVRWUpl/0IAkffKOrQWt7050nEl8qLx45SFJMRWoQfUNHyi5M3JrgHMNH1wyTqGN4WrbCgtt6Q
	Hkq21dMQQ8zmw+l16NVP+I2dj1sEsYKbmoL514bYmpJ8EjHQJM1FAW3TYFObm7KczGkLVdhZ9zE
	LjZnZHAE0GXuVL51sBiB78soWmC1qyOsd9jhqb5MWmKnFi4W7trv5yyxw/WUttvLMkgxXQ+owfa
	Jz02D8TE4jhpASmTfDusVWm43xQp8S/kIZq6CbXqLMe7vAZ2ebeLj9ddE4mwoC6PqcmPhP3nzYV
	FFHAW/Nbq3cKH25dyxJP4j/UUwAf8SFiWIqEavReMAT0dzxY3XjHHjlL05Oj09K206PnciO+vZI
	SbSQ9xX7Kl5H7syTYp2c/FWqHjd39KC9bwMMWxywj8rFuDxncU+mPe6uGjZ3g2uD1Bp/Y7qD0lW
	fr45nKKIG73EysssSXac15pmtaz/TWkf4cIYDQ+pmU3ApY3zgya4M+AMtCX79efUWbiHasPU6TZ
	735lM9iOVL5dFS8Yd
X-Received: by 2002:a2e:a905:0:b0:3b0:2257:511e with SMTP id 38308e7fff4ca-3b874b3f531mr8572381fa.14.1797343850174;
        Tue, 15 Dec 2026 06:10:50 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:49 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 08/17] ARM: mach-types: drop machine types and helpers nobody uses
Date: Tue, 15 Dec 2026 17:10:27 +0300
Message-ID: <20261215141036.2225194-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061052_799822_5DEE339F 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  After the machine types of removed boards are gone, another
    20 MACH_TYPE_* definitions and 21 machine_is_*() helpers have no user left
    in the tree at all: - the MACH_TYPE_* macros are referenced neither directly
    nor from a machine_is_*() helper, because the corresponding helper block
   is gone as well. Most of them are PXA, EP93xx and OMAP leftovers from [...]
    
 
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
                             [2a00:1450:4864:20:0:0:0:22d listed in]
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
X-Rspamd-Queue-Id: 8980320297B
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: zcmysdueb86zyp7dtmcg591s17egq8gf

After the machine types of removed boards are gone, another 20
MACH_TYPE_* definitions and 21 machine_is_*() helpers have no user left
in the tree at all:

  - the MACH_TYPE_* macros are referenced neither directly nor from a
    machine_is_*() helper, because the corresponding helper block is
    gone as well.  Most of them are PXA, EP93xx and OMAP leftovers from
    commits 2584be010d ("ARM: remove PXA boards") and b93f8a06c8
    ("ARM: remove non PBL OMAP boards").

  - the machine_is_*() helpers that no C file calls.  The boards still
    register their machine type directly via MACH_TYPE_*, or not at all,
    so the helpers are dead code.

This shrinks the header from 621 to 199 lines.  Build tested with
at91_multi, multi_v5_v6, multi_v7, omap, imx_v7 and rpi.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/include/asm/mach-types.h | 272 ------------------------------
 1 file changed, 272 deletions(-)

diff --git a/arch/arm/include/asm/mach-types.h b/arch/arm/include/asm/mach-types.h
index 396986da53..f9eb6514dc 100644
--- a/arch/arm/include/asm/mach-types.h
+++ b/arch/arm/include/asm/mach-types.h
@@ -11,30 +11,14 @@ extern unsigned int __machine_arch_type;
 #endif
 
 /* see arch/arm/kernel/arch.c for a description of these */
-#define MACH_TYPE_LUBBOCK              89
 #define MACH_TYPE_VERSATILE_PB         387
-#define MACH_TYPE_CSB337               399
-#define MACH_TYPE_MAINSTONE            406
-#define MACH_TYPE_NOMADIK              420
-#define MACH_TYPE_EDB9312              451
-#define MACH_TYPE_EDB9301              462
-#define MACH_TYPE_EDB9315              463
 #define MACH_TYPE_SCB9328              508
-#define MACH_TYPE_EDB9302              538
-#define MACH_TYPE_EDB9307              607
 #define MACH_TYPE_AT91RM9200EK         705
-#define MACH_TYPE_PCM027               732
-#define MACH_TYPE_EDB9315A             772
 #define MACH_TYPE_AT91SAM9261EK        848
 #define MACH_TYPE_AT91SAM9260EK        1099
-#define MACH_TYPE_EDB9302A             1127
-#define MACH_TYPE_EDB9307A             1128
 #define MACH_TYPE_PM9261               1187
 #define MACH_TYPE_AT91SAM9263EK        1202
-#define MACH_TYPE_ZYLONITE             1233
-#define MACH_TYPE_MIOA701              1257
 #define MACH_TYPE_PM9263               1475
-#define MACH_TYPE_OMAP3EVM             1535
 #define MACH_TYPE_OMAP3_BEAGLE         1546
 #define MACH_TYPE_AT91SAM9G20EK        1624
 #define MACH_TYPE_USB_A9260            1709
@@ -53,8 +37,6 @@ extern unsigned int __machine_arch_type;
 #define MACH_TYPE_TX25                 2177
 #define MACH_TYPE_MX23EVK              2629
 #define MACH_TYPE_PM9G45               2672
-#define MACH_TYPE_OMAP4_PANDA          2791
-#define MACH_TYPE_PCAAL1               2843
 #define MACH_TYPE_ARMADA_XP_DB         3036
 #define MACH_TYPE_TX28                 3043
 #define MACH_TYPE_BCM2708              3138
@@ -63,10 +45,8 @@ extern unsigned int __machine_arch_type;
 #define MACH_TYPE_CCMX53               3346
 #define MACH_TYPE_CCWMX53              3348
 #define MACH_TYPE_VMX53                3359
-#define MACH_TYPE_PCM049               3364
 #define MACH_TYPE_DSS11                3787
 #define MACH_TYPE_BEAGLEBONE           3808
-#define MACH_TYPE_PCAAXL2              3912
 #define MACH_TYPE_MX6Q_SABRESD         3980
 #define MACH_TYPE_TQMA53               4004
 #define MACH_TYPE_IMX233_OLINUXINO     4105
@@ -89,90 +69,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_versatile_pb()	(0)
 #endif
 
-#ifdef CONFIG_MACH_SCB9328
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_SCB9328
-# endif
-# define machine_is_scb9328()	(machine_arch_type == MACH_TYPE_SCB9328)
-#else
-# define machine_is_scb9328()	(0)
-#endif
-
-#ifdef CONFIG_MACH_AT91RM9200EK
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_AT91RM9200EK
-# endif
-# define machine_is_at91rm9200ek()	(machine_arch_type == MACH_TYPE_AT91RM9200EK)
-#else
-# define machine_is_at91rm9200ek()	(0)
-#endif
-
-#ifdef CONFIG_MACH_AT91SAM9261EK
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_AT91SAM9261EK
-# endif
-# define machine_is_at91sam9261ek()	(machine_arch_type == MACH_TYPE_AT91SAM9261EK)
-#else
-# define machine_is_at91sam9261ek()	(0)
-#endif
-
-#ifdef CONFIG_MACH_AT91SAM9260EK
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_AT91SAM9260EK
-# endif
-# define machine_is_at91sam9260ek()	(machine_arch_type == MACH_TYPE_AT91SAM9260EK)
-#else
-# define machine_is_at91sam9260ek()	(0)
-#endif
-
-#ifdef CONFIG_MACH_PM9261
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PM9261
-# endif
-# define machine_is_pm9261()	(machine_arch_type == MACH_TYPE_PM9261)
-#else
-# define machine_is_pm9261()	(0)
-#endif
-
-#ifdef CONFIG_MACH_AT91SAM9263EK
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_AT91SAM9263EK
-# endif
-# define machine_is_at91sam9263ek()	(machine_arch_type == MACH_TYPE_AT91SAM9263EK)
-#else
-# define machine_is_at91sam9263ek()	(0)
-#endif
-
-#ifdef CONFIG_MACH_PM9263
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PM9263
-# endif
-# define machine_is_pm9263()	(machine_arch_type == MACH_TYPE_PM9263)
-#else
-# define machine_is_pm9263()	(0)
-#endif
-
 #ifdef CONFIG_MACH_AT91SAM9G20EK
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -209,30 +105,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_usb_a9263()	(0)
 #endif
 
-#ifdef CONFIG_MACH_QIL_A9260
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_QIL_A9260
-# endif
-# define machine_is_qil_a9260()	(machine_arch_type == MACH_TYPE_QIL_A9260)
-#else
-# define machine_is_qil_a9260()	(0)
-#endif
-
-#ifdef CONFIG_MACH_AT91SAM9M10G45EK
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_AT91SAM9M10G45EK
-# endif
-# define machine_is_at91sam9m10g45ek()	(machine_arch_type == MACH_TYPE_AT91SAM9M10G45EK)
-#else
-# define machine_is_at91sam9m10g45ek()	(0)
-#endif
-
 #ifdef CONFIG_MACH_USB_A9G20
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -257,18 +129,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_qil_a9g20()	(0)
 #endif
 
-#ifdef CONFIG_MACH_CHUMBY
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_CHUMBY
-# endif
-# define machine_is_chumby()	(machine_arch_type == MACH_TYPE_CHUMBY)
-#else
-# define machine_is_chumby()	(0)
-#endif
-
 #ifdef CONFIG_MACH_TNY_A9260
 # ifdef machine_arch_type
 #  undef machine_arch_type
@@ -317,138 +177,6 @@ extern unsigned int __machine_arch_type;
 # define machine_is_at91sam9g10ek()	(0)
 #endif
 
-#ifdef CONFIG_MACH_TX25
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_TX25
-# endif
-# define machine_is_tx25()	(machine_arch_type == MACH_TYPE_TX25)
-#else
-# define machine_is_tx25()	(0)
-#endif
-
-#ifdef CONFIG_MACH_MX23EVK
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_MX23EVK
-# endif
-# define machine_is_mx23evk()	(machine_arch_type == MACH_TYPE_MX23EVK)
-#else
-# define machine_is_mx23evk()	(0)
-#endif
-
-#ifdef CONFIG_MACH_PM9G45
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_PM9G45
-# endif
-# define machine_is_pm9g45()	(machine_arch_type == MACH_TYPE_PM9G45)
-#else
-# define machine_is_pm9g45()	(0)
-#endif
-
-#ifdef CONFIG_MACH_TX28
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_TX28
-# endif
-# define machine_is_tx28()	(machine_arch_type == MACH_TYPE_TX28)
-#else
-# define machine_is_tx28()	(0)
-#endif
-
-#ifdef CONFIG_MACH_TX53
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_TX53
-# endif
-# define machine_is_tx53()	(machine_arch_type == MACH_TYPE_TX53)
-#else
-# define machine_is_tx53()	(0)
-#endif
-
-#ifdef CONFIG_MACH_CCMX53
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_CCMX53
-# endif
-# define machine_is_ccmx53()	(machine_arch_type == MACH_TYPE_CCMX53)
-#else
-# define machine_is_ccmx53()	(0)
-#endif
-
-#ifdef CONFIG_MACH_DSS11
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_DSS11
-# endif
-# define machine_is_dss11()	(machine_arch_type == MACH_TYPE_DSS11)
-#else
-# define machine_is_dss11()	(0)
-#endif
-
-#ifdef CONFIG_MACH_BEAGLEBONE
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_BEAGLEBONE
-# endif
-# define machine_is_beaglebone()	(machine_arch_type == MACH_TYPE_BEAGLEBONE)
-#else
-# define machine_is_beaglebone()	(0)
-#endif
-
-#ifdef CONFIG_MACH_TQMA53
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_TQMA53
-# endif
-# define machine_is_tqma53()	(machine_arch_type == MACH_TYPE_TQMA53)
-#else
-# define machine_is_tqma53()	(0)
-#endif
-
-#ifdef CONFIG_MACH_IMX233_OLINUXINO
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_IMX233_OLINUXINO
-# endif
-# define machine_is_imx233_olinuxino()	(machine_arch_type == MACH_TYPE_IMX233_OLINUXINO)
-#else
-# define machine_is_imx233_olinuxino()	(0)
-#endif
-
-#ifdef CONFIG_MACH_CFA10036
-# ifdef machine_arch_type
-#  undef machine_arch_type
-#  define machine_arch_type	__machine_arch_type
-# else
-#  define machine_arch_type	MACH_TYPE_CFA10036
-# endif
-# define machine_is_cfa10036()	(machine_arch_type == MACH_TYPE_CFA10036)
-#else
-# define machine_is_cfa10036()	(0)
-#endif
-
 #ifdef CONFIG_MACH_HABA_KNX_LITE
 # ifdef machine_arch_type
 #  undef machine_arch_type


