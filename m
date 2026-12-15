Delivery-date: Tue, 15 Dec 2026 15:13:16 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHI-002Ex2-23
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 20FF9205CAA
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:16 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ig2TmEQJ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=H1tateo6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797343996;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=mb7G1wi1jVGjt4oOPhUP7wPBGaifB0jrPoR03sEtqB8=;
	b=VsJYgXUaox0wMAhAe0WsCbb0xysNgs6BA35KhDHfzALLTXW8NzS6solS7YO1EC0thbF5/G
	cj09bq0N1kQTk0BwoPXSItUp2637GFH+4iEH1kvzoZdAyJ/EdVBlftJFxVJJt/FcTyRNBQ
	jpe0Ncr3XnT6EI/x5/0E5NoCoqetjlqi2km8aVf35WLeIRq7Yo8mdSzfJVxWJs1rQv8a2o
	TyctdTuXsBS+8iP6bX4CjsTzfjwNqee6ES/lA+w1fpC4TIdPTKHhUpkQfvVPIDPdHEo3cG
	Jqf736Sa3ZWt5IYzeumDVzOyF73TUJ+MiHuA9MGcVvjLoB3rQyzfztizuVPunw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ig2TmEQJ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=H1tateo6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797343996; a=rsa-sha256;
	cv=none;
	b=dRO6BEnJDrc8M5HWF7+Nsxy35yxiBV0slNf7EFEVqtA+Mzk7AENuHlQfBpdhrUJ4eAolQp
	IX/O1JqILwCWFkYwC+OoEM5esOqNlT17l1Pk7Q/M1FUpEA/6HKR4m3l2jP62/BI/83WQUb
	2j61GIq08eyUZQzZ8AxlG9Ae2C65abXuNLNXfq9uGk/PigyJ7FXKCDDdqmBvuy46kFRy7p
	cwJfJ3SzVgqDRutwe3PWm4Fx1r1VEo/xYaDEm8gHK202mJ53pOTvzc+lTvIaDCstV6W7B5
	LFa2LrRenWAnZmTrKpCDTcQtYX8bl2k7suptlx3J3l9cHxKyTIErj1/+9SNa+w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mb7G1wi1jVGjt4oOPhUP7wPBGaifB0jrPoR03sEtqB8=; b=ig2TmEQJ/pGu2J
	/gVuSvUm1i8jasQBTPBafn8A66okp5qKLiKFP2eAD5IHbWZYdeJfEzCUaIKXV7dUihX74sFjhsb8X
	SllZJdNkra7yaQgkxXu/UOkt527z4BQzNcnDHiGrwgn9YaQOxgh41lW0dxx8k6HR7mq42y9Gvq2J2
	0JGQ+chUK44+wXA1S9/s74EPHIHMH4nSkKUobhPBj1DZhf09BW1qDiQjU7oQIGOhIlCOIxTNPG4X9
	DHSJq7YTVNyYjLxo3IqSMu3L3zVliQYt/0fw6/Cv6svUw2Kw266b1G2wjwsBFeS0xVTyzSSb4+UeY
	NL7V1f5F5BFXffvWUexA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFJ-0000000AnAh-1zyV;
	Tue, 15 Dec 2026 14:11:13 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF8-0000000Amz0-1CK9
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:11:07 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso7132471fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343860; x=1797948660; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mb7G1wi1jVGjt4oOPhUP7wPBGaifB0jrPoR03sEtqB8=;
        b=H1tateo6cAuEy2Gcgqi3wwymWr6vutM2sXVFqv1nbNlHKFA1fTHAXDW/fO6f/ZiqQE
         035iwm2CvXM/2sDGuPBRZ2Q6mICYA2dhHMi3thNWBw2X2v3S7Neehn1mjTXXtOR+VgFH
         UGQEzmwLkt6bFVEN0j7Q96mOkWYYYijUhzu7EvFN5eF6vPd0/r+EkFlaRBl054DsfTGC
         6byLRV8nbWH34sl3LH2AJD+PVvjE056yYN2+PXlkbhoPfw2Y1ZiwHElL3FlHVO1LWtrl
         6TaHhzdQKUxGavXf1kvpNtXoXXAtzeTmsU8l2KvVp5iOoz1Kunqy7RMGHMzYxIeKTkab
         yiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343860; x=1797948660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mb7G1wi1jVGjt4oOPhUP7wPBGaifB0jrPoR03sEtqB8=;
        b=TmfKxj92ggHb9rbU/45T5nLEqihr6PhvlGsEEM6YxE9TUY8Ze/dIon+CHoYgPY1oa6
         5r/Zsp8lzTyMl6/N/ix96/dsxSQPDfApQUCFbIZwWQKAXQc9aFCjdIpiy2zFIZQj5qx8
         dnSEWP+OylXsD0DO7i1DEpuSjowx1YyEM8mcCQJ312YzKNloconiPykfgJsTdJ/RAr2h
         VgwJR3Edx2njTqqzB3R7szEYszo4znEy3djQIPLwVuX7PwHlzsC432TPL04o+z5Qqpg7
         kcB2pBkJFzYdcpEiZHVnFxsrk7EjPi3FLqSRvrwdWCT1khA3O3Er4Tc3urOy9QtekKPO
         jL/g==
X-Gm-Message-State: AB4q+uETylZs0OBqEKmFydlOwuAS+s8eNUrae9y6G5g6OKx63J+zqrPe
	XkFJJRntzBfbKXw2LjoVkRiTT1sCAmbvo3uvJuLL6+Ia1ypgnmhIQlf8y/+WSUBu
X-Gm-Gg: AZFdTZcsCmH2R7E7nmLGGFdTXo636Z8aiuJ5X03xVVL2iZ48FDKUu8O0JtAFsyVSiao
	yb1aO7BkEFPX09dZigqiTJLmlBwPofHALKAvuLi/JE+wZvAbPSo+OqVSfryVJtqkTEVVKz0EaY5
	kJ51Tl5OOaVCKEm7o5ZlNerLLwAJyzQE+mXgQntWXwDN/PBxtyLazD0/0erc76PclJo17U2+f+H
	udOEp5/gWUBtGYY89PvRm+/KSvxYnoJveovkhDXWlTdY2Iy68njf7aDltv88oOkfR/xVweVrv9o
	xP4NHudZxk9VXCKSiS7oyh/e/E3RRV2QKD9ZcxS/uHXeKvZvzD1e5Z/ostDeuVzRwTngW81kfq2
	Bah0JknyKaPW0tCc9wSDEwoQMUpv3K6ubpAXOy0iWjYPrwRKu9YkQnkO1pRUdS7SlnzGQllS4q6
	TtveI+karqBrGihCeNH2E9N25YPusHIeIVXiQKf8Z9qKQU4dfUUXR5KN6Q/dCRW2JWEG+tQLmpO
	DzYV/G8JaacFHqsTxlf12JkWJoAo23n872FtLEhT8iySxyXh7bpzAs6O1G0123ZXFIJTE5Milzx
	uDS0mfdTkK28q1aYoP/SBYMfycF2Zs/W9dP2Xb8ny4yoJBhy0S7MpUmeaJNGCEmfPLrQzE4aU+H
	Jm/d4CkVcmtwcXkbK
X-Received: by 2002:a05:651c:1548:b0:3af:ef91:e00b with SMTP id 38308e7fff4ca-3b4c275d8edmr28453371fa.15.1797343860174;
        Tue, 15 Dec 2026 06:11:00 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:59 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 17/17] amba: drop the unused device creation helpers
Date: Tue, 15 Dec 2026 17:10:36 +0300
Message-ID: <20261215141036.2225194-18-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061103_681348_4A6E556D 
X-CRM114-Status: GOOD (  13.54  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The header still carries the API for creating AMBA devices
    from board code, but nothing in the tree uses it since amba_aphb_device_add()
    was removed and AMBA became OF-only. What is left is either dead or outright
    broken: 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22d listed in]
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
X-Rspamd-Queue-Id: 20FF9205CAA
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22d:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: ffm35fgktedzpwi87dok8in3fo6y6j3t

The header still carries the API for creating AMBA devices from board
code, but nothing in the tree uses it since amba_aphb_device_add() was
removed and AMBA became OF-only.

What is left is either dead or outright broken:

  - amba_driver_unregister(), amba_device_put() and
    amba_device_register() are declared, but never defined, so any
    caller would fail to link.

  - amba_device_alloc() has no caller outside of its own definition, and
    amba_device_add() is only called from the OF population code with a
    device that of_amba_device_create() allocated itself.

  - amba_pclk_enable(), amba_pclk_disable(), amba_config(), amba_part()
    and AMBA_CONFIG_BITS/AMBA_PART_BITS have no user at all.

  - AMBA_APB_DEVICE(), AMBA_AHB_DEVICE() and the __AMBA_DEV() helper
    they expand to initialize .init_name, a struct device member that
    does not exist anymore, so both macros cannot compile.

Drop the lot. amba_rev()/amba_manf() stay, they are used by the MMCI
driver.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/linux/amba/bus.h | 43 ----------------------------------------
 1 file changed, 43 deletions(-)

diff --git a/include/linux/amba/bus.h b/include/linux/amba/bus.h
index 7cbc4e653e..c2ecf2eb23 100644
--- a/include/linux/amba/bus.h
+++ b/include/linux/amba/bus.h
@@ -68,62 +68,19 @@ extern struct bus_type amba_bustype;
 	register_driver_macro(console,amba,drv)
 
 int amba_driver_register(struct amba_driver *);
-void amba_driver_unregister(struct amba_driver *);
 struct amba_device *amba_device_alloc(const char *, int id, resource_size_t, size_t);
-void amba_device_put(struct amba_device *);
 int amba_device_add(struct amba_device *);
-int amba_device_register(struct amba_device *, struct resource *);
 
 static inline void __iomem *amba_get_mem_region(struct amba_device *dev)
 {
 	return dev->base;
 }
 
-#define amba_pclk_enable(d)	\
-	(IS_ERR((d)->pclk) ? 0 : clk_enable((d)->pclk))
-
-#define amba_pclk_disable(d)	\
-	do { if (!IS_ERR((d)->pclk)) clk_disable((d)->pclk); } while (0)
-
-/* Some drivers don't use the struct amba_device */
-#define AMBA_CONFIG_BITS(a) (((a) >> 24) & 0xff)
 #define AMBA_REV_BITS(a) (((a) >> 20) & 0x0f)
 #define AMBA_MANF_BITS(a) (((a) >> 12) & 0xff)
-#define AMBA_PART_BITS(a) ((a) & 0xfff)
 
-#define amba_config(d)	AMBA_CONFIG_BITS((d)->periphid)
 #define amba_rev(d)	AMBA_REV_BITS((d)->periphid)
 #define amba_manf(d)	AMBA_MANF_BITS((d)->periphid)
-#define amba_part(d)	AMBA_PART_BITS((d)->periphid)
-
-#define __AMBA_DEV(busid, data)				\
-	{							\
-		.init_name = busid,				\
-		.platform_data = data,				\
-	}
-
-/*
- * APB devices do not themselves have the ability to address memory,
- * so DMA masks should be zero (much like USB peripheral devices.)
- * The DMA controller DMA masks should be used instead (much like
- * USB host controllers in conventional PCs.)
- */
-#define AMBA_APB_DEVICE(name, busid, id, base, data)	\
-struct amba_device name##_device = {				\
-	.dev = __AMBA_DEV(busid, data),			\
-	.res = DEFINE_RES_MEM(base, SZ_4K),			\
-	.periphid = id,						\
-}
-
-/*
- * AHB devices are DMA capable, so set their DMA masks
- */
-#define AMBA_AHB_DEVICE(name, busid, id, base, data)	\
-struct amba_device name##_device = {				\
-	.dev = __AMBA_DEV(busid, data),			\
-	.res = DEFINE_RES_MEM(base, SZ_4K),			\
-	.periphid = id,						\
-}
 
 #include <io.h>
 /*


