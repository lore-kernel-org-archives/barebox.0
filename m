Delivery-date: Wed, 16 Dec 2026 10:49:38 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdldi-002WDS-23
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:49:38 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 14662201898
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:49:38 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=W9Bp4hFP;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=laj01Mrj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797414578;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=OVow4WYYkg6V709yAx5rFlEDCzbArL5jYMywpkqiEaw=;
	b=EbYMOLmSQcSbuJOuwpfBN/26gLsqlwQRosXjANce1k2dD1dr5/4XhchoVqESZS3ChUi0ey
	O0ws8lpHWh8ZVVAPIbl4itOHhzlTr/QVWnI23jzD4gGAs9cdgp/ElF5xz1tg0fvRpIzBsQ
	RLP4A6oUvaeSzOY7inqLx32B8/oIPexldEIfN2wjAuKJSJRHaN+6AMlaBPBwzThAEPF/ES
	+brgCu8wZFq5ebIAJRXtZ3q9wtuGXM5moHI9r/WKcXKgYXoc/0JP4FohMVfO5B7q8iA/dG
	AE8OSFXWHqk0FnRtEHaPNpCmr+8wViqs8N8kCLExw06Nmll8Ysi4zc8+muFaLw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=W9Bp4hFP;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=laj01Mrj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797414578; a=rsa-sha256;
	cv=none;
	b=CGl+VJKuhzKcN+K/DcwPiFj17IXza9nNnDZdf8GYocVnFGyf8TOAoKhCnI58LOurF5DrI5
	uhDsHMgfhJl3PsdiwiUTKtP3hdCaFGnMuhFii5jJn/Pn5Jze0TztCL9JzZ6vPqDlVZ+z0w
	CFhq8PsAJNqaUnN8LpBjnlKQemk4xmRtzH+8IJ5u2eNNtdleB/EaNwqnSm0UYUQgohOmX2
	yEW0dXhv64VinqshM7c/+kXddbFF4LGO3wUW1M/RI8IbtZa9ip7GSat1g+UxtCBd58DBru
	jUzjXjMkqCRRLbC8vvCPstTeEurxp4C9y3fwys9o7LY4Yf/OgK6N4gnVgbkX1g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OVow4WYYkg6V709yAx5rFlEDCzbArL5jYMywpkqiEaw=; b=W9Bp4hFPNGXkOC
	LeDuIy3FRCktwAiBfoo5g4ar2/nNuGYjYnILIecac5X0DR2GeDD8d7XuGgtrsp4vSyn/2xWS8MDfp
	YK3tCetkdEsmT4bNhcpCcyDlWXsuI9ydOFLCQHhOduCTPUz0C8jg+wtl+T1p9szPqRhKz6SrzN7AW
	vAAbKv4FNk5nS4bzVae0NhotupfQoOq2S9i9ag4VyIZf774Q3ErO2Yj2edXhy+ZHcglilZRGjaLMi
	yioqVdaB9HWsrm9Ko8FvIW+iDb6e9PY+MpBnrIWbXYHVQzfia/Md5ILbQ4S3N3LLNq+YW7BnGJH++
	CxSO+8IIrQ4DlGCjKu3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbW-0000000Cz7j-2Fg3;
	Wed, 16 Dec 2026 08:43:18 +0000
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbU-0000000Cz54-31KV
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:43:17 +0000
Received: by mail-lj1-x231.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso18270541fa.1
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410594; x=1798015394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVow4WYYkg6V709yAx5rFlEDCzbArL5jYMywpkqiEaw=;
        b=laj01MrjoT11tfmJKlSYIqKXB47MrzyCf6ISyVO2Zlj7lzlSUL3U7QT3UPakxqT85b
         GNRkTu0IBXUIfy/1kPD/OHFP0emBQD2/KOZUTNrsn1Slh/e3wp8853jXPlpVj9KQq9HQ
         SGKgIUBeg5tLVH4SQUfePJoJYVY0OyYIqyj3JSyseJhDxqHbhn2C562rXXr3mOuwdtIG
         7j61HrKF7WwLa/JJ0MZvUnZvSNmcHYZVXsi53gCzvTgTc1RTELfNn6I9aNii7mGmOHpv
         KCCgJf4X6bU2kFcu1uCx9BUSRlk2CVXtI6j0jnU2CsJe1XOZiDFUunV5jJbK1X0EiU/I
         xYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410594; x=1798015394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVow4WYYkg6V709yAx5rFlEDCzbArL5jYMywpkqiEaw=;
        b=fiLOsRsEeblOxr2UdNKpAIwkrzJBB5i6gdQDt3MYIqwDOfcX0jU7wdRBdUz1vkm3rh
         8N5TmEETaudeO3jd2TjnEzjXyq0ofuk12bvoHWZgKAWBywoTO/IbNCdV5+ZR10r3Q4pl
         dGZqtEfid64ERvEz+85wvBhO9HJV9U98X7t7RfLi3USeBRzKaTJFKihR5nfszWaDVdsC
         1M8b6tMP9gN+RDXdb3YEtU459wlKf7ji/e8ZIoCyXkODyd084wXVEIZCiCuj3V8JimUg
         adtD66DupChh3Hzw/Dv+NHVBlh6E0u97ek1FxpdXjp0vByJPYYLmKb0gWJvXcacft1U9
         K7dw==
X-Gm-Message-State: AB4q+uGSAWMwtwPyPkSuEmDXinguhiTA6jYNJ06LbeCNcq6Fl7nWW8qb
	1EKJ993fMTJfp9mvMn2Oek3yEJEKOWXdI1zPPhXHSxypNz23bqEoOblaac+fm1VX
X-Gm-Gg: AZFdTZd2IFWboeGYaEI/zXcx7fovIp1UJrFIB6HjQpPqUlAWU6ngHtua2fs2Xq8pHuW
	C3N0787Mo/gUzom6AL86V1PfvxsS7aF1hiSg3tm0qbFK/y/JUrsWxm/2QY+9VugB8vp7NhX1Q9v
	lFIMHULSVNeSqi6T2F27BinUsOMiuN3j4v9w3LapvCAmaoOY9rUoEbYQiZsGCQU4fLtJY9S7NNi
	fuDUoFIwoNfVvIBZW4qLvPfXre6MswPw43bUiZXxFTi4giQm7Yb00wGkNd8nUVxVk6sGHJPKJ1S
	8iye2ZuyHNvueADNAc035ovxbHSfdSP7vsf1O7DyP5dP+PbUh3VODYgYqHpNouygABXPaIak3bF
	uHMWR0cag59d6bUvxY+od4eoTSLFh2dbJNujYFkgSfJ9KsrmwmyXgIRgYX17ogqNxjQHcnPnuGM
	Mz2YeTreP+fldBWV1Jg1pifhJmr7B0OBMVFgC+eRg+7xeHroAUjt2iI0GCwoxAv5vSTyFiWxaXg
	JqZ8idQ28DrEDc68FhiPV2DOgM28iDVe2gUtXKbFYdiLwvlZaJ5kSr7FN28FCwpvAiHdvVIeMpP
	zA1qpLwdV5ksJcLZfgg5RfPo0fLBO98Q9Ja3kCG0lbCSo53xN3o+FXZocLbsCDSfzQ8yDGY3Nur
	PZnk544jA+Q2gE+U=
X-Received: by 2002:a05:651c:154a:b0:3af:ef91:e006 with SMTP id 38308e7fff4ca-3b9c920f68amr5533501fa.15.1797410594464;
        Wed, 16 Dec 2026 00:43:14 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de894da8sm4608811fa.21.2026.12.16.00.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:13 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/4] kbuild: build the dts directory from one place
Date: Wed, 16 Dec 2026 11:43:01 +0300
Message-ID: <20261216084301.3677911-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004316_808238_AF15363E 
X-CRM114-Status: GOOD (  12.67  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Every architecture that has a dts directory adds it from its
    own Kbuild file with the same line, except openrisc, which gated it on CONFIG_BUILTIN_DTB
    and so skipped the directory whenever a board had [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
                             [2a00:1450:4864:20:0:0:0:231 listed in]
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
X-Rspamd-Queue-Id: 14662201898
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::231:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: m6xgy4uojcjrj8b77axzhu95fxfrfnrf

Every architecture that has a dts directory adds it from its own Kbuild
file with the same line, except openrisc, which gated it on
CONFIG_BUILTIN_DTB and so skipped the directory whenever a board had a
device tree but no builtin blob. powerpc has no dts directory at all and
relies on that fact.

The top level already knows the directory: dtstree is derived from the
existence of arch/$(SRCARCH)/dts in the main Makefile. Add it there,
gated on CONFIG_OFTREE, and drop the six per-architecture lines, so the
condition is written once and a new architecture does not have to repeat
it. powerpc is unaffected because dtstree stays empty there.

The only difference is the position of the dts built-in.a in the link,
which shifts the .rodata tail by a few bytes of padding. The generated
device trees are byte-identical.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 Kbuild               | 1 +
 arch/arm/Kbuild      | 1 -
 arch/mips/Kbuild     | 1 -
 arch/openrisc/Kbuild | 1 -
 arch/riscv/Kbuild    | 1 -
 arch/sandbox/Kbuild  | 1 -
 arch/x86/Kbuild      | 1 -
 7 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/Kbuild b/Kbuild
index be6b1c0dd8..4061413280 100644
--- a/Kbuild
+++ b/Kbuild
@@ -36,6 +36,7 @@ obj-y					+= fs/
 obj-y					+= firmware/
 
 obj-y					+= arch/$(SRCARCH)/
+obj-$(CONFIG_OFTREE)			+= $(dtstree)/
 obj-y					+= $(ARCH_CORE)
 obj-$(CONFIG_RUST)			+= rust/
 obj-$(CONFIG_EFI_BUILD)			+= efi/
diff --git a/arch/arm/Kbuild b/arch/arm/Kbuild
index 46ac4ec2c1..cc87f668df 100644
--- a/arch/arm/Kbuild
+++ b/arch/arm/Kbuild
@@ -7,4 +7,3 @@ obj-y += lib/
 obj-$(CONFIG_CPU_32) += lib32/
 obj-$(CONFIG_CPU_64) += lib64/
 
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/mips/Kbuild b/arch/mips/Kbuild
index bf768c0c9f..bf9f8124f6 100644
--- a/arch/mips/Kbuild
+++ b/arch/mips/Kbuild
@@ -3,4 +3,3 @@
 obj-y += lib/
 obj-y += boot/
 obj-y += boards/
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/openrisc/Kbuild b/arch/openrisc/Kbuild
index 6b871b293e..13dea6b7bb 100644
--- a/arch/openrisc/Kbuild
+++ b/arch/openrisc/Kbuild
@@ -2,4 +2,3 @@
 
 obj-y += lib/
 obj-y += cpu/
-obj-$(CONFIG_BUILTIN_DTB) += dts/
diff --git a/arch/riscv/Kbuild b/arch/riscv/Kbuild
index 3b28b57929..d06a9aa249 100644
--- a/arch/riscv/Kbuild
+++ b/arch/riscv/Kbuild
@@ -5,4 +5,3 @@ obj-y += cpu/
 obj-y += lib/
 obj-y += boot/
 
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/sandbox/Kbuild b/arch/sandbox/Kbuild
index 46dad92190..615f5faac8 100644
--- a/arch/sandbox/Kbuild
+++ b/arch/sandbox/Kbuild
@@ -3,4 +3,3 @@
 obj-y += board/
 obj-y += os/
 obj-y += lib/
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/x86/Kbuild b/arch/x86/Kbuild
index 28744c7dc5..46b95040e5 100644
--- a/arch/x86/Kbuild
+++ b/arch/x86/Kbuild
@@ -2,4 +2,3 @@
 
 obj-y += lib/
 
-obj-$(CONFIG_OFTREE) += dts/
-- 
2.56.1



