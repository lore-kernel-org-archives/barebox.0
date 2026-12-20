Delivery-date: Sun, 20 Dec 2026 20:33:55 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfL-00408N-2B
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:55 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2621520127E
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=XfuJiYRx;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TQILTOve;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795235; a=rsa-sha256;
	cv=none;
	b=RtM9Nq975T299ZpPS2eAt7Irqou0PKsIoNv3ErIx5rbUBDN0q0HSb773yHsAS5wRfs7PC5
	3DkDj12bQ3rTNsIJoSIkyalhGqnuFoM+HbLxpXQbHYCObXcaEq4gPaVLnrkqiRjZo5BApC
	o7d1A+2wKhhECS2rn2ep99mlEMEyhXymPYoBGNti46mpYuCVZ1wy3S2EWDXiV9J8hnsg0S
	XsioeGlnmjsYBJ8DFjMb6yTNTgAHK8VPIMTK1WPiHJggMH42hBcqOywfZR6mygAIxuu4hu
	T5yMgoLZpk90pOUgCk5Pt5ypAYBNwErPWbhNbSh16j/gY9aq5YpQ6r2j9je2hw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=XfuJiYRx;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TQILTOve;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795235;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=tqeYb/4kLycJ089NX5Q1TDMhP2jWu6GBY+CGOCrqLbg=;
	b=OJqkdm00ogbbUe3y8JWoZ0omWOx7OrwYqB0cfkwlVkTT/+6+npWKDLVeHyKC8CwExm2oF7
	y6spN7OgIZBt5hU2AYnrVhH/hZqNbi/BAF49Biakt135ODga8LsHZfw3GBsxvvSMn49Ypt
	LHyQNyXW/9PhTLZqLXuyNUp7bWmoRaA9N8zhoQBdHYa2Jkxm+8RhP9lxbqCF3eTGCbjgCO
	MAB9RHUCGQPnDSlh+5HLIvXtIi50LTa74q8+haip/e+igHnmU03/M7aG64ZFsROmjowDR3
	GnW5da2v7SphzOB/8QjXcF6vzWhfIpIrmYqICnioijMmr6a5cqpZsQ6sZmwBLQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tqeYb/4kLycJ089NX5Q1TDMhP2jWu6GBY+CGOCrqLbg=; b=XfuJiYRxr1Oths
	IQQCj5S8q479aY1Wz/+KNXlL0mpASTo+m6Qu5+uXk5i5pijD42kWFIddB+9Nkcg9ObtaDhjKPBl3j
	1QjO63Id43tHizeLT/EUfbFNzEc9nJK5kJ5WEY/5EimnizjsPDle3iRhWksObI46iU4qR4MlYvGWG
	r3D8KZx2CyG6EhcOQL8XJdygbF8/e/Ei6mrCf5jo5HEBZ/QSZmIM4wmPHJxNh4XLM2/SUqyLraNlY
	Htea526SAiyMVmiyFFz08sQQ4SCKWQIH9uMrSaXPmRYsWvAnvERQMV6yHoY/xAKJnzA3AoMKdfmc9
	80Af8NPuAfr1gXMa0XXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeV-00000006jM2-2lII;
	Sun, 20 Dec 2026 19:33:03 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeS-00000006jHk-23Xo
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:01 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1589576f8f.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795178; x=1798399978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqeYb/4kLycJ089NX5Q1TDMhP2jWu6GBY+CGOCrqLbg=;
        b=TQILTOve4l1XgCCU+YeQdZ9GQ4wxe8XI5U/baZU9+xOFJb/c8d85d5LJaaDBYP1akC
         Tk14G+qjnCMjVaRquChMHYu+QEuZCuVCoysWUmOzUaHRGS1p9Pm1RH26XX2NGtxzKCjU
         PKZzEoTWVpd8M+dOH3dbJMTediJ/OXmbbK4NUS9iTTkxfn3jn6cc3bZNTevLc3ZB1jz+
         caQhavQ74mr7ueHaQxIlaoSoCyjllmm+nB288NSiYszERMkmqFZhOiNTmroHKT8l5GG8
         6n0oY7lC2B2njMUUvaWfbj6PTIlLf5P1S597hMxI+YOFw7hnGB7/EhzvD4+iF/iL/795
         mhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795178; x=1798399978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqeYb/4kLycJ089NX5Q1TDMhP2jWu6GBY+CGOCrqLbg=;
        b=CE2TxUSuwOChg9ItiOHhvAD7JF8N1o/WtK/8l8Ppuh+1IadMk1+taKYtb5MTcMEZe+
         CGbtw0MbTiKgNz01Trh9ZbbbbQVcuG/oPvyjifsXff2JvqT1yvaxTSe8Zpelj6UYUQWk
         gS/jWtLy3quXl9U2hqp5zXMzS1rVT9rzGjub79iaqUGZ/hfBHkoxPzNgWx0bCzYk/yl4
         0Yj+ud01SR4qIXIGBaMHbSnR5lhICayRppRCJb3GdBctHF6zFM8k8h1oc8rPNjx0rC6a
         H0GW8BALrFB7rfY3g/Hbg839wxFCATy0tSqGlPrmMXkOfnl7jflnY0DySaHLEhrxok7A
         d7eA==
X-Gm-Message-State: AB4q+uEv+FDD6ZF9EmGJrn9Iq32BoN2zhkcTklRTy1vFUpoyMiiUHTk/
	mEoNUIwUXff9jY7Ieo75cocwywzE38fogZ4iPW9Y6Q6A54pzekviZlDs4p+L34A8
X-Gm-Gg: AZFdTZdav7YJBSzAV2vjqjbpKh4C3CXyREzq3GiijYwMAWW0kkdvzQMYJ82t5QBtpZu
	re7vUg7H2AYh1vr9GmzqqqKErImPqS+i2dtuDt/A3sTui5yrzdT+gefcFAKU9e9+5j1meUU8oDt
	xSSrT7bbkDy0wM6usTLoGd6rF2kIdDdKbGv+jbspZDzCGg+SfXhhfKngxbwBgKm7v7xoFgLTJel
	2XwclFN7MejUrxAPMKqJvwDr5Sh77UGGQNZMKhVeYvgqwWKZtaMDic5AFLoEXF2XRYVRseelbYl
	2fflXNsu9GFB5mENyLgKX6aY4AbxYdvdA4fMXGY3DkTWxvuNrf5qUJbcAymDc+wK3j5/VYG/NQl
	BWiQODw6rfvmUFFvOB6G87i6YAI2mOgLO2AZl9URwNyRyMwOnAKe5M77tzO2cmvDlP1tMiTCWZJ
	O71OOF9qCZWdcgom2nrrQXdv3TjtftpOsad/ZFiGJmzCxdQSltHi/oshGp8D5qGRV1UaryfzCXU
	JPkxC+ARaFKg/CG3Xk3oGXhXFMLuJnoo5DeX/JG7hDnh2P2HVs5ex9uW5jMlEPekDwJrVAcnPQQ
	dMHn0WUyWRCiT7xLNZziRNSAGU9EncHiBngdIm5Cvyr7ZsDYC3kwHfgivgLEdk65zY2cVZ7bc1G
	U9T5SYLloPg/23pRaEucjAErun8WvCT8HtQ==
X-Received: by 2002:a05:6000:2f81:b0:4ed:26c0:d5c2 with SMTP id ffacd0b85a97d-4eee300f96bmr8895422f8f.12.1797795178545;
        Sun, 20 Dec 2026 11:32:58 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:57 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 06/12] RISC-V: lib: use tabs for struct member and local variable indentation
Date: Sun, 20 Dec 2026 22:32:36 +0300
Message-ID: <20261220193242.4121126-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113300_549051_A91024B3 
X-CRM114-Status: GOOD (  10.92  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Two recent commits introduced leading spaces where barebox
    indents with tabs, which checkpatch reports as "code indent should use tabs
    where possible": - 6119a5b54e ("bootm: add global.bootm.efi toggle") in bootm.c
    - 7c17bae200 ("RISC-V: stacktrace: declare stack pointer register variable
    at file scope") in stacktrace.c 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:433 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 2621520127E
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::433:received];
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
X-Stat-Signature: bd5p8xd8s963woymegdr8pwwgi7cr9zb

Two recent commits introduced leading spaces where barebox indents with
tabs, which checkpatch reports as "code indent should use tabs where
possible":

  - 6119a5b54e ("bootm: add global.bootm.efi toggle") in bootm.c
  - 7c17bae200 ("RISC-V: stacktrace: declare stack pointer register
    variable at file scope") in stacktrace.c

Replace the spaces with tabs. No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/lib/bootm.c      | 6 +++---
 arch/riscv/lib/stacktrace.c | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/lib/bootm.c b/arch/riscv/lib/bootm.c
index 2a47579b41..21ba9ac51a 100644
--- a/arch/riscv/lib/bootm.c
+++ b/arch/riscv/lib/bootm.c
@@ -38,9 +38,9 @@ static struct image_handler riscv_linux_handler = {
 };
 
 static struct image_handler riscv_barebox_handler = {
-        .name = "RISC-V barebox image",
-        .bootm = do_bootm_linux,
-        .filetype = filetype_riscv_barebox_image,
+	.name = "RISC-V barebox image",
+	.bootm = do_bootm_linux,
+	.filetype = filetype_riscv_barebox_image,
 };
 
 static int riscv_register_image_handler(void)
diff --git a/arch/riscv/lib/stacktrace.c b/arch/riscv/lib/stacktrace.c
index cce511301d..f389416664 100644
--- a/arch/riscv/lib/stacktrace.c
+++ b/arch/riscv/lib/stacktrace.c
@@ -50,7 +50,7 @@ register unsigned long current_sp asm ("sp");
 
 void unwind_backtrace(const struct pt_regs *regs)
 {
-        struct stackframe frame = {};
+	struct stackframe frame = {};
 	unsigned long sp = 0;
 
 	if (regs) {
-- 
2.56.1



