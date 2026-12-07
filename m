Delivery-date: Mon, 07 Dec 2026 13:07:26 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXV8-007I7N-2k
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5FF9E2020F0
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:26 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=28v0L7gC;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ys9O4R0u;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645246;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=aE/8jovFFIVxX7wkSa/DXXQE4xZUIJjVwpo8arAofN4=;
	b=KU55T2xyAZLftXz9HnOlCKkL3TBKgb9ZmbX7ogL9Av6zTa8IYrQHusDtPMeNIApvPt//LQ
	ED24gkDESUGdiIKvXsrym6ZaA00ZYwdwGuJd0eH+ks8RCitqlh3ARVgvqmw5UXN7Fn+4zB
	sgaXEQ/5lN9+TnJMG/46RpUr8oYedEX5CNf0XD8nnx9hWb8hLm1/ZjnTxTsssdJjxJ/cDy
	sOYp33mNDy+dX7GZBBfPBNLAptjN+7CR/HzIdpJt5qBHUAb4bexBsgRoDoj3+QsLNnQFok
	WoZudek+XNbCkCIkr2oceNTDa1eKlrcB3EjoX5yFiSxkXywfUmEtwz0ZuDCZ7A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645246; a=rsa-sha256;
	cv=none;
	b=E5WktIT5gP+1lj5FyG1vfc8RF6uC6DEIEaRLnkvHsvJ6cKpuwMDJyB9Uvo3YX27gTYYRXu
	LckUxHeTSSPyaYYSUDBjR05JVsIqdNUWtCC4KCTbK4qYVaBWIC5/Hv++AmeuCnhV7AY/HJ
	nI7BAVG13Sd0pxtay5/+xyz6ud+EydsRgP/FxoM8HePo3iKelvcAGoBIS4xdDSB8QhLg/q
	UStvEp8oFpGkJWK9x/dDJ3qbN+Bur0O9uSpzq3B460TacQ5hLjKAkyUisNE1xCOriETi2V
	KGAjHzpBZmMXran4wuVoUNygo7uLrLzcMJEdSmvSIozE7me8TvA5J7D7i2RZFw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=28v0L7gC;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ys9O4R0u;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aE/8jovFFIVxX7wkSa/DXXQE4xZUIJjVwpo8arAofN4=; b=28v0L7gCPKI5dG
	Js4AIViMovbYlVCo3pw2y9IqKgf4TGk03O4fROCJFcx9Piyg2PEhhM3BriW/JsA1vL2Sbl8VaDIUN
	ABK852sRe9OQb44LbQJLFkGo76A1RezngUZt0n/2v1iNcx6tMWZBjgu/MEjhcq9ohsG6BauWvNjKm
	O16qYDhpKT+7HbKSj1N6oZpQvm/r574NQT3o1aHPbCNNvs21orsqYs/zxcQCWcoVYF1pRGmlKuFLf
	JT78f8sYMFWoGhLSm7HXN1+A8vMvUUiin0k/I39YCXL/nRgFD0X25Wi1hJgQ1i0p+fR2EhVSMWJ2m
	a9ewwz7omdWnreN7ihyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQW-00000005VJj-16eg;
	Mon, 07 Dec 2026 12:02:40 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQP-00000005V8S-2udN
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:37 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3288739a12.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644951; x=1797249751; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aE/8jovFFIVxX7wkSa/DXXQE4xZUIJjVwpo8arAofN4=;
        b=Ys9O4R0uBVpEIr4WFFGUhFIX7URpEPp/rszjUM0E7xdusSqgXlrdTgNa7oo3p8ofNK
         KkSDpjPqlDByO1TX1EcNpQz2mH1l2Is9NxQfawgZIQvWIM72S0s+ZscbQ9oUyBZTvkq/
         xZhZOBFWKgONAjgpK6aJWiaYOyjMTdmrEFOSVr2Yxj7cGfGN+AxCG8ED4s9JRbr8k2Mu
         KjYnOfAk1KNn7FXPSqrQt3tfw+MI45ogvfBV33AK5jT9KrQTsF5jb4ylt+BAlfvi/n+q
         jqkAdxbapYgK9+Q023jGS06J7ZfiWYer66BoL8OqqUVzsAuZO83agBvf8FuyQFLNJ7pC
         BkOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644951; x=1797249751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aE/8jovFFIVxX7wkSa/DXXQE4xZUIJjVwpo8arAofN4=;
        b=b5cQqHYzGffnsjV3yd3Bipyhxbo5fCQYMHhaBc/0KMbTTuVFtdGGYyCxncpsRTcgEx
         gLXtGyLHhxG3V9NgOd0oDg2VE6+auqBRpipHt75Xk+8WQpbM+cCot0CxiruA5+FDS0iO
         ciu55xFOHtImx4ujpW/RE+wSqyf6ssSnVZgenK6xNXQFmXJfLZmitbAdBkvny2aw+kiL
         4lhtsux8trN4S4Y8vKpEXikX4Bm7k4ZxIlmQXeXPRFYIPqa8sZni+e4FLM1JfdcgyxEz
         DGPH0kD8nN9SlLv2K6BFPOrL6Ocazj2fsvjGKT/LULwFWLpgaRX73MP39FfofHXrHl40
         wQ2A==
X-Gm-Message-State: APuU4Z+UsL/iyRFIX9PbHGQld/z09h+3jwm6p0wPAoA1Ss1nrraPK+Fe
	YgPb7LDWuWfZ+PHaDzhU7Fgub62vchgYqMcM65LCXgKn3lN+l5uUzLydytAVn9lo
X-Gm-Gg: AZFdTZe6XpFloL3geLWwfCctg/E4navWHJaEiFDi9WSv2agQFQEqZlYeaNHM1kwH18e
	8O/9nwMqT4Ol4Y2nid+6nHWWGGAn1gUF+SLhLyKBUJtQwzeVOlZDp3mxy03rHQICzT3A91Ohcyv
	LFYXxqW8V0/i07h0Nq1ubD43ZZz2EkpyZqUXpsW2xvDiYQZKmXluy63Q50s+yurVptLidmHsSR1
	M0BGdM9GkUmfj3EpMUQF0VI9WNiMe5+0DNZNxxow/pw+fgt+LvtDQh0USuSjugIapnOg4lPQL+j
	gOs2KCfTla7HcScNYej8JwDwMjF8iNAKXf+I2Hc0hgdB/7xYyE3VTd7x2DixGO6891OHtGmnyqK
	QG0NShuflI40pGxP1jkAHnKVm1g4+1vb5wyOqt1EP/C+CtlFLR/J2pVz7yS7dTTlYZh2+3zugZz
	jo3CQaAArKBnChkpn0KV4Y3IVuu0xtANuKwHlncPZU5HkcWIZMP4L2iE01Gf5QZg589sCu9VUID
	rsz2RxhV1T7AoZ5dJafATiod+1ossW8siCjriHyH4fQclYoGGqrOTGwUG9FfoNVdg/p1G0OCHiS
	gcwKThwtHDX0EVmSBlKBcn4fKsmQCxobrw==
X-Received: by 2002:a17:907:f495:b0:c4d:18e2:e66c with SMTP id a640c23a62f3a-c52622120a4mr564997166b.18.1796644951238;
        Mon, 07 Dec 2026 04:02:31 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:30 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 17/30] ARM: probe the assembler flags with as-option
Date: Mon,  7 Dec 2026 15:01:52 +0300
Message-ID: <20261207120205.1383217-18-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040233_756803_E185FF12 
X-CRM114-Status: GOOD (  11.68  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The AFLAGS in arch/arm/cpu/Makefile are passed to the assembler
    unconditionally. Two of them are not portable: - -mcpu=all is a GNU as extension.
    clang's integrated assembler rejects it outright ("unsupported argument '-mcpu=all'"),
    so hyp.o does not build under LLVM=1. - -march=armv7-a duplicates the -march
    [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:533 listed in]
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
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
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
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::533:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 5FF9E2020F0
X-Rspamd-Server: mx1
X-Stat-Signature: ifhjcsppuhqw8frmtoxtdz48gwbnsosh

The AFLAGS in arch/arm/cpu/Makefile are passed to the assembler
unconditionally. Two of them are not portable:

  - -mcpu=all is a GNU as extension. clang's integrated assembler
    rejects it outright ("unsupported argument '-mcpu=all'"), so
    hyp.o does not build under LLVM=1.
  - -march=armv7-a duplicates the -march that arch-y already passes to
    the compiler driver. clang treats the driver flag as unused in an
    assembly-only compile and, with -Werror=unused-command-line-argument
    in CLANG_FLAGS, turns it into an error. This hits hyp.o, sm_as.o,
    cache-armv7.o and smccc-call_32.o.

Wrap both in as-option, as arch/arm/Makefile already does for the
THUMB2 flags. as-option compiles a dummy input with the very same
KBUILD_CPPFLAGS and KBUILD_AFLAGS, so a flag the toolchain accepts is
kept and one it rejects is dropped:

  - gcc keeps both, and the resulting hyp.o is byte-identical to the
    object built with the flags hardcoded.
  - clang drops both and assembles hyp.o, because hyp.S already selects
    the needed extensions with .arch_extension sec / virt and the
    architecture comes from -march in KBUILD_CPPFLAGS.

The PBL variants now reuse the non-PBL variable instead of repeating
the flags.

The .pbl.o companion variable used to be a separate literal assignment and
was spelled with a dash instead of an underscore, so it never applied. It
is derived from the main variable now, like the other .pbl.o rules in this
file.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/cpu/Makefile | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/arch/arm/cpu/Makefile b/arch/arm/cpu/Makefile
index 467ef17bfd..41980bebb6 100644
--- a/arch/arm/cpu/Makefile
+++ b/arch/arm/cpu/Makefile
@@ -9,8 +9,9 @@ obj-pbl-$(CONFIG_MMU) += mmu_$(S64_32).o
 obj-$(CONFIG_MMU) += dma_$(S64_32).o
 obj-pbl-y += lowlevel_$(S64_32).o
 obj-pbl-$(CONFIG_CPU_32v7) += hyp.o
-AFLAGS_hyp.o :=-Wa,-march=armv7-a -Wa,-mcpu=all
-AFLAGS_hyp.pbl.o :=-Wa,-march=armv7-a -Wa,-mcpu=all
+AFLAGS_hyp.o :=$(call as-option,-Wa$(comma)-march=armv7-a) \
+		$(call as-option,-Wa$(comma)-mcpu=all)
+AFLAGS_hyp.pbl.o :=$(AFLAGS_hyp.o)
 
 obj-y += start.o entry.o entry_ll_$(S64_32).o
 KASAN_SANITIZE_start.o := n
@@ -42,21 +43,21 @@ endif
 obj-$(CONFIG_ARM_PSCI) += psci.o
 obj-$(CONFIG_ARM_PSCI_OF) += psci-of.o
 obj-pbl-$(CONFIG_ARM_SMCCC) += smccc-call_$(S64_32).o
-AFLAGS_smccc-call_$(S64_32).o :=-Wa,-march=armv$(if $(S64),8,7)-a
-AFLAGS_smccc-call_$(S64_32).pbl.o :=-Wa,-march=armv$(if $(S64),8,7)-a
+AFLAGS_smccc-call_$(S64_32).o :=$(call as-option,-Wa$(comma)-march=armv$(if $(S64),8,7)-a)
+AFLAGS_smccc-call_$(S64_32).pbl.o :=$(AFLAGS_smccc-call_$(S64_32).o)
 obj-$(CONFIG_ARM_SECURE_MONITOR) += sm.o sm_as.o
-AFLAGS_sm_as.o		:=-Wa,-march=armv7-a
+AFLAGS_sm_as.o		:=$(call as-option,-Wa$(comma)-march=armv7-a)
 
 obj-pbl-$(CONFIG_CPU_32v4T) += cache-armv4.o
 obj-pbl-$(CONFIG_CPU_32v5) += cache-armv5.o
 obj-pbl-$(CONFIG_CPU_32v6) += cache-armv6.o
 obj-pbl-$(CONFIG_CPU_32v7) += cache-armv7.o
-AFLAGS_cache-armv7.o       :=-Wa,-march=armv7-a
-AFLAGS_cache-armv7.pbl.o   :=-Wa,-march=armv7-a
+AFLAGS_cache-armv7.o       :=$(call as-option,-Wa$(comma)-march=armv7-a)
+AFLAGS_cache-armv7.pbl.o   :=$(AFLAGS_cache-armv7.o)
 obj-$(CONFIG_CACHE_L2X0) += cache-l2x0.o
 obj-pbl-$(CONFIG_CPU_64v8) += cache-armv8.o
-AFLAGS_cache-armv8.o       :=-Wa,-march=armv8-a
-AFLAGS-cache-armv8.pbl.o   :=-Wa,-march=armv8-a
+AFLAGS_cache-armv8.o       :=$(call as-option,-Wa$(comma)-march=armv8-a)
+AFLAGS_cache-armv8.pbl.o   :=$(AFLAGS_cache-armv8.o)
 
 pbl-y += entry.o entry_ll_$(S64_32).o
 pbl-y += uncompress.o
-- 
2.54.0



