Delivery-date: Fri, 18 Dec 2026 15:39:48 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7c-003Gdu-1j
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:48 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DDB6B205CC8
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:43 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=a6DxQq14;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=k0lUKkvE;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604784; a=rsa-sha256;
	cv=none;
	b=K+71nLYgTv/sPZmV2h6EdX5+z0vsigUft61bYl6Jr+mUiewGMdMJn88YXGDv1tPw4YDWMS
	GNbo1huc6SeJXkdwm3gLjX85E5ppvunnqCYZaYAI2pIGp3VtMOEkFJSQHDUmOOWErr6uUY
	Jsvt8UmPN2+dy4V8mZdSab990rfc5nq5caclZr7L7t5WCZL6PWf3B2Ak8Lm7PSBifgHwzp
	4h2iCQgtZZL2ggEhgv1aaeAC14CtfdMbdwFR1Q6X9kN+ztE4xEqnqpK533lhcFj0phWB+/
	2pkNcFmJbnJdoCL3YrR6p0raPxmAMAypAHq1c3mwD4pcE9nRelxdK+JeVfUPqA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=a6DxQq14;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=k0lUKkvE;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604784;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8YjlaoZX2Jq4vBZc5DXV3CrI9/Lx2JPBZ3fzux1Kj1A=;
	b=bAhcTfmjuprBCBIeFyhOnjIXH/FJnMErUMD2+Zom9/DCmASM4UVWzKVUc72nGSvjGMQr8h
	zGpD2mHptYUT2EE0are4Wx+gpeimFZddJwkh10fSIfgAE3WUYAS8qA8wzlciLTX8VhlNed
	zNS3UheAmaj/fciVb4iUC8zXWVAewQieA7r/kUh0ikKmyx+aweGfu002Za636LuJ6NZTpK
	h+7zV4qlbE0nS7NDqnI+T6uGvCc+gSlWuqCJ4RRwvbV6yr85FLqFbxptpoGTQesAuwcluq
	Bz3V0RcBEPWHXD5lyZb0ENugXKs4PraHTDAxaflhJ7YObwzvr5/i0Qzae8Go1A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8YjlaoZX2Jq4vBZc5DXV3CrI9/Lx2JPBZ3fzux1Kj1A=; b=a6DxQq14JB45yX
	5AMASK5EVxEYAZvysUfiY9aTmGCMdjKsmcx+mRrzcF3OglZRaiVbbtfkfJsAC7p9v1bVaBxgfAHMp
	oKKGTpLRv7xuWhzcmVdaIqZaKDGWmIFtnii9f28FC9rIdUhv8NCeIlgKeZYhGN19uqvIyfMIzy/oD
	gwKUxw7V3AEBf9jYMAEpmWZYZv0+jA0pp+yNQX/UU9NotI37rVNncXykhkRGY+QtCEN7z504XHYI1
	L5hASjVpnF3Zac6aKNY8qMcfDdc6zSL/PFembvpl74I2qe0KrJNcrJg65j84Jj17eY7RtnN1NOkvK
	1pQOcISGCmrvFWBYaGGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6R-00000002n9k-2j46;
	Fri, 18 Dec 2026 14:38:35 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6O-00000002n7Q-2PKa
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:33 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so19065535e9.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604710; x=1798209510; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YjlaoZX2Jq4vBZc5DXV3CrI9/Lx2JPBZ3fzux1Kj1A=;
        b=k0lUKkvEZqpv7aXa+7H2sKBtG9pS3w8418ljPx9KcVgID/TncMU9TAcGqNhiHPDKkf
         /utovJysvTTqJu7jtoyBFcIqrYItmC06mquz7OeS8WHif2bWaY+6l6cF2QByTgHKWdvZ
         9h0OjmX9t//2zu6gyJY26sAZNs256Qp/ZGFP3q9xK9IaERE0fIdJsI8vK6I9F0JdDj2T
         9D8wSjnOnzsT9qxdnzaD4mRXHSiYhaPvAo8xIyS+yxj+SHCmo95UiDHU6alG+b5grQYD
         I5A0RTa/t67K6LxYZGF6zrfu/NylxZXJlMEVDBmQvFj0tN+3X0X6nrZ1xW+BBUBCxTO7
         EKmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604710; x=1798209510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YjlaoZX2Jq4vBZc5DXV3CrI9/Lx2JPBZ3fzux1Kj1A=;
        b=1lHA0e7/LBCWFB+UbbSSeLMuEcvfIC1hk5v0l/6hgfJMrf600zK8l03PWtebUAIXGP
         U/dT+rWXzOdsG6QBmHCReMXYxsSjEKERDsKiLvlbMfbcUz5vohkygZ0Y08nkzyipHrXr
         M1ddpJUwd2ML0NI0ZrvfjGuRnM1hkNLkWKRGyNf83sZpgOuJu63QPSrq0qdKAOROEuSw
         5ZN4q3EEkYXD5yF+q/2Y/SXRpBbjKh2ZYGZsX4PJk5gXhqTBAGJ07P+Kx2xXAWWuLNLe
         R64lnmUyGoit1CbkIWVY3G2XsNEdUYLs6MZatKdWoASWZfbTl719JBPaMjxU5GI5s6U3
         J82w==
X-Gm-Message-State: AB4q+uFoKaIPQtJ0juHR4AMDIkegohF0+ANA0Wb+5PdwhL7trCR9CzSn
	aJ0Izk6haSeOVpPdFHDxLliQN1867lRBVa48hbvtNdPIKqiJ8v/CzrB5nwojP5bF
X-Gm-Gg: AZFdTZfmCJf20VgBFiwU17P62qR7gex9p5ICY+3faHE8FnkjkHiIm/xrU4XoX/giJUM
	YmddImvsMr15GB1TWMItmw4UjP5Fgsk2CEJRlwfQESQn+7QNbOGAijxFLFRjXZHsIRoLg//7kul
	YiMwyhH3EwX3vN7V7haTEjiEf61cX2IsWXBgt24QGXrnkIX71zzMK8m9BSX/Y3VpTqY9qTu608K
	dK2yF6Uud9XybAccHDRtdE1KqV74Xc/OlVeiEPCfoN7svlFctOKSN43DpCro1vaeb3jyt0JroRV
	A98kQgFuCPU3s4bOm0fNdWVpjNJ7PhUVEl/2GWdweGjJ6c/FfLNIjwCwQXFWi8Lf6ISaJewe+XG
	5Jux/IxAo0cA6Sk9T03Ri2FgCjkdIRmrvvInAqFCxmzj1tSIXef6Pu5DtpQOLKJ85Eip921u7H/
	WEN36+fvihp/IAtQpRheUkt57+qw7imoKw2we4sPK9AZcTwhQZnefuyW1xomPTs79atRKffeT9d
	ftsJeUEye561CwWI5qwRbkYu1UffoGqU9Du3csyHn1hgpjjcykYp55Cc+4K170U3A6RCXKcVj90
	97IRP+aGARVbWZd1F3FrSZqmLdWEIDQtB/ONdJAqPGVpjIJwaqnXdJU3bdMaleiK54viTVLsHwZ
	cTGnuK1hXjAoTOk4=
X-Received: by 2002:a05:600c:8b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bd9e0dc0cdmr97997555e9.32.1797604710386;
        Fri, 18 Dec 2026 06:38:30 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:29 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 02/13] MIPS: allow a relocation table larger than 64k
Date: Fri, 18 Dec 2026 17:38:09 +0300
Message-ID: <20261218143820.2840195-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063832_628036_21883767 
X-CRM114-Status: GOOD (  14.99  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  MIPS_RELOCATION_TABLE_SIZE is limited to 0x10000, but the
   space a configuration needs depends on the number of relocations, which grows
    with the number of enabled drivers and commands. A randconfig bu [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:336 listed in]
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
X-Rspamd-Queue-Id: DDB6B205CC8
X-Spamd-Result: default: False [-8.60 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.97%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::336:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: za3jn148em7yuktx1f1w734swnc45x4t

MIPS_RELOCATION_TABLE_SIZE is limited to 0x10000, but the space a
configuration needs depends on the number of relocations, which grows
with the number of enabled drivers and commands. A randconfig build
easily exceeds the limit:

  Relocations overflow available space of 0x10000 (required 0x7fdcf)!
  Please adjust CONFIG_MIPS_RELOCATION_TABLE_SIZE to at least 0x7fe00

The suggested value cannot be set either: scripts/config writes it, but
the next olddefconfig clamps it back to 0x10000, because a value outside
of the Kconfig range is fatal, so the build fails again with the same
message.

Raise the upper bound to 4M. The reservation is real: mips-relocs writes
the relocation data into .data.reloc, but it never shrinks the section
or the PT_LOAD filesz, so the image grows by whatever is reserved. A
qemu-malta build with 0x80000 produces a barebox.bin that is exactly
0x70000 bytes larger than with 0x10000. Configurations that keep the
default are unaffected, and only a build that actually needs more space
pays for it. Linux allows up to 16M here, and U-Boot also keeps the
table at a fixed but configurable size for the same reason.

Verified with the randconfig whose build stopped on the overflow: with
0x80000 the value survives olddefconfig and the relocations are written
without the error. While here, fix the help text that still talks about
the U-Boot binary.

Fixes: 28ed10d6a67c ("MIPS: relocation: add relocation support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Kconfig | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 5aa10fb6a2..005366be44 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -49,7 +49,7 @@ menu "Machine selection"
 
 config MIPS_RELOCATION_TABLE_SIZE
 	hex "Relocation table size"
-	range 0x100 0x10000
+	range 0x100 0x400000
 	default "0x8000"
 	help
 	  A table of relocation data will be appended to the Barebox binary
@@ -57,9 +57,9 @@ config MIPS_RELOCATION_TABLE_SIZE
 	  Barebox.
 
 	  This option allows the amount of space reserved for the table to be
-	  adjusted in a range from 256 up to 64k. The default is 32k and should
-	  be ok in most cases. Reduce this value to shrink the size of U-Boot
-	  binary.
+	  adjusted in a range from 256 up to 4M. The default is 32k and should
+	  be ok in most cases. Reduce this value to shrink the size of the
+	  Barebox binary.
 
 	  The build will fail and a valid size suggested if this is too small.
 
-- 
2.56.1



