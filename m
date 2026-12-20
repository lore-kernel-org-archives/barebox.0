Delivery-date: Sun, 20 Dec 2026 20:33:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMex-00404y-2S
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3BD4E205CF5
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NcTmfKPY;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p7lsngnp;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795211; a=rsa-sha256;
	cv=none;
	b=g3aQhgB3qkVcCZJ1oW5OmxmZK3oWf7Fktf1tKCeLTedqk7HZDFUuVnzvcx+KIj1XxhrZdt
	UDWsx56JncuDmYpGble27mu8Vx+5jos5w7Bg7UCXLcntsllXM6YxV9gxi4fNYe82mNsNLQ
	PhZMe7o9nE0CkrTYHNLVc7ELj8D1znoPGXeg3kHOBtGpAazwa1u3xRiBLflTMW/FCmZW3d
	hHl1j7sb3+3RPs3YXPOOxiS8PO9Rm5/P2x2sYljnnmxpajnfOL70TZROkr09cONB6jutZl
	p3NUCKEbMpwjd/mnxn56CATZSQufhitzWzQG4DXQmoL2NW91bahqZ9RFt5XV4Q==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NcTmfKPY;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p7lsngnp;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795211;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=6OtbmPszfqno0AMLZ9jXm5F1Sp5cedXItutieJxVfcY=;
	b=gYSIPLTRbQwemlhHt3oQmxLHTT+Shi2780JwZ9zvZ0SyfP2lAB2w4lrJ1C8Zgl8oBfrFfV
	G09lbb4DVlgIFgXwRwoadZkuRN0tEkHQmM7dx0IK5/1t0GYeyiJyKOwSy52AlX458BYr/v
	kgnKk3ZbB9SBeSOGNhF+BC/r/wJr//ZlCOxQEJ8QfjQ28pTl4EetJbcIoim4AM/V4tRwlx
	kWJxhRq+VKmfvaDydJn6HYOQi4fJakVNCBmg1FM13GzhGjWC23fmSa/PrXtzh4vqFVoY25
	fopS9LTZHjFGlmXXyy01mN6eqA7vD+iIde2NbcqMKURTT/E3tlO4Ka/J8MZ6Vg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6OtbmPszfqno0AMLZ9jXm5F1Sp5cedXItutieJxVfcY=; b=NcTmfKPYnJmAhu
	sy4oyHkIPFf3pdJSuU6SAyRVsnEe2kWQvzuO8qVfgxQt2LHpmpmMakU3tn6SWoUMAhkAsF6hMwjca
	XSXl8V0W9qABzdfX+JU7z1gmXQo6iRRCc0/Y6R0lFEO6kQSa4cDEN/CoVRRMKUfqFHkIGuLhg3fUN
	RVYTCxQVKuBDR1nlsd+FS8z433nKtVMFLD5S4mja5Y2bq9P5CmH8kYq2qPZhSjHco+L3hu+cunxv2
	9GZUjLKz2TfegjaziJ8vCWSEwJHXDBUCfQlTOVOJ7THT0yLxdqd1qg67buLFaccvuPfBCUS6YLh7O
	gG2Z2bAUra8EzvhGzeqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdm-00000006iyk-0rVq;
	Sun, 20 Dec 2026 19:32:18 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdi-00000006ixO-3txb
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:16 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so3306045e9.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795133; x=1798399933; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OtbmPszfqno0AMLZ9jXm5F1Sp5cedXItutieJxVfcY=;
        b=p7lsngnpFR2WNRfxtpa8Za/RdW+OUCMcd1W1BhqGmepnyoeOUUGFwZS9Q7jfaXUi1R
         2jDPDe/45rn2JUt2PoQ9RYQ4E1Km0HL1H/Ul5Q/EaUDgXUYSWpYQeUBhKudUy8agEYV/
         jxTk4cw9/nApDTpQRxoQW3ojlZ90gv5mD7u/qeqtNJGCKmGcyCPAbagvNe9Z4QhK739a
         6DinBc4C83+flvlwU5SH8OPFkZoV7aQgCciv5DpIsooDHUi+kDfQ3NcIBw2fCGnzdaUZ
         xKzwbAogYsp7ZvjNllqLNCoXVavw3qLyMHuinqU+wTqLy3KcEkmFiWBgOOhqtKSVEbZg
         mokg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795133; x=1798399933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OtbmPszfqno0AMLZ9jXm5F1Sp5cedXItutieJxVfcY=;
        b=wJ3Fokgs6j2OzoIyTIagn5qs3VLFnebqpddJqIKrjOCSVpXk3ktwDCn+ej3k46CMlJ
         vfWM4adsabSpFz68Ti8h9lh+n99ijOuKA3ByAroBgZhx83dbMrC+ovfgez++bvdd6q3+
         GdSde27j7P4AB/rbVoXcoQ2LAjIHZueCodEpe0NVDQXmmc3I9euO2faR3ZMRTlo262lS
         cv0NM48m0Hpb+2+k/hEYG/SW+uDMCfn0oFsnEteOOP6JD17EXqE1+8M5RiNFEkmKMeiO
         LdlalRX8i3v0zFfDTwMVWsWcrzTJ0VIrTBL7TUeUgkQBP8idtYNTUM8Nw/jaU8rVJ6Cf
         KjtQ==
X-Gm-Message-State: AB4q+uH+WOYc7ANNL4wN1NGfU1tMXYVqdVD6Lkzosr10Xx8IxUoTwvPS
	8QCQXOuiItWS7JAckcMF9/91qNDSi6olxq4h0s1yqrJgoXP/64gooB9FsWdBK+/V
X-Gm-Gg: AZFdTZfCyoX3pZt7WhTH7sKcYBt9fnSA27RY34XqhI40J4oHPA1Ltajh+lPQ212jWHL
	+keSqZaSVn9CVikXRLjSVUZnYoO1wU99lT/H3NoOYFcugTaaf6HX2ZXMGklDEq/AxVLS4RR3KN5
	E18x0UQQzOBapz2YaWJT+0/ZQf5e15OG+k5vuOU7aQF5ShKvs/TDt9HasE+gEVaEuZ9uluPB60D
	OJxUByIWzCk6WD3AMsfJYcBUYwAwdCNWpbD8rrreEOMssQ30phkx7hwfXZjrz6ImuxAoMnFaaUe
	ZLOcnHZj7MUnaR+2bbcBLzw9YMOrPFYWzX48bsdyG5FAcGc709XYe+uKdwpt4lCUdfW9b/VrGcR
	8dhxbyeP7f4vUKApgvWO04Eodi5hrlupaepxh3GBwIevC7Q9H5mXemm+FCp7SoJNyPSYFs8giqv
	vQP4mvzThwelid0ri06/+avw5aHOyVaCtlT23c8jlUQXREkBSLVcL6JKlW4uGOgi763YUHIrB+z
	fuuii+THKxNsVwqfP22NSDVENfYBRgLNajB1XR/ysHrl/g/jejzeB8DYKf19IhxpItzGlZwuaDg
	ZTRH8D3I+QEbOFfChCGECSI9TvUH1icNb39hxsDsQ1VNCsQuGfqOTcPDadS19kXzbbRUsZWkwow
	Uj6eHDMYfrrOz
X-Received: by 2002:a05:600d:1b:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdb2e49a36mr64200525e9.14.1797795132926;
        Sun, 20 Dec 2026 11:32:12 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm5793265e9.13.2026.12.20.11.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:12 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/4] RISC-V: make ENTRY_FUNCTION buildable with clang
Date: Sun, 20 Dec 2026 22:32:02 +0300
Message-ID: <20261220193204.4120775-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
References: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113215_031770_A5520B05 
X-CRM114-Status: GOOD (  19.33  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ENTRY_FUNCTION emits a naked function whose body contains
   C statements: the image header asm block followed by a call to the board specific
    __<name>(). clang rejects C inside a naked function, so ever [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:330 listed in]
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
X-Rspamd-Queue-Id: 3BD4E205CF5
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::330:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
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
X-Stat-Signature: sy564pdf9nuobbhxhn8udfwcxb3urmq7

ENTRY_FUNCTION emits a naked function whose body contains C statements:
the image header asm block followed by a call to the board specific
__<name>(). clang rejects C inside a naked function, so every RISC-V
board fails to build with LLVM=1.

Split the macro the way ARM64 does it: the naked stub now contains
nothing but assembly and tail-calls into <name>_c, a normal C function.
The image header macro is turned into a string literal so that the
header, the stack setup and the tail call form a single asm statement;
a separate asm statement would let the compiler insert padding into the
middle of the header.

The board code runs with the stack the previous stage handed over, but
not every previous stage provides a usable one, and erizo starts from
ROM at power-on. Add ENTRY_FUNCTION_WITHSTACK, which sets the stack
pointer to the top of the memory region the board was given before
jumping into C, and use it for all boards that start barebox themselves.
The stack top is written as <dram base> + <size>, with the same constants
that barebox_riscv_{machine,supervisor}_entry() is called with, so the
value cannot drift away from the memory layout. ENTRY_FUNCTION is kept
for callers that know a stack is already set up.

All seven board configurations build with both gcc and clang, and the
generated entry stubs are identical apart from the C function name.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/boards/allwinner-d1/lowlevel.c   |  2 +-
 arch/riscv/boards/beaglev/lowlevel.c        |  7 +++-
 arch/riscv/boards/erizo/lowlevel.c          |  7 +++-
 arch/riscv/boards/hifive/lowlevel.c         | 12 ++++--
 arch/riscv/boards/litex-linux/lowlevel.c    |  7 +++-
 arch/riscv/include/asm/barebox-riscv-head.h | 39 +++++++++++--------
 arch/riscv/include/asm/barebox-riscv.h      | 43 ++++++++++++++++-----
 7 files changed, 79 insertions(+), 38 deletions(-)

diff --git a/arch/riscv/boards/allwinner-d1/lowlevel.c b/arch/riscv/boards/allwinner-d1/lowlevel.c
index 2b07a81edb..dd052eebb4 100644
--- a/arch/riscv/boards/allwinner-d1/lowlevel.c
+++ b/arch/riscv/boards/allwinner-d1/lowlevel.c
@@ -6,7 +6,7 @@
 
 #define DRAM_BASE	0x40000000
 
-ENTRY_FUNCTION(start_allwinner_d1, a0, a1, a2)
+ENTRY_FUNCTION_WITHSTACK(start_allwinner_d1, DRAM_BASE + SZ_1G, a0, a1, a2)
 {
 	barebox_riscv_supervisor_entry(DRAM_BASE, SZ_1G, a0, (void *)a1);
 }
diff --git a/arch/riscv/boards/beaglev/lowlevel.c b/arch/riscv/boards/beaglev/lowlevel.c
index db884dc762..360bd93a51 100644
--- a/arch/riscv/boards/beaglev/lowlevel.c
+++ b/arch/riscv/boards/beaglev/lowlevel.c
@@ -5,7 +5,10 @@
 #include <asm/barebox-riscv.h>
 #include <asm/riscv_nmon.h>
 
-ENTRY_FUNCTION(start_beaglev_starlight, a0, a1, a2)
+#define BEAGLEV_DRAM_BASE	0x84000000
+
+ENTRY_FUNCTION_WITHSTACK(start_beaglev_starlight,
+			  BEAGLEV_DRAM_BASE + SZ_512M, a0, a1, a2)
 {
 	extern char __dtb_z_jh7100_beaglev_starlight_start[];
 	void *fdt;
@@ -16,5 +19,5 @@ ENTRY_FUNCTION(start_beaglev_starlight, a0, a1, a2)
 
 	fdt = __dtb_z_jh7100_beaglev_starlight_start + get_runtime_offset();
 
-	barebox_riscv_supervisor_entry(0x84000000, SZ_512M, a0, fdt);
+	barebox_riscv_supervisor_entry(BEAGLEV_DRAM_BASE, SZ_512M, a0, fdt);
 }
diff --git a/arch/riscv/boards/erizo/lowlevel.c b/arch/riscv/boards/erizo/lowlevel.c
index ab06634bdb..542271d969 100644
--- a/arch/riscv/boards/erizo/lowlevel.c
+++ b/arch/riscv/boards/erizo/lowlevel.c
@@ -5,7 +5,10 @@
 #include <debug_ll.h>
 #include <asm/riscv_nmon.h>
 
-ENTRY_FUNCTION(start_erizo_generic, a0, a1, a2)
+#define ERIZO_DRAM_BASE	0x80000000
+
+ENTRY_FUNCTION_WITHSTACK(start_erizo_generic, ERIZO_DRAM_BASE + SZ_8M,
+			  a0, a1, a2)
 {
 	extern char __dtb_z_erizo_generic_start[];
 	void *fdt;
@@ -18,5 +21,5 @@ ENTRY_FUNCTION(start_erizo_generic, a0, a1, a2)
 
 	fdt = __dtb_z_erizo_generic_start + get_runtime_offset();
 
-	barebox_riscv_machine_entry(0x80000000, SZ_8M, fdt);
+	barebox_riscv_machine_entry(ERIZO_DRAM_BASE, SZ_8M, fdt);
 }
diff --git a/arch/riscv/boards/hifive/lowlevel.c b/arch/riscv/boards/hifive/lowlevel.c
index 5e8969bef1..5c55e7ed1a 100644
--- a/arch/riscv/boards/hifive/lowlevel.c
+++ b/arch/riscv/boards/hifive/lowlevel.c
@@ -4,21 +4,25 @@
 #include <asm/barebox-riscv.h>
 #include <debug_ll.h>
 
-static __always_inline void start_hifive(unsigned long hartid, void *fdt)
+#define HIFIVE_DRAM_BASE	0x80000000
+
+static __always_inline __noreturn void start_hifive(unsigned long hartid, void *fdt)
 {
 	putc_ll('>');
 
-	barebox_riscv_supervisor_entry(0x80000000, SZ_128M, hartid, fdt);
+	barebox_riscv_supervisor_entry(HIFIVE_DRAM_BASE, SZ_128M, hartid, fdt);
 }
 
-ENTRY_FUNCTION(start_hifive_unmatched, a0, a1, a2)
+ENTRY_FUNCTION_WITHSTACK(start_hifive_unmatched,
+			  HIFIVE_DRAM_BASE + SZ_128M, a0, a1, a2)
 {
 	extern char __dtb_z_hifive_unmatched_a00_start[];
 
 	start_hifive(a0, __dtb_z_hifive_unmatched_a00_start + get_runtime_offset());
 }
 
-ENTRY_FUNCTION(start_hifive_unleashed, a0, a1, a2)
+ENTRY_FUNCTION_WITHSTACK(start_hifive_unleashed,
+			  HIFIVE_DRAM_BASE + SZ_128M, a0, a1, a2)
 {
 	extern char __dtb_z_hifive_unleashed_a00_start[];
 
diff --git a/arch/riscv/boards/litex-linux/lowlevel.c b/arch/riscv/boards/litex-linux/lowlevel.c
index 6be3d62e64..0ec6b6a0f1 100644
--- a/arch/riscv/boards/litex-linux/lowlevel.c
+++ b/arch/riscv/boards/litex-linux/lowlevel.c
@@ -5,7 +5,10 @@
 #include <debug_ll.h>
 #include <asm/riscv_nmon.h>
 
-ENTRY_FUNCTION(start_litex_linux, a0, a1, a2)
+#define LITEX_DRAM_BASE	0x40000000
+
+ENTRY_FUNCTION_WITHSTACK(start_litex_linux, LITEX_DRAM_BASE + SZ_256M,
+			  a0, a1, a2)
 {
 	extern char __dtb_z_litex_linux_start[];
 	void *fdt;
@@ -18,5 +21,5 @@ ENTRY_FUNCTION(start_litex_linux, a0, a1, a2)
 
 	fdt = __dtb_z_litex_linux_start + get_runtime_offset();
 
-	barebox_riscv_machine_entry(0x40000000, SZ_256M, fdt);
+	barebox_riscv_machine_entry(LITEX_DRAM_BASE, SZ_256M, fdt);
 }
diff --git a/arch/riscv/include/asm/barebox-riscv-head.h b/arch/riscv/include/asm/barebox-riscv-head.h
index 4d62c20d1b..3b88e8ec06 100644
--- a/arch/riscv/include/asm/barebox-riscv-head.h
+++ b/arch/riscv/include/asm/barebox-riscv-head.h
@@ -7,24 +7,29 @@
 #include <linux/kernel.h>
 #include <asm/image.h>
 
-#define ____barebox_riscv_header(instr, load_offset, version, magic1, magic2)         \
-	__asm__ __volatile__ (                                                        \
-		instr "\n"                     /* code0 */                            \
-		"j 1f\n"                       /* code1 */                            \
-		".balign 8\n"                                                         \
+/*
+ * The image header is emitted as part of the entry stub's assembly, so
+ * this expands to a string literal rather than to a complete __asm__
+ * statement. Naked functions may not contain C statements, and a second
+ * asm statement of its own would let the compiler insert padding in the
+ * middle of the header.
+ */
+#define ____barebox_riscv_header(instr, load_offset, version, magic1, magic2) \
+		instr "\n"                     /* code0 */                      \
+		"j 1f\n"                       /* code1 */                      \
+		".balign 8\n"                                                 \
 		".dword " #load_offset "\n"    /* Image load offset from RAM start */ \
-		".dword _barebox_image_size\n" /* Effective Image size */             \
-		".dword 0\n"                   /* Kernel flags */                     \
-		".word " #version "\n"         /* version */                          \
-		".word 0\n"                    /* reserved */                         \
-		".dword 0\n"                   /* reserved */                         \
-		".asciz \"" magic1 "\"\n"      /* magic 1 */                          \
-		".balign 8\n"                                                         \
-		".ascii \"" magic2 "\"\n"      /* magic 2 */                          \
-		".word 0\n"                    /* reserved (PE-COFF offset) */        \
-		"1:\n"                                                                \
-		"li fp, 0\n"                                                          \
-	)
+		".dword _barebox_image_size\n" /* Effective Image size */       \
+		".dword 0\n"                   /* Kernel flags */               \
+		".word " #version "\n"         /* version */                    \
+		".word 0\n"                    /* reserved */                   \
+		".dword 0\n"                   /* reserved */                   \
+		".asciz \"" magic1 "\"\n"      /* magic 1 */                    \
+		".balign 8\n"                                                 \
+		".ascii \"" magic2 "\"\n"      /* magic 2 */                    \
+		".word 0\n"                    /* reserved (PE-COFF offset) */  \
+		"1:\n"                                                        \
+		"li fp, 0\n"
 
 #define __barebox_riscv_header(instr, load_offset, version, magic1, magic2) \
         ____barebox_riscv_header(instr, load_offset, version, magic1, magic2)
diff --git a/arch/riscv/include/asm/barebox-riscv.h b/arch/riscv/include/asm/barebox-riscv.h
index 9fdffb213e..eb48b016b0 100644
--- a/arch/riscv/include/asm/barebox-riscv.h
+++ b/arch/riscv/include/asm/barebox-riscv.h
@@ -82,18 +82,41 @@ static inline unsigned long riscv_mem_barebox_image(unsigned long membase,
 	return ALIGN_DOWN(endmem - size, SZ_1M);
 }
 
-#define ENTRY_FUNCTION(name, arg0, arg1, arg2)                          \
-	void name (ulong r0, ulong r1, ulong r2);                       \
-	static void __##name(ulong, ulong, ulong);                      \
-	void __naked __noreturn __section(.text_head_entry_##name) name \
-		(ulong a0, ulong a1, ulong a2)                          \
-	{                                                               \
-		__barebox_riscv_head();                                 \
-		__##name(a0, a1, a2);                                   \
-	}                                                               \
-	static void __naked __noreturn noinline __##name                \
+/*
+ * The entry stub must contain nothing but assembly: clang rejects C
+ * statements inside a naked function. The board code lives in <name>_c,
+ * which is a normal C function and thus may use the stack.
+ *
+ * ENTRY_FUNCTION expects a usable stack from the previous stage.
+ * ENTRY_FUNCTION_WITHSTACK sets the stack pointer up itself, which is
+ * needed for boards that run from ROM at power-on.
+ */
+#define __ENTRY_FUNCTION_HEAD(name, sp_setup)				\
+	void __naked __noreturn __section(.text_head_entry_##name) name	\
+		(ulong a0, ulong a1, ulong a2)				\
+	{								\
+		__asm__ __volatile__(__barebox_riscv_head()		\
+				     sp_setup				\
+				     "j " #name "_c\n");		\
+	}
+
+#define __ENTRY_FUNCTION_BODY(name, arg0, arg1, arg2)			\
+	static noinline __noreturn __used void name##_c			\
 		(ulong arg0, ulong arg1, ulong arg2)
 
+#define ENTRY_FUNCTION_WITHSTACK(name, stack_top, arg0, arg1, arg2)	\
+	void name(ulong r0, ulong r1, ulong r2);				\
+	static noinline __noreturn __used void				\
+		name##_c(ulong, ulong, ulong);				\
+	__ENTRY_FUNCTION_HEAD(name, "li sp, " __stringify(stack_top) "\n")	\
+	__ENTRY_FUNCTION_BODY(name, arg0, arg1, arg2)
+
+#define ENTRY_FUNCTION(name, arg0, arg1, arg2)				\
+	void name(ulong r0, ulong r1, ulong r2);				\
+	static noinline __noreturn __used void				\
+		name##_c(ulong, ulong, ulong);				\
+	__ENTRY_FUNCTION_HEAD(name, "")					\
+	__ENTRY_FUNCTION_BODY(name, arg0, arg1, arg2)
 
 #define barebox_image_size (__image_end - __image_start)
 
-- 
2.56.1



