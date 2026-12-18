Delivery-date: Fri, 18 Dec 2026 14:23:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXw2-003FTO-21
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:23:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DFE97205C85
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:23:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=PC9qnRci;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="zX5qT/Ci";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600226; a=rsa-sha256;
	cv=none;
	b=Kk4b3TOyHVgkFKQEGB1BRJla5i33vWpD7Eh5pPbvhfdtcFg23AjGhJYT52Kj/NlTivGwcq
	SKFwbHpol1p39cvC+0uDvSI5IZ1K1GdZFh/HIoZeYlHqr2Jmy01Lh55okGzSOFkp81swNk
	sOH/aL7mDX28IVby3nSQ2M6PrsPcP3y8kjgxhI10pwxph33ED2xM8feLUVIOxXZ2t9DXNv
	v/Dlbq2cwaiIArcta2Rm4uUbsPRaHdSQTO6vjSwDxVOtPv2lhPX1Xv9su3w5HdhClZdtXr
	LfmCWDa2n/B1n7dlyEAzj18NQxRmc6cg38FrXsLfwm1qP+zjv73mcmr+5z+bYw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=PC9qnRci;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="zX5qT/Ci";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600226;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=hjoH8J7Gzn1GSUecgt08LZ6UrVURDNkz39nanXWAEdk=;
	b=fSw4BhH7lXqYzJ1XrQIsxDwc258Xf8g2beKRN9+TXw48TWs+XoZXrPUGhuSRt9QhPNCoWX
	BsUZ6zZgxn2bjjJtA++xPrLh0a8uInX1glbsmIN0NLvA4N1X/XRFFdBDn2/elIBqv//OlR
	5++l2Q7f+GJfk1ZpondPPJqPNSvpY0+9EpxqxlzY3VqDnanEJJKwW2DEYSVDDspqJGK/Pk
	h4k02JtaNBcfUcUt0qYjyZCXgfJddY/zi1vuCf8BR2MJz7gO8TrNtLkD0WjbkYH7og+16W
	HeseaVg64PbEu+Nheff0DA2hXBsdk11YD92WR1M97qpKYuOReVKQG6MY2Bkc7Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hjoH8J7Gzn1GSUecgt08LZ6UrVURDNkz39nanXWAEdk=; b=PC9qnRcigdrNPP
	MnGW/k7vMJABEVu3B5BjoY+FVR++tD6iaYJ3rlUf6p/MUhZe9OOx9duNkTRIHWYrwK3oXrYaF+bGV
	e0Ocfi52hXW6HpDmk9kYU7COsQ+v3U0BsbNURGIpFGVKNB+MGPWsJk/oaE8gAbvASMpMfrmBJTjEB
	R+DRDRbXRuumSTVd0vm5rMmS24uKLux1rigOvuqiqQdroNNKdOFuvzIoTtVfc4AlFAo+gAO67D2AU
	sjegLEuu1yDZRKwGohPTCOFNqDb7MTLCl8OXtB8IjDCbVwekQrHq4TG7noCb7ufONL+ut4s2rGjRY
	UoMdjs5PB42wuzYJkI0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXut-00000002Yzj-3WTY;
	Fri, 18 Dec 2026 13:22:35 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXur-00000002YxX-3HDi
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:34 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11659925e9.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600152; x=1798204952; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjoH8J7Gzn1GSUecgt08LZ6UrVURDNkz39nanXWAEdk=;
        b=zX5qT/CiIuaCWwivYrpHPLYfV+fxpyYaktJA1GkDoKuHwkQFWPUPf/TLTAFVEOfARE
         RrK7+qAlV5uXjsYy1Ibp6Quv4LPTo7nv9g+SESrMV4J7A/sAN43Y/VelTOaRJGERPMte
         HQwMgsRj2SWWdsAQjEXiXJShakKFkIXjNm9m4OcIh4NXi3Qt+Q2eerGB7Du2gRq7Q6pd
         D29IA33G8CU1pSYNc+FwflwGD3kEUdJAJVChiQav23OESjX54UiPxrcg6tkXxD5EXOzY
         bKiCkWSdGpf+H/5t8Ml4Sco9FjENmFsb46Sqi0NWxWkTVlO09iuru9E4kpzKIazxqBnr
         HTQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600152; x=1798204952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjoH8J7Gzn1GSUecgt08LZ6UrVURDNkz39nanXWAEdk=;
        b=TLVv69rzyAwLmugOtUHjtS/wtDBez4PteQU5+NYCrc5vUg9AlPpJvx+fUimGuqU5yq
         Ne8mVVnciBq9QEBk5mNaRa5ODTFHC337mC6kFdosITYUFK9pzGM8FkowfZ5fAJ5M/e2Q
         3vkN0hzoD8UVvxZ66VVgFBm/NcMzLaeHxA2z+Sap9ypkgu6RZI9J09WtQj5cEOY//LMf
         wqUMQVFQconwqUJiACgkc3/LV28Gb5FvUisW4zQpH3lgfZ+qbcwDSLTrAV/Z1Io9Txy/
         Tg03IjkfoNQxuI5y6EQGXvh8VRRKBXpfeBV8Sc3WFUVx2IKezJkcKi8SBokvbjKzomby
         sVpQ==
X-Gm-Message-State: AB4q+uHqGbSteCFIdCm6OWiBEW2nDh94BRmvIbOOL2m3/8in+i2M/1my
	2ixDnMyA6YxbKBP3lnZXhqjFu/H/NYU6WAwjLRZTu/IFS5rWFabDkU/1/E/1PweB
X-Gm-Gg: AZFdTZerKY44dt7XkUjv16Ka32cMNwlp36D6jGQoHlBondlB2I2O4qI3CPwHJ/lsZXe
	OgvXLf5pr/f9vh9YbueDhr3eg49jC2JEZ9Mjy7g8fbZT9APOOyhIrwrZwuAzNfoTknUB8RB47WU
	HpPli35gkF76pGhWwOap3G8faB5QMiSbnQvOg3MdsSCilxoo2N7Q6WFAXL1689e8sgjiKTCjEPP
	3e78yjORYFWkFy0nW5YCnc9hIcIv53HiN1oX2On1KLgYRRaQPLPv/OXXUJ2FP6uVSAx/Jlnyvpf
	q/AF+BRWhwctInq9LOcZl1Knry1qxTgplTZGkk6kVF+6uPTol3fgxmWfQfKV7yuhg6cnGZhpSDc
	EuPb/576U4jiCbCuHrxy3zvpSVIN6kY1bwRksGviX4rX41jtk/fZq+YJbfERZTkX24/V895rHDd
	VrDawEZ/lVXCtDtGAPbwR5HVtMfm8NNzV+71A5B5Fo05EfpdwXqLp67G6v780AxyEXhv3JugjXb
	HCjZeBR75BGubKT5BsRW8EwKSuXIb5rMH7XTMJJnM7dM4Y71TJF5ywijoaXOYC4vIJFB/JOGRos
	iJArTQGGU9ncHX4AAw8t1t24h+/yns4YJCb2kKSesnwrMTyS6iZ09NYqk58UTgGQy/mCC+1Drjt
	YJEoaS+xomPoZ52E=
X-Received: by 2002:a05:600c:8b74:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd9e0be438mr88766265e9.14.1797600151631;
        Fri, 18 Dec 2026 05:22:31 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:31 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 03/14] powerpc: probe the compiler flags and disable PIC defaults for clang
Date: Fri, 18 Dec 2026 16:22:09 +0300
Message-ID: <20261218132220.1828138-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052233_835854_330A874B 
X-CRM114-Status: GOOD (  14.11  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  arch/powerpc/Makefile passes a set of obsolete or GCC specific
    flags unconditionally, so a clang build fails before the first object is
   produced: clang: error: unknown argument '-ffixed-r14'; did you mean '-ffixed-r19'?
    clang: error: unknown argument: '-mrelocatable' clang: error: unknown argument:
    '-mno-string' clang: error: no such file or d [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:334 listed in]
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
X-Rspamd-Queue-Id: DFE97205C85
X-Spamd-Result: default: False [-8.60 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.97%];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::334:received];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: sssaknhmy3wc5nakbbgap5ju4ixxr9o5

arch/powerpc/Makefile passes a set of obsolete or GCC specific flags
unconditionally, so a clang build fails before the first object is
produced:

  clang: error: unknown argument '-ffixed-r14'; did you mean '-ffixed-r19'?
  clang: error: unknown argument: '-mrelocatable'
  clang: error: unknown argument: '-mno-string'
  clang: error: no such file or directory: '__PPC__'
  clang: error: unsupported argument '-me500x2' to option '-Wa,'

clang reserves fixed registers itself and does not implement -ffixed-rN
for powerpc at all, has no -mrelocatable and no -mno-string, and treats
-meabi as a two argument option, which makes it consume the following
-c. The split "-D __PPC__" then leaves a bare __PPC__ behind, which the
driver takes for an input file.

Keep the flags but only pass them when the toolchain accepts them, as
the rest of the file already does for -mno-spe/-mspe=no, and spell the
define as -D__PPC__. The assembler option goes through as-option so that
the integrated assembler of clang is probed instead of the driver.

Probing alone is not enough, because clang then falls back to its own
defaults. It picks -mrelocation-model pic on powerpc even for a bare
--target without -fPIC, and the generated code pays for that with an
extra indirection on every global access:

  bcl  20,4*cr7+so,.
  mflr r30
  lwz  r4,-24(r30)     /* GOT entry */
  add  r30,r4,r30      /* resolve */
  lwz  r4,-32768(r30)  /* the actual access */

where gcc with -fPIC emits the addis/addi pair directly. Across the tree
this is about 5% more code, and on owc_da923rc, which has a 0x7f000 window
between TEXT_BASE and the reset vector, it is enough to push .rodata past
the end of the address space. Pass -fno-pic to override the default.

Verified with the gcc and the clang powerpc builds of
qemu-ppce500_defconfig and owc_da923rc_defconfig; the gcc build produces
the same binaries as before.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/Makefile | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
index d54876c79d..dd3c52382e 100644
--- a/arch/powerpc/Makefile
+++ b/arch/powerpc/Makefile
@@ -2,19 +2,22 @@
 
 KBUILD_DEFCONFIG := p2020rdb_defconfig
 
-KBUILD_CPPFLAGS += -ffixed-r14 -m32 	\
-	-meabi -D __PPC__ \
+KBUILD_CPPFLAGS += -m32 $(call cc-option,-ffixed-r14) \
+	$(call cc-option,-meabi) -D__PPC__ \
 	-fno-strict-aliasing
 
 KBUILD_CPPFLAGS += $(call cc-option,-mno-spe)
 KBUILD_CPPFLAGS += $(call cc-option,-mspe=no)
 
 ifdef CONFIG_RELOCATABLE
-KBUILD_CPPFLAGS += -fPIC -mrelocatable
+KBUILD_CPPFLAGS += -fPIC $(call cc-option,-mrelocatable)
+else
+KBUILD_CPPFLAGS += -fno-pic
 endif
 
 ifdef CONFIG_MPC85xx
-KBUILD_CPPFLAGS += -Wa,-me500x2 -msoft-float -mno-string
+KBUILD_CPPFLAGS += $(call as-option,-Wa$(comma)-me500x2) -msoft-float \
+	$(call cc-option,-mno-string)
 endif
 
 board-$(CONFIG_MACH_PHYCORE_MPC5200B_TINY)	:= pcm030
-- 
2.56.1



