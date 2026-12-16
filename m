Delivery-date: Wed, 16 Dec 2026 09:44:18 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdkcU-002V4j-0s
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 09:44:18 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B408420297B
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 09:44:17 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zUQjOTfk;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wWMYz1DI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797410658;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ahtIE+ZpcjeNrdYEz+ErU4NB5lhCPYegfwAIw4g54II=;
	b=VvfE2lYhu6DF122Ao+sbV0V9tzjYJwzwg6iozKWbaFymmpXHsR6w1LKHVzzn3fPXblAEeD
	Lf3CsxPtGuLwZJlS8jgkcAxmxV9CsQOty4J4PXa+jvFBn+AzAWFKHgnx67KKJ0rQ+yir8a
	HtR3F9DcBegQLrp2vn8n0pmiZPTseLHPTc1ilZYPoUrt/iD3c/6uqsMe4S+QB6eIAGZ9kr
	16PzXLZC4ixGP2dsF/V0J1+zLwWhcGnSAToO2cEcS8Di5/+BGkzQE0BUcEIew0KgEM9Utc
	fSpOE9ncqk5ibD6KlUwvT1uzR67GXdsy61XP0OY9V9zRcJMfHh6KdTEx8fb3vg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zUQjOTfk;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wWMYz1DI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797410658; a=rsa-sha256;
	cv=none;
	b=br/PLV2z8uUrnOqOziCmJ988mppDfoDykgIwPbo+PutnKs3fajZuoFBU5dZPdk9RZUSD4n
	mA56U3XAHRgHgWapVLEDnvDl4Dk8KRv/tTSZ1jVhE8aowTMcF6z1uJbg2Cck+uxWTG52h7
	lJaDYpjVy4E21XEysa41Zsz62tGRsYCj448DIEzG/z03lg210bTLLsFMx9gm76UmlVRaMN
	2mxeZh4yCSbh8Pk3dBllV7L7iCbKFId9wJWdWWJ7Q/zT7Q9AJzlYTeO1thTBVvZObC4qWA
	mHv9VDcZgDIlzVqYCgzP9WTqmgaWkjguRswTg+Po7MH64eX61EcEyUPymWGamQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ahtIE+ZpcjeNrdYEz+ErU4NB5lhCPYegfwAIw4g54II=; b=zUQjOTfk130Oza
	5kVOnFNkVw7++Fty19IruuiiUIGwc6cchIIgfkPzfVvTQuFbAuCKDVzeDD8+MDU2IEA30x+1f2VQ+
	LbaydUCidapTT5s3UAO4v36xsbc00q5zfhOn9Mdom9CG3CvNFQ6zyD+Q2hfZAiyGsId4OfpPyYacB
	+lNLlHB8hV9XA/NlWtoVkY/5GchHSjURq4sqbzponIhvoQb981t50oBolYfqvmrZz1L+lDmlchB97
	vrLq/uyMgJs5QuTj9HhGZLzv+ZBR5ep2zw+GKI9wZdp3JL/yLfCYpFspNvOG5/vzVlCSnkx/eotkn
	2ZcPRWS2jYEquEfMmS/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbV-0000000Cz6r-1tr8;
	Wed, 16 Dec 2026 08:43:17 +0000
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbT-0000000Cz4p-35ng
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:43:16 +0000
Received: by mail-lj1-x232.google.com with SMTP id 38308e7fff4ca-3b023d545d6so14767171fa.3
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410594; x=1798015394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahtIE+ZpcjeNrdYEz+ErU4NB5lhCPYegfwAIw4g54II=;
        b=wWMYz1DI4Q4ZrNaIJKxBYWOhi8nxDo8JW0HI1IdVFZ5j1y2ao3VopdS7er+EGjZZsw
         Vxay8IpEznHtZy+Ejf7C7X+Li+w/YBNJNEs818e0s6Ty4UmMdBHK4WzCC01GlMF/a/D7
         sMWlBAUUBUni+R3DwkPnPZVZ7LljH7+f7avtZUOY+pCMhU7hdJ17UVr+hrTMs8dgXg0l
         TOADI3WZpwms7Tg5XWVy37Qgz6Ly1KW9afTBEYfzFlmfTo3SnCpSpXVOwxnxKsflc6/M
         W6j6Aq4xDvLUug4iVS9JN65j69t4XEWx6AW2drS/jEkMM9U1TQVeA64F1RlBOyeiQO+t
         KKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410594; x=1798015394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ahtIE+ZpcjeNrdYEz+ErU4NB5lhCPYegfwAIw4g54II=;
        b=clf595Sm1vhpbb7Eb3/YpcP7CTW2/sv8Ayc6FEw7Gcv5ZXuml/o2hbu77XahXiMG6z
         XD52wuU5auW0+86uXtyN4Q74/Xy3fIRaKnvmTUXbYTmh79uKLjIG1B21uK04LywNSs44
         +p2JYsUuej6U4VX4GJuI8liDRomvCpeNmCRSeAjgzFlgDgQqSEw0epiwQf0hXYQadhW3
         tRa4yqKDJpH0gaMbQ20pSpZPNGw9fZ6V4iUkq4/JJUYZ423ecNAOuFn2Ny1oMzALkKBG
         BKJ6NGeBYEsawbOnvRso40JXjfALAKX1PZjoRAJq3O8G8RHShz8CeeTg3KD2L97HtlIj
         zAZw==
X-Gm-Message-State: AB4q+uEeCeSHj/m5qWRoZcLVFjwapjdHDYtZnnbF57o0DRXuInEuhDxP
	On6f3TqN3L7b4yUp/GbiZGS1QabEhhZhOvAxXIbtCIEP32GvipRB01tO2dcvx114
X-Gm-Gg: AZFdTZfI2pHfFYZJ6VBvQ+8qVJUJdvMKQvLpvosYf4M2lr1/bJ4qkD5L8m956yETu3A
	DeMlQlpR5bmwbAaocb1dIKEXHAS6prSCGOL7mh2gtlCqb+tPrFoR1gLVGVXnRZ4xUvaMA5vr7Bh
	h1mxYk/9APZNzBdrlstVSnqHtmbQRioUdOLGEOxncQPIpHMOBZTjcy+fLYN9UisYWr/nwvJH8qJ
	RK7hXL9QBFbdopPDoGv/q8nB/sTlF7wjSTp9fnxNGmTenDpVBprGTqewXy2b7StOOka52zWeLyX
	PdfHZ2V5jqkoXJtRZw6CweaMHcMW3foLp4UbDoDO6pDLIBD+TxsqK6xhBqQoSToT7qhmlzBUO0+
	NQM0tZvG0e0RxsQnvj44Ke7MuWq40CqMqMMdFCpFiRB+BwVeKA9tzs2hMuRGd7n/IBg8P/40vTD
	pj4tHKzR1ucChA6GXpB4ImmQ8H7xkBcaQv/hplihAWsCFa6Z6zNEmJwUQNDsiZ5UkOXbUy9urva
	Kc+B5R6w0VX36NYOc3g4I4dHG3zG5wS76Z4iHPmC9uBFEG1+pXmE3JZu7IO1Yyg5DQpHkEbfWFc
	ig78/YBXanjvXAkqZ0k/IxnBMsqhqUoEgp+bZQV3Wi6Cel8wp/kqvSwqTqJlm7tY01WMvEMTeZO
	yVNgmPPbcdGum/k8=
X-Received: by 2002:a05:651c:993:b0:3af:ef91:e00b with SMTP id 38308e7fff4ca-3ba082b4400mr4410531fa.15.1797410593344;
        Wed, 16 Dec 2026 00:43:13 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de894da8sm4608811fa.21.2026.12.16.00.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:11 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/4] kbuild: add the fallback device tree from one place
Date: Wed, 16 Dec 2026 11:43:00 +0300
Message-ID: <20261216084301.3677911-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004315_792940_2616780E 
X-CRM114-Status: GOOD (  12.79  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  common/fallback.dts is board-agnostic and already has a single
    build rule in scripts/Makefile.dtbs, but each architecture still had to add
    fallback.dtb.o to obj-pbl-y from its own dts/Makefile. Three [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: makefile.build]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:232 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: B408420297B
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::232:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: e4fh9fxm7ergtonhtmouahbxcqtnzk7w

common/fallback.dts is board-agnostic and already has a single build rule
in scripts/Makefile.dtbs, but each architecture still had to add
fallback.dtb.o to obj-pbl-y from its own dts/Makefile. Three of them did,
with different guards: arm and riscv behind CONFIG_EFI_PAYLOAD, x86
without one.

Add the object in Makefile.build when the current object directory is a
dts directory and both CONFIG_EFI_PAYLOAD and CONFIG_OFDEVICE are set,
and drop the local copies. Behaviour does not change anywhere: only
arm64 and x86 can select CONFIG_EFI_PAYLOAD, so the rule is a no-op for
arm32, riscv, mips and sandbox, and riscv's guard was in fact dead code.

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
index 3841c7c4bb..3705e7a0fc 100644
--- a/scripts/Makefile.build
+++ b/scripts/Makefile.build
@@ -72,6 +72,19 @@ pbl-y		:= $(filter-out .dtb.o,$(pbl-y))
 dtb-		:= $(filter-out .dtb,$(dtb-))
 dtb-y		:= $(filter-out .dtb,$(dtb-y))
 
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



