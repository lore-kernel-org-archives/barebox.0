Delivery-date: Sun, 20 Dec 2026 20:33:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMex-004052-2r
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 56C5F205D0D
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Pv9HZ21y;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Oqdfh68F;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795211; a=rsa-sha256;
	cv=none;
	b=Ckuq+tmN4tJaoypGgmcNriJF8tLPEUcClU0SVPEKbX84WgGH2fSRwgc2F+Z5Hvo+Xqi/Ud
	08e9t8R1v3MeBStKcq9VgMq07R1J0dXQbmSWbsorZOyuBwWUk5JpCUJzDK75AnM04C270w
	5tp6oF4WtpEosAL2CuZh35Ls91BBw+rcBoa7YMn7vJu8YPz3Ky3Lqg/wV6MYHs4VHe+MzS
	e9oWBUwjA1MFGFdfCbzqCBH7Ka2nclbHVSEHBXWG8VvQ6RVgG1z6/aZ3XBsfPGFz/1wMvn
	8uiezXZrR4psZU2pDolOQq9FuhPgnoqWuH1B3sQmLpAvqkO7TN7T6y+bu2pCLQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Pv9HZ21y;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Oqdfh68F;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795211;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yjHHehe3Z+j/+pz/KYeonKoK+YM2VVUT4+3ZaamHX3I=;
	b=UL+W93M7LYoxy2yW04NwCIA8IdyKSuFt3lx5dwSPF23KjC4Kadfnby/kLfQY6xiXMQCiAb
	FHg1d/Wwr6aacauD3Iq8mw3Tvj6b3mfoFi8dzslT6yVxk+cdMBP1/Wdb12X+zfbbP4m4jp
	kdCKzaeLr7K1HfzBy5sp2vqmW50e49QvU4O4yZZhDFAWY3CDDNk7CqEVmObioKGZQxLcwR
	GImu5ndkDYoz/Tp6gFbSsv0T0DMgMC2FvV46J1jL7GzAz/HoZLwYR0FbU5/FqWKg41hIW2
	JkNgyv+sYOmil7NEuTv98PaloOmkj5CT0mVQkcc647/kCWbT/EQiunE1cHGr8Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yjHHehe3Z+j/+pz/KYeonKoK+YM2VVUT4+3ZaamHX3I=; b=Pv9HZ21y/GyPiK
	RE2fmn35evzKHEA8HKQanDzKjDwbYIJay1dzc45X5u5j99akxs3qgv4/+jR1SV4iTvgdie1DyUnXX
	mvELLHD2iYLZy6zhirv560+qgop+lI9pcMRr/0EUH62f6pV6GrZt00o7FQCb0NbKmBiXuhTR0m+MG
	xAf63tgsgCJPk4bHK9aO62HuKMQjPwgeGyx6bQEO4IAJI6SAWU4aa0QldXLML7UakfJevJTwxUrDl
	XHUja+Dcp56KVXE+1QEVy0qR/8s6oMDekwCvYDCergZJzftbbgHaWp+XabFeJ93SslkrsNt4yjtQw
	GVrpODjeucJowlobwPPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdo-00000006izp-1Zuf;
	Sun, 20 Dec 2026 19:32:20 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdl-00000006iyH-46sU
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:19 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-49d05d51553so22548115e9.2
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795136; x=1798399936; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjHHehe3Z+j/+pz/KYeonKoK+YM2VVUT4+3ZaamHX3I=;
        b=Oqdfh68FI6wp+b3dVl2OJ64Yx4roNgb9sAo72Cl9Yzp50QnZCndMV9ymcxJUOdADyc
         WOiwelQzAZqrzOELldvCOysPjE3PaC0x3erEo++lyGMkgZGmv9HY4JhswfaZLHmQoWaW
         9BbHomqG2g6/7+n1F70DGTxpjS6FNAV5qwvjCa0fbULguUSBHfZA7xbvD8SvzQPW6lVr
         Hknvm5GuGop4hdShdVfZxCtNi4RT4ft1dWkiCjx/x3DzNuu6jyfwm+gYsLY+qVsCtR1e
         55VmQVsqVhtokkxEaPPFwnwKQbjDDjqXRl5sVv8P9Sa1/Geo2+T4LIY7tJbVh4JNgfxS
         5H8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795136; x=1798399936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yjHHehe3Z+j/+pz/KYeonKoK+YM2VVUT4+3ZaamHX3I=;
        b=bv1iXiwk3gZJEwvitDAKjeIYujbG/GVmRUKN+rLqMkOEvqPU2f9eUQBDCiNyTkCn+1
         cNGJZ+LAVxX6zh7gnN4QV/zH92Tqj9kEVVRoaKaF3NChVQyQJHLylbMTCjE59onpLyek
         3i0+/gCUcxsdWfcZrlaYORrY5WwWTorDBRO0fS13rGVEWH2cL0Op41C/VLDxTU+9+mAX
         4oj7oBiPi/dO5K4nUBlCEdj1FQnZF//qUaV2bVCQf92JeT1dYkJ3Y01Ydwnvm/bsIZyT
         kXiJ6cyb0NFSx5z6Z+qNK30ENuWJ1Tg2xALLXVafIhn8dWahZemZM3sHI2AkguZ1oVaS
         2cXg==
X-Gm-Message-State: AB4q+uGfxdh/VknmPGWtqFmJrYKg1QvxEPGv0JhbSV4e9CNMfwyRfp+I
	t/goMpgLn6OYVMv41JiWGrSjwDj5lH7D9BdwTMuKNDK6+83W3CfFii5BJhSGbzU1
X-Gm-Gg: AZFdTZc0RV/QtjjigKbx0m1G1MdJsU2SWxI9TlBs/xXpq26v0rmjdw9Yzea278Vs8us
	w6bcnWbR7sLBYM8awzDhj8/2J9wHdvv8nXmtdaWpZlEf5sNSPNWCiu9yI2l0VH2ztmfn/oOaUHa
	6FLAehtyHDXoWKoqCAUyUkY6ghllDcPPv8ydbrQGLLPESYTBMYuXgauHC/DTwyQb/ibb4/AKiN4
	a6fkbtuOVFUeARbMB3V/RygHcNQ1tRi1pChA9rcCEr9wG+cEBIyBVAjDchnEldCMxFFE5Ksv8dS
	eOWlQlQvJ8ksMkX1PKmGz6pDm+iL9F+RNoFP5T93VY6kThZAe2fgnZnb6yCtDhwCLTSkacCATvh
	8mmrhn5g4po7nQclhBZo9HsJhlScV2A7bjuOie0Mx26FnKVV0b8Q7rJqOfl96vyASkptcqm+/Ip
	lpJnRkREDw0aQW3yCvi0NIOq7pgf55GB+MbDNAu4glSo//J3Y3tsL++Vj38z3nouk/M24Pr6KuP
	+nh3QPxivICuweYJja4c9HIAuCXbxlwZOROaRBBrRNJNmz0qxdyTNjKGPDCiuNiy0aR7jKDSaYG
	BA9wvvNaaq3BzVmJfODSBi5tcQ/RKDng9E0GaoqjdVbEYJHHlyv1un5FPFlGWhsXVhI/5R332xY
	mqPSWrDBHWwRY
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdb25331a4mr90578285e9.6.1797795136070;
        Sun, 20 Dec 2026 11:32:16 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm5793265e9.13.2026.12.20.11.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:15 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/4] RISC-V: drop the unused ARCH_TEXT_BASE symbol
Date: Sun, 20 Dec 2026 22:32:04 +0300
Message-ID: <20261220193204.4120775-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
References: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113218_074101_1EA88ABE 
X-CRM114-Status: GOOD (  10.05  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ARCH_TEXT_BASE on RISC-V is only a default for TEXT_BASE,
   and TEXT_BASE itself is unreachable because HAVE_CONFIGURABLE_TEXT_BASE is
    not selected. barebox builds with -fpic and relocates itself to an [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:333 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 56C5F205D0D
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::333:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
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
X-Stat-Signature: ehndsb1qige6pttz4wx6gs5g1m8snrjh

ARCH_TEXT_BASE on RISC-V is only a default for TEXT_BASE, and TEXT_BASE
itself is unreachable because HAVE_CONFIGURABLE_TEXT_BASE is not
selected. barebox builds with -fpic and relocates itself to an arbitrary
address, so a link-time base address is not needed on this
architecture.

Removing the definition alone is not possible: TEXT_BASE in
common/Kconfig has "default ARCH_TEXT_BASE", and an undefined symbol in a
hex default makes Kconfig warn "'TEXT_BASE': number is invalid". Give the
symbol a shared default in common/Kconfig instead, which is the same
pattern ARCH_LINUX_NAME and ARCH_MKIMAGE_NAME already use: architectures
that need another base still override it in their own Kconfig.

mips (0xa0800000), powerpc (0x00f00000), openrisc (0x1f80000), arm,
x86 and sandbox keep their previous values; RISC-V now gets 0x0 and
TEXT_BASE stays invisible there as before.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/Kconfig | 4 ----
 common/Kconfig     | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index b16e00191e..838af80b2c 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -34,10 +34,6 @@ config ARCH_MKIMAGE_NAME
 	string
 	default "riscv"
 
-config ARCH_TEXT_BASE
-	hex
-	default 0x0
-
 choice
 	prompt "Base ISA"
 	default ARCH_RV32I
diff --git a/common/Kconfig b/common/Kconfig
index ce65869969..d9b9d5120d 100644
--- a/common/Kconfig
+++ b/common/Kconfig
@@ -312,6 +312,10 @@ config MMUINFO
 config HAVE_CONFIGURABLE_TEXT_BASE
 	bool
 
+config ARCH_TEXT_BASE
+	hex
+	default 0x0
+
 config TEXT_BASE
 	depends on HAVE_CONFIGURABLE_TEXT_BASE
 	prompt "TEXT_BASE"
-- 
2.56.1



