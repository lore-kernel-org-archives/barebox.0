Delivery-date: Thu, 17 Dec 2026 16:43:16 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDdU-002wcp-2U
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:43:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 25D45205A94
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:43:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="iRvg/Orl";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ncRfBn7d;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522192; a=rsa-sha256;
	cv=none;
	b=VBjryvZ9y1zdDsm0mt5w+Lc1hYGPP/XKepKYN2kqabxJO7V7ANKvlzoFPOVv1egzAxDss9
	phqK0HFMx9Jwj8GuMLDvFD/usyu3UooDeob+TT0LFyIOOpzqF+1QVBhzIkWYeK9VFoQMs2
	HsvdDyeb4J3e6YSLos3xVayO58braPS+2O5w6t+oFIx/4ZF+Ufvog7unqz31HFuMl2bQrk
	ENuCJFjcthRpHNaKR7IenfI6M36HTSc+dR4IVuc7g5JiXEpkQhqih2xUFtGSAYj6YBidJ6
	MoB+On28lhWyiR8urNRnA6SI1JIjfI7F6LMo+sHIDmiuGNJWt4RU36KTgGbOIA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="iRvg/Orl";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ncRfBn7d;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522192;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=7KL/5FNmyudrPQyi65tLXMmMUAACxryszPVRSsA+BTk=;
	b=Fsk0PotbAVWMBGP0vpI6T3pOhOhaI82YL6FeNbUfDXLq2RAWAqrKhNGAbWKwPqFl4cbqp9
	0facZMURXIVzffE8TJ5BcVfFcXsxk3VYcGUJLq7zxe00lh1ca5aCwh7NK2lIHaetRAzi7S
	TrxEADqEih1OWi3WMuqHyWQVeONN+GEo/rtLbipWOuhM2WXYgTCV2cWvVnLyMhmIHrEC7V
	1q3BKi+UKuISssfcvbmlIXbzehaQTIypAo/Fg+Storf8U+liUs7kK3GRAQ8GYx1lgvZyZO
	fgfBdQBWosZgIeAeubnsR7v5PlKWhwBa4VYjazpNq8h7wApVjr5ZUS7NkOA2ZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7KL/5FNmyudrPQyi65tLXMmMUAACxryszPVRSsA+BTk=; b=iRvg/OrlGzijgK
	XVvBm4/GoNrrM/fewHMVzyH/E2/ywK8zuawTXWsh+LEXe5QinvKmmvGsw/42NOvfJhx1LfaKMijE4
	5ILjTzGkYcRFDsq1n8rNQSE5XFUsZeRpAx4GhMqqyzx4uy36ZIm8xU6+B/pd6NWhMFIjAhztOo0N5
	mvvwnJFMovfmSqMG+ayRrcnPPgf6K0JdRquolxw6M/plF5YMcRfxI3Z5W9K9yZ7rWpHpAiM+H/k8g
	m01yIC+dGc/tFIPgANqWnuJ06wRr1eXBMRDgdjO1ttgYcZ92h6IlE7XjGq0PV75wYqMHjlD9QuR1p
	xyppNPY45UBNf69enmDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcM-0000000HEFY-3DWl;
	Thu, 17 Dec 2026 15:42:06 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcJ-0000000HECU-1Coa
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:05 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso7390835e9.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522121; x=1798126921; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KL/5FNmyudrPQyi65tLXMmMUAACxryszPVRSsA+BTk=;
        b=ncRfBn7dV01T1Dreti1WOMENK8gH+gZWZQsZbUU65uBK6DSl2Cf7dxybEw42e/790G
         k4QV6hMBsulGRXpR5RGhcxKd1+jV0VkUD49ldaQJjPvtjeeFYybTfRWlCpeYFSv3CQ1Z
         2QI4z+9hxx2NPd4cfkVE5B6As0SuHmgrrMcrCoKrJl7H7CHuipTea4vggZOsFFIwParN
         BHCkRt4heF3lsSmg84cper+hZxgPsLPXysGEtc2iMYSjFJkpa7GK1NoPD4gd8GIKzA4T
         jBUuCq7h0v/7ksiaobJEbnQcQfzNebZqUKaKgcVb3vmiJYqgQUCdYTmNo5IQLbipB9Fp
         ddRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522121; x=1798126921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KL/5FNmyudrPQyi65tLXMmMUAACxryszPVRSsA+BTk=;
        b=lPiD605fSw9q8ztTrQFLFT3CSvXeuoaci98DylR3XRj6/4nDBN6ck0oPvikZqNwbiK
         Hhcp5VxX/7586finqFEyeDS4UT0S/MY279R+hTGlJ2gXkQQTgbRIIyEvRTzmACUYhVOm
         Uf0dm3EIOEcn6c/twplXkMNYGT0TQFYpXoX7EFWDht8mPCTt+M6witZV3QBYfaI/IrqV
         QwgeGYgO/4rub/Er+Sc8+6jx7UWXvxDab/HSpsIKtaAIgoycc/NmZSjCSJnwmU7Q5NCC
         b8VLj+ksQ6na4Z8PVE4qNrjkuxre2tqYRFL7nXkq4wj52hG/kz62ruwuZ7lCcekbnbtP
         TqkA==
X-Gm-Message-State: AB4q+uF8aOb8IKNX2q/7gPvyGdVahk46RGNQm78rKD1TxNAuVPh9JHn0
	TA19wDe0EOUJy+y/z7SrDEYUDBGAX4x5HCceCYS48MF0ccZp933X/QmS5CeMgoRAivs=
X-Gm-Gg: AZFdTZeNA01D1KGulgq/tUoNznFwqEu2tBWgjT4RBNiHa1FR9uto1TMztwv/lWyDiml
	BC8MX6mTm6tXKRcXjiOWJ8QB0I1ALUeNawVt595tv3M4AHoN2S51WcqzctM8ypL8rp974J71bIh
	isabi6wPp/K4hx0Dde/9CIb+CXLdri/HJZ9sfo+bYtDoP6GZ2MNNBiLpV+gfLfvUL3XlEaNtduB
	7yHYd4KSAEjWtGiwVGnICTzckq642cqCsfud+pVUmHqbyuETYn7V+9us7UxWVpAgBL+GZ5pWKrd
	8UGL6H6OanHw5tC1tepzdkRSb8hBt3KqvAERJXJkR0N7gZmEXvuaY0Ipb7cULgXQYDYHBL5it3f
	Gz/ydr97RPzqbg18QHw+dvMQaMW8oCV3wS/z/b/zrqlfY+Q0wD6cx5ZRssOc+Z9MJzwuMFuPhlt
	AP85Crg+LRCWkq6sfIgIbghcV4uXp7kAHJAtlFDrpL3tx+zHA5atZUhq/MI+5Wdrs17tPl4G/66
	fWr47eIWwehK6JQFONxfRJvcIId8dfh5hqVN12Aw4vcpBoQEG9QbNkiqzUJs3OvTumkteyYscSW
	lo/nt7bb0OJXk1I/ANiq9U/MXh1ng/ilociCDKnazySqFnSAqXBpf1PoF6q3nVo0GLooo+qCtLF
	HmEN7KMLrGurRC7g=
X-Received: by 2002:a05:600c:3e19:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd9e139903mr37495575e9.34.1797522121118;
        Thu, 17 Dec 2026 07:42:01 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:00 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 5/9] powerpc: select the 32 bit output format in the linker scripts
Date: Thu, 17 Dec 2026 18:41:41 +0300
Message-ID: <20261217154145.3859463-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074204_053647_4DE25B04 
X-CRM114-Status: GOOD (  14.26  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Both powerpc linker scripts only set OUTPUT_ARCH, which lets
    the linker pick the output format from that architecture name. A 64 bit cross
    toolchain translates "powerpc" into powerpc:common64 and then [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32f listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: 25D45205A94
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32f:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: orb8im3cxfj77awxmctrqzf7ygk55bk5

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
index fb0639960a..7b5212dd2a 100644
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



