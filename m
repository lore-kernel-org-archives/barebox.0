Delivery-date: Mon, 07 Dec 2026 13:03:26 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXRF-007HoE-38
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:03:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 45DD5205AC8
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:03:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=j0nbtxJU;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=u7YqdMU8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645005;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=LlU9J13zBIInlE/BkS9P6Gszvx+3CR1qFLv3eyxNC4o=;
	b=GYUFAUxvy2zbI4+W/xloo+hDADWfNFraXajD/umqD10T09TUaue77NATVnv8VtusCUMy6t
	/Q+scAlCwVq85XiYTRtFTl/I0GUsF9npHMfSQAX8yz90rOMQrKMIBzN4sZP6+4mq3bi591
	LR4psAg47PdxzL6DIKCiKFozlF6phapAI1mXnbCk7tpM2T9rk60mvZe4kGiNc4+4+0WJJd
	QloNt96uWYt/eSvu82uZDRL66Uv/7cMR26GIghPxSU36VHdlZG0Vd0925SACBeiq/KA+a6
	hYThneS9wuT591yBqdgoR8RkFhYn29U4mDyBLrsMeDykeYeMdQ8XQQdgrNv6iw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645005; a=rsa-sha256;
	cv=none;
	b=HdzyE65u9oFi4d3AMkxd7Fbklw2VDJZn3aVX93m1McjHFLeqzn6SzyGacIz5Vrs6E89ook
	QWCwAvysA7tLr799hkpNSi41Dg2lfHOGFwLmVMRS/OETiVLoLOvapo6Ym56n6dNASSduMa
	a9tu+Hji1KVILBXikrBIGQE5XfRkpAFALHcDWgrW1iH22g5jUoMBmsr8NqmpoHfQcwXtkS
	eH3fWUjLVG+zV2Ac5rspm+aE4rJxbkSLEyb0rswKvMVPSFRl1Q/OrMc6TOq89YSnx0shTS
	5yicIs69AyIE9Hl0T1Jq8rrlV0kD296jqJOtW5719nBuwaafU+Hf+wGrEWofxA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=j0nbtxJU;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=u7YqdMU8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LlU9J13zBIInlE/BkS9P6Gszvx+3CR1qFLv3eyxNC4o=; b=j0nbtxJU5Z5RJSeCpe/Ztlx94k
	BShici7PPQwvGSEB45+qfz+ITomZ511P9ehRiFAr4tF2fieeoh+jlrXyuRDbw+a6Mp7KmaUfnE3Gq
	ptAGKtXOBgjDlH+dqYE/CqPD1Fw1OAeTliVwI3iiH92L4coWU3L5hknZkqUgSDmmSmnONQ03YBuTT
	BqoENTuajoHJS1i0szFTUSieKHLSaKgE8/4+k7iV14Sp2JfoYYXSloXXn/0mPbFoKDjodkFWmCghV
	ks/FiyzlpXGSsmuDktU/LkB4yr8AilpriDgv+CgwiEoY0kxrdeYuFmll7y2dcCwlhrbzDU6L6nOGr
	lF2flUuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQ6-00000005Ukm-44hN;
	Mon, 07 Dec 2026 12:02:14 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQ3-00000005Uk7-08Ot
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:13 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-48dee593f18so3464708f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644929; x=1797249729; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlU9J13zBIInlE/BkS9P6Gszvx+3CR1qFLv3eyxNC4o=;
        b=u7YqdMU80L9XxCchUGMGNqdaoweiA2Oc+lHOKVbYzqbOi7frDVGLSKUCrcInjIMOV0
         4869H9lA6thOPV9Uh7qCkuLGdatdMdCfWG88P0TOrpsNCUPxh/bAiB3trPfhs78JUGuS
         oS4ZVc96KHQ5sVVjMIi0mpV8zPzJobjAmadSZ4HlSDcpmaG22me6xGFENB8icWzotdUJ
         ZokPY2dTalalOpAXqyoDoNAyodhDBevBDMas0rQaERtkBGVKYuyOCY9/dV7tzP97HY5K
         x/aAynwvPDsNvFYnXCyP6pKwpdJtOq83TThUghjwOqnMeg6oTr/tJaItmYIWNTN0hGC+
         NdzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644929; x=1797249729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlU9J13zBIInlE/BkS9P6Gszvx+3CR1qFLv3eyxNC4o=;
        b=uTtR5pcUlTwD4w0kuQKUkaB14X7/D4mGJ4SoxzFrdWCu6cnlvfoiykXYDcbyTwFoXA
         rO6uIXG7kSoH6ssST5f7uifTW2dPkO7vIh6bVDcmN26khSs1Tn+ac4fwSZkqH9d1lG5j
         ztDo9U/A1BE08VpJcRxaAE0qwqbqUrdqk2X3wL+hFUjhKe/TWQKo29L1QuV2MfNceuba
         3kXES5fx10RS/Nc0gKgfNUSn5Z4uOGM8pPXHVxH6hI8t0k338XnQqQtuT/abwfQKX4xI
         1wi6AdWvcgjz/K8PmSxksyKykrxgTp3bA/hUo7i6p4oEabFdg2AMvqitjSqfR1Uyjaj7
         8OJw==
X-Gm-Message-State: AB4q+uFfu3uPSP7YhTowbalxzgf9RsPoyeOtnhux/aiTjoC/04snj2/w
	mK1ODeMcTdiF5mzErYdoVrWJ+Dwr+E1HNXJ3+M8usIisMvArVlwqbAq30/hVMnng
X-Gm-Gg: AZFdTZfftOJ/ak1d68qtMAbIygmiP6In8a0NtJVqmbqyHUqwCVQO0UkQTAAAzjmHcmv
	r6tFbvrqmHjHeM6bXxrl9kQOBHMK65s1CNq1nUnbOTWA6HShFXDdINKgPSPHAiDX9WQrdekwbJ3
	t4z+QJuWwTWIvWVFJv7H2vhNNXslVOyLdrlFnzfwVoGpT2P81KVc1VC8gGCVNTb3Ge2UbJ3Cqjk
	+i3iNFB6wkVC+U30/RyX12VIuB9TqzNaU6vQS1efP6YM2+ITYStmOblOFHMXlexGhBsCnup2Ary
	hzkl/HOFBeQ+LTzZ36TTtJE0ceFbtJy7hk2WabA458/jRqpxJdQXyWZKTdxSlmMD1XTbeqi/lYJ
	/odpkYM88IiE00ASMEOQ4zF3LZjtzg1TMYy8J13/uGDEwD5quxAA3Vu6jzmroBvPNpAURBycBnM
	O6bMlFjh0+3n/trnfMVkW80oNFwE4uihh1ZaTKHNSVDv6Sapy14l/XrSWXQZSIEcfLQRsvEVSyT
	il0eQOZoUwdL6DDninRXSOYPDDHOdQs3RJD36MGdfyQrtA7gypiZAMycZYwWBEBUbMfe9GAfoK9
	etfjB6r0eeLeXp/ZbmHYziyFr6eEJtQji9wxHMbPQE89WcogWFt/T/Bb
X-Received: by 2002:a05:6000:2c13:b0:4a6:dfe3:fd93 with SMTP id ffacd0b85a97d-4d1ebd96098mr20925807f8f.40.1796644928681;
        Mon, 07 Dec 2026 04:02:08 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 00/30] build and link fixes found with randconfig
Date: Mon,  7 Dec 2026 15:01:35 +0300
Message-ID: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040211_110891_39BE5FEF 
X-CRM114-Status: GOOD (  15.04  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  A batch of build and link fixes found by running randconfig
    builds for several architectures and by building the existing defconfigs
   with clang. Most of them are configurations that the defconfigs do [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:430 listed in]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::430:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 45DD5205AC8
X-Rspamd-Server: mx1
X-Stat-Signature: tfmrax16j6mnetx3gon7i8qq6zpkzy6g

A batch of build and link fixes found by running randconfig builds for
several architectures and by building the existing defconfigs with clang.
Most of them are configurations that the defconfigs do not cover; the
rest are warnings that CONFIG_WERROR turns into build breaks.

Everything here is a separate logical fix, so the series is meant to be
picked up as a whole or split per subsystem, whatever is easier.

The changes fall into four groups:

Missing stubs and symbols. Helpers guarded by a CONFIG_* symbol need a
static inline stub in the header, otherwise a config that includes the
consumer but not the provider fails at link time. Same for
dma_alloc_writecombine(), which is architecture specific.

Kconfig and Makefile dependencies. A few options select or depend on
symbols that do not exist in that configuration, the fuzz build breaks
without a console, and bfetch does not build without CONFIG_BLOCK.

Warnings that are errors under CONFIG_WERROR. Discarded const qualifiers
in dtc and kconfig, format arguments that may be NULL, a renamed symbol, a
32-bit mask for a 32-bit register, and a cache flush that clang wants
spelled differently.

arm and arm64 assembly. clang's integrated assembler wants 64-bit operands
for the system registers, does not accept an adr expression with a
subtraction, and rejects the numeric coprocessor name. The TLS scratch
area for rockchip and two arm64 warnings are here too. Thumb-2 and the
SMCCC argument registers also conflict, so the frame pointer is omitted
for ARM builds in that mode.

Dead code and a few real bugs: the unused ddrphy_trained_csr tables, a
label at the end of a compound statement, a redundant interleaving check,
and the missing __iomem on the socfpga readl/writel argument.

Each patch was build tested individually on the configuration that
triggered it, and the whole series applies to next and builds for
ARCH=arm64 randconfig with clang.

Alexander Shiyan (30):
  arm: socfpga: pass an __iomem pointer to readl()/writel()
  x86: <asm/io.h>: mark the MMIO accessors as macros for
    asm-generic/io.h
  mci: atmel_mci: use a 32-bit mask for ATMCI_IDR
  net: ksz9477: allow building with only one of SPI/I2C
  fuzz: fix build with CONFIG_CONSOLE_NONE
  arch: x86: provide dma_alloc_writecombine()
  commands: bfetch: fix build without CONFIG_BLOCK
  crypto: imx-scc: test the symbol that guards the blob generator
  gpio: fix reference to renamed HAVE_LIBFTDI symbol
  rtc: test the symbol that guards rtc_nvmem_register()
  of: provide reserve map stubs for !CONFIG_OFTREE
  scripts/dtc: fix discarded const qualifiers in fdt_overlay.c
  kconfig: fix discarded const qualifiers in confdata.c
  net: arc_emac: drop the pointer to integer conversion warnings
  ARM: i.MX: use the symbolic coprocessor name in the lowlevel asm
  ARM: pass the endianness flags to the linker via KBUILD_LDFLAGS
  ARM: probe the assembler flags with as-option
  lib: add abort()
  arm: use 64-bit operands for the arm64 system register accesses
  arm: fix two arm64 warnings that break CONFIG_WERROR builds
  rockchip: size the scratch area for the device tree passed to TF-A
  ARM: imx93: remove unused ddrphy_trained_csr arrays
  arm64: fix adr expression for the start of the image
  dm: lvm: avoid a label at the end of a compound statement
  arm: widen the DAIF operand to 64 bits
  dm: lvm: include xfuncs.h for xmemdup()
  ddr: fsl: drop the redundant interleaving check
  usb: provide a stub for of_usb_get_maximum_speed()
  usb: gadget: provide a stub for usbgadget_autostart()
  ARM: omit the frame pointer in Thumb-2 builds

 arch/arm/Makefile                             |  13 +-
 .../arm/boards/congatec-qmx8p/lpddr4-timing.c | 725 -------------
 arch/arm/boards/hgs-gs05/board.c              |   3 +-
 .../nxp-imx93-frdm/lpddr4x_2gb_timing.c       | 982 ------------------
 .../phytec-phycore-imx93/lpddr4_timing.c      | 749 -------------
 arch/arm/boards/samsung-exynos/entry.S        |   2 +-
 .../tqma93xx/lpddr4x_tqma93xxla_timing.c      | 725 -------------
 arch/arm/cpu/Makefile                         |  19 +-
 arch/arm/cpu/atf.c                            |   2 +-
 arch/arm/cpu/board-dt-2nd-aarch64.S           |   2 +-
 arch/arm/include/asm/cputype.h                |   4 +-
 arch/arm/include/asm/swab.h                   |   4 +
 arch/arm/include/asm/system.h                 |  13 +-
 arch/arm/lib64/stacktrace.c                   |   4 +-
 arch/arm/mach-imx/imx5.c                      |  10 +-
 arch/arm/mach-imx/imx51.c                     |   4 +-
 arch/x86/include/asm/dma.h                    |   7 +
 arch/x86/include/asm/io.h                     |  13 +
 commands/bfetch.c                             |  18 +-
 common/Kconfig                                |   7 +
 common/misc.c                                 |  12 +
 drivers/block/dm/lvm/lvm-core.c               |   9 +-
 drivers/block/dm/lvm/lvm-fuzz.c               |   1 +
 drivers/crypto/imx-scc/scc.c                  |   2 +-
 drivers/ddr/fsl/ctrl_regs.c                   |   2 +-
 drivers/gpio/Kconfig                          |   2 +-
 drivers/mci/atmel_mci.c                       |   2 +-
 drivers/net/arc_emac.c                        |   4 +-
 drivers/net/ksz9477.c                         |   8 +-
 images/Makefile                               |   2 +-
 include/linux/bug.h                           |   7 +
 include/linux/printk.h                        |   5 +
 include/linux/rtc.h                           |   2 +-
 include/linux/usb/gadget-multi.h              |   4 +
 include/linux/usb/usb.h                       |   8 +
 include/mach/socfpga/soc64-system-manager.h   |   4 +-
 include/of.h                                  |  15 +-
 lib/fuzz.c                                    |   2 +-
 scripts/dtc/libfdt/fdt_overlay.c              |   3 +-
 scripts/kconfig/confdata.c                    |   4 +-
 40 files changed, 162 insertions(+), 3242 deletions(-)

-- 
2.54.0



