Delivery-date: Fri, 18 Dec 2026 14:34:55 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeY6p-003Ffl-0K
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:34:55 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 91ABD20065B
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:34:54 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yLde3dqe;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MUDQCcnh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600894; a=rsa-sha256;
	cv=none;
	b=ZjpiWoSCcsgeZyHQagq0Y65eDvrxfX9yhH8k67P01kb4e8cXKMgbeUBy2J5O5+XqoOF4en
	58Xv9EAwp9zrsvyKFeIehCkBrT8+hqq9H49jDoGWUIexqKanOm/3H02b0i2S7VTOzWqoWd
	L/7+cjizuADtvvwKhDk6IKgQewcLpB6qBcSWu9DdjkMTrjFjj6gAWtF2/SWa55hQtJPQPV
	E1fT42Z/NMDQvRSbNJGbd4RncBIpCAA2GScA47xleTzGHi2ot88gUCobQAR0B4dZbfdDb0
	3ZOPJJ1v+dKFo00McvNJJLFCbj82R1vtIOci8E44sJLSgnlA+gLcFZnHlO/NgQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yLde3dqe;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MUDQCcnh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600894;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=2FIEL7B7p/J9r0rBLFZpIIkoxkvl1DzmcI9T2oiBHiw=;
	b=KUsWE1Fo2KlKh5Wy0QW0pmjtE/bDRWB7K3wDEgLXahQXhPyv8I+ziwPRYny+fOEMGNWPfu
	jdvsxAOmrDnAOmRKjkA8WJvj5FdLDRviuOdJphEYE/TqGcmrHEkZejvF/K22V6Fxhli94P
	ls5zY1jm2vrApbXAJZj5Opi+TSAw2pSDdD5mHJNR8Y5D8THs4qy5mXYhMlkKRn9sGqwqrf
	RkfXbnTlccaM6Syp9ckCPy99eMwOZYO3oD89/O9av7RgVQArKa9UGPaTNXD9w7FUPmFe67
	+6bdOlgNWAlvcwXg4A0/joBwVd+OuLCuXk+QQzWAeuT0YVdcaWpGDkQlCvYd9g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2FIEL7B7p/J9r0rBLFZpIIkoxkvl1DzmcI9T2oiBHiw=; b=yLde3dqePeBfyJ
	QIFmIhhDFtwXq0pnYwwPw9RAXe2LpLavpH0pbJ3aG1/M/8YajfeKrQdA6HGQ5CQpu95tK66izrO9N
	zmvOgYm4fiKNCYL0bYEeMQ454Y1kztvhf5B2EBy7CbJNUGeSFihdqQ1Hcu8bkWGa8rWP5YMUShRAe
	u2JDck0jntzIjA3zge+fj8KZTFypIc1CNJDHX+bGgPekJVpcItg76o/ROdtIIYUheeFwLL3wcb5Zk
	7/Xhz+p/6FM2Pr5bakVnRmuhTmU3TamQrz3KZmjrDeBPjljG6S1WpTuvHpj+hltKDrz/Ll57ubxpT
	S3MOWybhqXr2RvNCtF6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXux-00000002Z32-0B0N;
	Fri, 18 Dec 2026 13:22:39 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuu-00000002Yyn-0SZ2
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:37 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11872445e9.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600154; x=1798204954; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FIEL7B7p/J9r0rBLFZpIIkoxkvl1DzmcI9T2oiBHiw=;
        b=MUDQCcnhkOCmxBPVIVRX+ZJlihkhsZgHHSaKmYmI0VqLTXVF5wQVTj+8ZVrdbXKXFl
         nnKvq/DjVZGz3E1Ty7fjWqToWQxNk5LGzbtLyx/9doQiKboXhuZ03hunLEyaOlO81yr9
         SQ7q0XiadA12dQi0eqTZ7UGJ6KsKJ0jobvRoIZvL61EoCI9OWgwsfoG3d1b5BPYc+W7C
         aiH4HyCSgrxE5pPGxM/6twqsGkqnPsgbV8dGA4066S9Ccw4BXPgBsBd0y6/b2dQFPDuO
         wdIG1eT8CuprgSboMws98S2XoBqtGaKvLTH21ZHk7PpHv3JZhy9TbsIPGDiXQEDIFqw3
         Bm1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600154; x=1798204954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FIEL7B7p/J9r0rBLFZpIIkoxkvl1DzmcI9T2oiBHiw=;
        b=furMDXJ02XS850QWGd/JAhsUKg1J7SQ5DEujA6zmmGjcPGKmYG4SQZqlnfEBfm56Rs
         Ypu2I2eZsspKwW0t6obCB3qWU8RK0vSGe50fC4AkbkPibgYL4Egk7b6K8t0n6/TG67FZ
         cLND9lBa/ueYQEDWTlaDowzaXmDRvnXdg5///Quu7v+Ijl24ZMs0qW8vQd2JL1bTygin
         Z7i6nmjhtMfNn8t77bC092oZimmatYfFgQExWqS0p/ckY0NmVHGoahbIQvDiUs2eipXU
         rB+kfHZhfaxC+eldKQezbp/BkXPds8OscT6A9jZ2vuzWrUxp8vRt0bQeKwupZeU7OWt8
         +cmQ==
X-Gm-Message-State: AB4q+uFEXsgiF1xmXZ7BL2qflOUlPck/UrQozMUO8MJQawCZerxdcUd0
	FZB4xaR1oVvRalLdHa+MzxdX79qSS9OX+oXiWRrFG3nG7fEGKYAvFn6QFDOL9faV
X-Gm-Gg: AZFdTZfcof8T5YI/UoGmoT5F64UVryIDoFQFP/aiLShEzGVJgdFB/TsVFY9zOkd5Ttb
	YM6nHxNtx78j8XERhfZH+ZQtqVWeK2fLZuyAKWFSOIrRiK3iw9bRYm1uPZ3gWvsJD8SkRs3Lknh
	Qv4SK7DqqAwwRTecAsyC0/vBliJSrdDEVBedlC8HjBBsbQY4xK0+Tn4TrmoKCtbDrwrKYzIKUCj
	WdWPUK2wIZQidn/Pbcj3IwKLIqf6Ip1Lhm/tvAHlYLONdg+WKKGhoGGA8SDNyljb3UiWcLATvvw
	gGqrRSias26x0I2fTj6ef/UooeIkVBaPKO/ZFDz2qVGsP8DUKPSBIPPBC6QIpcShgTyWqErKliW
	zjyptclfZ6yQ/vlT0H9aWzHk5wYCfluugNQPSnaJZs7p5peET8pCG/S0bvbP5mjXm7UTRCgVrdI
	yeVlO5wtSUOKh7jEw0HfWzzieOSWJTpjEGkZ2s48j4YMN4SDJs2zRbu7G8n6faPfyc7LUl6xJAq
	zW9MNSayHNLiUHClnzEjywCHZ0CpfHHEXc4hWtNte2WxN7DybRd6gv5sJNZeV2tfwQrjJ47e6y3
	NPyKnYq03vdvtu3VDHfoqzgzzCgGHMVaIWdmMuFDB0TaK/oz5YC0o/tJCweUc+MVHcsRTTzh8eN
	AmA9XnhLbbnZxxiQ=
X-Received: by 2002:a05:600c:6610:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd9e0ad8c7mr92463775e9.7.1797600153979;
        Fri, 18 Dec 2026 05:22:33 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:33 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 05/14] powerpc: mpc85xx: drop the dead unlock_ram_in_cache()
Date: Fri, 18 Dec 2026 16:22:11 +0300
Message-ID: <20261218132220.1828138-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052236_184513_997CB5C5 
X-CRM114-Status: GOOD (  10.86  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Nothing in the tree defines CFG_INIT_RAM_LOCK, so the extern
    declaration in asm/cache.h is always compiled out and the function itself
    is dead. Remove both. This also takes a dcblc out of start.S, whi [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32e listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 91ABD20065B
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	R_SPF_ALLOW(0.00)[+mx:c];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32e:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: kaanb8zta1pcxwuw9aodomtnzjuw9owp

Nothing in the tree defines CFG_INIT_RAM_LOCK, so the extern declaration
in asm/cache.h is always compiled out and the function itself is dead.
Remove both. This also takes a dcblc out of start.S, which the clang
integrated assembler does not implement.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/start.S    | 27 ---------------------------
 arch/powerpc/include/asm/cache.h |  3 ---
 2 files changed, 30 deletions(-)

diff --git a/arch/powerpc/cpu-85xx/start.S b/arch/powerpc/cpu-85xx/start.S
index f8e40d19da..6d2fb06c20 100644
--- a/arch/powerpc/cpu-85xx/start.S
+++ b/arch/powerpc/cpu-85xx/start.S
@@ -1231,33 +1231,6 @@ trap_init:
 _text_base:
 	.long TEXT_BASE
 
-.globl unlock_ram_in_cache
-unlock_ram_in_cache:
-	/* invalidate the INIT_RAM section */
-	lis	r3,(CFG_INIT_RAM_ADDR & ~(CACHELINE_SIZE-1))@h
-	ori	r3,r3,(CFG_INIT_RAM_ADDR & ~(CACHELINE_SIZE-1))@l
-	mfspr	r4,L1CFG0
-	andi.	r4,r4,0x1ff
-	slwi	r4,r4,(10 - 1 - L1_CACHE_SHIFT)
-	mtctr	r4
-1:	dcbi	r0,r3
-	dcblc	r0,r3
-	addi	r3,r3,CACHELINE_SIZE
-	bdnz	1b
-	sync
-
-	/* Invalidate the TLB entries for the cache */
-	lis	r3,CFG_INIT_RAM_ADDR@h
-	ori	r3,r3,CFG_INIT_RAM_ADDR@l
-	tlbivax	0,r3
-	addi	r3,r3,0x1000
-	tlbivax	0,r3
-	addi	r3,r3,0x1000
-	tlbivax	0,r3
-	addi	r3,r3,0x1000
-	tlbivax	0,r3
-	isync
-	blr
 
 .globl flush_dcache
 flush_dcache:
diff --git a/arch/powerpc/include/asm/cache.h b/arch/powerpc/include/asm/cache.h
index 29746fd194..0315f48621 100644
--- a/arch/powerpc/include/asm/cache.h
+++ b/arch/powerpc/include/asm/cache.h
@@ -39,9 +39,6 @@ extern void invalidate_icache(void);
 #define sync_caches_for_execution sync_caches_for_execution
 extern void sync_caches_for_execution(void);
 #endif
-#ifdef CFG_INIT_RAM_LOCK
-extern void unlock_ram_in_cache(void);
-#endif /* CFG_INIT_RAM_LOCK */
 #endif /* __ASSEMBLY__ */
 
 /* prep registers for L2 */
-- 
2.56.1



