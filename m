Delivery-date: Fri, 18 Dec 2026 15:39:52 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7g-003Ged-0T
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7E42A205CC0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:47 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fM1mmQgV;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hXxDNwoA;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604787; a=rsa-sha256;
	cv=none;
	b=SZ2HKGxsJQ/PQndI8nWd+qz/4fiHoJ+lC1AQSuQ36Gq4GgmhDRyAfjEueal2TuKwW78APe
	OdZj/SV1BdfGRiwfVCkLOZcPPM7B5DVDMnzXpqTaTMLhYqDeR5p2HHnS31WpGu1TIG86t7
	No/eimHox3zK25E4uG2rmkFN2QifVc5d1v6yLpJ/hU5/d2dscZ26secY0u7WrLN3B4132Q
	ylk2I2wJ2VehI2Cn6pqgzf3gcT6VDmVjLeWG/s0ViioRPVbaBzcISxeuzngePQFRsNuhGP
	YxmrSjOY2RzoASsPuqn7zIE7TLyc2FVwiT+h9QZv1Yu15lt5lSNcC2MmlayKNA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fM1mmQgV;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hXxDNwoA;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604787;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=SskWsT0K7b91PsvoWjJ2+Qreu8+6w+WKOKYkqm9DRMY=;
	b=N4mCzV8K06bGxFTYzUHmr9FRfxRqDmPnakfoqEzFzVWLCiwjEk9hfidmJAOridHLQw9lpv
	jZSn9Z0fyVRTL2yYJFvDj8VDucV6x0Ew4o94JOf8AkSH7x/XUprVwCutH//svt2mu8YH6Z
	6MEtoCOwoWJIPYa/O/2jnuOyeBeat5C9gvJhsVKWHeDW4tVuirYxdQI+zyBs25ub4Q4h/O
	d9cRoiUtDI5rBWJso1OYmwt8/f7N/6CFQhKwwRQhhGzkVINM/GPiNWtLeeIjZb+y7sttGl
	6XAAaEaBfHS1tGvTXhG6eGt7lp4p7qW9KqeGHdVVKYONQWu8IO47xThQ14amwQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SskWsT0K7b91PsvoWjJ2+Qreu8+6w+WKOKYkqm9DRMY=; b=fM1mmQgVOZ7kVY
	820dzbCKXKFp96AboYMGfVbz7TbbHV+3jHSiMS+15qIlc13Kw6j015Iy2ucmc1SA1OcexSg+k73ld
	+4bp1NWzo1uNxVxCLZzvK4OwGDE1dAN0qt4f6X2032r5BIvRoQxjrWuu6uFNyK5kyLf4Zh3/zZuCz
	siSTYmfOFUi3AccCkgCPqgqov+WfMcuKyTzZc9p54UDqmFXLkzsrX3H4XL2kkZ5/XmZIrul4AoeHw
	lPfjD2ss4KZnaXw2iyKGevFlQ7NyeXg99m+mRb4uwRzSIfHREw6Ck37thIJunrsoHSQHX2b0zIohT
	6M4JKjqNQQhsyBOYFQRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6X-00000002nFT-1mBE;
	Fri, 18 Dec 2026 14:38:41 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6R-00000002n94-3q4Z
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:37 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1659773f8f.2
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604714; x=1798209514; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SskWsT0K7b91PsvoWjJ2+Qreu8+6w+WKOKYkqm9DRMY=;
        b=hXxDNwoAhBTRipeOhG8T6tVq14C8NcH4oqt2G7IigboGcEj1LTRN3ixzfI+3FFDMpZ
         77aPEMqPTRFB3hTTy5yJSkGKy877D2pq/eeRsK+6znCFg+bvykpFMzEcKD2nlumSt1cm
         8vly9LHMvTh0b3erBm0vDcMgf2AuzN8Uc1TnaNqTDvXWqwQ4L4x9pizCy/3ZUUs/NZAY
         5VpTeP+3A0JCZJ0eVFr+Fhy+HX7WPUDXopWn9l9qpUaKVyiFcBwJUGZAImIybHK67rGd
         hfXdeHdw3WsnivZwq/PwGZ6J2V/RZXd0ckUEMjsEfkYSKF9vC1wgd11yFWEkOoHoiDRh
         KH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604714; x=1798209514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SskWsT0K7b91PsvoWjJ2+Qreu8+6w+WKOKYkqm9DRMY=;
        b=pB+FkrPTPa/nHn7oK4jzX5ucUu+xUDj0orqxBwt3L4gmJn5OEWNnwMbUyIt/D88VhA
         5fIUd7680+VR5O/3z609/17c7m3FIcrefs9IyXPsk6YBRfxlsAez4ROj2eVeMP4/eEWU
         CNECyqZhHv3YqTq5O6nOgoD3d+XOlctS7t1uI7LlK+AsQ6LYvhNPl3wZgUqbD81FcvnK
         Xs4yuJy4JlK3VJMMmw9kuGbCUMN3DZzPkYIq+eEzuWDJHpA5w/AJN6UjLhNiOGJTldn1
         +Cg+S6U5UhwNSScwY3RfXI8da+WPkiuYcaKZLf/kowkF3+Agg3B4AN7EWT5Zt/1NWaki
         Fpkg==
X-Gm-Message-State: AB4q+uGhSijOUCGEaEqvhxg2e+SC0kNo5xOLIxDZnj5PGPsbNFYP2uIc
	RvMN+wxO1u4766XgpR53kDlhyaedyaIJHJ7dSgHrDevAqLs0jKDFgX9Z8ITQduHZ
X-Gm-Gg: AZFdTZeaaPt0rhR0rqJU1K4D25sWwqmqXmyv09PPk39rKNzREU5pivliXHNHnZRsoBH
	ZkhMZ4XepJyF778qO4fZznAcRwD4y+X+LAZjKhaAfK5+P718Uz1aGFErTojOuJO3gFVNr/tReps
	Z5eXRfdAcjIyqS5EudSKk2Go0i+UUBv9wDh1eZ0mcJXCG+ng0nwjPThh1BQvyUOpIsIrZR6dTQe
	S0iK7DYk6BfyYpd4koGp90WK6CI+MxaSv5Ky421z+iUxSjQjWRvy/vSjOk+xavUuFVSs/anfnKw
	01ydeQ2Ux21ZWN6vGr9zTQMELqjDi29JFfxONHy89XhAst8Xuvf7TRs7NC6ryCFm/5IbzEh+5g4
	QlVS19dr45TOpR6FU1Qskb5QOmWgSIlPh2FurtOOGd7CIKTiLPSHJIv5JRev+endysQAOrK8d6U
	YSHHL9M1+lK5FJhBERRjs2jUMCKM09Zy2bjV01UXk/0/0PFHcXDVDs35nXMmklI864eLvBopHSF
	z8j5L7JKy34SorPaiB5Pf1DaxWdQgIXjKmBsK6waXM8M05stqCcSXW8ZRQwwdvCrv5s210vjKbb
	cb7059JPK//U0u2dFyqoqrcc9GrKbWuzgbsIANLO4bQVgraF4faIrZNYYvmARA82jMsjCY7yNfm
	nn7xITkJKU8TyoWQ=
X-Received: by 2002:a05:6000:1a85:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4ed71b4a841mr3824514f8f.45.1797604714193;
        Fri, 18 Dec 2026 06:38:34 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:33 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 05/13] MIPS: do not select NS16550 with CONFIG_CONSOLE_NONE
Date: Fri, 18 Dec 2026 17:38:12 +0300
Message-ID: <20261218143820.2840195-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063835_975842_4470958F 
X-CRM114-Status: GOOD (  10.21  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  drivers/serial/Kconfig puts every serial driver behind "depends
    on !CONSOLE_NONE", because console_register() is only built with CONFIG_CONSOLE_FULL
    or CONFIG_CONSOLE_SIMPLE. The MIPS machine options select DRIVER_SERIAL_NS16550
    unconditionally. A select bypasses the dependency, so with CONFIG_CONSOLE_NONE=y
    the driver is still built and the link fails: 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42b listed in]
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
X-Rspamd-Queue-Id: 7E42A205CC0
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42b:received];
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
X-Stat-Signature: 6nkdfp5fw3r7tiordg6sejh1jd1ftygx

drivers/serial/Kconfig puts every serial driver behind
"depends on !CONSOLE_NONE", because console_register() is only built
with CONFIG_CONSOLE_FULL or CONFIG_CONSOLE_SIMPLE.

The MIPS machine options select DRIVER_SERIAL_NS16550 unconditionally.
A select bypasses the dependency, so with CONFIG_CONSOLE_NONE=y the
driver is still built and the link fails:

  ld: drivers/serial/serial_ns16550.o: in function `ns16550_probe':
  serial_ns16550.c:(.text.ns16550_probe+0x4a4): undefined reference to
      `console_register'

CONFIG_CONSOLE_NONE is a selectable choice entry, so this is reachable
with ARCH=mips randconfig for Malta, AR231X, BCM47XX, XBURST and the
Loongson boards. Add the inverse condition to the selects, matching how
other dependencies on a choice value are handled.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Kconfig               | 8 ++++----
 arch/mips/mach-loongson/Kconfig | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index d45577d569..a6fdeff8f4 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -81,7 +81,7 @@ choice
 config MACH_MIPS_MALTA
 	bool "MIPS Malta"
 	select CSRC_R4K_LIB
-	select DRIVER_SERIAL_NS16550
+	select DRIVER_SERIAL_NS16550 if !CONSOLE_NONE
 	select SYS_HAS_CPU_MIPS32_R1
 	select SYS_HAS_CPU_MIPS64_R1
 	select SYS_HAS_CPU_MIPS32_R2
@@ -104,7 +104,7 @@ config MACH_MIPS_AR231X
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select SYS_SUPPORTS_BIG_ENDIAN
 	select CSRC_R4K_LIB
-	select DRIVER_SERIAL_NS16550
+	select DRIVER_SERIAL_NS16550 if !CONSOLE_NONE
 	select HAS_DEBUG_LL
 	select HAVE_IMAGE_COMPRESSION
 
@@ -123,7 +123,7 @@ config MACH_MIPS_ATH79
 config MACH_MIPS_BCM47XX
 	bool "Broadcom BCM47xx-based boards"
 	select CSRC_R4K_LIB
-	select DRIVER_SERIAL_NS16550
+	select DRIVER_SERIAL_NS16550 if !CONSOLE_NONE
 	select SYS_HAS_CPU_MIPS32_R1
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select SYS_SUPPORTS_LITTLE_ENDIAN
@@ -139,7 +139,7 @@ config MACH_MIPS_XBURST
 	bool "Ingenic XBurst-based boards"
 	select SYS_SUPPORTS_LITTLE_ENDIAN
 	select SYS_SUPPORTS_32BIT_KERNEL
-	select DRIVER_SERIAL_NS16550
+	select DRIVER_SERIAL_NS16550 if !CONSOLE_NONE
 	select HAS_DEBUG_LL
 	select HAVE_PBL_IMAGE
 	select HAVE_IMAGE_COMPRESSION
diff --git a/arch/mips/mach-loongson/Kconfig b/arch/mips/mach-loongson/Kconfig
index 38d05e415b..a5950c965d 100644
--- a/arch/mips/mach-loongson/Kconfig
+++ b/arch/mips/mach-loongson/Kconfig
@@ -12,7 +12,7 @@ config BOARD_LOONGSON_TECH_LS1B
 	select SYS_SUPPORTS_LITTLE_ENDIAN
 	select CSRC_R4K_LIB
 	select HAS_DEBUG_LL
-	select DRIVER_SERIAL_NS16550
+	select DRIVER_SERIAL_NS16550 if !CONSOLE_NONE
 	select HAVE_PBL_IMAGE
 	select HAVE_IMAGE_COMPRESSION
 	select HAS_NMON
-- 
2.56.1



