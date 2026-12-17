Delivery-date: Thu, 17 Dec 2026 16:43:23 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDdb-002wdG-0h
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:43:23 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9E9DA2020E6
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:43:18 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=no0hT1K5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="w/7s7Ank";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522199; a=rsa-sha256;
	cv=none;
	b=dIrD2wnz4sumdXdzwzzaCAsv2NQbbUqKnpZfvRaXLw2gEudRVNqb1sBoqPiDxcKr7ipJVr
	6UN5rOxBbeLl/0QNQlC4lhvURmMf/4CSYwidCiKgLPB2JTgJvn6uZxetFYH1NDwq/37vO2
	6cq26BrZOcBg6wdrsCeIv3Cq3ZvJOSTwXsHYgLfkhXPnUxASCyJcchw2uHMI3TKT3WYu4w
	e6QrKCfLJXYw9cYHxKDuKyD+3SfPHVFZYE22vHQg5CHvaJNENJbSJ1ITFSlQyPwf2NKelQ
	qbQdx7QwYPR5TOGHf5RG6Ryn5oueo2bz6SqJaoBOeF4olpYp5k+SpeEkE8sf9g==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=no0hT1K5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="w/7s7Ank";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522199;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=;
	b=b/Dda5rBa68Kj51F/PHgFJeff3YpWB9Oxce5NPt6TpOTaEV2gCiaCP9dewOSrpJkpGDEnS
	aUNevuBm3Lr7auDbAESHNrP0hXMNdoaqW6bJVYpw6pu0A23d0ehRKNON8ET5XdDwswM91T
	y+4RQtEHr0clChdR19B/Z5cKPvpcmMAg+r/Jx5hJL5Af/Jd8sv6tCsU0pxukED/SM/fJTQ
	SjKeXDMIM5Ys5jRsf4GoChFHSU3fPf5wjZIBIrolst8+uFKOKgQB8M2bwoAR6MHBEEWHte
	QJ2P4+sSFUS3alaP4bs9k7kYc4OgiEzLlWy5pm/WidG4P0rS4st8yAPKLsO22A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=; b=no0hT1K5KLLg6X
	Ypfiy7tTjleRY6zZVI+gdq3EdPcuYgJyH/vERxTda0kjzFx3tTU0h7pC7yNrGwO03eLdf0F+SAo57
	1h9IdgWet7oY3IOuBCxl81HOcT8ahHV7EIXO+EZcr1Ls/wB424IaHAre6CdXQM+IQc5HIdVtl/au9
	6SbHBsKR6lcGqVFCL3IC5kT3a62VWw/iHyKnGtWYZ5NxvbiLDYEnEneHrKP/54FrMtFdwQL+1B+I9
	Ts9FAvKPG9nOhHLMVn9Ne6gZEuXD3cUpAd2pF+kvE1mKFnqXvGYd6VguzjDAHfxP5aNX1XAhw/nwF
	SVJW+/GGBoS3bkRJqOgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcP-0000000HEIN-1IiS;
	Thu, 17 Dec 2026 15:42:09 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcL-0000000HEDn-3JBv
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:07 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so7779945e9.3
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522124; x=1798126924; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=;
        b=w/7s7AnkYpIK7lPaMgDaknR8YWXEiPNCszr2j/nwQItEiEKWw4UhJswxlaSa1VCtdo
         8OC14ErAZVMqox7HKUzW8o5GhJlN0qMMBtAf2nf6rEZbIfeph/u0WvWlNHzwf/W6nb4R
         5qBmNjeb3Qlk+iPzkfsHvyj7EtVM7sXZoE+fCHXhwON10Jkc6rlEE4dYnkrTLN6yYFs8
         F7DoKsQ6hkYd9j8Q+ZrKMrZ2CWoTKvWlKIDZcGwtRIXuID217daE6t0OCs86vpBHQXjf
         VTf4PIh4edAMe+pKObku0oANIqiICOVu39Ba2RtwG3JAHpkxIupelIH2OCBV8gmD8PrC
         6Nug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522124; x=1798126924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=;
        b=0H7V0blZAbq+/tZY5llhtFszYRtZadAPSDIl6PDLtOUahYS/JAyfwVBp3eFRXkHJSS
         b9QlZ8qI9bnzReqws2vBUsCKqjIzXIfNOsMgq8rpH3vvnRFV+y8xVWJFNULams5iCW89
         DDruHKuHAQPF8P2wXyXplgpVdXSM8+l4e2MqupcPKotiy4dMYDCIVxdhfhBtOXVt1pp4
         6XCfYNiLiVY8ky4Fbly2RVM6hSe68HgHDD+CdWE8lnZUkzWhs5OC0qCtKGhp4IVWvDdK
         B9IwOFQS1bJTrdc4zP0XeoYxKlgqQjaN0E/9/91msIIiU3IPA1/Y4MUIDNe34NlbHZU8
         mOsg==
X-Gm-Message-State: AB4q+uH2MzxtpEYM0m2gzcLgPwPYS+KUE+ccXE8u3lAwwrDTpVO0JlKc
	ijvo6KocB7zhvO4+TYopBxELCI0rouKhQHzjHJsRfU9c09ET//ldD0YMVmU2con0fUY=
X-Gm-Gg: AZFdTZdQgjdjGOff8ITdqLIfh95EhGucqyFfUTNP1UyA8ZlKytEC6hUjrbK8SgC1bTu
	zWUWGQmplhKZ8awAk0SuvfJnhxFTS9IUNtXDaB2pH/vvNzbpwRW6a/F1dYClHl/QoyQ9MkXjLYI
	lua95fdDXlI2rOZ6VU7o5PENv0hexaK03zGOzFMnuXH2AloEeVNNJypAHvhdLNRElEA3vQ3bpnj
	xMKhf9KAaBXQbt7CgMW8UbAhbPGEA9j3pdKm9AMRnGbY2clBpq/XMtiedATyxoee4s+Weyz8+Jl
	os5Bg6EClq9hK1m/TpwQsboJpwhzD5ZAHfMycc8UNbwNHB6H1rSEZXAqEfrOe4LnXtb2ySFpY7q
	gNoJLIvjDy198BPiX0kb52BRY+tI8KCCFEgQQcdq7Ywer88g7N59XddIRnq1m1oJ1sSApbU7qfh
	kR5m1Ogynfi9bHFRobMkSFbmPyW9vuNptq6RviHUm4YC/c0Wd5fgHBDERUJ97Km60itAZ7uxAe6
	9LMeGH5df8ArPTuhnQ3Z1Na9IsS82kM1lWbjC1m5FYAwEdWxrYbRpa0IOvm634FGbJIGtqsjWIP
	qai2nRYw6d2sQdVUGu8A4RCmgMrjCZqvAfFlvrh3AAF7LUP1cimri9RfxuymLvIZBNRahkgl864
	36PUElN23ZkVjP5g=
X-Received: by 2002:a05:600c:3e83:b0:4bd:8168:eda2 with SMTP id 5b1f17b1804b1-4bd9e0beeffmr34229085e9.12.1797522123773;
        Thu, 17 Dec 2026 07:42:03 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:03 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 7/9] powerpc: name the entry objects for ld.lld
Date: Thu, 17 Dec 2026 18:41:43 +0300
Message-ID: <20261217154145.3859463-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074205_861721_236E006F 
X-CRM114-Status: GOOD (  13.94  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The pcm030 and mpc85xx linker scripts place the entry code
    from start.o, and the mpc85xx one the reset vector from resetvec.o, by file
    name: arch/powerpc/mach-mpc5xxx/start.o (.text) arch/powerpc/cpu-85xx/start.o
    (.bootpg) arch/powerpc/cpu-85xx/resetvec.o (.resetvec) 
 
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
X-Rspamd-Queue-Id: 9E9DA2020E6
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::331:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: u9uz4rs1dkxq4u93zpjbhesqcmg9turm

The pcm030 and mpc85xx linker scripts place the entry code from start.o,
and the mpc85xx one the reset vector from resetvec.o, by file name:

  arch/powerpc/mach-mpc5xxx/start.o	(.text)
  arch/powerpc/cpu-85xx/start.o		(.bootpg)
  arch/powerpc/cpu-85xx/resetvec.o	(.resetvec)

All three objects are listed in extra-y, so they never become part of
built-in.a and never appear on the linker command line. GNU ld loads an
object that the script names, ld.lld does not, so the images fail to link
with

  ld.lld: error: symbol not found: _start
  ld.lld: error: undefined symbol: e500_write_tlb

Name the objects with INPUT() as well, which keeps them on the command
line for both linkers and preserves their placement inside the output
sections. The QEMU ppce500 build takes the other branch of the mpc85xx
script and has no boot page, so nothing is added there.

The selection lives in the architecture header next to the other per-
machine definitions, and it is a macro rather than plain statements
because the header is included by the generated .bbenv.S as well, where
linker script syntax would reach the assembler.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/boards/pcm030/barebox.lds.S |  2 ++
 arch/powerpc/include/asm/barebox.lds.h   | 19 +++++++++++++++++++
 arch/powerpc/mach-mpc85xx/barebox.lds.S  |  2 ++
 3 files changed, 23 insertions(+)

diff --git a/arch/powerpc/boards/pcm030/barebox.lds.S b/arch/powerpc/boards/pcm030/barebox.lds.S
index 1d7a8ac317..a0466419f0 100644
--- a/arch/powerpc/boards/pcm030/barebox.lds.S
+++ b/arch/powerpc/boards/pcm030/barebox.lds.S
@@ -19,6 +19,8 @@
 OUTPUT_FORMAT(BAREBOX_OUTPUT_FORMAT)
 OUTPUT_ARCH(BAREBOX_OUTPUT_ARCH)
 ENTRY(_start)
+
+BAREBOX_INPUT_ENTRY
 /* Do we need any of these for elf?
    __DYNAMIC = 0;    */
 SECTIONS
diff --git a/arch/powerpc/include/asm/barebox.lds.h b/arch/powerpc/include/asm/barebox.lds.h
index 1b1e7d0dd3..af9757f338 100644
--- a/arch/powerpc/include/asm/barebox.lds.h
+++ b/arch/powerpc/include/asm/barebox.lds.h
@@ -4,3 +4,22 @@
 #define BAREBOX_OUTPUT_ARCH	"powerpc:common"
 
 #include <asm-generic/barebox.lds.h>
+
+/*
+ * The entry objects are listed in extra-y, so they never become part of
+ * built-in.a and never appear on the linker command line. GNU ld loads an
+ * object that a script names, ld.lld does not, so every script of the
+ * architecture has to name them. Which ones depends on the machine.
+ *
+ * This is a macro rather than plain statements because the header is
+ * included by the generated .bbenv.S as well, where linker script syntax
+ * would end up in the assembler.
+ */
+#if defined(CONFIG_MPC5xxx)
+#define BAREBOX_INPUT_ENTRY	INPUT(arch/powerpc/mach-mpc5xxx/start.o)
+#elif defined(CONFIG_MPC85xx) && !defined(CONFIG_QEMU_PPCE500)
+#define BAREBOX_INPUT_ENTRY	INPUT(arch/powerpc/cpu-85xx/start.o) \
+				INPUT(arch/powerpc/cpu-85xx/resetvec.o)
+#else
+#define BAREBOX_INPUT_ENTRY
+#endif
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index 748ea5ae03..4220d52eaa 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -29,6 +29,8 @@ ENTRY(_start_qemu_e500)
 ENTRY(_start_e500)
 #endif
 
+BAREBOX_INPUT_ENTRY
+
 PHDRS
 {
   text PT_LOAD;
-- 
2.56.1



