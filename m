Delivery-date: Fri, 18 Dec 2026 14:27:43 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzr-003Fb3-0v
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:43 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C373B205AD5
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:42 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fdWIFZ73;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WYjy1g0A;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600463; a=rsa-sha256;
	cv=none;
	b=aFxxblDfLfTLKJjdqcmuFXWi1/WOvHiVy4YfVDX8Tm+MDLKGl9OLXduCOAgMiJ728c2ExB
	mP//GoP/l/OUU/7rQLhF4CNuuJm8/LjJZgtC17kpCFh9ojGT5OjwRrQN2CyJqpubegGrZV
	u9OPPLNo1uWwl9PfaMIfgsEv7wQxciRfWSUXH+raopllkJFHREWJiAwW+gDkGfoB9Awf4u
	oUT26QVVQuxogQfzYQiJFiU8VFcWETyPGWmII4RvlLDwAGedWZ1i6puiYaaeIrA3+TTn95
	0KIxKrWsqxA0VjmXkVxnajVzt+kRTQIWclhpF8xrm/zNL4g7Hljo+Fm+kh7Fjw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fdWIFZ73;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WYjy1g0A;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600463;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=;
	b=Wip3SwsocDXIVXK2Gaqn1fDnt2Qsl8IeCE2tO76iJlDTka68r8N4bDpJTSVIY57niOHrsY
	/5NsguGfgnkAr/L5TTNjjRgUUHAHvm1b5zPX2Y+3gcx2qf4fCptscEJ+eWoD2z/chOwcbQ
	d3K974M32U3dcXhXFxlnP3QwmobTrzz+Hc2qQVj0ctcNJ/JzbfBMvx+qY2g3RdlhR1L3SR
	CEd7aVh/whOecMqUGaqXDshzPhOWQQuRo7Mfrvl3ar67uBkGaQcZT7f2IRkHYAP/T6FeS7
	AyxoBgf5FHLSvbcKoO6nCIF5v1pBQP2L1YpVH44T8R505a7UYOiteyTs/xTKoQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=; b=fdWIFZ73dCfi0s
	W051qXsOCQVINKVtHmmaHp9h/t8k0V4TmzKBz1xtp3XZe4aySaype9I484c1PwI2rkF1G9FDMbGWY
	OtHnn1jMV4eWha6HuhBgWzYh5GBCe82YF++tTSR5+JEJjSagXR45TBDLi/1UIS2p0cgAPbwtUmwUY
	TFPMjdK2YLhl0MQBf2uWLPT1SHtMBhBOQIfKkCkeRtCJ20FATmFIEHwJwUIUVY2ThPif6Q9MBUGmo
	RETHqQ2uLFIk+Q2fg+xlp8k+uKSMI6dXMFIhM6B315RE8C6HRorUjcaVbG6ab2DbYvhbMjYeNCGb7
	6NCfGsgXhDlKKVu+hstQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv9-00000002ZM7-2Fbc;
	Fri, 18 Dec 2026 13:22:51 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv4-00000002ZCn-1pLN
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:47 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1380322f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600164; x=1798204964; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=;
        b=WYjy1g0ALm6nwOp3q/PnR5fN6iPdFxdmLWmmYDQfFRcOBdD2Fg+NcLcrm+tHfSkcOd
         3Jmwuz1YQGAVdX2lzvppE4+3XeU4ekW9cthS7CLRdJifrZTyMxS1DnwG2vTY0YD++YCl
         G4E6vpihJ4kWMLbHZCxdI3egleqVN6sOjDefAfp4JXmqocpv8lIONsq1OWO7uSx4hQlR
         qOqOEsW5EExGvJqs5IcroSPUrSa6Co4WefINOnRoMCIXket29eZlI6psfVvktTyw1k4L
         gpI47UWTvixOA0UN6g///KiCZ8+N9HIMNmBoLn9cozRLaS6YH7fmnKS+exi1L1X9+ZWz
         angQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600164; x=1798204964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=;
        b=FU9GJbbgTJ/A0oLcmZBbQXqnuhSS/yWcEc+bUKTM/fNcZ0KZKiY3WYQeU+cr9JiTpI
         5qzAxj8W7vNVtqPPzEOk1lypkgVDVkai4CwDVNjd4po3CojG/qevClpZ1y9rbJ22iGxI
         eEaWPZSvW2x3eGlCkR5fYwLm2KUwnzoHKyRBek4y+oRyH5seJOIsG3+G4UQ6WQcRwm7w
         yzFE0ph/rIzb+Yeevf3knJvMGAMTha2+47VG2seQMsQVsgpE+/hUg7BYr4l1Mfu5dpfd
         0VoitBuF5jDXKxQ7GLIvX7qo2CZRxtmm0R9mUyBXm8rL8b+IEknFRrzBQKHeCojWyqBP
         jIkA==
X-Gm-Message-State: AB4q+uFKHC/Xbaq6h2ALKpoYdPb5lwazTLDYsNWzrMUPF8KvzDCFTdgg
	Qqs9sbboghzmhGwOs3V96Y87mqxD9+1yALHMRpk+rF9HmdOILlGYgJX9oIqRQ0Aw
X-Gm-Gg: AZFdTZckfaF3LD+t7e+78JNGNCqvd81w5u3mi6KXHqV1yL+M25Em1yxlAXtIEYLYkcT
	Z8hOwwNS0iLp2w2CqlKvM+eblKMf2C/F47ypo7EbFTJe8tW90p9tXMf8alHMGtUUIi0Tk5O3X75
	pwfGwRx4nw2nk7TOgH76yQg29E9wnSY1J8IEODopX206uM5iCmjoHlYLuAeeqn5c3yMdcxUb5YE
	RUWF6Tc8D5YKOP8p5snxEvpgeC5W/pqF8JHa/lch6jqT9dVmTSzT26VthQaZhVE4W7UAQGifril
	MT9ypQg6BitvemrMGSs4HDrAYf/1qbNHfEKBAxrn1AI/r5V60psvPTrK+CLelPC/cn4XJL90W8T
	zyBDOV3Fnq/UHuupt5PufrVXEJKUDzDvvuiRQbG3aFP3YGq/z402g+QWNwzPyh7HQHMwDVYNNLE
	Wz6r0u85ltuYocx2mmL1PvnFau6HlaLWgQC9Ut0b50h5aW6RIsFyHd4pl8e6LA9OSpv0b9vz78U
	Qvm9Tm7ak/Y9nPCP8Qlicl/ZXrtSrii5F0Xro7xnktroFR8NtAnusWh5EtAksVOwpxgYE96mIPt
	yqveelnKhsMNbxvogypuYuDgs+kIOQgsRpAihEBqX4vlyPsFFjRRgWRQcPhjkqOTBSm+53sJATH
	tWvbLG+60NXyNKrY=
X-Received: by 2002:a05:6000:40d9:b0:4ed:95f5:d2b7 with SMTP id ffacd0b85a97d-4ed95f5d4f1mr3662410f8f.44.1797600164442;
        Fri, 18 Dec 2026 05:22:44 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:43 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 14/14] powerpc: discard .eh_frame from every linker script
Date: Fri, 18 Dec 2026 16:22:20 +0300
Message-ID: <20261218132220.1828138-15-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052246_503577_2A8CB8C1 
X-CRM114-Status: GOOD (  11.05  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  clang emits an exception frame section for every C object,
    while GCC leaves it out of the objects this configuration builds. The section
    is of no use for barebox, and because none of the two powerpc l [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:434 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: C373B205AD5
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::434:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: en8xgtf7u1ktgeaq93j8jsoep3d3oso6

clang emits an exception frame section for every C object, while GCC
leaves it out of the objects this configuration builds. The section is of
no use for barebox, and because none of the two powerpc linker scripts
mentions it, it becomes an orphan and ld.lld puts it wherever it sees
fit. Both placements break the image:

  - on pcm030 the orphan lands in front of .text, so the entry code no
    longer starts at TEXT_BASE:

      _start 0x3e0eec0 instead of 0x3e00100

  - on the mpc85xx boards it lands in front of .rodata, and on DA923RC
    the image no longer fits between TEXT_BASE and the boot page:

      ld.lld: error: section .rodata at 0xfffefa60 of size 0x14880
      exceeds available address space

Discard the section from the architecture header, so both scripts pick it
up and no future script has to remember it.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/boards/pcm030/barebox.lds.S | 2 ++
 arch/powerpc/include/asm/barebox.lds.h   | 8 ++++++++
 arch/powerpc/mach-mpc85xx/barebox.lds.S  | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/arch/powerpc/boards/pcm030/barebox.lds.S b/arch/powerpc/boards/pcm030/barebox.lds.S
index a0466419f0..5f8f02fe02 100644
--- a/arch/powerpc/boards/pcm030/barebox.lds.S
+++ b/arch/powerpc/boards/pcm030/barebox.lds.S
@@ -126,4 +126,6 @@ SECTIONS
   __bss_stop = .;
   _end = . ;
   PROVIDE (end = .);
+
+  BAREBOX_DISCARD_UNUSED
 }
diff --git a/arch/powerpc/include/asm/barebox.lds.h b/arch/powerpc/include/asm/barebox.lds.h
index af9757f338..6bc5522b2e 100644
--- a/arch/powerpc/include/asm/barebox.lds.h
+++ b/arch/powerpc/include/asm/barebox.lds.h
@@ -5,6 +5,14 @@
 
 #include <asm-generic/barebox.lds.h>
 
+/*
+ * clang emits an exception frame section for every C object. It serves no
+ * purpose at runtime and, being unmentioned in the linker scripts, becomes
+ * an orphan section that ld.lld places wherever it sees fit.
+ */
+#define BAREBOX_DISCARD_UNUSED				\
+	/DISCARD/ : { *(.eh_frame) *(.eh_frame.*) }
+
 /*
  * The entry objects are listed in extra-y, so they never become part of
  * built-in.a and never appear on the linker command line. GNU ld loads an
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index c0c3cb81f9..6679a35b1a 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -169,4 +169,6 @@ SECTIONS
   __bss_stop = .;
   _end = . ;
   PROVIDE (end = .);
+
+  BAREBOX_DISCARD_UNUSED
 }
-- 
2.56.1



