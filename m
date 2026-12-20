Delivery-date: Sun, 20 Dec 2026 20:33:42 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMf8-004070-0R
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:42 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9981B205CF5
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gHHp8gPo;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=apciUgrz;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795221; a=rsa-sha256;
	cv=none;
	b=BJcUdvxLSbKT46qhGT1OOgG5cG1uMxBMD6z9PHH0g3IEB+iLOm0EYrieybQrnL9cqPN1GF
	LcjbV4H4S1kPsA5JsARv5GcSxsuwSHwiMc/AetgB3g2Ehs/l9+w9v68GY3XvGZXEtRF3ZF
	jFAFoLHxXHWiTI2Q89CCC5DM57Rymcb0WRSuFfRDoBFNKOGZZxSBMMJFrg8sKTtzCxlyw8
	Dl79hX6Q5PRiuusFJ/GHn66hcXR/sM32HVQe23RwpvFIWRkOyzf236dI6mhQ4NZFbcefpS
	4dSxpB7fyRWiGZtcnzhyLltuyW4xDwy9zh85ydxyXiNee+vsdQuPEO+9vLE+Iw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gHHp8gPo;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=apciUgrz;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795221;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=S0lDhvn7sPRLwIv7aZIpbRtR4nn3RdgbiXU1/sJ772c=;
	b=abqOVuvLwzBubCXYm5SgUn9yF9BGJavrQn3JI3Y4L5HeMg05Pty8IHl0CTgC6cJuX4aVsq
	E15lcvbTgyAXs20dkJ49FOdQnJsTt7XReJFFRQW0ElhxInC5EVEbToLLu5pAiv0w1w3o5D
	zaKTjbp9qpYgqwrfvJmlETh9rf+jpKzBcC12J8TvUR1a567hufi02xSAkstN6B7+ykajaV
	P4mBNdnNFHBk9dyC/dJUm9v+2nMhGVJDVUZwK8i8Ge4x0ExYrfgRW3B0WihDp3/0KZ3XIz
	hT4029b/cgSj7RyvL6v2zClAVJ1sonuNck7tRNTfMlF+2vhtC0lGMvWCxNuFUw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S0lDhvn7sPRLwIv7aZIpbRtR4nn3RdgbiXU1/sJ772c=; b=gHHp8gPoqj4hI6jLpP+EiopDR9
	cCGX0Dco4avYGuwiO7HY57P68w6mncoiLeW3rFyt+cIZwsH/ZwOrUnVw8gZP/Pc9dFF86spmukCh/
	6vQ4/WKiqLBvRxa32WX4LUCtKAiOZ7EJdqbveYBqWIqQPd/Qpj9WrIWfhEgVNX74eLKnXIk//Q/B2
	bYkEzXFcx+AeOQCLxOaGn8UsyJTsFf7VmALVzKEIvZhJKf4pbIatUpanZxjp71mOaGwugoej9jXhB
	m9wNEB0MADzPHlL469a0k671fUItKjAsN7Ur9NwmQM0QoITYfsY3sSWb6qFyEUSA5m3Wf2xGrWycM
	o2GAfykA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeJ-00000006jAv-2Xv6;
	Sun, 20 Dec 2026 19:32:51 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeG-00000006jAD-3ace
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:50 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso2293795e9.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795167; x=1798399967; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0lDhvn7sPRLwIv7aZIpbRtR4nn3RdgbiXU1/sJ772c=;
        b=apciUgrzIeHZtb2hwff+FNxWO77tX+2lUW0QiwdkZa9CpTduNo9c147J3lX9liXb5N
         CPIOOZRMHuShtMmqVzsPs57Ij3hwAzoIFc8Gm6Lyvbp4ZelZnRrsKgZ2osMcYlq7ZgsA
         LMD2lLgY6PmK+i2JCUkacWD+ClthmWvWdlAdHP6vEadV0juELaeBWbZQGKt1hmZXr6lO
         H/7UdhzMp6z0FGIxtBPcfMrjeUNXqSHmuG0nfpKvQaRcSo/iezhbtBmAGBEvjRY3n9uR
         2V+dAGvluVD6J+Rqmc8rn2y1hyIYxQhXPJBGk0FO1aTKfW9KAApHh0MgNsw90m8GbX9y
         kyAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795167; x=1798399967;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0lDhvn7sPRLwIv7aZIpbRtR4nn3RdgbiXU1/sJ772c=;
        b=DW5eSVfm/nRtX31Fo8DO8dfg7pFod8rd/atOhNojCICvxgWth229w/ge8R1vsOdjZI
         gRyT3W07Tal8RgxFX8EfmhBI0fBN/pLD08WSnQ4scprxIvMGE24W4ssYqlHXMnyUwEK4
         6hhOLOvwPbI1Knxti/dphemEwTC3ErZB3KJ7I9TiA1/Wd8GwbpXhHWl+kTXp/eALKFds
         3faMmoDcPKgDV8nM4i3ggaDTEk1mlW0kN76ozB2LNQaOam0fEUkZ27nLnL2sldvtN2ss
         OzLOk4UVFYtDl5Ap12Dxkgi8bJ6HDBHLiYgj7NFYdyGGMcOYkJ5h1389kdkDaPpaxyrf
         uVNQ==
X-Gm-Message-State: AB4q+uFRkhIMQsO/55v+fXVvMNVbVBH0NCdWgiMvAbo0plFyThWeDEHS
	Squ/Il3ZSTskDjyS04+Ot8nZHV8OQ2xC+u9qE2JqCWSZTMgFIY6RnKBfKsiT/XQH
X-Gm-Gg: AZFdTZffgg8RlcHP74qMCMm1meCw8d9l/XIi2gtaNQ/Rpox8zwcDEhM86Lp20VN7T3G
	4aaa4OYuS+voJ4+Pxk9nDFa3M6K+2/otbp6EEaJAdgtq3NNTWGCJLTV3ti5LzuIVPKTYzYsspY8
	fC6X9+2AjPwESdp6RJnE/R63NKHERqt+TtWzTiCe90NYg/Lyt9YXkARIBwoOny8FTKToBW/webf
	omwTEu/PJniC9QH9KsVi2Q1puXsXtWgpZleHAiwd13v/aU/E9ZREIhTxwF3XKOnGkGEqQGujjxT
	j5kGnE4yRutUAuXkaPlYZun+sutuoNqN7+pS504wqOO73XFsXzIwtke6OBd4QllJp4XV8kDPgjG
	JBKW2Z7PohlhHZDzTcWlB/hCpAv+cQS6rynAVs8Z2kdvvprZyl5Z7+VksklI0hDmoPlits8xYeK
	cDgDTmAiQyYtolUajlIMCMe8atLsGU4bYKXNszCQAoMYdf9x5HOgzj1BRybtzKX/J4EC0clPSfl
	NSF8pCT/+2+dHIfgPCwN3p9TPClrVipMgzFgw3Moinl9yYzVdlbKCt/I+xcuiB7UTiZ9BdeN4e2
	aATbuOv5EzKB9hBG2jM9YPl6KEUHTwefXYsM5sxcdSulDwPh2D4Pjntprvge0POcZ8SYa0faLFk
	XESGYeFi1DgSEFLBNP6gD2hEyLn5M4OVsvA==
X-Received: by 2002:a05:600c:a47:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bdb247f059mr88097915e9.0.1797795167192;
        Sun, 20 Dec 2026 11:32:47 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:45 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 00/12] RISC-V: style, Kconfig and documentation cleanups
Date: Sun, 20 Dec 2026 22:32:30 +0300
Message-ID: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113248_934729_4C7B11D9 
X-CRM114-Status: GOOD (  10.77  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  This series collects the remaining findings from an audit
   of arch/riscv/ against checkpatch and the Kconfig tree. Nothing here is needed
    to build or to boot, and none of it changes a config option val [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:330 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 9981B205CF5
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::330:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: 468yzbisyk1fj3i4c1wfag8i95tcy1us

This series collects the remaining findings from an audit of arch/riscv/
against checkpatch and the Kconfig tree. Nothing here is needed to build
or to boot, and none of it changes a config option value.

The Kconfig part restricts SOC_SIFIVE to RV64 (its only board already
depends on it, and on RV32 the SoC produced no image), corrects the
SOC_STARFIVE help text, which named the wrong vendor, and moves SOC_LITEX
back next to the other SoCs instead of leaving it under "CPU features".

The rest is build hygiene: a duplicated object in obj-pbl-y, whitespace
regressions from three recent commits, one declaration order, dead page
table macros, a help text that did not mention memmove, a QEMU test for
the MMU config (not wired into CI yet) and documentation for the HiFive
and LiteX boards, which riscv.rst did not cover.

All six RISC-V defconfigs build without new warnings.

Alexander Shiyan (12):
  RISC-V: select ARCH_RV64I for SOC_SIFIVE
  RISC-V: fix vendor name in SOC_STARFIVE help text
  RISC-V: move SOC_LITEX out of the CPU features section
  RISC-V: lib: drop duplicate sections.o from obj-pbl-y
  RISC-V: cpu: use tabs in dma.c
  RISC-V: lib: use tabs for struct member and local variable indentation
  RISC-V: fix misplaced noinline and two spacing issues
  RISC-V: cpu: mmu: fix declaration after statement warning
  RISC-V: cpu: mmu: drop unused page size macros
  RISC-V: mention memmove in the string functions help text
  RISC-V: add a QEMU test for rv64i_mmu_defconfig
  RISC-V: document the HiFive and LiteX boards

 Documentation/boards/riscv.rst                | 39 +++++++++++++++++++
 arch/riscv/Kconfig                            |  6 +--
 arch/riscv/Kconfig.socs                       | 21 +++++-----
 arch/riscv/boot/board-dt-2nd.c                |  2 +-
 arch/riscv/boot/uncompress.c                  |  2 +-
 arch/riscv/cpu/dma.c                          | 12 +++---
 arch/riscv/cpu/interrupts.c                   |  2 +-
 arch/riscv/cpu/mmu.c                          |  4 +-
 arch/riscv/cpu/mmu.h                          | 26 +++----------
 arch/riscv/lib/Makefile                       |  2 +-
 arch/riscv/lib/bootm.c                        |  6 +--
 arch/riscv/lib/stacktrace.c                   |  2 +-
 .../qemu-virt64@rv64i_mmu_defconfig.yaml      | 23 +++++++++++
 13 files changed, 99 insertions(+), 48 deletions(-)
 create mode 100644 test/riscv/qemu-virt64@rv64i_mmu_defconfig.yaml

-- 
2.56.1



