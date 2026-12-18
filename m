Delivery-date: Fri, 18 Dec 2026 15:14:06 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeYik-003GMA-0M
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:14:06 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 837CB2029FF
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:14:01 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GlsEU7bX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i5KpoWdh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797603241; a=rsa-sha256;
	cv=none;
	b=aSP9BY+3G3OxtgLKUNFddV2Lqtxx5qfRb7KoVPWX/FB9BPlONKZh0AcBdE5mMg6Dm2QU+Q
	1THpgmmaR15KiF4Ayyx0lT3J2RBB/DpB0GoPd+tNIfMJD6Dffe3d13MFD1CXEqfFY8D6Jk
	qk9SjsMEsGnDJSH3vYLXsXXmw0bxTp3MBJC8QW0biDB3IxTwbE5E37IHcQnYTSXSQxyeab
	2sbv7YG43mPwNkjHVabNq2ktw0HnJu1/+jcFXtE/KLrE+NiT2tGxpJmR23BwWIfwyYMyHZ
	peLOGrbFdHejkD79BcgmPaDso53T6gCeoqEK8qKVbjUr9gt9XQ1DC8AmibNPTw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GlsEU7bX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i5KpoWdh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797603241;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=cvDUrqV2JEOaC0NQjotHJzLY8zLn4gtNrS72K9nw7Uo=;
	b=cJW9E+aPcPeFTfm50PnMs10ssD/tTFjYPeGNsGKaqCVK/PAQxuAj8bqEMJ8nxXyCR+uFnk
	iGNGkc9csLGE0WY/MaRa3gDiGSl/gC1Nta+nXtV+YLS6WlxCn3FvxX2nNxh8tprwvai1Dj
	Ehg8pgxAkC7RCQZP3ChGvZAS2GOMKLziFg2fns7o7FJB42eMYUX0Iy05DbkRmzoXQyFgel
	Qi58Q9eeoNpd1YR166lZYuSAw1e359koFY8Ue8ziYjEE03Ke85W7aMAd/5yQ1/flvTzA5Z
	M2NXEzbYhZ8AjJ0XGrovJivlhWBEj6eRhwpCbVehcQGTQ/yzDjq5Or4mYWCQ9A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cvDUrqV2JEOaC0NQjotHJzLY8zLn4gtNrS72K9nw7Uo=; b=GlsEU7bXqR6rZb
	nLyhphlC/aAShhfELKUIIoiEl+WSvE48zlveYl66WHiaUQduVp4z1CWgUc+vhHwy6DRWeCm8Kma8C
	Tz84Xyk5JxmS5YuplJQScSkEjambZhycjOL49bleFfCCAOZ5Pqm4JHFdaU80qU+EB37+EZCLPx/CP
	bzOu9LFJJLiEMtR+0Hpu6taTREw7jItkkXKLm5Q9rD9J13JvdAYHgDO7mO3a1C4vhe+hrFkEEiIKb
	ILSaU+8OOG5WkH8xu6w+iK/rrgHYFgqNezQlf4o8e5DVv9A8yHCebNEZau/8sbCTARkoPjeXxuAOg
	8+UrXuSCrEVIydRGLVIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwd-00000002ZxU-1mjL;
	Fri, 18 Dec 2026 13:24:23 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwZ-00000002ZrH-2RFi
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:20 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1314078f8f.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600258; x=1798205058; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvDUrqV2JEOaC0NQjotHJzLY8zLn4gtNrS72K9nw7Uo=;
        b=i5KpoWdh07v1tEEYENh/YnDxzBAfXajwjvJCrwISHnkHUeTJH6MT3/zI3K19vpt+pW
         +qXIFaUAp/JkkjiZnetGIk6XGsKjMDhan2qLUzsR5VdS5o1pdY66IvC6rczkCisWoprL
         und5vy267Dz1q8f2RVDsLy8hwxoNZd1+XtC7Z+XCt39mZYIqVfZBNVjZw02TgPyql8fj
         1a5ewYtc9I60cLLpIyZup6SPMizWC6W+z6J0Lsic4bOTup2fXP3KbY63uoaBUIAwS2Nv
         SUqtpnEdm4PPuTAx1MdicKVcSOZKLW6eSODxfR4NCI+NYuWMmdm/WqsLGBfjI44V2Ixj
         AQ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600258; x=1798205058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvDUrqV2JEOaC0NQjotHJzLY8zLn4gtNrS72K9nw7Uo=;
        b=SHZjD7wzwp/QxFDwGlYTyoJQARCAi7NIhbDr2DSn8IXVSJckXXHbaGxLSxyH8YGplp
         0akxPZeAhXxterl6WdxNel/MkaABJL6qyyeqGLEHjHTXv26YRK/D8DjlqZvukJIosR7X
         wLslio48uG43llFp5wUCAv4YrXDLw3FjzkpbameOcvEfzrka4Kg8ft0oeL66qtEzzedq
         i0d4iqpgRG03J6sLNpKhc672blYLA8oNqgttiAtQ2KMEerXZC805GP+3eysDFhMrhQrP
         GQoPCapK2YUghcTciCBT8QJsJ2dVYPMM6fRuJqodbYtVvYt1kHe1xgbHFPOoyB7NKCj0
         FWyw==
X-Gm-Message-State: AB4q+uEFxsFbBfNF0rSa4VfGZLklRHpQDzX/t8TeCcPqHP2ByaGfCRkq
	6p22I+Axqz1OemCkb/QktBWfRdhPUlrKlbE2BAWhT5lSZ/TeDSeFaCKwOjQlx+xL
X-Gm-Gg: AZFdTZfRKga6zwXyRlt6bUYFxbt4x3dZQUhzkR8QRO30/A5XY4qpu3KG5RXK7U82LSr
	N8E177e1wqdU2IAl1C14LikkY6GS3CwNiHgxIU5LGCf9zlpXp+oClgAQDZKD7wlmtyKmPUAoTEC
	YjwFkdA7aC1+TykLIfQysUVkt2f67zzy17INuOabVi2xCqHz5wHU4z/kqt9+aKnnZyfSDle7Rod
	TnTQc9czbObG8OiywUgz977xYuA9VTaRz5yP2fJYa/SfnWRqrcwj3TcwsHR66oMROappkIcz0rA
	+M4HHNOHjv+2TroVGysBplKPRTDq33WyQsIu166eoXEY5PdqGo6aHJQynQZwKFZjxtU+9LS0kwO
	YnhPBmfsua7fJzLll4/VveD0CJcyQyNfPzOZQL3XKfePBlb/QtyPiuFGEKEPkBtC4K9vHprCFVh
	ukVvD7GxAwCFXnmObSW32GMrowbgBvobWZBWdQBreQ7gkhDZHYHWC1UTlCnGCcNrnqwrkbh/Jf1
	q3m0Tk4W0BHQIn2fG2xjRk7ygg7mhVTiof7OY0cofNn7JmqyGXLhFvBb6dCjYqq3t7gXwoqtUwG
	OP71PcIS8j3xy6vcrha/lizi6HTAGC1EJo1//AzAz5x9HQBhZ+zD3GwdKqPGxcnr1+irM0eZTgp
	K8rVMrgsABFcyhLo=
X-Received: by 2002:a05:6000:250e:b0:4eb:d1b:e51e with SMTP id ffacd0b85a97d-4ec2001b027mr10595981f8f.34.1797600257615;
        Fri, 18 Dec 2026 05:24:17 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:17 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 5/6] openrisc: make the software multiply and divide helpers selectable
Date: Fri, 18 Dec 2026 16:24:06 +0300
Message-ID: <20261218132407.1828293-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
References: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052419_645920_F605AAA9 
X-CRM114-Status: GOOD (  12.18  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  arch/openrisc/Makefile passes -mhard-mul and -mhard-div unconditionally,
    so a core without the Class II multiply and divide instructions cannot be
    supported at all: gcc emits calls to __mulsi3(), __di [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:429 listed in]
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
X-Rspamd-Queue-Id: 837CB2029FF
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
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
X-Stat-Signature: t3rbef4ak76ikyggpynbxq6idmmct7hf

arch/openrisc/Makefile passes -mhard-mul and -mhard-div unconditionally,
so a core without the Class II multiply and divide instructions cannot be
supported at all: gcc emits calls to __mulsi3(), __divsi3(), __modsi3(),
__udivsi3() and __umodsi3(), and barebox does not link libgcc.

Add OPENRISC_SOFT_MUL and OPENRISC_SOFT_DIV, which switch the compiler
flags and select the matching GENERIC_LIB_* symbols. Both default to no,
so existing configurations keep the hardware instructions and the
resulting image is unchanged.

The 64-bit multiply comes from the generic implementation, which is
switched to its portable form by -msoft-mul; with -mhard-mul it still
expands to l.mul. Checked with generic_defconfig: with the options off no
helper symbols are linked, with them on all five are present and
l.mul/l.div survive only in do_cpuinfo(), where the instructions are
deliberately probed.

While here, put the board choice into a "Machine selection" menu, which
is what the other architectures do.

Ported from Linux commit 87e387acd8eb ("openrisc: Add gcc machine
instruction flag configuration")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/openrisc/Kconfig  | 27 +++++++++++++++++++++++++++
 arch/openrisc/Makefile | 15 ++++++++++++++-
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index c81be0aa80..7d5b78139d 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -11,6 +11,29 @@ config OPENRISC
 	select ARCH_HAS_MALLOC_SIZE
 	default y
 
+config OPENRISC_SOFT_MUL
+	bool "Software multiply"
+	select GENERIC_LIB_MULSI3
+	help
+	  Select this if the core has no l.mul instruction. gcc will
+	  then call __mulsi3() and the portable 64-bit multiply
+	  helper instead of using the instruction.
+
+	  Say N if unsure.
+
+config OPENRISC_SOFT_DIV
+	bool "Software divide"
+	select GENERIC_LIB_DIVSI3
+	select GENERIC_LIB_MODSI3
+	select GENERIC_LIB_UDIVSI3
+	select GENERIC_LIB_UMODSI3
+	help
+	  Select this if the core has no l.div instruction. gcc will
+	  then call __divsi3(), __modsi3(), __udivsi3() and
+	  __umodsi3() instead of using the instruction.
+
+	  Say N if unsure.
+
 config ARCH_MKIMAGE_NAME
 	string
 	default "or1k"
@@ -27,6 +50,8 @@ config BUILTIN_DTB_NAME
 	string "DTB to build into the barebox image"
 	depends on BUILTIN_DTB
 
+menu "Machine selection"
+
 choice
 	prompt "Select your board"
 
@@ -35,3 +60,5 @@ config GENERIC
 	select OPENRISC
 
 endchoice
+
+endmenu
diff --git a/arch/openrisc/Makefile b/arch/openrisc/Makefile
index 998eb0151e..278cd8264a 100644
--- a/arch/openrisc/Makefile
+++ b/arch/openrisc/Makefile
@@ -2,7 +2,20 @@
 
 KBUILD_DEFCONFIG := generic_defconfig
 
-KBUILD_CPPFLAGS += -D__OR1K__ -ffixed-r10 -mhard-mul -mhard-div
+KBUILD_CPPFLAGS += -D__OR1K__ -ffixed-r10
+
+# Older compilers know only the positive form of the flags.
+ifeq ($(CONFIG_OPENRISC_SOFT_MUL),y)
+KBUILD_CPPFLAGS += $(call cc-option,-msoft-mul,-mno-hard-mul)
+else
+KBUILD_CPPFLAGS += $(call cc-option,-mhard-mul)
+endif
+
+ifeq ($(CONFIG_OPENRISC_SOFT_DIV),y)
+KBUILD_CPPFLAGS += $(call cc-option,-msoft-div,-mno-hard-div)
+else
+KBUILD_CPPFLAGS += $(call cc-option,-mhard-div)
+endif
 
 board-$(CONFIG_GENERIC) := generic
 
-- 
2.56.1



