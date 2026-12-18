Delivery-date: Fri, 18 Dec 2026 14:25:13 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXxR-003FWF-2w
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:25:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 63825205AA0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:25:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=F2LchKcp;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZH1jEgx6;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600313; a=rsa-sha256;
	cv=none;
	b=VxGaBUPA5HVfpXmsQ8pPPThN/hUk/yv+hpDLRcO2x1rpsE7M2ASAwYFRkPw4lET6NXgCsK
	ifpXzcq7LqlEk5Z4SwGjEP/7yp9ZM9uReAOkYO6rHeTqfYpdgAMR6myWCvMZEAl8DgXASG
	8kHX8609+sdn8/ZFFLgiM6UKySx3B9SbpWRCT3SrjOyRry1xPu0lKJ9wgjfK4U3teQbYgZ
	XwGy5OgLjPqNSEjx0ZeAp2BjQbOKl3ahM2C9M3SazslBEeyA4mNxDfIocQ6QnvkayLuQfq
	cxArrrvgmD0foyq4MAn0s2dJbJP4TpZdFg1HpIoITjpSec8v//DQ9jEToTTOFg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=F2LchKcp;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZH1jEgx6;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600313;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=52AVBiFJa2gAyFFW863/s0pUR7OT2vfROJdiS7478P4=;
	b=MjITSklNvz4IF9x4i0e9cZVg26TvH9fYdHYv0oPpVM4BGEhQRTygE4+6ObBrHSX09F8DeG
	f7QanMw8dJTGe0Hpruq7qwRuzLFczC/60G6d/dpH9jH1wCRvYdbrCj1gpD23yjnR7Z5mP6
	Kns12uzDsyBDa5ZNWBJivPu4IJpm2K3bdwqPy9rYAEDCF5I8uojBuqJDsXrw4VWa2aRMN6
	6v/kAbQ8oVZ+LaIQIo0PxDcm8+UJGPrUtAdhyzSgx+q/W2CmaQuIJiyArWPMihpqKB6jbv
	1SuLgJEtMCrmQV3PG+A44xaJjaHdrPJ1W7sJk2fXth0B6l1jVMq8Y3bNEt5NZg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=52AVBiFJa2gAyFFW863/s0pUR7OT2vfROJdiS7478P4=; b=F2LchKcpybzovt
	LJKp6LexoufiEQX6pba/1Zx91qvDsV1F0ZEhd7LkhSnieZ0IrWxfotK7ZrOGxN5MI2zozx2Z0E2U6
	sKwc/MBfEfCBhUsn+LAH2QythEqZcjfnN06vYan9x8JU20wGD590Z4ENS3mZM4M4ayJjd6x8fuPRR
	gbaHXz0jLQKZrqxE754HKfPRprcE9UqO5Lz4KJSGyRHTHCm+opg5K3Am/Sn2XRSgyId3Q0TGBXbeE
	tAEurLGnE0Dz2lfkpiblbOdGJOWWgnbQOqzaJFmmlNkEZUsrKELCHbgjZC1OcWDM08sV8jnW1eA5a
	tU/3DUruzTxOIn/rrpug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwZ-00000002Zs9-0J3M;
	Fri, 18 Dec 2026 13:24:19 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwV-00000002ZpI-3bDN
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:17 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1365368f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600254; x=1798205054; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52AVBiFJa2gAyFFW863/s0pUR7OT2vfROJdiS7478P4=;
        b=ZH1jEgx6D+y7IwHFYZLaAcdT34cnPzn+6r/8/RQqTMS+9en3dO9k8KIzEJGmgTBON8
         hO46WH8Djpa5DHI1NI3vRFWUCQDeHE1sgyCh8Mm11np+zUEfQmb4NIgabkxXaQ374Wjr
         taGiqd49hjQFvM0OOJndL+OyvrcT5zcp7rLypIRZbAxvwitINT3k1c2xUk6xq5RlfxZk
         zVdvxoivglTVzNN/M1iAfgujyjBpxTkIlPGpey5ZVhiBEeTUYsBaq15l+uSHfVb9dV2B
         asoGYfJRLoEnirIE3nacpPAAs36Cn2Fin9O26FxMOOFBOSSwBAcQeNfHUCmVYc739PLm
         NKhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600254; x=1798205054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=52AVBiFJa2gAyFFW863/s0pUR7OT2vfROJdiS7478P4=;
        b=MZ2WVtBuDwppKQksIGaP5NTgRSIcIE8JSwbyRn6mKqqFMCR64Faaj081KWFJSiBvFV
         e4mWoGunYXfQFXNnO2X4xtibIRGzGwwCxCG6nAIQG9IPoM8aE7sO4fmOv2HmtLjNuja2
         EhhwpgJvVz50q9IzyznjHpzxN4KTaCMYVFwKOFXiCNzWXCiAHxku1mCs6FLbNRGHyyTA
         cOs5+4K0lt7IVSqpByNC/oxzymEGXnlumCRIKh+750XflrJEE5veZ2r1vp5dy4ateVwh
         oD5E5gVQfpJAfk9MowE9NwNz7NyQKbtmBqoKSLkV6Tlc06k4ncnTUoM+8ajVbfYi2NHx
         Bihw==
X-Gm-Message-State: AB4q+uHmJvsTL/N0JWeH6JwZqJVDdMc2aK6wWRrY7PTCR2AEbC0N4D8S
	SCd9cxj/liNSNe0OWzdizcrV/fbSz9TGY0VPW+/7J8zdFXqiVCetaBQ1L3Ld9P8E
X-Gm-Gg: AZFdTZeis2PN771rrTWxAAitfMXAyeI4ovgYykUX2fhIwaLoO9q7tfE863V05IDuwkv
	Kzo806Kytf3FuUxar7HF4R4CnTyl1aZ+h886oA02+gAqC/iwgffGfTdRf8ddRAdR+T4X6inzNbA
	+cuiHnbFldg2T+5UvUgc6PCaRBBL7PcajTcLpqxEqyWkxekVZP6oiGZwt6YYIgrXq6j3PUV1UbM
	QqRG0ksM9tQU3/DCO2lSYSl+MfSLY5jRqS+RoIc/W1Qe5hjt1GvcA5CsxrIte+i6EqmOA+PC/nO
	NTdr3MzpFTGVzqAJ6WIH5ufly2D19QENablXWzY8C2dTj2oQPlLZfcy2uggUQDYRFclputj24WR
	MFwwzXatsj6pSOo4QATKiqpJtRgVGnp/IOyFQyoubzFll21DCDTp3cGBZopNkFuy9bv6YVQgruy
	bVSp8v+FoPAbVeGd/PeXrA1ZpwCXw/riPpgANoYgJNLJ65UTJqH/oXNubiYMPZ47nagSD5oxxe5
	dYwtpxVbKmWdj/QpHCLQZXHD53CmVy5bjQAL9+sjQZJd3Mf8hzXVKSxe/u57vMtfHr+2Q/KpuF8
	Y8mFUtOzYhRt8R8r202vfQIMl1HqAzJFWyfrgH035Hc2m9pI8i9O4gZftTZ1fei/jxSl2T9F8yt
	Fl7DRr7cdNnFN80PMJWomSXkXDocmvO7yqQH/
X-Received: by 2002:a05:6000:310d:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4ec1c92bd54mr9251714f8f.11.1797600254051;
        Fri, 18 Dec 2026 05:24:14 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:13 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/6] lib: clz_ctz: fix __clzdi2() and __ctzdi2() for 32-bit builds
Date: Fri, 18 Dec 2026 16:24:03 +0300
Message-ID: <20261218132407.1828293-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
References: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052416_409328_37E2A482 
X-CRM114-Status: GOOD (  10.10  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  gcc expands 64-bit __builtin_clzll() and __builtin_ctzll()
    into calls to the libgcc helpers __clzdi2() and __ctzdi2(), which take a
   64-bit argument on every architecture. barebox still defines them as [...]
    
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:432 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 63825205AA0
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::432:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ig38e83gf4z63d4ihy1eg46jqqjgw41y

gcc expands 64-bit __builtin_clzll() and __builtin_ctzll() into calls to
the libgcc helpers __clzdi2() and __ctzdi2(), which take a 64-bit argument
on every architecture. barebox still defines them as taking a long, which
is 32 bits wide on 32-bit targets, and the 32-bit branch then computes
32 - fls((int)val) and __ffs((u32)val).

Both results are therefore limited: __clzdi2() stays in [0..32] instead of
[0..63] and __ctzdi2() in [1..32] instead of [1..64]. For example
__clzdi2(0x100000000) returns 32 instead of 31 and __ctzdi2(1ULL << 32)
returns 0 instead of 33.

Take the same u64 parameter and the same implementation on all word sizes,
as done upstream in Linux commit 382d4cd18475 ("lib/clz_ctz.c: Fix
__clzdi2() and __ctzdi2() for 32-bit kernels").

Ported from Linux commit 382d4cd18475 ("lib/clz_ctz.c: Fix __clzdi2() and
__ctzdi2() for 32-bit kernels")
Fixes: 76e439f6c4ca ("lib: add weak clz/ctz functions")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 lib/clz_ctz.c | 30 ++++++------------------------
 1 file changed, 6 insertions(+), 24 deletions(-)

diff --git a/lib/clz_ctz.c b/lib/clz_ctz.c
index b5ac7f447a..bafba26293 100644
--- a/lib/clz_ctz.c
+++ b/lib/clz_ctz.c
@@ -28,32 +28,14 @@ int __weak __clzsi2(int val)
 	return 32 - fls(val);
 }
 
-int __weak __clzdi2(long val);
-int __weak __ctzdi2(long val);
-#if BITS_PER_LONG == 32
-
-int __weak __clzdi2(long val)
+int __clzdi2(u64 val);
+int __weak __clzdi2(u64 val)
 {
-	return 32 - fls((int)val);
+	return 64 - fls64(val);
 }
 
-int __weak __ctzdi2(long val)
-{
-	return __ffs((u32)val);
-}
-
-#elif BITS_PER_LONG == 64
-
-int __weak __clzdi2(long val)
+int __ctzdi2(u64 val);
+int __weak __ctzdi2(u64 val)
 {
-	return 64 - fls64((u64)val);
+	return __ffs64(val);
 }
-
-int __weak __ctzdi2(long val)
-{
-	return __ffs64((u64)val);
-}
-
-#else
-#error BITS_PER_LONG not 32 or 64
-#endif
-- 
2.56.1



