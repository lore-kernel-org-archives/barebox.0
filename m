Delivery-date: Thu, 17 Dec 2026 16:43:24 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDdc-002wdb-1X
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:43:24 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E4B44205AA1
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:43:19 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gyXyCM1e;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mI7OZSNX;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522200; a=rsa-sha256;
	cv=none;
	b=FvYCCSbEB8Yj3tegs9rK6KQRUhHW/nWru9CrqQtKf3xI4c3OW5v8Jp1TO/SPkJFBz47z3J
	WTBQgfWY5b8f3qe6Qm+n0ugkhGhfJo/A8G5BNh7Y61AQKvPVQLFPtPYzYvQWeBAQ82OcOv
	rrAu1+tYBzSZKxeHkdRKNxxwCM8zOh0TB9xixRtSoqcPP2qiLtWYt0solS8p5qKVAnmr0S
	3LZoewGU5fqYO2WfUmYaH02W/hI1t00WXNJhxGq/sjG0kjEQejraHIKnKUh7QHQ78acM1e
	OCRMo8OjTDNMgrV0VV9pzAqzPrfcc5pG37FtI5PUOvL7FmQMm5oEjjkRQ8Nn4A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gyXyCM1e;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mI7OZSNX;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522200;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=7RKp63VCiVIAaYyS9TPJwIQqfQFGQbgg+V8ThkEt5E8=;
	b=GSqcwAFwnndqcDwYO1DD9RFZUqX6G8+UsxgrMfCVaVGNAdQ5GLk102eeDTZwVTfBzC/xkT
	1Y2bulI+z+v3hzSR47X0cmDxYnfW1F4v/+VySmuPJ16BKI4JmDdReTZbIQi1EXRvT14sdh
	re0jix6zp3S1I+G7B+qnw69Vqfxc2EWT5dJl0SD0pa7VPjTva4gbsgNkvUns5MQ3ParXz7
	eJcR9uniHU2yapEMO8mOpjau20P2rSu04Dm50zMy/Mnx++A3hXcpakd1tFZTsFk7CB6pGz
	hdiaHLd2VuaPJG8xqSEopTaCihnasxvciyGff/vda0re5YWX7npnzwUE0wESSg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7RKp63VCiVIAaYyS9TPJwIQqfQFGQbgg+V8ThkEt5E8=; b=gyXyCM1eJeHfwK
	ctM0UYWvTOD8z8uerr06dRGUD2RPrQlCBZswFHP50lp9CQTSvfhn5dgob1H4Uni6Qq8zyqTsrLmpX
	cf4yui2MFKxZvUxlSm/j50UKRw6apskkpBZYBD8P7t/VCjAvDcqpbHOA0t1cXXNfhLYmwI89BtdFE
	uBZJAZt4dl1ms24gecAy/S/sGn4/mmX2hGugHgEckxy4bm4ba76mOqSCLTzMW6iAi74KU1zT5I/aj
	HdPYGItxaYhaK0+5jswj6ocROHPD/ZPH+9AkUSseXumfivhmTCH9x2SDbtbwmtc/Uab8p+Ge82N4j
	YEyCvHA0zT0HW5GLvDfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcM-0000000HEFj-3vCT;
	Thu, 17 Dec 2026 15:42:06 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcK-0000000HECw-2GkK
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:05 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9528135e9.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522122; x=1798126922; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RKp63VCiVIAaYyS9TPJwIQqfQFGQbgg+V8ThkEt5E8=;
        b=mI7OZSNXhfGdEOn4IlJ18DRhTv4UDXCoEaig6AYi7IrQw9pqY/QLkVM7yWdLbyHH6T
         AGJIs2s0F87BHBHnJQ+fQH46NuKbvA8ukIwEcr3CYoIu0YpJryt8VcaC3WNGuhde8Ec6
         SkDp6Mx8Pdv1Glj3OJBXCFexQaWiKKlUeUJ7boK94+NkUpUfcWj9QRhtFQaZilc6G9/7
         igamRqgRcFKcDjVwvwc9hKyBbFa0Vg+7PPhFZQA7Jf3+sSzwuohzhLQyaV6ukENxXeil
         FdrHBDQ9/6puAJ2wQbzb4gROaCrIY7QWnX8984VZhHuCHT7oDaeg+G/mqepQlfxKZYw2
         HjEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522122; x=1798126922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7RKp63VCiVIAaYyS9TPJwIQqfQFGQbgg+V8ThkEt5E8=;
        b=X6ATxHqM8bl0MXeBFQ8TxsYmXREl/z5k2/Jn9r1TqVM1UL6JOCvwDhh1iikZdJecfV
         eeV2VinyAlr1B70Ekqrq8cgIQHcZ17+pWYKfG8l0L4brB2gg8vkqYIgxupWe/oIY4xt0
         lPMdKOcf/p4SoSInVfutzqh0RzqRTazpR1MKru2wZR4ajh3S2POte6eSFziQF5yDncfN
         XSeHESKoDpAJq2O8O8migW+gnfKcT3NSJZreP1qoMxl2+HVdCZLqmsuKZRPkCWbW2UiJ
         LqbJTSZ2tR8B7TjOmhMBlc+h9m9MBdELSWJJusW02qhLjx8I3ur5M6UUcc/YcW6MBR7d
         g/Og==
X-Gm-Message-State: AB4q+uExRrljNerWkEkSZSACtVIwwYI/OPKub0Ak+zC4D/uOnqKlPeaV
	Eq3aOBbLtvpGZt/6ljtRJTWjAhEkjPqlGVRkZsp/ejbcQAhigF2e5zrfBDVzGlmiGFo=
X-Gm-Gg: AZFdTZfsadQTLqJhUK8XktqBoOGSV7nwNK14Nsk3+8vB7RagWpxrvGGMEA4Nb8TAO2k
	PlXw67paUl106VtlL6xr4cILRMkeInRG+XZhMFtYD9ovDjH7B2PpsedkBrWFcEnn0RSUk22KHFP
	ViXlrQ9u9aGDhnKlPqYw7qMFsF0edXQR+hAc6U74VzsQYXyfTemPlHsqYpVCWH5TMZl2NZfUoaL
	h3e7tmPet7MaaX/UknlHrjOtUQ624M0ZI/dNEuBcN74n129Ybg05F2hxpuxZDbtz6NipLPxGEBV
	6/x63AOqlnh4mh39AZ8wsJdHAr1Bz4UL8mNlCD8yoE66wkbSEl8oVysQNievIjh/FV/GCqMWRvD
	aEQjY74w2D+NbmxVVdPf67ciDIgOzCu/MMPBNpHAT5AJa5dixyAE25nC2dByhV3ts+QK0PUd4Za
	+q+mi29VW5WlW70QgFF8wOn8/xlr+eQQ2OO9IZFWWggOE3OKWHoYFizqauELxwxepNAgivlMtyT
	CPN/dRpVoQHQ34dcIMtVUdHsOw+lBIHGviI7w08ASSKIqhPywZ96yt2r6qtkG2p+t73+tvvWc1q
	pGlc+z40hCI5r92WwOVyhlFHScifV834bW7uMmwNkJEeQ0/xnh91j+GcRlU30J98jxF+pF8qsWa
	F5AhEt2HAgfgzlPg=
X-Received: by 2002:a05:600c:4e12:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bd9e0ce497mr41926355e9.22.1797522122505;
        Thu, 17 Dec 2026 07:42:02 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:01 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 6/9] powerpc: drop the sectoff relocation from the got2 fixup loops
Date: Thu, 17 Dec 2026 18:41:42 +0300
Message-ID: <20261217154145.3859463-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074204_638290_C6D0BCDC 
X-CRM114-Status: GOOD (  12.08  )
X-Spam-Score: -1.9 (-)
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
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: E4B44205AA1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: fmobjp6e935bhtu4ajsibi5f4pd85ua3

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
index 217c42f99f..5a7b3d2f72 100644
--- a/arch/powerpc/cpu-85xx/start.S
+++ b/arch/powerpc/cpu-85xx/start.S
@@ -1081,7 +1081,7 @@ in_ram:
 	 * Adjust got2 pointers, no need to check for 0, this code
 	 * already puts a few entries in the table.
 	 */
-	li	r0,__got2_entries@sectoff@l
+	li	r0,__got2_entries@l
 	la	r3,GOT(_GOT2_TABLE_)
 	lwz	r11,GOT(_GOT2_TABLE_)
 	mtctr	r0
@@ -1098,7 +1098,7 @@ in_ram:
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



