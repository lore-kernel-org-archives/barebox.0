Delivery-date: Thu, 17 Dec 2026 16:43:16 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDdU-002wcU-0s
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:43:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A4A01202965
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:43:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GvSmoQaS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pWGIKHTe;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522192; a=rsa-sha256;
	cv=none;
	b=URTsfmcExHASdX+BG43cwU/w6/KlbBDZkLARbhfiyQ7CV5tD4yRNemUkocpvh+9r8GWXYv
	Jcur3zy5GpiLyA5HiH5qv0Vf/cTQPW/3baSz54hqNDpOmEPLidNBbxKbbnvdItX35AIYAL
	rK3WYvoVOXRSXs309T+rS+rs7DVHHttNqs7rO0nSt14cGph7FoY4nT6FSKaxthexBI+V9K
	IfyP+duVzkK0W3TdDOP5zJDMVi3w0U2b1Lhh7PuJgPFUQsa3wonDu8CBuqWg14sw4+07Gu
	BW58WVQKWRmz+3MvN4k8n8b6wHJ6JWbUv3Gei8BAJY0VrWjItS1YWZS/dvblaA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GvSmoQaS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pWGIKHTe;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522192;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=;
	b=RmlSrKNR7EYHTpDgTSGLsvjEzak5z7Vyf2IPdP9R9S+W7qK9JcTJo5Q/k8lkTAw5hi1rO1
	OvTWOewby5IRdKYdsTc74KR/HOqlYHZaIRALBtWoAbfk+m5QM8vDPdx3vu52TMEUOUH5qn
	LsHYhzcTPCZCYVVo4MX7ciWo6/4nIB1TVi0E9bQnzfj5rYeTjhoBwLr+cmB8SbDK8vY590
	+lHLvjcxwkr7kuXslf3DYHa63kIbF6tCkoFIknUNLRsgLz2+XBPctgu7w6h2Jg/AyxPpfd
	ps9Ye/FUcC3t3Q9ZeEHvVYh9uwbROyeZX2688sPsCUYIlSOCH6t0hERCQs3Jhw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=; b=GvSmoQaSm6bSKw
	W9B88cf/c7DtCx+ubfNeIKRfJwq7kSq6wXe6rrm20TOaiBXRvDIpt01IUOR6a+w6YvpDbo513ldPT
	e5CTzBSdwxVJj75oItdoyXJLJjCx2nl0S21ENy1A3QIVDecUjYWx9D7ABHFfwkpMbwIMPQrbAskf5
	ooW9c1l4mRJrR1bj8WHumUNhifkTz+awD4M5OkaB13n8LmIu3SI0Pe7uROzTbuSY32cJlWZj1SPrm
	IFk/ZtVLYCnB1gm1ZRkhj0ITe2KOhQsjZoB7ifpu3K7otEe+1ilMEdpMU3gFd/AGkt7lBCv9Uao1q
	41TFxfnArGvLxGfzL8zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcM-0000000HEFH-2mQD;
	Thu, 17 Dec 2026 15:42:06 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcH-0000000HEBe-3N7m
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:05 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7511425e9.0
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522120; x=1798126920; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=;
        b=pWGIKHTeIb2b5FYU4Mgnk7cl4BjFlehc9qkQ/ZCTP4WOdk/+THgbKmFVIeMaclz9sb
         iesLyggCOC7D1wdqLHQGGFrUATxm8/sWj2hhJihDIV3kEtAB453GzMl9/lPyreo2V/rj
         Xxmlwb4ZdMdIDJNnx+3MlBFPoaQfUbMRom3MMuJ8JtBkIGopCoeoJ1EMjZGcVwlgtkpN
         wWiFiNRdHaz23/MaWR06VLWlZG757DTdtX/OxFqlbcxWTtgfRJZ/gmMuam1VSsM/opjr
         uvbBIHBYLKkUDkVqx1Ei+YX5fpOUO3XrhbDN3VkpuqzQ4Lsuvl7rOYfYNV41FIjJVgwG
         Gevw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522120; x=1798126920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=;
        b=Ii10n+GGkdH+6Q7XN+SBmYUCgNuJ9Nfa7ZD8wDHbHuDNXa7SHtogUgiBDy3Rozf56R
         lO00QSBgAlZLPWyyZw6GTB73Uq+TsBCxZjsZIoBS4dLL3vTu0b+ID879BWrbRKi2Wc+3
         k+pItgE2U384WV2XayfILPGjl308fXrCDv7s1O4kos1l/wht0lhZxu3+jeRvCBqEYcQ7
         L6J1Ji3N1KegFhFf5jVnLEzMJ0XiDc2PhPiyEHRv2KpCWLrF8Mk6z3Wpg9Ht+jUx7PvD
         qCfTUM66uTvJf5zXcU1Nz7bjVBkoaCYbmY1C44nC9EYonNt0WV8Sr6g0f8e+pCcRe4Lv
         5yHA==
X-Gm-Message-State: AB4q+uHxhC96ctZW5ukdHmRnlSpsUnPzhUwJ6yKRohStrbgyhz7ZlJY8
	8FhC/xbV9GTeET0AhN7MLt/0FTCjv5ZRCxPHhXQb/tgGEtA20ac/vFjyJosD1UZkbJk=
X-Gm-Gg: AZFdTZdooin+ZafHcaghF/4m8aP0OA3nnjawVytOAv3eNydQJR06LMKtUkBHdYO1Mm4
	LhffUqRKUUyUbMLg6ZZJI6/dzReSFps3+vINdKtGwluTDorhycwBfjnXm4HHtXyaGtx5YLdy+k6
	0IegLqW1mD3ouks4iimtu2d22I+qqcxeWlRMJZ25LQ88TRuW8yMERrVftMgLja1ofAmFl3m0XFV
	QZPtu0OSyf89zuYFB4vzSog2mUqX6GO745Og6CKHUKFDOpg7/oqnFXZt20bH9o7amXk+HiKDn+Q
	akD8KvBV+wG4nh7ENsw+oAWrfQp5Y21TFzJBKFv7wsbty3esrGbFx/IxYvHnlLeF3ECcrKoL7wK
	Avd68dGm38dsG32Bq6GD6ul7UR4PBRXoyALdAIR14KzizwvT7p99Bb9Hdoc+nseVRrIBKz8z7Z8
	9EWnWzX2n1GXptGyZ7S5+SOA82BRtzfII1XBuudg0Rgdznc28WkS8hvvFu3Ih8NaBhVDeFs5Dml
	2DXXspzgRIKqdkmx61V7TyCOgBSZZjC31Wyfs+BOynPVo8fEZSq/fGJBi063T2xd2em6VwZnBw4
	ybAnf6UEwwmi2Sjka8mf8JikYk+0mSHCwTrcFKKs45nt0ACrvfmDsXVZPckQF8OHMmVVeXEo8O2
	hilRphsi3ch6eZVg=
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr42603495e9.9.1797522119666;
        Thu, 17 Dec 2026 07:41:59 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:41:58 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/9] powerpc: fix the place of the QEMU ppce500 entry code
Date: Thu, 17 Dec 2026 18:41:40 +0300
Message-ID: <20261217154145.3859463-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074204_054755_33D9C688 
X-CRM114-Status: GOOD (  15.22  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The entry code of the QEMU ppce500 board lives in the .text_entry
    section of start-qemu.o, but the linker script asks for that section twice:
    *(.text*) in .text catches it, and a separate .text_entry [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:334 listed in]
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
X-Rspamd-Queue-Id: A4A01202965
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::334:received];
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
X-Stat-Signature: r8ocuxsbqp3c6481cwhczu6qw4dk7ccb

The entry code of the QEMU ppce500 board lives in the .text_entry
section of start-qemu.o, but the linker script asks for that section
twice: *(.text*) in .text catches it, and a separate .text_entry output
section refers to the object file by name. GNU ld loads the object
because it is listed in the command line and resolves both references,
so the two sections overlap at TEXT_BASE. ld.lld does not load a file
just because the script names it, so the build fails with

  ld.lld: error: symbol not found: _start_qemu_e500
  ld.lld: error: undefined symbol: e500_write_tlb

and later places the entry code wherever *(.text*) puts it, i.e. behind
all the other code.

The board is entered at the beginning of the image, so collect the
entry code first in .text, as other architectures do, and build
start-qemu.o as a normal object instead of an extra one.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/Makefile          | 2 +-
 arch/powerpc/mach-mpc85xx/barebox.lds.S | 6 +-----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/cpu-85xx/Makefile b/arch/powerpc/cpu-85xx/Makefile
index a902ecb9c6..0ad384de47 100644
--- a/arch/powerpc/cpu-85xx/Makefile
+++ b/arch/powerpc/cpu-85xx/Makefile
@@ -4,7 +4,7 @@ obj-y			+= traps.o
 obj-y			+= tlb.o
 obj-y			+= cache.o
 obj-$(CONFIG_MMU)	+= mmu.o
-extra-$(CONFIG_QEMU_PPCE500) += start-qemu.o
+obj-$(CONFIG_QEMU_PPCE500) += start-qemu.o
 ifndef CONFIG_QEMU_PPCE500
 extra-y			+= start.o
 extra-y			+= resetvec.o
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index 989fec7f1d..2a39df000d 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -64,6 +64,7 @@ SECTIONS
   .plt           : { *(.plt)		}
   .text      :
   {
+    *(.text_entry*)
     *(.text*)
     *(.got1*)
 
@@ -146,11 +147,6 @@ SECTIONS
   /* This avoids wrapping around to offset 0 */
   . |= 0x10;
 #endif
-#else
-  /* QEMU entry point: simpler, no boot page or reset vector needed */
-  .text_entry : {
-    arch/powerpc/cpu-85xx/start-qemu.o (.text_entry)
-  } :text
 #endif
 
   __bss_start = .;
-- 
2.56.1



