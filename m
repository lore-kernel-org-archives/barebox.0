Delivery-date: Mon, 07 Dec 2026 13:07:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVD-007I8u-2I
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 28F1B2020F0
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=mhfPNV7x;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=GjL2npub;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hiPtmsls;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645251;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=nqqTxUXg+wk3W8padimz6c3UvPYeRiUzZWh27rZf5Wo=;
	b=b5y4OtwWJgHddrbwZR/DB4hKb3noiimNu9Ae8hI/fzoCbMnHi3GZsChAjdeOLqkrLA7cOW
	5RE5bVTKpB/w1oipnf332EC7iM6HZE7J44z7rmRjHC2joIryIrpKn0jgzgooJnSDrC6nDL
	BX9RjCrTa7yhaPp+/O9MCg2QCWSp43u5e1adpBicAeqpomNJdHLy8N04Ia73FlsQMaZlZD
	k36sX3+kzp1OuHt0WLIWbNu/feISX0Ylxoj+LATQMqlbnuPRZU9/cfBRB1msNeyXxt/rV7
	LxJQUWQN/KL5kx6Pp+RRm/f7LCLs9qCf3yrw8Rh5HmQ7OMIWVOGDYOVjKzsPvg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645251; a=rsa-sha256;
	cv=none;
	b=HfNcMpYIlu0IrgdqMXzcPPj7k7yLIefDtjqvzeYjWuHbg5t6ceVJDyiikxIMNkNiqSZRCm
	GYXr+9Bj8vbqzruvp8Fdq4jDfmuaMU67ZfPOVIq7IwgH3gpDa0GQ0SVyRh1X8ACfjqkHVB
	aOAyDnVyoW56/XKh8BLtSFVmzQm9yPpIz0b02k0h6XFkGH+1ppVbL+2EymbCoWSI81IKcN
	A/ssRMoowir/0zINR2gSmt2WPg7yxKmLZQTqv5fn5eidiPYByN9+A+6fSrLWYbN9QPR+BN
	/ZUJwIm0M8NUOzKnoDuuRlNi2oZhlaQenJuQBADePuCjpjicxJMlRAGR6u4NDQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=mhfPNV7x;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=GjL2npub;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hiPtmsls;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nqqTxUXg+wk3W8padimz6c3UvPYeRiUzZWh27rZf5Wo=; b=mhfPNV7x6mkmoX
	8XIBO73J+Qa3Q0zohRiDA6zfgDp9xWXgIWq0w5iRyoP3o7ReuQTXy24X5VVwaYPgwjrT56BJoqF1R
	3sX3pbt5aS+pV2kMwDUXCYErxN51NRc3bcSXKq4Wl3i73pss1l/T0rxjHaNfDX1S9M2YnfrUWxUVL
	kQMZJLRK+sYPJDqRoDitx3hQFBmO795MTRjXWIKIxMFGkfj8SL9PJCn63ohcI42CE/AZzdS4hWak3
	OIQPuGyOsreCoXVjtbndOUaKfpZjqXJCe/ahJWSi6YInCaoOQizzcebmvOjl9EVEJWZb0TbT+Mmbn
	G9mSje3awHcoQ34kh9Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQZ-00000005VOd-08OG;
	Mon, 07 Dec 2026 12:02:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQW-00000005VJ8-1tVK
	for barebox@bombadil.infradead.org;
	Mon, 07 Dec 2026 12:02:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=nqqTxUXg+wk3W8padimz6c3UvPYeRiUzZWh27rZf5Wo=; b=GjL2npubysXEpzYi9yrJ/PAwJ7
	Miqz9OMe9amB2TvbImZ1ULkCju5BYmhta/3J6Hb5baF5xTv6PBKY/pxIUgZk1iyz910O6TYCjYfEg
	H+9a6g9LqN4LaO0533qKFhkOm40J963Bzit2A9GBTFbHUBN9bdzNm7K9o5hIsje/RuqH+GiC/iFMt
	Vi9jzTp2xqC44nLSfJPufbGDx7jtgsUo/FAuIBbmjN9+8kxf9yLAaD6CrtNoMpXQamrZhqm0xj2fg
	1Ml+dFeyvwl8XUupX+l9GS7to2sWA67FKii46fIQoe5oS65RniVrvQU6KOpX/RTPJlBMyptD4DOs8
	W/Htz8kg==;
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQT-0000000GM6c-0tfC
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:39 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dee593f18so3465028f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644955; x=1797249755; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqqTxUXg+wk3W8padimz6c3UvPYeRiUzZWh27rZf5Wo=;
        b=hiPtmslsvNYgMLpnlqNnclQ6SQo6VEjNaJLlsWRmOEAYa4SQsR2wNRP0aSkzPWAf4l
         1Odh+eGNFN8sm/jIuFrU6A78erShbwO1CXWozf+EoeA2J/DpwpnzToxGWkqCU3AUl9MQ
         DTjaWPDAQx53xXjemmlM7Bn03dVoztW7mx/dDht10uzYR0Mo/dFMz0tIMc3sLG7mChpT
         OKivD/3Cp46U/j0E3+ir+HgQmES3K6SSIWnzgJQ6mH/ZfHV0/P7kj1PPCOpmP5E0tA2j
         ImRTEhZIUlb08EV5HeDqQ60QxZC5yPH+gTmufa3hvxXPVVhn2/lzAnNlgjnBzftT9R61
         3UZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644955; x=1797249755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqqTxUXg+wk3W8padimz6c3UvPYeRiUzZWh27rZf5Wo=;
        b=PmXNh11bEjcPsZwm6mmfFianNrEzMA9IOsBlNRDFEMBAAyTMuzWLcTrPY3S7MsvWx9
         zzm+zqrbSHbi5eDg84wsA5w7y99kNnjA4b4rXwVe+33rdDCh9A0oVTa5aGFhm6SJM9K7
         xN90VRV2s0bFxSxKf1baqIwiW+jrYEZggtpIkMgWEiGZlJnOscs1LWIdnjKU9l6d5ONI
         WfE0yfS5vl0ArXic44Z8+u9FDljDq38XHoVF5/FMpEMqdoPtSRt/sRi4sq5Rf5ZiLDxP
         cJUIDqGyeYGTc6XLFMvHxSj7ZoaPepiERIG6G81Q+AvCvoZpRUpD8FfapDeNDFVbzF1U
         jyOw==
X-Gm-Message-State: AB4q+uGFHmuqEHGNTLVRAjirmWe/mfM9agEqUBMJgW2VvWyxFgqb+kq9
	mEbtDipoiXVNXAxNCSYsH3EW02Ef5zWTGiPACQe96BqTTGp43ASdUVIRWdn1BQzS
X-Gm-Gg: AZFdTZeSBj31K2xWagU/VqzZbqTs/LfotOL08vAGc5MUpzoQTUlzIUqgC1MBCSWkoED
	ZBmM3ZFDesdpY4qXZeFUZ+Q3j+8wDb4E42Bw2LJ7EVWi2O+2dwg1QBUIwUQwBBYRR9tEMR9F3Nk
	cuGXyL/UG8vx1OBlswwaV6/nHT/TZq1Qyd4OoRFhQVzi7HL1gjEpVEx57Jr32HpF5zOdhN9UGYP
	l5PuH09bLf2ZHdpynuC2TRCiNtHkQ6T2zQFe8sCUtpKbNbSQtEUXKaNDXsESbS8PMCMs7yHJ82s
	qca6JCP9arD+Yn4NbndcBR0TPnhqsrXHYWgPXte6vcbou2/1tttQPe9//Xpbyx+KCtLmoHVrW8D
	FswW/9KZYiw/4B9+sWQe/mcWCEbSJmAfahvvaCM80hMF02x3UdmerUB2jswPrU+pgTiHV/wF5jy
	HWd4gozzGRZbCegTQnkJJoa3W0XaZCDBiDjfYnXdmSVd6eioo2GbQ+WtGLz8r6SO4qmABVQB0da
	Ucgdx3/pD4MeU9eEuBSFnX20YdeJe/cCH3jDGEhQao2jw0bcDofEeOUmqP3oS/flxbq5y5Yqb1e
	QtQK4PW/RdRLS+L8lF3aWeTduuVl8HDzvQ==
X-Received: by 2002:a05:6000:22c4:b0:49b:b93d:9631 with SMTP id ffacd0b85a97d-4d1ec81deecmr22877644f8f.48.1796644954538;
        Mon, 07 Dec 2026 04:02:34 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:33 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 20/30] arm: fix two arm64 warnings that break CONFIG_WERROR builds
Date: Mon,  7 Dec 2026 15:01:55 +0300
Message-ID: <20261207120205.1383217-21-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_120237_226026_EE5E2007 
X-CRM114-Status: GOOD (  16.28  )
X-Spam-Score: 0.1 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With CONFIG_WERROR=y an ARCH=arm64 randconfig build stops
   on two warnings that are real defects, not noise. unwind_backtrace() declares
    the stack pointer as a register variable and only reads it in the branch
   where no pt_regs are passed. When regs is non-NULL the variable is never initialized
    and clang says [...] 
 
 Content analysis details:   (0.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42d listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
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
X-Spamd-Result: default: False [-11.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW_WITH_FAILURES(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2001:8b0:10b:1:d65d:64ff:fe57:4e05:received,198.137.202.133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:barebox@lists.infradead.org,m:eagle.alexander923@gmail.com,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42d:received];
	RCVD_TLS_LAST(0.00)[];
	DKIM_MIXED(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	RCVD_COUNT_FIVE(0.00)[5];
	FORGED_SENDER_MAILLIST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FORGED_SENDER_FORWARDING(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 28F1B2020F0
X-Rspamd-Server: mx1
X-Stat-Signature: qc9dbdwt978uj1qa6goa9iyfoi7s4jnk

With CONFIG_WERROR=y an ARCH=arm64 randconfig build stops on two warnings
that are real defects, not noise.

unwind_backtrace() declares the stack pointer as a register variable and
only reads it in the branch where no pt_regs are passed. When regs is
non-NULL the variable is never initialized and clang says so:

  arch/arm/lib64/stacktrace.c:59:14: error: variable 'current_sp' is
      uninitialized when used here [-Werror,-Wuninitialized]

Reading the stack pointer is a single instruction with no dependency on
the branch, so capture it with an explicit asm and drop the register
variable. The value seen by the else branch is unchanged; the regs branch
simply does not use it any more.

hgs_gs05_set_efi_poll_intervall() ignores the return value of kstrtoull():

  arch/arm/boards/hgs-gs05/board.c:107:2: error: ignoring return value of
      function declared with 'warn_unused_result' attribute

A failed conversion leaves old_interval uninitialized and it is then
printed and returned. Return the unchanged value instead of propagating
garbage; the property is only used for the debug message and the value
handed back to the caller.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/boards/hgs-gs05/board.c | 3 ++-
 arch/arm/lib64/stacktrace.c      | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boards/hgs-gs05/board.c b/arch/arm/boards/hgs-gs05/board.c
index 40dbecae08..dbc8db170b 100644
--- a/arch/arm/boards/hgs-gs05/board.c
+++ b/arch/arm/boards/hgs-gs05/board.c
@@ -104,7 +104,8 @@ hgs_gs05_set_efi_poll_intervall(struct device *efid, u64 new_polling_interval)
 	u64 old_interval;
 
 	old_interval_str = dev_get_param(efid->parent, "polling_interval");
-	kstrtoull(old_interval_str, 10, &old_interval);
+	if (kstrtoull(old_interval_str, 10, &old_interval))
+		return new_polling_interval;
 
 	pr_debug("Update EFI UART-Rx poll interval: %llu ns -> %llu ns\n",
 		 old_interval, new_polling_interval);
diff --git a/arch/arm/lib64/stacktrace.c b/arch/arm/lib64/stacktrace.c
index 76aec734e1..1b1d8f52e8 100644
--- a/arch/arm/lib64/stacktrace.c
+++ b/arch/arm/lib64/stacktrace.c
@@ -49,7 +49,9 @@ static void dump_backtrace_entry(unsigned long where, unsigned long from)
 void unwind_backtrace(struct pt_regs *regs)
 {
         struct stackframe frame = {};
-	register unsigned long current_sp asm ("sp");
+	unsigned long current_sp;
+
+	asm ("mov %0, sp" : "=r" (current_sp));
 
 	if (regs) {
 		frame.fp = regs->regs[29];
-- 
2.54.0



