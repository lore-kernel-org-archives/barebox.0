Delivery-date: Mon, 07 Dec 2026 13:03:25 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXRF-007Ho9-2l
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:03:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 33C1920284E
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:03:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=uota+rF3;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fN3V+zdm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645005;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lRSuzKdbc4hsQ+VYBgboSvpUD8ck3NLnOuxsxj24Rmc=;
	b=L+mEWaiaJu/Ui9MYM1mYrHd/T96aFthguB6q14D6Bcp4J5ZSFdgvj4zlvRmZDBmsQf28H/
	1ZSZE+MtmOmjHTXPLvF0YcdX10YK8OEW4Uwlsss98WoTwwSRFrKk3Y16JcIdc95fvpy1Nz
	9XX8Hskxxt+LaGnvAPjqoFzrl7XIi0lHHcs52SW1p3vH0L5mHLg2TVF3Qxa10XVlYQWiU7
	/ozROjSKfogjByKhVOER5r484LKIPeHyVP6rrDCTxpE9nwRzGfCVFi9hsz10jmNSUsUhz2
	23YIbI2ViMwgs0CrZ+I32tB+hc3x4eVY6mEOIiTKgU5XtCPrw/M+MPs2qowgMg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645005; a=rsa-sha256;
	cv=none;
	b=AerSvcPeWwgX4jz+ZVg25S7O6SDDf1389hPFVyWvSSvjE5WaoCwKAAA5G/MIXSb/GVzIs2
	7Mv+9vXMEK5qum0OOrNFbOVMxoiTXraOx3yoBd/eKUP19bb2nUetKs5GtcowBJQZQy7p6x
	cqyWsDFBKvpOtt2TZPZW78X7h/YtimNlROXs3TVSdpo/zBgd3SDLhAXyW3z9lfgwCs2yXy
	x0yVrydXd+vasGA2Spd89L9WJ7VedK/WhYnPI8KwguV4+fHzVoXUvCoxFqZGtMG2QK4BYA
	g0WMC8DjPvQ+u8lFwNN8OqKxTPE5X8+T17JVSiseVXtyuwGrJwaM7fiv6w/Gpg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=uota+rF3;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fN3V+zdm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lRSuzKdbc4hsQ+VYBgboSvpUD8ck3NLnOuxsxj24Rmc=; b=uota+rF3qx30sU
	Xa46NmxhOHZ8DSHp4mX+TadGuq7w/6Do08oKV/rDtWsLd9D/OWL5Te/S/LrMv6Dv6pHIepOHxd442
	bqrdsq5tOo9DNjqv81i42AF6bwZrFOu0yUQ7AS+qYIWasmGnoai8SVjELUqMJz0MaM/eB/lzsCSkK
	YeAD7zaBXiwN8BeABdAL8DduJeM+zNoS1q+WeY0jcasvUJWYKCWj/Prv2DGS53XHcuNqAR0uV7f8v
	cZcXcbDlHgq3fK7WfYDdI9JDHb2i5T2FH2WqevnE1m9LRJiiqEmPZexwF9klCKGjahnVx6eFShlq4
	BtpV30dbjXs0zhrD6wJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQB-00000005UnT-20xe;
	Mon, 07 Dec 2026 12:02:19 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQ8-00000005UkS-1Pws
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:18 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c5552e47aa3so125831766b.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644932; x=1797249732; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lRSuzKdbc4hsQ+VYBgboSvpUD8ck3NLnOuxsxj24Rmc=;
        b=fN3V+zdmMQ+KLP2CRrSKKmQ+c9W9gvp2oCcX8zJUdiH9l9tNUXTqYcVn4vz9FLnBEJ
         eqrN4BqjTqbW4rYyPBwDD6TIHjcFoa48YgW+nCekjfSr8xgUAqN9xyFd0RDmtOViGWUA
         IDqcfLszNolxLHhJbUUhTC9Ma7MhzCKcVJ+g88E0YbAox4KYy0RR+Csw8Wx20Oq6yJu8
         2yXJ+KETj7RmBHKHzCTvAJlmWxPQ3L3jbi8fZqCaMnp3vxaBt4NvLNx51THqr3xxTyYs
         ET4EaN8k+HwmLjVHqNDtYiIycFGJwZO9DMXrDTeBlUwJcWF3IC6b9HI8sTjlPsozG6VW
         3IaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644932; x=1797249732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lRSuzKdbc4hsQ+VYBgboSvpUD8ck3NLnOuxsxj24Rmc=;
        b=Ia/BQTn+OWEXbZes4CvFzVLwQ1qHh/l7hiZJ3q2LKnWtHOvLHfbzfhRjZ3OLSBTCjg
         TfE/JLYvSqEwe/KCNNdaWyC4X9pwJme+bKqmWbVrYkY8bvz0emRqvfYIOetux3LwPL0k
         2CMzi1mSvVg+q0c7DmXOJGsckg9pttZ6Cz5uoQ2p1d3ZBO0IwdL93OAbMTje8v6wmd5x
         RdPR2UDrdlRDxwFWQ4A797n/FSGQZ43ImGBMsmp4VqRr/MYY5iYzas+LwgWl9aO8cBMT
         OAQfG3otLbz1kc7vOwhKezOeGdfsjbfRgP1IbEajmRSwcaVHFPP0NPd7iu7gykyS27MS
         MibA==
X-Gm-Message-State: APuU4Z/OA/JcEmitbEnAIROf7TXWuIA0LjAEbVrUbXMOiMV8LjL5FoO3
	K4PpEaaJ4sGCGFZAx6fFd0l3saU82zVeW4RwO71cKT0CGE8Ex8hq6K/gT+WM817D
X-Gm-Gg: AZFdTZfDQqZrZ+I0/6wUVxSEDZJTOOCWM/6yK7r/ZVt/+AsHHcHsz8momyb0TUTvkMj
	8V97Li7Z0GfGcMk50h3QL8OGNOiujjUaSc5oqmuK+Su1NLOey2lAGAeb60fgpXksIGaX3uPrqo0
	Uyj76JAUIvVyhYhpB1vnTR1t8HUzqz4a4z7E6BXMPA4vlq5Rl5Ufo1QWVVZNDCNsZ4teaLE2g1B
	pP0YltxHBzg028+I/cC9D73UqjqlGtt5YX7g1fRHqMyPodmEfMOnd0zUGLhQ2cwTkS1THnaXFDW
	jeSLq8YgSgWoKMCe3C2RYQEqYlBNKCi+h7S1xphc/43fIJy6MdCC42j2h5wWrCsWnwINzOEg6Oy
	GOhMV8XkqmrGZcMJpWxzuVn+4ZAtCr6ClYcBXjSNdrbEWNBPakySuxlIXI150yJ+Lzhl4RLV9F+
	zIpZz1ATd9Gtnp92D5F88Nz8tqCMT5qTyLqYraP60bk4W6VrDwByp4lcNVTo/6HOuBOIpAc/WTN
	kplB4oo9/JxzTEMv9LjQHvUOVGGD/2fYko0pR29PKrgJSE1vZIL4aN6xSvSr43If67gMn6v9fV4
	5sRXo6Bn/3ITIUylFMeb5+9wg4ApyYSPaw==
X-Received: by 2002:a17:907:d1e:b0:c4c:b545:f29d with SMTP id a640c23a62f3a-c5262525393mr663234666b.36.1796644932110;
        Mon, 07 Dec 2026 04:02:12 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:11 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 02/30] x86: <asm/io.h>: mark the MMIO accessors as macros for asm-generic/io.h
Date: Mon,  7 Dec 2026 15:01:37 +0300
Message-ID: <20261207120205.1383217-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040216_408463_C823CB7A 
X-CRM114-Status: GOOD (  10.93  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  asm-generic/io.h provides fallback readb()/readw()/readl()
    and writeb()/writew()/writel() implementations guarded by "#ifndef readb"
    and friends, i.e. it only defines them when the architecture did no [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:633 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::633:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 33C1920284E
X-Rspamd-Server: mx1
X-Stat-Signature: 6j6xo1ghhsxpbqjcio3pe3j6oosajo3w

asm-generic/io.h provides fallback readb()/readw()/readl() and
writeb()/writew()/writel() implementations guarded by "#ifndef readb" and
friends, i.e. it only defines them when the architecture did not already
do so with a macro. arch/x86/include/asm/io.h defines its own versions as
static inline functions built by build_mmio_read()/build_mmio_write() and
never marks them as macros, so including <asm-generic/io.h> afterwards
redefines all six and the build dies:

  ./include/asm-generic/io.h:124:15: error: redefinition of 'readb'
  ./include/asm-generic/io.h:139:15: error: redefinition of 'readw'
  ./include/asm-generic/io.h:154:15: error: redefinition of 'readl'
  ./include/asm-generic/io.h:186:16: error: redefinition of 'writeb'
  ./include/asm-generic/io.h:198:16: error: redefinition of 'writew'
  ./include/asm-generic/io.h:213:16: error: redefinition of 'writel'

Reproducible on next with ARCH=x86_64 randconfig + CONFIG_SPI_BCM2835=y,
whose driver includes <linux/io.h>, the strict prototype variant added by
2376924e24. Every other architecture that includes asm-generic/io.h
provides the definitions as macros already, so only x86 is affected.

Marking them as macros also stops <asm-generic/io-typeconfused.h> from
shadowing the x86 functions with its casting macros. Verified on the
preprocessed designware_xgmac_socfpga.c translation unit: after the patch
it calls the real "unsigned int readl(const volatile void *addr)" and
contains no __chk_io_ptr() at all, so the prototype checks apply. The
socfpga header that COMPILE_TEST randconfigs pull into x86 builds failed
that check; the preceding patch fixes it, which is why the two travel
together and the socfpga fix comes first.

Ported from Linux commit 80b9ece13393 ("x86/io: Define IO accessors by
preprocessor").

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/x86/include/asm/io.h | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/x86/include/asm/io.h b/arch/x86/include/asm/io.h
index d4b5c26919..5cef5682f2 100644
--- a/arch/x86/include/asm/io.h
+++ b/arch/x86/include/asm/io.h
@@ -32,6 +32,19 @@ build_mmio_write(writeb, "b", unsigned char, "q", :"memory")
 build_mmio_write(writew, "w", unsigned short, "r", :"memory")
 build_mmio_write(writel, "l", unsigned int, "r", :"memory")
 
+/*
+ * asm-generic/io.h wraps its own definitions in #ifndef readb etc. Mark the
+ * functions above as macros so the generic fallbacks are skipped rather than
+ * redefining them. Without this any file that includes <linux/io.h> (strict
+ * prototypes) fails on x86 with "redefinition of 'readb'".
+ */
+#define readb readb
+#define readw readw
+#define readl readl
+#define writeb writeb
+#define writew writew
+#define writel writel
+
 #define BUILDIO(bwl, bw, type)						\
 static inline void out##bwl(unsigned type value, int port)		\
 {									\
-- 
2.54.0



