Delivery-date: Wed, 16 Dec 2026 11:57:39 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdmhX-002XDI-2n
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:57:39 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 521C52001F6
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:57:39 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=oSHz+Rgy;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VvKON0WY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797418659;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=uX5nU8STQ8WqKIjeDoqdo6lAi6fpPtL9xqm6eHGlra8=;
	b=BzbW4PDAxc5HPx8aZ+cxeMSR5IQ8/e7zmHkTkULGNn8gMU7gpGCUxICMoTxo2HNupeF0QV
	KAaq1s3JdNgaVt3vk1TalYP+vTHPYRFnRQnSIiAKxZRU9tj+fWHUY6cjMU0S6v7T+/x3wA
	bYpABtUDNU2n6RckM24+juVnFE7d7FZn6OuvyaIJVr2jamM7LeRWRL9G8SOE32u0NZ25Da
	+9VjEAK3qKYeUScRQ/4DmNcbt8aFRJ+6uRvpGhdDJI1SvHy473hKFaNtfFs+IeCpbKa3GI
	iEgbEDnRXi1znx0ggXh1d6mqw3TVNdAXHCNPcUGoltNEbLzUYaTOIuKGyyu4Lw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=oSHz+Rgy;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VvKON0WY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797418659; a=rsa-sha256;
	cv=none;
	b=QfEXa/3GTpDUWSkbLoE41b9IGIoGTlIEarrCj7ySdcl8knsjJRwORNPzF7u5u6RXxZAea3
	C7/tAVFZ+LE13mjaBLmKTlzJzIw+OsehnbNHW56iY0qQsirrK9VyP3Cd2O5othquLkzIKJ
	32vhbaN6yw52J1K3el3cz2qKxT+u7WTFdq0o67/nYfxPan9v3CBadw7MRg/xo2ZjzKRKL3
	h2OuMETN0kXdlEcwEZsv4tfXEaR3eUbzKvrquFF0GIbW1J70yjZ/RAGoXOpXzzjqiqdBAx
	LH9V8Om3s8g4H/ikZaJCs4AdOyf9RHrMK6+uMfs0+u4Nza6ZWJTj/kiagtZ1Cw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uX5nU8STQ8WqKIjeDoqdo6lAi6fpPtL9xqm6eHGlra8=; b=oSHz+Rgy0epSxH
	fp46H9YfANuc2dPO9TyEYq8x/fciH9P9vQuVL/K0kbpC+sPiSXDIK0fQ2sK/4Re8Nl0FKorxgjKOM
	RtHelPYzr/uhASgBp9mg2yNh3upQS2vb9GyJmINkyKXpWmpGxNY2KgTfvnTcGRWn5LXuc/pZeWBh5
	64bt9mh67ZfeDZ2WXH1EYklaNWn/yWMTaRD0bPJhm4IqTrdYlI8GKpUw74kSYgAlXn2fkSSeTaKXZ
	MhSB4Kp+ZvYumXnMCt6C3HHa3CkU2kLHpuQtBFaxMPpl4ZoAylk8bOkj+VvAhYZ8pYDnJa29RVupb
	6Froz+n+Ask5XplgRJhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgX-0000000DTmn-3nwY;
	Wed, 16 Dec 2026 10:56:37 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgV-0000000DTkw-1uDD
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:56:36 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c37939f91fso1507943e87.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 02:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418593; x=1798023393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uX5nU8STQ8WqKIjeDoqdo6lAi6fpPtL9xqm6eHGlra8=;
        b=VvKON0WYJVdKOdXyT9qBrcmJlgZnSK3gaSzkkvNYpxNaX44ynQ+9bVRYTYMIEe9V0l
         UACTKMhYG8cpU1hz/8jvF3uSP5XTqq6Ma11l1Hu7KdH+waTHV7/XFvQYLeP2JOv+GAdd
         HWnNj9nmTu2UFK7VZrq7w3XAhz9wbFNfHWIK0Qdgy0qqXsBfNSmrvVfQnm0BdVfBlhi8
         5+woBDzZ5zfYi4CtDSvfh/DFGwEf84oDMdOMSVgGlZxAhJaNIPs4cX/ppRM4m2Rt35JB
         7fFsCLWEUM9W40IC7x/VGTV6YGu9bH5zYt+7IGb3XtsKBkW+Y2H1eyEB+wYwO5FRXM/P
         JrZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418593; x=1798023393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uX5nU8STQ8WqKIjeDoqdo6lAi6fpPtL9xqm6eHGlra8=;
        b=IR72N30NlRbm7E6/0tLuR6BfS8+LJWuMjahjpWsOKgW+Axk3x0HXMYyg2TPmKeQUCT
         lev1At2a4srHw7j0C22IeiYFFyuUyms1zgCFOulX/PLD8HM7st5wnsH8g2jVyMt3ciiA
         V65PWvEa0vs+/lAwdCIvOPmhVmDonubg2Vebn2fYwnTgIAhbZV1xCMAatcfBCidnBRyW
         jJPD+VZ2GV3Q0BSuQzH8ElFgeLWC+iih3iwJX0HTsOhnxMN47jCp2RFPNqKbupgNrksb
         1hIimdSG6naGG+AMt89RVyH8ks/gbop971LcdB/oINlEHjSYQl7CcZ9nwXdd2GFgLwOK
         G+Eg==
X-Gm-Message-State: AB4q+uEyawEivcONmRYsF1Uchuyu8Etbol/lnmelqACp1zAlnAjb+1Zq
	KMH2o3elZ+v7e0c5T/JbkO9HnxAvZD7QPut6x6LOfYehhw8AwMeV5nUdh13hhhJb
X-Gm-Gg: AZFdTZc3BdideXyKJ6nhhzWc1H2ew5xyNVUsPsTqfzMREYH5awkhl1CpDuHuFQnFSTc
	1KwKr8NMZ34xhJsJOKjQRr/I5Fg9Gnh4WUTvBooqDCORxoZZeipHwLyfQRvTKYRg7DMe4mrW02j
	oJtVomv5B5C9R5xfXwmx8cpxtEg9Csfv9hFB0wNCo7M42cE6tsMY8/lDxWZi/jEvI75SyGH93i9
	5EbV8TJihfvrMxDMD5umTHbA3antw/8jxGuX8UjNXabtxNryVihFJ1yW6ErHh+WTxX3tz2G8BFO
	Jrmn1Kgwj//LDjHf+EmZYxOrJ/rVP6WnoSHjZer49MoWrZC6iQcWkvY4W5+K3WVid0y7V4Udt5d
	0QrRA/yDQBzI0PVN9CVMbQxJO7IUlTriooU9lkxkzxwtc+1PrcFSMKPsPjmaU1z2zAcKLUvpki4
	CsIvWnC5IE6jEEsWfLQocmbA9dg9M+pHGAS5VmWQ8OsRTiaMv4dKtX04gaczGJqq+V43FHDXyHS
	e1At5pc3T5AJ20jqbzrSb/rUmlQDK7YV0rGxzH2u+uKxLOtaCOIYRtDA9bm49ocB9kYNkFAsVh2
	fgrDFd2p3J9NkrtzJFPxt4XavDKgLihNvv2I4Odif4gZZLTJmIQRQWilSwVTgQQsne35l8bgBbX
	mMknHFD+snepzlsc=
X-Received: by 2002:a05:6512:158c:b0:5c3:a142:baa5 with SMTP id 2adb3069b0e04-5c54dedc923mr403593e87.15.1797418593160;
        Wed, 16 Dec 2026 02:56:33 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc67sm1149632e87.50.2026.12.16.02.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:56:32 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 1/3] kbuild: add the fallback device tree from one place
Date: Wed, 16 Dec 2026 13:56:22 +0300
Message-ID: <20261216105624.117518-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105624.117518-1-eagle.alexander923@gmail.com>
References: <20261216105624.117518-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025635_517704_801C4520 
X-CRM114-Status: GOOD (  12.02  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  common/fallback.dts is board-agnostic and already has a single
    build rule in scripts/Makefile.dtbs, but each architecture still had to add
    fallback.dtb.o from its own dts/Makefile. Three of them did, [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:136 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 521C52001F6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::136:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: mjrpj8myzgpgi5jbj83115qzqgafus3d

common/fallback.dts is board-agnostic and already has a single build rule
in scripts/Makefile.dtbs, but each architecture still had to add
fallback.dtb.o from its own dts/Makefile. Three of them did, with
different guards: arm and riscv behind CONFIG_EFI_PAYLOAD, x86 without
one.

Add the object in Makefile.build when the current object directory is a
dts directory and both CONFIG_EFI_PAYLOAD and CONFIG_OFDEVICE are set,
and drop the local copies. Only arm64 and x86 can select
CONFIG_EFI_PAYLOAD, so nothing changes for the other architectures.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/dts/Makefile   |  4 ----
 arch/riscv/dts/Makefile |  4 ----
 arch/x86/dts/Makefile   |  2 --
 scripts/Makefile.build  | 13 +++++++++++++
 4 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 0ed81f59f1..36680ea09f 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -1,9 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-ifdef CONFIG_EFI_PAYLOAD
-obj-pbl-$(CONFIG_OFDEVICE) += fallback.dtb.o
-endif
-
 lwl-$(CONFIG_MACH_ADVANTECH_ROM_742X) += imx6dl-advantech-rom-7421.dtb.o
 lwl-$(CONFIG_MACH_AFI_GF) += am335x-afi-gf.dtb.o
 lwl-$(CONFIG_MACH_AM625_SK) += k3-am625-sk.dtb.o k3-am625-r5-sk.dtb.o k3-am625sip-r5-sk.dtb.o
diff --git a/arch/riscv/dts/Makefile b/arch/riscv/dts/Makefile
index 8a136f96c7..521c8407c5 100644
--- a/arch/riscv/dts/Makefile
+++ b/arch/riscv/dts/Makefile
@@ -1,9 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 
-ifdef CONFIG_EFI_PAYLOAD
-obj-pbl-$(CONFIG_OFDEVICE) += fallback.dtb.o
-endif
-
 lwl-$(CONFIG_BOARD_ERIZO_GENERIC) += erizo-generic.dtb.o
 lwl-$(CONFIG_BOARD_HIFIVE) += hifive-unmatched-a00.dtb.o \
                               hifive-unleashed-a00.dtb.o
diff --git a/arch/x86/dts/Makefile b/arch/x86/dts/Makefile
index 25b653bc9b..5191bc50f6 100644
--- a/arch/x86/dts/Makefile
+++ b/arch/x86/dts/Makefile
@@ -1,5 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-obj-pbl-$(CONFIG_OFDEVICE) += fallback.dtb.o
-
 clean-files := *.dtb *.dtb.S .*.dtc .*.pre .*.dts *.dtb.z
diff --git a/scripts/Makefile.build b/scripts/Makefile.build
index c863190e7b..1822229174 100644
--- a/scripts/Makefile.build
+++ b/scripts/Makefile.build
@@ -60,6 +60,19 @@ endif
 dtb- 		+= $(patsubst %.dtb.o,%.dtb,$(filter %.dtb.o,$(pbl-)  $(lwl-)))
 dtb-y		+= $(patsubst %.dtb.o,%.dtb,$(filter %.dtb.o,$(pbl-y) $(lwl-y)))
 
+#
+# The fallback device tree is built from common/fallback.dts in every
+# architecture's dts directory, so add it here instead of asking each
+# arch to repeat the same two lines.
+#
+ifeq ($(CONFIG_EFI_PAYLOAD),y)
+ifeq ($(CONFIG_OFDEVICE),y)
+ifneq ($(filter %/dts,$(obj)),)
+obj-pbl-y	+= fallback.dtb.o
+endif
+endif
+endif
+
 # Device tree overlays barebox applies to the live tree on its own
 ifdef CONFIG_OF_OVERLAY_BUILTIN
 obj-y		+= $(addsuffix .o, $(overlay-y))
-- 
2.56.1



