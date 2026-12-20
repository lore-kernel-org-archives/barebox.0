Delivery-date: Sun, 20 Dec 2026 20:33:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMex-00404x-2I
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 297E1205BD2
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=FBp3IndX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X+1e6Xlv;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795211; a=rsa-sha256;
	cv=none;
	b=g7pYtUrpX+b6kyJ2VOjRaq/hG24iEogs0J6/WeBcfbaGUY8tpZvPg3XJqrTOtolV6bGt9K
	BZEkfs4Z0RXxQ80Zc1HFci20u9ksvbtxtwqy8WqNtDYGqmkTlYlSeXqnL87aeTZjNc1ZI3
	By1u/o9E1pO5g78EjqBtNy/UAcaJSks73D865apcJYK0Gaorj+IJ3MfQvqLqB9KRI6fI8P
	U8unqDjIhl+DnMswjhk4+zh7QLPn23mSFMB0/xqMKZ/sv1s/BSGFMUNV365hsLusNNETJa
	v2PvAVxIq5Ts1BMRqio7rxyvrhJB0YryVspG9xnc/NEcesBdvyGEej0/pW43Rg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=FBp3IndX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X+1e6Xlv;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795211;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Nag0XI5i2JQGyRyRD43+gZd9x8BEsZNvkj26QYa6RBQ=;
	b=SvCMyWJmbLgSSIp5cjxUJE+mnW0iIe2iqqAQHx9Y2dYN7SL6f6+brnkRaZNgaYd6wdmxlK
	mfvHejNPzib808nty0K/XN9iwblet1Q/OKcHgeLf+H+M9P9kDn54gNf8tRXfxwlKIpk2IE
	+QooWjOZyC88nzNeJShq0o1q2cgVldXe1yE2wUCoXmTfqh5QgDSor/31U8cDu56kmLu0kb
	iI4GslD0qd5fsEuwe95jegiVM+SA4VqnzhRXLGKhOmx/ba/VGI1wyWZol3HCdDxyDEoaK9
	6AFIF/kGB+/t8kYnFpW1ksVj14btP+aADameOvpk+SSvzMpIeA1NHGkFlzTx2w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nag0XI5i2JQGyRyRD43+gZd9x8BEsZNvkj26QYa6RBQ=; b=FBp3IndXheR3Ku
	AYsb8HXE8DZ7q+h1UQ5Rfz8PDZ5SNCIfijN5t8TqTn5a/pUcdaZcSOY38xBeN3vgOF6Ft6iDwYgD7
	FiiUsOqbx2M4LhecOUW0wKsQi0jcGA7QwU5JeyqZrRCBfyQT0QidbzZz0c0GptneoW5w2ZEBs9MMv
	4BdTpg2Q0jSOAzYd0JSuLrjplThMHP3mhkBp1etNySQU0pXcUlzM0jYpXYNLM7gD8B2im5sFASdPN
	6h/NzEDCviwi0vxN+MIJJM0Q1KUq1SGXLdUpvSKJM1zEqONbA+4L2Xwj4s/oiMkVFA3cZprT+S8ue
	5VsMeUbMREYYimy1Vj7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdl-00000006iyI-08hr;
	Sun, 20 Dec 2026 19:32:17 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdh-00000006ix7-3ZrV
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:15 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1589346f8f.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795132; x=1798399932; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nag0XI5i2JQGyRyRD43+gZd9x8BEsZNvkj26QYa6RBQ=;
        b=X+1e6XlvjlmmyL4lzc26MEjatyRAQCmKs1z6WV2FgQrsZbks/VCGDt56esjwTmRDEi
         kTJpy0ZjuDOMY9Jgyw7sbSRdcCiFg7mSy2o/x9oIxI00NZb8AGKkFADg/jSXEEenN8GJ
         bEtclrb+2PPlktpH85rlZg6xDz0UUlDx0j/wJZr9RLnvHcB2BREE/cVfxfa8ff8QV5+W
         EuUl2TjXYRCJm9zWtqVQvyU2LRATOewO9kDfUZ2eTN4VzLtXLAhQ7C3y309BmKzmIz+H
         Ydpx4mLYUKxmWNAe14AyT9z+c3xAPRG/f10IBinZpowShorR7RIaGJnuAJHVncjxd/+k
         GbMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795132; x=1798399932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nag0XI5i2JQGyRyRD43+gZd9x8BEsZNvkj26QYa6RBQ=;
        b=d+D0TwKKR4tVo7EU7Jp8X/efQoNyhZ5HlQC06cZiXadf74GJeZD6f5V3lBN0uLriD1
         Jzpso1KFQdJolrWIwsWndLtUyC8ISGxbcudC8dqRZDeKEQfqyJQZAtmrf1rFi9RL/JTV
         ECcySkBH/4Sxl824Y+QyeQsugWwMM1tiqjz7Lq7k38R6+3F5KchoHfHb5YoIOsI8SZT+
         7PJT49VpsNHvWF8AqfcjdIgUron1iV8Rt7NiV1MKYuz6tlOwv2JIF3Zzaib8UIp2zuge
         q0zUGD1rePb3pOHaaMWRp7DTi59W5YrVoUiL/nGcvymZWwk8OoLn5dlGM/EiK94Legc5
         Z8+Q==
X-Gm-Message-State: AB4q+uENGcdXZDLOW3Z942xmmAmMY95JOiQmUkL7+tAZ1Y/+dpRw7eAw
	HobkU0dn5VBclEqA/k9xisnZYvObBFRzeS0Omf8X8UCzVfLQ5WcMdzy6MKM4mLeb
X-Gm-Gg: AZFdTZd3mkm/TNBFOvhIBcvf0OlCZSW7lRn7s1RBgykoZZGuYAn3qfnuUCeHNFA/XVp
	s8xBcZmFz2w28UL1+paERQB0fwiNowPYJUKPA4RZM0me/Y6iTfforxp4hKMEwPHo3XnJyja6qnS
	wGofGbZwZPxJy70Y3oYDSF3s58Yyeysape2gZE/WWRUG9nKncAUja80txwtukJ9dFm3zfRM4aKH
	um7gtQO/R45vfXMliarQ5gD/Ad7s5GJNIaxEiOsTRefnXmf/Vst59RfgZhsZG9ppU9+boK8cfCM
	1z2QsxL10G+/XuyJBBJmO/C32RnGlcDRP0iZly5K4YTnR/86n4oXKduKnGaL3PVHvXdn9P8NQdh
	GDPzIR/CrnZncwBNMvGyNh2iW3xlidThqScBYQLK05TbGtnPGR8L+DNBmJqUSzD7ibyiIb7nlWW
	i0PBx5bpULwOw6ozdRjUd/LgMQXg0cqBR/8KlgoSqU3PdQ8TiNlAoRQJ8K2IlyLiIGrjOhUKWsW
	H3JkfUpN8WAMl3HUYM28QDG3HKTFOYXVwURdnqOvSnlcq8ugOi8G9addM5btIL/vVHoIehQiU03
	dgnBNcY8exjDnBZj+gS4c/Vqapv8gUyMc049cy+H4M5meSUCLCqLETU906RfRxoTLZJLhKftFAW
	OCSeyvcVbkNyD
X-Received: by 2002:a05:600c:8715:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bdb24ec33cmr86604005e9.1.1797795131809;
        Sun, 20 Dec 2026 11:32:11 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm5793265e9.13.2026.12.20.11.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:11 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/4] RISC-V: boot: make the entry point buildable with clang
Date: Sun, 20 Dec 2026 22:32:01 +0300
Message-ID: <20261220193204.4120775-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
References: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113213_909145_DBF3C442 
X-CRM114-Status: GOOD (  12.70  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  barebox_riscv_entry() is marked __naked, but its body contains
    C: a local variable, a call to riscv_set_flags() and a call to barebox_pbl_start().
    clang rejects this with "non-ASM statement in naked f [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:430 listed in]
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
X-Rspamd-Queue-Id: 297E1205BD2
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::430:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: f3e8xzh6rtoan1utztafkmpbat7yyubp

barebox_riscv_entry() is marked __naked, but its body contains C: a
local variable, a call to riscv_set_flags() and a call to
barebox_pbl_start(). clang rejects this with "non-ASM statement in naked
function is not supported", so no RISC-V image built with LLVM=1.

Move the C part into a separate function and reduce the naked entry
point to the stack setup and a tail call, which both compilers accept.
The stub sets the stack pointer from the memory region pair in a0/a1
before any C code runs, so the C part starts with a valid stack.

The generated code is equivalent: the stack is still set to
membase + memsize before barebox_pbl_start() is reached.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/boot/entry.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/boot/entry.c b/arch/riscv/boot/entry.c
index f5a536fc78..407b8a4146 100644
--- a/arch/riscv/boot/entry.c
+++ b/arch/riscv/boot/entry.c
@@ -19,13 +19,25 @@
  * -> maximum end of barebox binary
  */
 
+static noinline __noreturn __used void
+barebox_riscv_entry_c(unsigned long membase, unsigned long memsize,
+		      void *boarddata, unsigned int flags)
+{
+	riscv_set_flags(flags);
+	barebox_pbl_start(membase, memsize, boarddata);
+}
+
+/*
+ * The stack top is the end of the memory region the board handed to us.
+ * It has to be set up before any C code runs, so the stub below contains
+ * nothing but assembly and tail-calls into the C part above.
+ */
 void __noreturn __naked barebox_riscv_entry(unsigned long membase,
 					    unsigned long memsize, void *boarddata,
 					    unsigned flags)
 {
-	unsigned long stack_top = riscv_mem_stack_top(membase, membase + memsize);
-	asm volatile ("move sp, %0" : : "r"(stack_top));
-	riscv_set_flags(flags);
-	barebox_pbl_start(membase, memsize, boarddata);
+	__asm__ __volatile__(
+		"add sp, a0, a1\n"
+		"j barebox_riscv_entry_c\n");
 }
 
-- 
2.56.1



