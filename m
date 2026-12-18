Delivery-date: Fri, 18 Dec 2026 14:27:30 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXze-003FYp-0B
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:30 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 85363205BD2
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:29 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wq7muZNR;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ggkF6fe7;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600449; a=rsa-sha256;
	cv=none;
	b=DPujUyOaeQ8Dg7X9fyFjdunzAi5vZq7nqC4YoX7WSrEV1O+nu3/2JzLcAupiSxbom9lwrt
	G9q4eoLNZqq+0LAnfxaz2gOsNsJIxU/KGLfGI2HVjzkB8+3mqpOorSxmB4NgaGjsqjpWJA
	YODJMz+V9kNm+Lc2C61iDXYP5Y5ViwZcCIN4nAdbvbru9Nl6ZXzE6wYnGr5m5znMYaUbeI
	mjurrNQLmOFk2QcFwfoVKklq8+8c6NoQFsVShc1WP8u87kOVJPuw0Ij5UUh7Z1GyL/DWQo
	FqK9zkfYb2ajhFHlEinp97d+o3Wqys/EJvIGlP5QF5HP1OGr3DsXMhvnjqCZQA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wq7muZNR;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ggkF6fe7;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600449;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=RnVxsJmjwH8fAst5xWhS6glPnYS7SzYJ66xECV5dc3w=;
	b=PnrcHPOCnCFK0LoGvBrlBO+nBsSu6PI3LJWEVBs9E9fWoFzyZa71s6F7/N0jOpQjq7/5y6
	5ihB3QTeW45rtQx53NIWfUz0eILV9JLyV5W6Mn3Ylj12KIa5uYHHCz4aS2hNIeKsa1+G/Z
	QQWEhwXGC5kdocO4eHwq1LKD7xQU8NMco09dN7+pnFed9t0FB8YPQvle51AjpOwjG5WayB
	X4xO7sHH/camwo6eBYQkc+3UKs0U6/SnRNPeqdB30SnpdZtlnp4w1535/bL4iKeeEAIv/G
	T0nB88YIc4HVBz9758WMYS2gq3/XZEMt0JDZ7HoXiBCbPEHCN6x0BSrAW4hjtg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RnVxsJmjwH8fAst5xWhS6glPnYS7SzYJ66xECV5dc3w=; b=wq7muZNRTJvP5B
	dQAQnsfxTE594IV22BbjhhcKvHY0WOHb1rQNu1p3Ope/93jlP3xjQayll6KpK3mFuqDT/z4Ev723S
	kCKQkrY9maJV4s0WfIqGb4hKyylb0IQh8aOOwxJRQIKyCyCb3SKex0PX3exCEpeh9oLW3Zte+5wuA
	K5MGwOWSMEL4ULgyEYh0FJSIEiUJHP/1HeMJ15H12JDiwEoU4xOlxCuVoGHnj4zPY77zCtxXASxWX
	OOewH7OOQGqljYL3OnPQCKaoM5jlFA873gbFO9qhyBTySt+rd0+qivX9zuEV1PPshC5CcuwYdlccH
	9eFfMeab3q7F+CncmY6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv4-00000002ZDv-1CN5;
	Fri, 18 Dec 2026 13:22:46 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv1-00000002Z7y-03Fr
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:44 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a358881793so1255642f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600161; x=1798204961; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnVxsJmjwH8fAst5xWhS6glPnYS7SzYJ66xECV5dc3w=;
        b=ggkF6fe7DzIPUtVU0HFJpTmU7Zu/PpMC+k4IZ266jEMfR7r65uX7TyfBVdgkV7GhwB
         EHgcBpu5bT6aG9IjlGF5w8d59gu714xbsogZqZlC7R5EE2KUjr+Ya/W0XktnHh8DUocT
         yZQI9SMjlJC1DytSrcqxpdOAoJfmGMP0Lc5t7k07rezcXLzVwtbM3Lv8KTyVh8HX1hVa
         ildH6PlL4oaz4K+c4cDFh+aoXtGijUjJ/zdDuIpSyrsF+p+TtKr+JgHN5zndhNNy8wU3
         9JdtFTiJnCGOTSUCTp3SmjlawKhmPulEYKxAywfKb+i0yDE3vp1MJhxD7Yay4kqRFO3k
         gneg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600161; x=1798204961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RnVxsJmjwH8fAst5xWhS6glPnYS7SzYJ66xECV5dc3w=;
        b=21UXlUDgUHtaNRb9Jw5AU34Na+zroJ/4qM9kmRNnR9458/S6hAJKRCCVPa4Akc1J9j
         7ODyo1lAFidt38DNRD0BEVHpc7uU8jufC8LsvgEpZ6bglsagmluBZrhiouC7+aAxT81r
         7XhgoqM8hR/ZdYA2PwtmAGDSjlbZZmMxTe+31zF0pl2W2T3S13RKlkAxWJtB6G2PEiYP
         f7mvv0v1jIgsQYvjyW++buSW0Xt/EPCXo4l1Ymb5kS0ELcHOB9am4DDtP/esWJjFGErw
         lwpzbUp/PFVaQvG/nwRkM6t9mnJ8/83mqtmDYqSwkgFUgoplcIp2iKaIFP3eaFGr7o+g
         P4cA==
X-Gm-Message-State: AB4q+uGJK1F9ZPTCLKKuCZkdwTAzMsDAcLRxt1QuFX7/fhqftZra77nz
	hOc3B8F79oxHEt3uX6EbbQdKyfvvvVA9vkioF3qkVzOtcHqnRWH/CFYrqn9WXdRx
X-Gm-Gg: AZFdTZf9kqz1T8Yj04zoZVNquLdSZE+rsmY1txIb2r/nZWpGGcnjYNEKgMJJsPHrghd
	MeInbONquljgZqcvLfGUK0I4SNnFEGPWnJEL1OFrpCQ+CFxSSWRrJGmynrts0AS8AZV3jsjDE3b
	tEM08Q1ykBb0AiKIAdHXuf+0u6igYQ85LgfQ7lWcRpNga69Bz7O2Y8zk+X+ECz6Rw/hGqPxXS9n
	xHRaEOtheIRLjPDd+qyQtFXBld7A68sVRaOHxN00muNFBmJ3xbssvOW15JbpjDhHKoyGsGRFM/h
	okXuWyMSgLF2mhvLzAO8yzsMnpJnV2mITx27Xy22SjjRo5CVlTVNLta74Ya5vdgUWp2y/acv5cF
	h39II2V47xQKQ/+Vc/wrrWnpzeZ7nPccf2mkF2XKfB3/gEVbIRuBf+C8FlPXQRtDntbl5OV2UG9
	KBYhKMWuR0RobLPxD03p2VzEQL244F+8lcVXBLpe8RZynvkBNoVcA33gcXF/4Jr8TjNxwLEmpOo
	/z91A2P+1VrumkPDg333RxwfQc+G/B61MwbHEzqq4zXP05Za8+o8kplZrCX3E7ZG57hps8yEPfx
	xmj0PncRq3+Smn8GqUfgxHviPUFtxiULcpOrmlUl1FqqI9+Y/KFW6ANWWdWWYVIkUBKtusSJ+kf
	39vnBlBGlVHr2X/k=
X-Received: by 2002:a05:6000:2c02:b0:490:411a:1eed with SMTP id ffacd0b85a97d-4ed715787d0mr3500710f8f.39.1797600161127;
        Fri, 18 Dec 2026 05:22:41 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:40 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 11/14] powerpc: drop the sectoff relocation from the got2 fixup loops
Date: Fri, 18 Dec 2026 16:22:17 +0300
Message-ID: <20261218132220.1828138-12-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052243_070327_88F43A3E 
X-CRM114-Status: GOOD (  12.21  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The two relocation loops in the hand written entry code ask
    the assembler for the section offset of __got2_entries and __fixup_entries:
    li r0,__got2_entries@sectoff@l Both symbols are absolute values provided
   by the linker script, so their section offset and their value are the same
    number. The modulo relocations that @sectoff selects (R_PPC_SECTOFF_LO) are
    a GNU a [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:429 listed in]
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
X-Rspamd-Queue-Id: 85363205BD2
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 41phtm791p4rq1w4rxofj7kehuczw1wd

The two relocation loops in the hand written entry code ask the assembler
for the section offset of __got2_entries and __fixup_entries:

  li	r0,__got2_entries@sectoff@l

Both symbols are absolute values provided by the linker script, so their
section offset and their value are the same number. The modulo relocations
that @sectoff selects (R_PPC_SECTOFF_LO) are a GNU as extension, and the
integrated assembler of clang rejects the suffix outright:

  error: invalid variant 'sectoff@l'

Use the plain @l variant instead, which yields R_PPC_ADDR16_LO. For an
absolute symbol the linked immediate is bit for bit identical, which was
verified by comparing the .text of p2020rdb built with and without the
change: the images are identical except for the build timestamp.

This unblocks the pcm030 and the p2020rdb/p1010rdb builds up to the next
clang barrier in the same file.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/start.S     | 4 ++--
 arch/powerpc/mach-mpc5xxx/start.S | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/cpu-85xx/start.S b/arch/powerpc/cpu-85xx/start.S
index a2a488d9bc..a0d1eee18c 100644
--- a/arch/powerpc/cpu-85xx/start.S
+++ b/arch/powerpc/cpu-85xx/start.S
@@ -1095,7 +1095,7 @@ in_ram:
 	 * Adjust got2 pointers, no need to check for 0, this code
 	 * already puts a few entries in the table.
 	 */
-	li	r0,__got2_entries@sectoff@l
+	li	r0,__got2_entries@l
 	la	r3,GOT(_GOT2_TABLE_)
 	lwz	r11,GOT(_GOT2_TABLE_)
 	mtctr	r0
@@ -1112,7 +1112,7 @@ in_ram:
 	 * Now adjust the fixups and the pointers to the fixups
 	 * in case we need to move ourselves again.
 	 */
-	li	r0,__fixup_entries@sectoff@l
+	li	r0,__fixup_entries@l
 	lwz	r3,GOT(_FIXUP_TABLE_)
 	cmpwi	r0,0
 	mtctr	r0
diff --git a/arch/powerpc/mach-mpc5xxx/start.S b/arch/powerpc/mach-mpc5xxx/start.S
index aaa19d6be8..9e48386991 100644
--- a/arch/powerpc/mach-mpc5xxx/start.S
+++ b/arch/powerpc/mach-mpc5xxx/start.S
@@ -355,7 +355,7 @@ in_ram:
 	 * Adjust got2 pointers, no need to check for 0, this code
 	 * already puts a few entries in the table.
 	 */
-	li	r0,__got2_entries@sectoff@l
+	li	r0,__got2_entries@l
 	la	r3,GOT(_GOT2_TABLE_)
 	lwz	r11,GOT(_GOT2_TABLE_)
 	mtctr	r0
@@ -370,7 +370,7 @@ in_ram:
 	 * Now adjust the fixups and the pointers to the fixups
 	 * in case we need to move ourselves again.
 	 */
-2:	li	r0,__fixup_entries@sectoff@l
+2:	li	r0,__fixup_entries@l
 	lwz	r3,GOT(_FIXUP_TABLE_)
 	cmpwi	r0,0
 	mtctr	r0
-- 
2.56.1



