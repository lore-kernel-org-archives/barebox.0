Delivery-date: Mon, 07 Dec 2026 15:06:04 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaZLw-007Jrp-0h
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 15:06:04 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 8A6E2202228
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 15:05:59 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=buwY67nK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="PnO/B1GP";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796652359;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=BItA9ArFKzWnhI0uTzGmIAvnMqUc5u7aWU350AwiEB8=;
	b=CbP8076AmKTU3bzSR3aUgkeeUg2gJwE3TG9nZjo4bp3U04uzz2YRupRwWEJXhtiq4LYqln
	NZqfD4+ea+HdWGSFIG/13ywmOe0YglvQfcHkobnL7iDhqpjgY0s+4+0iHfbBDD5RVumQFo
	iGG5ifGITKNppg4YmMZ3mQMVh+bRm1ZGtjRpbC3TmwFgGWCk41eyxZDF9r54Qglk1qGWM1
	Tlt16AzJabITqEvJilJP8GSEgOzyeHE1ZnNxP8ou63/jJkGfkly8EIYwVi0vzU/Q4KFkAd
	V/4XSk2GZfbODMnV/DyNRWhwn6Lbxxpc/bRuVn6ltSDpz8QJiH5TJ1iMObtYzg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796652359; a=rsa-sha256;
	cv=none;
	b=TFfq0Nvb4HcoeFI4h+LlokjrumWu2KrhNE8OeX86/aPFY+QKx1q1OJOsjnb1ofGkN5MFPs
	/KBtH6nxcmHzc4M0njJuNBpaofS0D4yyTaTxCSLJe9Dvlk/sTKRxmRhYl9TsU96hFwWIxp
	EXdDEcLzxpkNm7ysMi33FJHqitfqEDSUz1255seDH6xcpM2evYgdC6LfcfD+iNE7qwjR1L
	7yxGaefCPvoOoTCi6rkgbSTaXdhQiAIz6wtE1XMPtYpBeBdgPZgRzG8gmHZYbPWEvl00Fb
	bGAvyJQU8qFp2ZHx5DrY0Y2a0HpQY7kdyVXL3cl3ww/TmsT/6/vzWB+2TYo9yA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=buwY67nK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="PnO/B1GP";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BItA9ArFKzWnhI0uTzGmIAvnMqUc5u7aWU350AwiEB8=; b=buwY67nK2Aoptx
	Ca1j25egIFgZ4J2ATRKmKJ4qbDRPY4vYpRVaoOraSHByGGCQKla7xaj+z/Mv7dCkDTq85Wjyrrvbf
	shTa+msrVMh0J0aC4boXb72QHQWZqJKls0pYhYcGEZMc67cqIMCCHQBg4PwO2TP3NJFAzlMf4+xLN
	NBNyuPrIoHymi6HSKXNRDBzpeYvU24c+SKO4W1tP4L1KSaV1sZUqmFu1QJEOEodkoQI9hS1UR+dNR
	fRrtNlgvymZbRasxQ5vIhNM2sS30dxxR785HG8glTk2lM9unL67s/x7zfLXHIoDuZ3jz2GMK2+ifW
	DCnTkV7Zu2XgWjxlniSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQb-00000005VU4-2iTV;
	Mon, 07 Dec 2026 12:02:45 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQU-00000005VCd-1Rut
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:41 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so34108935e9.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644954; x=1797249754; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BItA9ArFKzWnhI0uTzGmIAvnMqUc5u7aWU350AwiEB8=;
        b=PnO/B1GPrq9ngx1SbwztFSqQkRLoa82ds2qK6Ua4uFizI0OHZQhVzkxVJXh1aSWTUd
         9F+PejCW6RZQ5DYiu71NkOloAtwnrfxOXvKTLGk6v5CML5Fc+/Od+Cfq8M2APkXL8oEQ
         djbwODou/dWAS1NPvs8V7qq74D7X/nkgSchj4htDhph8uQavRMrVqa+tIPEGoxq8gW+L
         c1a60O9ysNZRJkI5uLaWTqdHkyXSXKdcg8T7Vnph1jswEmgnTj/Gf7qYrMulNR0RWWBh
         mTTXVGTBdIx1w9MmWqWNrxHpvUkpnTBsFsl85UsefTD8/jPo9G2WKnjD5pSXzFVgpYa4
         m/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644954; x=1797249754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BItA9ArFKzWnhI0uTzGmIAvnMqUc5u7aWU350AwiEB8=;
        b=k3bnOlJI5tiehuAUjOFQ/zUy8EZ0HKJ8abU2lokeWwKdLi4QjDM6SxHbEle8VojL2t
         pBvPWIUhWXEOWhgpmnpllkL0RevyjOs8miOh2JmygJnAaEw7A+Lpd6iIzhEp4Qcgnfjz
         FziF70k2BRc+tl4a3QrEs9yj6F6EjS853rgf6e+jTkTDTRGtF/Qpb/yYK2aKlOvfHpi+
         +puob4fwvqil9IHeo/cXiHp52jGqL9WNqwHx+IUVWpQkubu3k9lGHKs3yz8qs2nV7IW8
         VBq5oyH5yUn9BiEePK7MmIQdHimLWUjGuTbOcJHeQrvAkZNGSS19fbq2FA5EeFAe1U9V
         3FrA==
X-Gm-Message-State: APuU4Z+0yxSlf3zDbtqliU8Ow2amUUCzM1x2ufvFLALfxj7f9uan93mp
	wuGwXIY1VaWKPltaJKP6e/Dc0jmJdbzhiJEo5sGZrfn1f9jnWsnRqiudBEZRDJb6
X-Gm-Gg: AZFdTZcrqoVRGsG2qr4fmKZIj1VjIgJOuov7VTKeALcjb4SLW9AX6WTNNHISkcbH2sG
	aziCP1AiXNHEQyR452s5pBj5EW+I511ywsIe0JPcHZUL7cy+3sohV1F7d7iWZtrxJv4ANUt5qr+
	lIxp0nLEoFfYUI+Zwi0j84At9mJz29z9Ar5XUUxX85N6HV9lKkF0BS8sCDKe2CWqO9J4xQ7wrV4
	znyctidjx7z+VUdwGmqN4ir4uBxBKy88QZQfks1zJxd6ojc3a/8RYz1oR5m4vf/FBBnAqaxuRQU
	Ad7RyFSNkii1itY5oUGj0bQSeguPgeEXO4mmANx2p8U8ADW14PBO11kym5sVDg+UfCW0JVzI4Q7
	qtR9oD7PjylNB9B6jv/Psq3nNsHkOnY5GNKnT2CiFcOgS+ecDqnJKyiaJIYxdLh+shmHGBrZZMb
	C+WWEkz5+Y+vQjgDveM92vLKLAdTjJKUHovo5owwehJSXfWPVb21ab1yGHZdsKu/0P3HaNw4WIF
	vcNYT5lZPaL1bRH3Yxd9s8GpQaHD16Bf+H1C941KllJ3DbsAJWJF9Rz98//M+q9To1UegaMhQ7h
	3OjgtJOuHtPDCxpEEKiqsDaxJWRce8HVMHgUfIBVWV1FI94EiQgDsag=
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr214257095e9.32.1796644953412;
        Mon, 07 Dec 2026 04:02:33 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:32 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 19/30] arm: use 64-bit operands for the arm64 system register accesses
Date: Mon,  7 Dec 2026 15:01:54 +0300
Message-ID: <20261207120205.1383217-20-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040238_520958_634BEFA2 
X-CRM114-Status: GOOD (  16.05  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  An ARCH=arm64 build with clang's integrated assembler and
   CONFIG_WERROR=y cannot compile most of arch/arm: the system register helpers
    move 64-bit values through 32-bit operands, and clang diagnoses t [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [209.85.128.44 listed in list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.0 RCVD_IN_MSPIKE_H2      RBL: Average reputation (+2)
                             [209.85.128.44 listed in wl.mailspike.net]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.44:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 8A6E2202228
X-Rspamd-Server: mx1
X-Stat-Signature: faq9hm8m6159zbzio6ig4s1puti4ewp5

An ARCH=arm64 build with clang's integrated assembler and CONFIG_WERROR=y
cannot compile most of arch/arm: the system register helpers move 64-bit
values through 32-bit operands, and clang diagnoses that as a width
mismatch:

  arch/arm/include/asm/system.h:183:44: error: value size does not match
      register size specified by the constraint and modifier
      [-Werror,-Wasm-operand-widths]
  arch/arm/include/asm/system.h:115:43: error: value size does not match
      register size specified by the constraint and modifier

The affected reads are CurrentEL, SCTLR_EL1/2/3 and the ARMv8 variant of
read_cpuid(), which reads MIDR_EL1 and friends through a macro shared with
the 32-bit MRC path. In all cases the destination is an unsigned int while
the register is 64 bits wide, so the compiler has to place the value in a
64-bit register anyway; only the declared type is wrong.

Declare the temporaries as unsigned long and narrow where the result is
consumed. current_el() and get_cr() already return unsigned int, and
read_cpuid() keeps its unsigned int result for the 32-bit path. set_cr()
writes a 32-bit value into SCTLR_ELx, so widen the value once instead of
relying on the operand to be 64 bits wide.

Same file, same class: __arch_swab16() has no armv8 variant while
__arch_swab32() got one in 10bf671754 ("arm: include: swab: use rigth
assembly for armv8"). rev16 on a 16-bit operand needs the "w" register
modifier on armv8, otherwise the build stops with

  arch/arm/include/asm/swab.h:31:34: error: value size does not match
      register size specified by the constraint and modifier

GCC accepts both spellings for the 32-bit architectures, so the existing
form is kept for them and the modifier is only used for armv8.

The generated objects are unchanged for the 32-bit architectures; the
aarch64 build reproduces exactly the 32-bit instructions clang previously
refused to emit (rev16, mrs, msr).

Fixes: a5501914e6de ("arm: include: system: add arm64 helper functions")
Fixes: a38be63831aa ("ARM64: asm: implement read_cpuid_id()")
Fixes: 10bf671754cb ("arm: include: swab: use rigth assembly for armv8")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/include/asm/cputype.h |  4 ++--
 arch/arm/include/asm/swab.h    |  4 ++++
 arch/arm/include/asm/system.h  | 13 +++++++++----
 3 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/arch/arm/include/asm/cputype.h b/arch/arm/include/asm/cputype.h
index 38012fb1ec..6fce15c00c 100644
--- a/arch/arm/include/asm/cputype.h
+++ b/arch/arm/include/asm/cputype.h
@@ -14,12 +14,12 @@
 
 #define read_cpuid(reg)							\
 	({								\
-		unsigned int __val;					\
+		unsigned long __val;					\
 		asm("mrs	%0, " __stringify(reg)			\
 		    : "=r" (__val)					\
 		    :							\
 		    : "cc");						\
-		__val;							\
+		(unsigned int)__val;					\
 	})
 #else
 
diff --git a/arch/arm/include/asm/swab.h b/arch/arm/include/asm/swab.h
index 8dbde9b307..59d55c4f9c 100644
--- a/arch/arm/include/asm/swab.h
+++ b/arch/arm/include/asm/swab.h
@@ -28,7 +28,11 @@
 
 static inline __attribute_const__ __u16 __arch_swab16(__u16 x)
 {
+#if __LINUX_ARM_ARCH__ == 8
+	__asm__ ("rev16 %w0, %w1" : "=r" (x) : "r" (x));
+#else
 	__asm__ ("rev16 %0, %1" : "=r" (x) : "r" (x));
+#endif
 	return x;
 }
 #define __arch_swab16 __arch_swab16
diff --git a/arch/arm/include/asm/system.h b/arch/arm/include/asm/system.h
index 9648a2b128..ba3d84be5e 100644
--- a/arch/arm/include/asm/system.h
+++ b/arch/arm/include/asm/system.h
@@ -111,7 +111,7 @@
 #if __LINUX_ARM_ARCH__ > 7
 static inline unsigned int current_el(void)
 {
-	unsigned int el;
+	unsigned long el;
 	asm volatile("mrs %0, CurrentEL" : "=r" (el) : : "cc");
 	return el >> 2;
 }
@@ -175,7 +175,11 @@ static inline unsigned long long get_cntpct(void)
 #endif
 static inline unsigned int get_cr(void)
 {
+#ifdef CONFIG_CPU_64v8
+	unsigned long val;
+#else
 	unsigned int val;
+#endif
 
 #ifdef CONFIG_CPU_64v8
 	unsigned int el = current_el();
@@ -195,15 +199,16 @@ static inline unsigned int get_cr(void)
 static inline void set_cr(unsigned int val)
 {
 #ifdef CONFIG_CPU_64v8
+	unsigned long v = val;
 	unsigned int el;
 
 	el = current_el();
 	if (el == 1)
-		asm volatile("msr sctlr_el1, %0" : : "r" (val) : "cc");
+		asm volatile("msr sctlr_el1, %0" : : "r" (v) : "cc");
 	else if (el == 2)
-		asm volatile("msr sctlr_el2, %0" : : "r" (val) : "cc");
+		asm volatile("msr sctlr_el2, %0" : : "r" (v) : "cc");
 	else
-		asm volatile("msr sctlr_el3, %0" : : "r" (val) : "cc");
+		asm volatile("msr sctlr_el3, %0" : : "r" (v) : "cc");
 #else
 	asm volatile("mcr p15, 0, %0, c1, c0, 0 @ set CR"
 	  : : "r" (val) : "cc");
-- 
2.54.0



