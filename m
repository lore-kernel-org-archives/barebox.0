Delivery-date: Wed, 16 Dec 2026 11:57:53 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdmhl-002XEE-19
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:57:53 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D97F0201A7F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:57:52 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GYN+Fnzy;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h8RpBmhV;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797418673;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ud4DKOKDfE6HVzIOv09qae3rZWPIEHHA86WANh/3kIQ=;
	b=FmSSuW6c0xUg97rrXFuT6GkKlPExCY1a6SeczOpaYEvU/HFNiHSIcXctC7L99u7Q/64xDZ
	R7H+avCiHZ8dqQ2H3g6bcU3hKc6Sx4MEn+DkU/AG+PxGqSmdy2B9pg36Wd5ipryODb9Zdc
	foMstiKsJYb+b68FgBrBOidhIdMvioZXBjGvrhaLanR25EPsfOvfJtBQ2z0u8cAA93qVZf
	/sVkFp0ZjLUh13+8wDMyLJhgGC8DVVVvz4WFF3xBYjlMS+7NtTuSu6uYKvULuYbe+ZH/+h
	YtQM2ADGy3gTOgt21lyPMYNw05TE6zPzywvep46Vmwnlo29HsFIKkDqAWkChjQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GYN+Fnzy;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h8RpBmhV;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797418673; a=rsa-sha256;
	cv=none;
	b=BIh1QaDchAlwMGOGN3tFXCsGIgpJvYqFf8TgirAapAFv9oR3VIh0o+omHzaX2IyJ5bIG3m
	+EBPzep8nl49dJWNOc+dIeLD7uXA81yRP24P6gT54/LjN3spN07gFSFZ2gnLqXNJUryMn/
	iHcR5YYYEVTFhbY3JL/sY5u8/Z/m/ecqOcksw2pVVExr+Y59glsfy0ucy7yYZJkxVYMhDr
	KvQUoUjHsebIz5JBhecpo0g0Jg5GROSpn1N4kuFUJ/9AjeZ6NcJH+GT9vnXG8Z6uSkSTQP
	1suJVXjMpIQOSpRqk8dvEkUzIIcJ3uXPsrEhc2BxF211N57NWIe6es9Qc8WULQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ud4DKOKDfE6HVzIOv09qae3rZWPIEHHA86WANh/3kIQ=; b=GYN+FnzyuD3LLR
	5QJrfq90jY3IgxTFwGsnvH8FaxBSFgixUoP7ZgmIvpepJcPsVKuJcHjUDuH0ng5bc2wV4nmz8Zvg1
	Pm6Uyz642Kfwlq4HUab2AfUitYc52OrWq5QvYeBY2EW2ejZQjpfwGBtparPaxRes18tOLGrkly24j
	JnuOUjiuYyuaj2GngZ81mTwIwzEJtZIuft9Ln6E6CsthjFEzU80de9mHYHW/qytap3ZXCj2Mg8UcG
	MCnTY4ElxO/8KQRHGQzzQv36EuwMi22Mpu726F6cOna5HvOJn+ZWFU6wsjQJ+fkO4xMnp7QDrc0Ji
	4LeYc87Hk4C0qjT9qVQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgb-0000000DToc-0id4;
	Wed, 16 Dec 2026 10:56:41 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgX-0000000DTlr-2Pfr
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:56:39 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1233026e87.2
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 02:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418595; x=1798023395; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ud4DKOKDfE6HVzIOv09qae3rZWPIEHHA86WANh/3kIQ=;
        b=h8RpBmhVo8WAIRJRKxGVqIfFV7QToQJ3VOGJg+NYdcwQrvDewcjcCjQd70NeKqP716
         4qQaCz0Ce0wzHy1vduI+664+f9WdEgwZHQiwompA+U+KP3nqYrCA3TFfclEmhOXYusUT
         wdEvuu8fNALM+L+R13RpKiDigA1AD2ZYWjHb4nvkxgwgBpvgDvusyTKbnWEoPH+kYpPV
         COGTZOSaO+5lNr7HBuMsG8bJ7Aa9DF2zyEXd/iq3MbcEZbJ61N8A1YsARijoG+eSRTwj
         eNo7C3x03p+qot6hRVC7xokoymhY+DZqC3RlgYPAuIKLyIgrivT/wbDq+H9sVeSpDnba
         GmXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418595; x=1798023395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ud4DKOKDfE6HVzIOv09qae3rZWPIEHHA86WANh/3kIQ=;
        b=mxkgLkwnxvV/R5qwkFq4Pvw+TEyCQwfvzZ+hPOEiucBYly9UQrOtoUzgPHvUUItxjP
         BDRGsKaMJhpZYvsU29qyOcBRdbZjgwOfiJDFBpCbVnJtATlRQEufNQoge4b383zMDH8e
         ClwTsI9ydVqAVsbdBa6Nna1wq3nU+CbOAruPa3EyTmtrCZWIAEmyL1Ww9Wdgmvt/wT6A
         YgSz61DEmYukHfMakOrrG5YdtG+oClzfVnRm2MmG5w4dqLTytk1AkNmdbLbFKKLuAYMM
         kVJ89zsdHfKMgSovlZCsDH70IBrkFmMYNgU/xYsrkcZG4Jg6N/1x2NYIQO7kb8Wu/9tJ
         73VA==
X-Gm-Message-State: AB4q+uEYTIP2hX9auVtwVxAB1mykcjzGNMHQ0pFeJxXlfIhvJd3cnMrw
	/1ZXkLHSXEDS/oIZwiaH8UQm4UAmHmEGH5Hdm2upA+V+n2Xkwfv9RIJoHgZiVekQ
X-Gm-Gg: AZFdTZf3jVuWSTH8yBYDn1rG+YKF6cCu7e+aH3KHid7gdAJC9X0u5db5bGZDKIn65GM
	CS1hviPh99LdwlE2nrn+iprk+B/Sa3cnOikb27rqYyjJvUbwaCckcqTvg5yuFqjrvfA8fXbTE+l
	LCjYmeWhbTJEm1uGWfFMFPK+nsjDspdgHTOOojW/Mx2t6m3rhBsJEasyFr6Twa/VkjtnzqY4KzP
	lAv9/BvGDSvL6XCavhDDKY1U2pkxM9UkmDi1gyHzzKx5M2JGymnxaA0W3Z7pue41y3Wauw1EBGG
	D9wapzbtm3U6seidu85r4fH56SSE2A8oP1kDvjJoQRuLXQlJ4C0nZZgN9h2jD8LUSPQQryPVXD2
	vRTU9E/iNRw3fr3R4NcIhmrc/6GClrCXfmVu7d7jBqhLEcoRaRlLJB7Gq0mgZh3cXMCIXjnBalo
	Xk6ll9XSMQEvxfjWwCV4vYb+MnV83x8tJWdEi2kohu0hIRWkp6YZAXd9jQhbqEfxQUqhkTeNNQj
	Cdbdnr5SOp+3ovqFyG8s5e4mbNUbJblgAc7hTvQ5jSfEYpyBfUjbrDybIuylV41lpEGWKdD7Tt7
	cqVyDDYkBVC2JIK9SCbXpE3hOXTHthhQFl2tFgrH3x/ew+qc+ysrfT1c/Se0CPU3I5+Brc3fYxf
	jq0zGcImGe/K7ArCSLU9yzUOQ6qPYMAu4DBnf
X-Received: by 2002:a05:6512:1282:b0:5c1:57dd:447c with SMTP id 2adb3069b0e04-5c54dd34148mr518405e87.30.1797418595245;
        Wed, 16 Dec 2026 02:56:35 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc67sm1149632e87.50.2026.12.16.02.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 3/3] of: drop BUILTIN_DTB and BUILTIN_DTB_NAME
Date: Wed, 16 Dec 2026 13:56:24 +0300
Message-ID: <20261216105624.117518-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105624.117518-1-eagle.alexander923@gmail.com>
References: <20261216105624.117518-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025637_734960_0ED55A3E 
X-CRM114-Status: GOOD (  13.06  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  BUILTIN_DTB_NAME is the only place where a Kconfig string
   becomes a build target: it cannot be expressed as a board dependency, and
   an empty name leaves a bare ".dtb.o" in obj-y that every architectur [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:12e listed in]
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
X-Rspamd-Queue-Id: D97F0201A7F
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::12e:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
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
X-Stat-Signature: rgc3buitfxwpsr6k44rsf83utyqasb99

BUILTIN_DTB_NAME is the only place where a Kconfig string becomes a build
target: it cannot be expressed as a board dependency, and an empty name
leaves a bare ".dtb.o" in obj-y that every architecture had to guard
against.

The three configurations that used it build the blob for the one board
they support, so name the blob after that board:

  - mips: qemu-malta.dtb.o for MACH_MIPS_MALTA and loongson-ls1b.dtb.o for
    BOARD_LOONGSON_TECH_LS1B, into barebox itself since
    arch/mips/boot/dtb.c consumes __dtb_start
  - openrisc: or1ksim.dtb.o for the generic board, and dtb.o loses its
    condition; the built-in DT is the only source of devices there

__dtb_start and __dtb_end come from the linker script around all
.dtb.rodata.* sections, so arch/mips/boot/dtb.c and
arch/openrisc/lib/dtb.c are unchanged.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Kconfig                         | 8 --------
 arch/mips/configs/gxemul-malta_defconfig  | 2 --
 arch/mips/configs/loongson-ls1b_defconfig | 2 --
 arch/mips/dts/Makefile                    | 3 ++-
 arch/openrisc/Kconfig                     | 8 --------
 arch/openrisc/configs/generic_defconfig   | 2 --
 arch/openrisc/dts/Makefile                | 2 +-
 arch/openrisc/lib/Makefile                | 2 +-
 8 files changed, 4 insertions(+), 25 deletions(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 5aa10fb6a2..499ca5a023 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -65,14 +65,6 @@ config MIPS_RELOCATION_TABLE_SIZE
 
 	  If unsure, leave at the default value.
 
-config BUILTIN_DTB
-	bool "link a DTB into the barebox image"
-	depends on OFTREE
-
-config BUILTIN_DTB_NAME
-	string "DTB to build into the barebox image"
-	depends on BUILTIN_DTB
-
 choice
 	prompt "System type"
 	default MACH_MIPS_MALTA
diff --git a/arch/mips/configs/gxemul-malta_defconfig b/arch/mips/configs/gxemul-malta_defconfig
index 9b617daa0f..458c8623cb 100644
--- a/arch/mips/configs/gxemul-malta_defconfig
+++ b/arch/mips/configs/gxemul-malta_defconfig
@@ -1,5 +1,3 @@
-CONFIG_BUILTIN_DTB=y
-CONFIG_BUILTIN_DTB_NAME="qemu-malta"
 CONFIG_CPU_LITTLE_ENDIAN=y
 CONFIG_CPU_MIPS32_R1=y
 CONFIG_NAME="gxemul-malta_defconfig"
diff --git a/arch/mips/configs/loongson-ls1b_defconfig b/arch/mips/configs/loongson-ls1b_defconfig
index 5937816e52..dde0d24187 100644
--- a/arch/mips/configs/loongson-ls1b_defconfig
+++ b/arch/mips/configs/loongson-ls1b_defconfig
@@ -1,5 +1,3 @@
-CONFIG_BUILTIN_DTB=y
-CONFIG_BUILTIN_DTB_NAME="loongson-ls1b"
 CONFIG_MACH_MIPS_LOONGSON=y
 CONFIG_NAME="loongson-ls1b_defconfig"
 CONFIG_STACK_SIZE=0x7000
diff --git a/arch/mips/dts/Makefile b/arch/mips/dts/Makefile
index 885e9e1af0..80141f9e1b 100644
--- a/arch/mips/dts/Makefile
+++ b/arch/mips/dts/Makefile
@@ -1,6 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-obj-$(CONFIG_BUILTIN_DTB) += $(CONFIG_BUILTIN_DTB_NAME).dtb.o
 
 pbl-$(CONFIG_BOARD_8DEVICES_LIMA) += qca4531-8devices-lima.dtb.o
 pbl-$(CONFIG_BOARD_BLACK_SWIFT) += black-swift.dtb.o
@@ -11,6 +10,8 @@ pbl-$(CONFIG_BOARD_OKUD_MAX9331) += ar9331-okud-max9331.dtb.o
 pbl-$(CONFIG_BOARD_OPENEMBEDED_SOM9331) += ar9331-openembed-som9331-board.dtb.o
 pbl-$(CONFIG_BOARD_LOONGSON_TECH_LS1B) += loongson-ls1b.dtb.o
 pbl-$(CONFIG_BOARD_QEMU_MALTA) += qemu-malta.dtb.o
+obj-$(CONFIG_MACH_MIPS_MALTA) += qemu-malta.dtb.o
+obj-$(CONFIG_BOARD_LOONGSON_TECH_LS1B) += loongson-ls1b.dtb.o
 pbl-$(CONFIG_BOARD_RZX50) += rzx50.dtb.o
 pbl-$(CONFIG_BOARD_TPLINK_MR3020) += ar9331_tl_mr3020.dtb.o
 pbl-$(CONFIG_BOARD_TPLINK_WDR4300) += ar9344-tl-wdr4300-v1.7.dtb.o
diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index c81be0aa80..8447e953be 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -19,14 +19,6 @@ config ARCH_TEXT_BASE
 	hex
 	default 0x1f80000
 
-config BUILTIN_DTB
-	bool "link a DTB into the barebox image"
-	depends on OFTREE
-
-config BUILTIN_DTB_NAME
-	string "DTB to build into the barebox image"
-	depends on BUILTIN_DTB
-
 choice
 	prompt "Select your board"
 
diff --git a/arch/openrisc/configs/generic_defconfig b/arch/openrisc/configs/generic_defconfig
index 646466e1a0..0d0bad034b 100644
--- a/arch/openrisc/configs/generic_defconfig
+++ b/arch/openrisc/configs/generic_defconfig
@@ -1,5 +1,3 @@
-CONFIG_BUILTIN_DTB=y
-CONFIG_BUILTIN_DTB_NAME="or1ksim"
 CONFIG_NAME="generic_defconfig"
 CONFIG_HUSH_FANCY_PROMPT=y
 CONFIG_CMDLINE_EDITING=y
diff --git a/arch/openrisc/dts/Makefile b/arch/openrisc/dts/Makefile
index 49af66cc46..4ff0dbf134 100644
--- a/arch/openrisc/dts/Makefile
+++ b/arch/openrisc/dts/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-lwl-$(CONFIG_BUILTIN_DTB) += $(CONFIG_BUILTIN_DTB_NAME).dtb.o
+obj-$(CONFIG_GENERIC) += or1ksim.dtb.o
 
 clean-files := *.dtb *.dtb.S .*.dtc .*.pre .*.dts *.dtb.z
 clean-files += *.dtbo *.dtbo.S .*.dtso
diff --git a/arch/openrisc/lib/Makefile b/arch/openrisc/lib/Makefile
index a55a9049e6..de6e7e41c5 100644
--- a/arch/openrisc/lib/Makefile
+++ b/arch/openrisc/lib/Makefile
@@ -8,4 +8,4 @@ obj-y                 += lshrdi3.o
 obj-y                 += ashldi3.o
 obj-y                 += ashrdi3.o
 obj-y                 += setjmp.o
-obj-$(CONFIG_BUILTIN_DTB) += dtb.o
+obj-y                 += dtb.o
-- 
2.56.1



