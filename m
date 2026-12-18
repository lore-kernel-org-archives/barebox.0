Delivery-date: Fri, 18 Dec 2026 14:27:29 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzd-003FYf-2l
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:29 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 52D13205BC5
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:29 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="2Z/5x8mr";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=woWU0A85;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600449; a=rsa-sha256;
	cv=none;
	b=dpRktVb7leBcmoJQ4bT0nS5PDcjecZkRXDGqGLwHjIbBVty8ePUKtoiC1C6pNlE1A1NI7M
	G+rwTMFSjpflsbfZ8TRf7/QmaoolsW80gMhE4Nkr3ef6rveFaodfFdveqH78S+8euud/xG
	REuldBVygx5rVC2G8Cbd2IoZ0nNmS76Up2tWnT93ZooaNsbMnJ4u4d2UkDt1+CqT9UXszU
	J3RS82ReZPv+wHzRj6RYJk4vQ1+cNYt8KNg500njbTlj/0tjEjJrHZbB13oXhnj9WSUAKN
	xfyze/lz00iKB/+IlOahNgiMY9ob+LqDxbZk8Un9RJwMMy2bTsHiwoutzjFWGQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="2Z/5x8mr";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=woWU0A85;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600449;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8So3AkhVzASsxr+5km2m65RXAsISQtWvnkEhUOKe7/M=;
	b=bsSvCrWqoBWxn2XIcaW4spKpfeJbpigfbPHIrAuDzdqd1QWNIW27GsP6DnL90E8Ig82z8Q
	pGQ7TX0fiLQm+avSiykrBSoThP00fzhjkeay/TPx7cVagOrXWOT/V5LNxhRg3SIwSpsuST
	PW5DQELP2wJ3DEBD7McM7omJQWnTAG7Qjt6fVhnop4tMN9w60GUz5CTD0nz/dYC2Kfo98P
	bRcuLrJmGS6XmxVy6TmowWWpZ8/uZn3LTc4vMIXg2Fp5TEOAjdcp6LLZDoZKCBtCbYgRDD
	9f0sP6IgGNfZFgz8K0kd208k2lIyD1K0RUHHAlzK52ymqa6Jp0IyvzoIU4Y4vQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8So3AkhVzASsxr+5km2m65RXAsISQtWvnkEhUOKe7/M=; b=2Z/5x8mrLJIHSp
	D0lF8BVdICI/0wMVkh0eTjwJ9g4G9RloAAmDqzMJcmhQTUyiv5TXcaM5z2Wg+R2cSLsdDAcPIPuBe
	Db3ufO37m0Ye6YcqqZgUowPD0AJh+gSijPDXkqI1hwo/SLwRuQvvDXtvIf8bwmbhGuuuecB1EidR3
	5mSojXXCggmZaOKu+Be9vkSYg0X+TyQsRUgj3vCKBdNNoVGD9TroxVh85uDblf3R0hWnUNvMddsTv
	5FmIM7r4w3pTFF1Ah5hQbYSUya7/hcsMeu5jEhyYeU9piqTWBpyqebTQDAnHBFL3LVaWg+NgC3tV+
	NnGYHTOI0zWDk73aXlDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv3-00000002ZCJ-05Lx;
	Fri, 18 Dec 2026 13:22:45 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuz-00000002Z5g-2dzH
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:42 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11674425e9.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600160; x=1798204960; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8So3AkhVzASsxr+5km2m65RXAsISQtWvnkEhUOKe7/M=;
        b=woWU0A85aqdmxwyK7B0PKppDPzYAMLqMJ2d8s7YY6Hjsi/7HpryWnd6Z/QWN3n1y9U
         yJnH4T4i8joPfg0X2mrFjGN41GDt7ZwUYk4ikI/OwiQwK1wDUeodzJi1MiQ04tbfQ9lF
         Kj2TQvgfZnKorzkIDEVsKLTnyW6BDK3rTcbvkvSYQU5BIqRUAKRFjh2eFAm3UGlR0yKY
         RM9xHd/DmMG0Dm6s04jcfmWgWr1VTUh85IuwKOfjtpDYCdKHvv93JGAJuyl7gym73+r9
         A07m1pOezI1TYrqWIrC0NcJ0RLmq8E/sztPyz5XuPafHbqKnW80JFIXEXraTNsEaUWvC
         0RjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600160; x=1798204960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8So3AkhVzASsxr+5km2m65RXAsISQtWvnkEhUOKe7/M=;
        b=nyeErx3Lo6y+mG0uQ/R32u2jG3R0RyPHMlWp+ncrVONPaiXNwkDcPNBGjXlYf4nbOZ
         x4OP5tLPDlhIW9Px2bsvuJXDMu7ZcV83BCn1L6UJrn2s+R/uDyeyeM3P9W5DLvFo7x9M
         pGC/CHSJmNLpIxrnzg6/rdDBSwyqIfu5JJHi0snOZ01AcI0WWF2Pog+oQlirH4/k/16V
         VdqOBAPDdC/bNPk+rK5/ziV5TvJ8d7F+FMJBJedEjTTlBaVrPHOQTR69qXx7JWAGeJSW
         WAoa0VsgD2Xa8lX+zQ8zW2Qw9ba6ZxMCuFAl5Qo78QThMjMD87inqN25UF5iGUG2U430
         mn5g==
X-Gm-Message-State: AB4q+uHm3CxyQwtU9TBakJUrY1a9imrDSVGohk/094C5cPZlbWbNfD7f
	T6zdtXq1SUuAgq/nJNEUSNpuBwSIbNGJy1IDLafU/APILEJUemxzK7WRr0S6lh6c
X-Gm-Gg: AZFdTZfAiJT+qJ9wOzQOWtq/wrDyLbR7CAK9BJMk1X+MqAA8kAHnXfrBhH4dfwPIpoW
	Fw3rm/4f5noyU35/Uwy0mM9zT//DhL7akZk6hny0lxl4kgNjq3rWtT/4qPBkuKJGtF4ZUYSvzdm
	qSPQ00yQOVdIMVDLxLuO2xER7qPKxCtAZhsodKkhAxflPdlrU2P9vXQmGQPSN2EC7DyEISzff1H
	KxHaWql7kmcfpDaQv+rKdBDTaCpo2+3pZFWL1JZjVmiKaYMI0GVJn3TIcrtKbbQsFf4k2oAvuqN
	Je5PJF+MYHv4Z8NsCqmee4/uYVKTt7bKEwzi+AqQLmUxVSUKzbC0kBIIYsIQsJMbAsFVtwiOQOB
	+uAbMdzaUkMY56Ls0dXXLq/l7ugUKLxILHiC0xvJP3r64r32NL77zpwDpP1u1A0e6TtkzG6VyyZ
	hjyoRXAmOcU8ImlR7vA21wLr8JiMZynUe8RglB52/1qYlycQewGC8xKsocLZhbp3sxIFH1F2wbW
	/3sHjEmytPEHL889kaEqpH1vgB0tg7KbdSxTSqJoeCQVvb0g+b1LyW060XVKZ1f9uIyvd6xABvx
	3sSkK1nWM5UQmLqxaxMss1zITknLV3Vis/yBvMvqni6W04CkOd7NVcQGBKaUEaW9zVZDLS7PJA+
	8PO2YKKHxsQE+2DQVfntcQ1wmL2pbjl6o8a5e
X-Received: by 2002:a05:600c:3e19:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd9e139903mr85988175e9.34.1797600159530;
        Fri, 18 Dec 2026 05:22:39 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:38 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 10/14] powerpc: select the 32 bit output format in the linker scripts
Date: Fri, 18 Dec 2026 16:22:16 +0300
Message-ID: <20261218132220.1828138-11-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052241_731983_7476A353 
X-CRM114-Status: GOOD (  14.18  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Both powerpc linker scripts only set OUTPUT_ARCH, which lets
    the linker pick the output format from that architecture name. A 64 bit cross
    toolchain translates "powerpc" into powerpc:common64 and then [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:32b listed in]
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
X-Rspamd-Queue-Id: 52D13205BC5
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32b:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: pt8o5ajs4m5mxg6tcabwkdxh3wrm3y91

Both powerpc linker scripts only set OUTPUT_ARCH, which lets the linker
pick the output format from that architecture name. A 64 bit cross
toolchain translates "powerpc" into powerpc:common64 and then refuses
every 32 bit input object:

  ld: skipping incompatible arch/powerpc/cpu-85xx/start-qemu.o when
  searching for arch/powerpc/cpu-85xx/start-qemu.o
  ld: cannot find arch/powerpc/cpu-85xx/start-qemu.o: file in wrong
  format

Passing -m elf32ppc on the linker command line does not help, since an
explicit OUTPUT_FORMAT/OUTPUT_ARCH in the script takes precedence, and
OUTPUT_FORMAT alone is not enough either, because OUTPUT_ARCH still
selects the 64 bit emulation.

barebox is a 32 bit only payload, so state the format explicitly and use
the "powerpc:common" architecture name, which covers both 32 and 64 bit
toolchains. A powerpc64le toolchain additionally defaults to little
endian, so request the intended word size and endianness on the command
line, the same way the other architectures do it.

The board builds with powerpc-unknown-linux-gnu,
powerpc64-unknown-linux-gnu and powerpc64le-unknown-linux-gnu now link
and produce the same ELF 32-bit MSB image, and the clang builds of the
three targets do as well.

Fixes: 97e721a5d6a9 ("lds: move OUTPUT_FORMAT/ARCH definition into header")
The mpc85xx script gets the same OUTPUT_FORMAT line here rather than in
the preceding patch, because the macro it names is only defined by this
one; that keeps every commit of the series buildable.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/Makefile                    | 4 +++-
 arch/powerpc/boards/pcm030/barebox.lds.S | 1 +
 arch/powerpc/include/asm/barebox.lds.h   | 3 ++-
 arch/powerpc/mach-mpc85xx/barebox.lds.S  | 1 +
 4 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
index dd3c52382e..8de1a3e27a 100644
--- a/arch/powerpc/Makefile
+++ b/arch/powerpc/Makefile
@@ -2,10 +2,12 @@
 
 KBUILD_DEFCONFIG := p2020rdb_defconfig
 
-KBUILD_CPPFLAGS += -m32 $(call cc-option,-ffixed-r14) \
+KBUILD_CPPFLAGS += -m32 -mbig-endian $(call cc-option,-ffixed-r14) \
 	$(call cc-option,-meabi) -D__PPC__ \
 	-fno-strict-aliasing
 
+KBUILD_LDFLAGS += -EB
+
 KBUILD_CPPFLAGS += $(call cc-option,-mno-spe)
 KBUILD_CPPFLAGS += $(call cc-option,-mspe=no)
 
diff --git a/arch/powerpc/boards/pcm030/barebox.lds.S b/arch/powerpc/boards/pcm030/barebox.lds.S
index 07c2a671a8..1d7a8ac317 100644
--- a/arch/powerpc/boards/pcm030/barebox.lds.S
+++ b/arch/powerpc/boards/pcm030/barebox.lds.S
@@ -16,6 +16,7 @@
 
 #include <asm/barebox.lds.h>
 
+OUTPUT_FORMAT(BAREBOX_OUTPUT_FORMAT)
 OUTPUT_ARCH(BAREBOX_OUTPUT_ARCH)
 ENTRY(_start)
 /* Do we need any of these for elf?
diff --git a/arch/powerpc/include/asm/barebox.lds.h b/arch/powerpc/include/asm/barebox.lds.h
index 14477bd44a..1b1e7d0dd3 100644
--- a/arch/powerpc/include/asm/barebox.lds.h
+++ b/arch/powerpc/include/asm/barebox.lds.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 
-#define BAREBOX_OUTPUT_ARCH	"powerpc"
+#define BAREBOX_OUTPUT_FORMAT	"elf32-powerpc", "elf32-powerpc", "elf32-powerpc"
+#define BAREBOX_OUTPUT_ARCH	"powerpc:common"
 
 #include <asm-generic/barebox.lds.h>
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index 2a39df000d..748ea5ae03 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -21,6 +21,7 @@
 #define RESET_VECTOR_ADDRESS    0xfffffffc
 #endif
 
+OUTPUT_FORMAT(BAREBOX_OUTPUT_FORMAT)
 OUTPUT_ARCH(BAREBOX_OUTPUT_ARCH)
 #ifdef CONFIG_QEMU_PPCE500
 ENTRY(_start_qemu_e500)
-- 
2.56.1



