Delivery-date: Fri, 18 Dec 2026 16:27:11 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZrT-003HPv-04
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 16:27:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6E9B8201F1A
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 16:27:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4FolWlk0;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="T/p/XmK7";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797607626; a=rsa-sha256;
	cv=none;
	b=CgoDCnEnXeSESlgMQrWCOeqY3DHELOTTmLT/7wZp3Rc+qOssGWcSBtqlre2FWSwdJsBLdR
	PXuBQINwkAWoy0f+85jmKy5Uz/lvaZ5rNaDOK6u90qnCPh7RKdWaRpIHwZt8JtjCeHz7St
	Xoorkc83SXqSzHiNCV2NW1EKEwPulaLdGLmFPYWklu24oSO0DtsHoBxDGqzw2IN+kQci2I
	EgJITxouuRCxkp4GNxOjZmoxWHWSnGYH+73P/NjfVtWU1nos7godsHJRhi1JXNXwYVWhZb
	mfW8YImCWArzOGKmyymcUKIoEHqVfS66KdwBoh6HzJNdcDzIugCRG0ULdKB8jg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4FolWlk0;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="T/p/XmK7";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797607626;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ktf6n1xH4isxQIYt7ho1X6Go1SrL3M2EMlmd0dwU6jI=;
	b=NEERfmSSgBVv1JGmrM0BxnyqKQb+eDaGHmOrv9XenyDU5xDb0LgYgEb70pUp3n3dgqhOgb
	8RNMU0cdThWeJoUcc2MfWDPR81lhP9NX5Prb6jPxlLRQgSMpFLs3/lDuhCvxPT3bWSaA8T
	QZ62c1iNkxzJDfDwz0pgB64ZerK50V0EmnvJjCAJgWKod9WMnCGwXEm+IyJ8tMFzUx4IqR
	DCu4qI5tWnByVUg+dx9KJ72smKG+tUnduKLm/DvvIDL4FEKvS5soAVDIAvwZSPvhywK24V
	TRnNzqkxBn4UltqRnSV82KXRlw9pSZ5u7DwjGpZg5Jg2B7ON48VWpfScVbSTFQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ktf6n1xH4isxQIYt7ho1X6Go1SrL3M2EMlmd0dwU6jI=; b=4FolWlk09O4Q3p
	j8/QdiTb0I5lwIzGMaTkNX57ndgeF9I3nzDf3QEjMjz4EFBhif39KHJUqRZc/5+1iPGME003OtnpD
	mtdmAz5+iuoIsFe6m7bBOSqvwdGFX+cLkVwvmDjPSo3HAsCXsWCkFSIh3FyjVk+xq4PDbC7pOAFsx
	/GrFyqnienaoVcxPxN+dBf6KbAa+l1j68p7UNE8n0imYOAIYIcyx3z0g+BFOqZS8d+rzBRlUmmJEq
	muO4cnvjty5K5Wu5YEpMZU5kHB1v5CAqxv8vnd8wvkiiy237fMpz1bVaoRvnLrkyo0tYjz69uVU/Y
	BrdmpTypS5C82PhGGcGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6b-00000002nIp-2D3Q;
	Fri, 18 Dec 2026 14:38:45 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6T-00000002nAh-2HUq
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:39 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so15629855e9.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604715; x=1798209515; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ktf6n1xH4isxQIYt7ho1X6Go1SrL3M2EMlmd0dwU6jI=;
        b=T/p/XmK7vZZTgSUQh2rFng3htckHb71Tpi06jt5ky8WZM9Y2zKtPbAxjQmNZ+nLHHj
         6ZTLEtRP/acwL8olsETyUXJFC/PmlIxs8sgco6JKqYlyM68hpNoK1bcargcUL/UF3cBO
         dzndNr2h4B5eWti7tZH2RglyILE4IXY1qEyVoaK/BhOXDRlPd/vw/3QzyZlqTnZr2cD8
         3ZXRnkXbnmQf3ZvVhu0Q0mWU1zMKWT9CRcjBw4syGB4Uh7Hs4DxkrKrq+pHQyJ3wwStn
         nwr1pCuMqlPeVb1/MmNOLlkrDYlznetteRolHBF0UToCqxQ+ZBhrZkLUqWX3m7Vqch2T
         MuDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604715; x=1798209515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ktf6n1xH4isxQIYt7ho1X6Go1SrL3M2EMlmd0dwU6jI=;
        b=E0HxW3L5cLwrZFsJQnOMS72/wEpeJ2jGdPqb8EPvC8Kkv+sz1RAM/sphQHcZLlM5eJ
         /5beIv7bvQGE60PsAk7ISaZ5Qns5crbhpuApjllQh+steq4LANdKTZJCaR8z/54urM+B
         b/jdmD9fELe27klcKD4SAU46tPg9dvTUkiHawRnKxBlbhsRPC5alkMLcmCOi0ooJ6RKl
         yzZrl4tib11R97/zkdWIxpUK5yPExoN2oFS+GaMssivY+aYATPV8kxTULSM0Z+L2t9lM
         33iUOX88B4SOWpJsXb1eOgCfVMQbYV3Wb9VSTC+x6nlCiudZI8YYvyLq6jjmpiSE5NOO
         GFUQ==
X-Gm-Message-State: AB4q+uHsHD/1qDJZIIcrH+qqX0+TZAhz/Zvw6QWmxIEPZr5B3Vkybf1s
	t2EnaOnVSJD7K+tudkkZ6IrTdCDnicHnzDf93oKLFQdfU9u0KFO/CM3JlFczSjRd
X-Gm-Gg: AZFdTZdmL34YeMckOD/4lYjtr5jGpeo2IWjFqMNhXlhkFYsRkXGAB6357GiS4OIA56f
	0oY6yaPtQ4blW67FhYQfKXUA/pQ9Cott4lvwvz/2gs6AUkhwTVaZoXl4KFQ46gr7F/aOU/hEi2h
	z8DYqc487Af0DH5K9ncPfYdouzcvuGi+rNWJBC5POsWiGoHwsrrPy/KCJjmy5Cjb0/eLZMLAhX4
	NQUcS0CBTgOsfyjJ225PqS0H6wJ7DwR641IfPcScUchBk4QY4OXcbmQK5a2YWZjQROWuV3Tf3hB
	EE5giIU/Iqls2/79aiXsylIUb2SJ+C6ytB5btFSQrhdLS18HEHXRHvnFzpj518brsyU+Kc4ebXp
	wMDdcpBnm/XszK2ChQau1iFwAvz2AWPW/e7K0w7sdavNpc4TKJRCritqneQv7ySPj50tg1q9FnI
	NjryskFPUttPnBF1MJu2IO7VJgQJkE68WLY+0EQhJr05/iso9udxf+m3Vruz2TfbsS4Qwz47Ntb
	e+Qcs0yq/xO/koyGDmezHd3305hssPxxutehrm9TZhotOGnJf7lqQNWyWX3dy4Aj7dl7LvKY6gd
	SLe/wty6JGGws4snMnMnA4XoDXCE0AKJjvuT1rpc/+pCXS3SMjh36ve6QGYikt1n9fwxEbi95zd
	UyubxhPe66ogMwmGE
X-Received: by 2002:a05:600c:6216:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bd9e0ceafbmr96399625e9.26.1797604715500;
        Fri, 18 Dec 2026 06:38:35 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:34 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 06/13] MIPS: define glob_fdt unconditionally
Date: Fri, 18 Dec 2026 17:38:13 +0300
Message-ID: <20261218143820.2840195-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063838_288339_C35D55F0 
X-CRM114-Status: GOOD (  11.50  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  main_entry() always stores the devicetree pointer it gets
   from the PBL in glob_fdt. The definition lives in arch/mips/boot/dtb.c, but
    that file is only built with CONFIG_OFDEVICE, so any MIPS build wi [...] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:331 listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 6E9B8201F1A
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::331:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 6ggn9xdzi45j8ca9qw53ppr5nfbsythi

main_entry() always stores the devicetree pointer it gets from the PBL
in glob_fdt. The definition lives in arch/mips/boot/dtb.c, but that file
is only built with CONFIG_OFDEVICE, so any MIPS build without it fails
at link time:

  ld: arch/mips/boot/main_entry.o: in function `main_entry':
  main_entry.c:(.text_bare_init.text+0xb4): undefined reference to
      `glob_fdt'

This is reachable on plain next with

  make ARCH=mips qemu-malta_defconfig
  ./scripts/config -d OFDEVICE

and with randconfig. The variable belongs to main_entry.c, which always
writes it; dtb.c only reads it, so make the reference there extern.

Fixes: a9328c77852e ("MIPS: mutliimage: pass devicetree from PBL to the main_entry")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/boot/dtb.c        | 2 +-
 arch/mips/boot/main_entry.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/boot/dtb.c b/arch/mips/boot/dtb.c
index 5a62ef41e3..5c12cab898 100644
--- a/arch/mips/boot/dtb.c
+++ b/arch/mips/boot/dtb.c
@@ -11,7 +11,7 @@
 #include <memory.h>
 #include <asm/addrspace.h>
 
-void *glob_fdt;
+extern void *glob_fdt;
 
 int of_add_memory_bank(struct device_node *node, bool dump, int r,
 		u64 base, u64 size)
diff --git a/arch/mips/boot/main_entry.c b/arch/mips/boot/main_entry.c
index 1f8f7529a3..022804305a 100644
--- a/arch/mips/boot/main_entry.c
+++ b/arch/mips/boot/main_entry.c
@@ -35,7 +35,7 @@ static void trap_init(void)
 	write_c0_status(read_c0_status() & ~ST0_BEV);
 }
 
-extern void *glob_fdt;
+void *glob_fdt;
 extern unsigned long mips_stack_top;
 
 /**
-- 
2.56.1



