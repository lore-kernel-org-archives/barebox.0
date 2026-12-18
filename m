Delivery-date: Fri, 18 Dec 2026 15:39:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7O-003Gcy-38
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6D536205A6F
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=o53TCko3;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lTAg++qW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604770; a=rsa-sha256;
	cv=none;
	b=UHMdQ/QMXfP5tMcY/ykli45Pmb6JsdzN+2nHAG1GlAPX07JtSj4S9NABQUn8o5newFgqSc
	VJiZ5eHe8NgNNx6eVrXCBXSrZ/5Pr9Xq42K1iDi0V2sKMRCd6+lcmuEfOa7hLZWuSk2GQO
	7pHlnbFYwywI4RkZ1+GlBZqIkgOel6jnraxEKQsW92OMnbPNWiqkmY8zU+RZuqG/h+qLK7
	9WaOmsoE0kEW550Nn2y3zN/F8JhuKORvGtQZYfWUt3q9tqCBj9u5pqappoYVp+jfRnhfTQ
	72VajslpnPhxfMH6hE7GY9k9T+Ve2JdQsnXts66Q2BD9XxyjnLin3qrEFdS7yw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=o53TCko3;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lTAg++qW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604770;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=JwIkpTWdCdnv8CuNIdGNVFiOL8ovBMlw9SfWMIHgwZM=;
	b=NeDMISY/ZPJCfeX7SHD3PzTQg+Jn1BKvs8heZEFZxAIkk+F6JKflPEGtx8+gQUsU/Oe66S
	rpaF8rwbTPAcEgMp7/OYrNB6PYPTVE8doEcbMSNIIdgk+TinGOdCVL5jfzO5VvFKmcKIu6
	gRbzvBOCbvNwBtljz8xm4iOEpKsS+4MWOvvZ4ZAPr+6EYHZNhDtIg9TJHwjK2fFrG3gfqH
	P149tJOk4NLsa3EeDM+W+hHrbiEV9V/rQcfJAsYpaYHlym07no4ZqcBsRAODew8ZUWl6ew
	Tc+26wWEdA7yDDqdzishPwLcfnPw9k5jkvozuAZWFfa1/iTGKeAFdku9s/mazQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JwIkpTWdCdnv8CuNIdGNVFiOL8ovBMlw9SfWMIHgwZM=; b=o53TCko3U5m/kC
	iTXIjWuuYMOkoBAJFLU6h9TS6IuoLgXg9OzDKWbFlktaEj23aWcmjNNLzNllRM+vGVmF7HepXbQYa
	nOoLd0o895j0S73gCK089s8n5r1LFrC6nKfDlScM1hXQY1sK6I2LcGqqt0hR8HP6aAgGdj9Ld0mJL
	6SE6WW/reesmx881O3/eo1vZhjNryQu6Gfe2AawhNQsdBWTKfDbQLv5KHHyvv0SNvvDX2K5h/F04u
	krXgJNWfTiyDGzkz5u3n9YL9GlaQNK3boVg9zRch7RxmQv6yiq859Cyugob8hN+CnBJZ87S/Xo2yU
	jx539Ry4mOEaGoo3mslQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6R-00000002n9S-2AEq;
	Fri, 18 Dec 2026 14:38:35 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6N-00000002n71-0SGQ
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:32 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1428604f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604709; x=1798209509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwIkpTWdCdnv8CuNIdGNVFiOL8ovBMlw9SfWMIHgwZM=;
        b=lTAg++qW95HtL7A9jukHVhey3JdaI8Ywns3YEMn5kGrCckFxkbYdAT0ol+rsREOcAR
         VNFYYzabWNdPvZYs1KxkYQLmH5pOgjyrzzFns9ydaF+1zkEmURjjEGwFTQOodYyLj2Cs
         Z1z92wuOLXMNWdVFY7Trf7kYxab7LKGF3i/Yl1wzmFhn4PRST8TgQbULdZBSp7lSLKoO
         nIghSw2XbQKWHU6ky3pbj/ppr3i3tuDA9LGtfVPWDYEzmACN2Sdybg7nt4siqT6scn9N
         7c9o1tlARmX2KdEkSYGg61KCs/UHDidzGEKhICkMhwzgcgdi0UIGYCDoke/QMSvw+e9F
         /gKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604709; x=1798209509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JwIkpTWdCdnv8CuNIdGNVFiOL8ovBMlw9SfWMIHgwZM=;
        b=ZiHXMGvLLZXrAOVd2J+M86s8gMFqiYZosk1WH14XA6HNtIjMamQjlF2kQyCWJqq8Uh
         QddSXdO9qOSgyZSWnDNnTcOl5kSjqgWP9pT9onv5Udrsf4soNKNAJRs0/1ukLzSqiRLc
         Zv+kJFqxmGr5HPzqfdl0pEtP75kNPcoysZog/apR0LosPcNjjP+SviflFJNXHoYuboWK
         kjuGkZHSPm9S38kUPV5cVrj72cIA84yTxqGNjjkj7OdB6gw+sBjZEMC+s+GoUzk1HjdG
         wWeloVfdbLOkbk6msE2mnmMgRxkH2LIOqa97bcM932a41RWniOGpU0TzldATFp970+dq
         nEhA==
X-Gm-Message-State: AB4q+uGUjZXn0m+2/Tc5S4+azkcK8w2KNbNCh4+VS1PVmU+PXsMsC414
	V69KQybgoqq7hz/EOPLdiiDaEHc73zvwEWW3/WCP6kJs0Dx7DKBfbQYO9tEiBGqo
X-Gm-Gg: AZFdTZdvtqCtC5LEzziWiarFN9nnnY2Pzwccr0kdW+S9Z5TExm8fJzkXkuDSKbfgeoD
	+ilyf1X9PP17JN2YJSxS1XCAkqVXIFAURJDFaW5Ajzz+gTgSLnGXOD6RX5uT5D9g7/hDEwP3iJr
	9kt5BxlE92nXN5Gdr+DbtC2HLEVi61K8uGbZXlN4+YpIpRx7oWENNv5KY2VKe/iWOU4dacMmVZ3
	w75fMt51YWbom3rh9VvOdxs4Xye8ZnsRRZXWn4BN8ubECTzViGB/H36d5zwW1c1X0oaqYIEREXR
	dBa8KR6Kle7yxb2Qc6fPWJVcgLWX8J2mk91P0B+ZsYeZBJANbh6STVVJi845I2cCZ5VUi7OmKnw
	juS4IdbXbpSpz7kWVg++1xN3JZPcJRxG0EXQg4Olb7EIb25oot3Ht5w3kfSqGe2JR2vga+LnIad
	Dzz6XUYtJ12fI1/faJxlVD1podaWiuqz1pYQRTaoKyzIIdt398C7O5xJOIB/mMTvt936LmOKs/t
	ORxVMU5d0GM0nODnuNxmobak+vqQDVcLx3EytrJoEkI2rtVtjRNgQt3oCn31B2zwT9NMTnx30YA
	3kadJI1d0/6dkkH7bApccjfYw8nYylJqpVDDobbAOFSrUwTnRIJZe/YRG2jUkL+47DtiEB9XEDp
	rsUE7aVarFBKZqD8=
X-Received: by 2002:a5d:5d8a:0:b0:4ed:ae18:d4cd with SMTP id ffacd0b85a97d-4edae18d668mr3911017f8f.6.1797604709166;
        Fri, 18 Dec 2026 06:38:29 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:28 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 01/13] MIPS: make the compiler flags work with clang
Date: Fri, 18 Dec 2026 17:38:08 +0300
Message-ID: <20261218143820.2840195-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063831_180093_1018EEC2 
X-CRM114-Status: GOOD (  13.55  )
X-Spam-Score: 2.5 (++)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Two things in arch/mips/Makefile keep a clang build from starting.
    The endianness is decided by searching the output of "$(CC) -dumpmachine"
    for a little endian MIPS triple. That only works for a MIPS cross compiler:
    with clang the command reports the host triple (x8 [...] 
 
 Content analysis details:   (2.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:431 listed in]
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
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Rspamd-Queue-Id: 6D536205A6F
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::431:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 4b5n5aos94gt7b387xpoobc9dbe83mdp

Two things in arch/mips/Makefile keep a clang build from starting.

The endianness is decided by searching the output of "$(CC) -dumpmachine"
for a little endian MIPS triple. That only works for a MIPS cross
compiler: with clang the command reports the host triple
(x86_64-pc-linux-gnu on a normal build host), the match never succeeds,
and cflags-y gets neither -EB nor -EL. The Makefile that sets the clang
target already asks for this: individual arch Makefiles should use
-EL/-EB to set the intended endianness instead of relying on the target
triple. The triple there is always mipsel-linux-gnu, so a big endian
configuration is compiled as little endian and the link fails with

  ld.lld: error: built-in.a(common/misc.o) is incompatible with elf32btsmip

Both gcc and clang accept -EB/-EL and predefine __MIPSEB__/__MIPSEL__
from them, so the endianness can be selected unconditionally from
Kconfig, as Linux does. Drop the -dumpmachine probe and pass the flags
directly.

The second one is -fno-merge-constants, which is added unconditionally
and which clang rejects outright:

  clang: error: optimization flag '-fno-merge-constants' is not supported
  [-Werror,-Wignored-optimization-argument]

Probe it with cc-option like the other flags in the file.

Both are needed before anything else compiles, so they are one patch:
with only the endianness fixed the build still stops on the flag, and with
only the flag fixed it still stops on the endianness.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Makefile | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/mips/Makefile b/arch/mips/Makefile
index 667a51752b..8569bcbabe 100644
--- a/arch/mips/Makefile
+++ b/arch/mips/Makefile
@@ -21,7 +21,7 @@ else
 64bit-emul		= elf64btsmip
 endif
 
-KBUILD_CPPFLAGS += -D__MIPS__ -fno-strict-aliasing -fno-merge-constants
+KBUILD_CPPFLAGS += -D__MIPS__ -fno-strict-aliasing $(call cc-option,-fno-merge-constants)
 
 cflags-y += -G 0 -mno-abicalls -fno-pic -pipe
 cflags-y += -Wall -Wstrict-prototypes \
@@ -43,13 +43,13 @@ predef-be += -DMIPSEB -D_MIPSEB -D__MIPSEB -D__MIPSEB__
 predef-le += -DMIPSEL -D_MIPSEL -D__MIPSEL -D__MIPSEL__
 
 ifdef CONFIG_CPU_BIG_ENDIAN
-cflags-y += $(shell $(CC) -dumpmachine |grep -q 'mips.*el-.*' && echo -EB $(undef-all) $(predef-be))
-mips-ldflags-y += $(shell $(CC) -dumpmachine |grep -q 'mips.*el-.*' && echo -EB )
+cflags-y += -EB $(undef-all) $(predef-be)
+mips-ldflags-y += -EB
 endif
 
 ifdef CONFIG_CPU_LITTLE_ENDIAN
-cflags-y += $(shell $(CC) -dumpmachine |grep -q 'mips.*el-.*' || echo -EL $(undef-all) $(predef-le))
-mips-ldflags-y += $(shell $(CC) -dumpmachine |grep -q 'mips.*el-.*' || echo -EL )
+cflags-y += -EL $(undef-all) $(predef-le)
+mips-ldflags-y += -EL
 endif
 
 KBUILD_LDFLAGS += $(mips-ldflags-y) -m $(ld-emul)
-- 
2.56.1



