Delivery-date: Fri, 18 Dec 2026 14:25:18 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXxW-003FX0-0p
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:25:18 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B7ABD205BCF
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:25:17 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Wk8vaSz1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PvHuOwRw;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600318; a=rsa-sha256;
	cv=none;
	b=VNCOcMT7zH8zZvIkxXSeNPA9jEvyPXzesjvGGHK6W5NM5S0ywppJEKvJ05sXPsLj7t533e
	IhYAFip2ipZeqAHnWo8EOrTdtH8kjaDnQh95TziXx/QRdooOwxGk0p5kC/Wo9TRI/69XFI
	BrmBcGBQL5ucUrdMitRWppHvNv1bRL2FP2JrbrsGcqjbiJIm5pAz+PK0p++U9wG1dwtfcr
	nEWndO9FbtMdu8JUrulzbc8isjLpLUKmw17LQqZouHLveTrushjUvrrVqF+ZIknuvpGMSf
	9dmEo4oqRTIt+t0QDypGsEOg4sPcQYc0nj4obHkzYXRVbEeRFIOiJz+cVlJN4A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Wk8vaSz1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PvHuOwRw;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600318;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=c65nAxK45DBpuZRZ527/WnDXjbGpkqTC2CZr1Yz0RoQ=;
	b=F7Za0NrwzA9LB87W4tPX3UnIM+FkRdbWlzIWxF5lOvXsXAgrPrdguNLYfA+G2Y/rRyHRts
	/nSpfEajZn6haurgIvz6q2KY9mSyiRIkrmEj3HH2yvOs/HZO033FLPCUW2UGQrWm1/giXb
	Py2jJnkl9wEGeToBoJfBUGNa5Sce310JOwuaCJG5hvOx+5o5e3u6p8G0xNnsGVALx8r2Lq
	hXyZWS14Hx8hBMAiFaqHAE/M4atSK5jJ4xS1erIOa6pgWYWKoILW48pOUMlvjGGDB6HYIf
	mrg1ttKmDCd9LQUjAxwOSZ2RuRp/gigyfIS1gr9d1dLRkpht92pH11t2vWoHow==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c65nAxK45DBpuZRZ527/WnDXjbGpkqTC2CZr1Yz0RoQ=; b=Wk8vaSz1WgOS6f
	756y7WoZfoBv/bPLS8EKIMOQn5O4ONfpShK9U2og9z82FSFMOq7YvYTdHel2OLkpqEq/NIrRWJtog
	2Oe9R5Xd9aqki5Ilf4wx0r1Qg1h1/keFvjzZfSP6jImkIaURsmNV0+Z6qgTqiAQVDCf9of969rfy7
	jeHXCVGEFi8XU1/CMXyMsERWvIdxEJVL5QMcGj/EvuckxsEaxSQ/eE8xQEuz9D7ltjK/ZKYXsrbH+
	vVTZut6G41bXiRp5cBuAr9LGSyIJL9Fv9RT9sMjkgjuhegbwh1DNey6x9UY9GXpwDblgKfd20EGNE
	KWu/Z0VWvDbXgW2RXloQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwb-00000002ZvL-1Lhe;
	Fri, 18 Dec 2026 13:24:21 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwY-00000002Zql-2jEc
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:19 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso960652f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600257; x=1798205057; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c65nAxK45DBpuZRZ527/WnDXjbGpkqTC2CZr1Yz0RoQ=;
        b=PvHuOwRw8c4At1cg0Q4xifJzFCqXAdOSPA64J8fzVRWzYMZF/ttclF/Rt+Na2YBCXZ
         j7ZXa/yrgQo0xTOCjKhmAjVeVWawiAyPJqmysf6WUlbpIC3SuDkP22OcwaBtybr0N4tn
         w09YMiEQIH30QKHM1TlfDiPXvS3eQKtY2vvMOZ96HnbntXfXR15fZFVga+QvpskyeUDK
         RIBO/qAJ7/fqfjhLNq6yz1ffnzb3H5d3AH1Vd+g3kQtDrSAVoIVZgWCuEvpkBsAToYdZ
         mAoKO8I65DD3fE+TzJC0T8Z+oLJ+5uYzH2FHMQ12B6l+6XkAzqFqh91NF561NAXioYqE
         QbiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600257; x=1798205057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c65nAxK45DBpuZRZ527/WnDXjbGpkqTC2CZr1Yz0RoQ=;
        b=ggSbJD0Wn4uZDvJ2s8aKudPr1mg5YoEzry0rKQ+1qZhM6wdTf/T7Dj2TV7iBqPpKuc
         6E6j3wBVQsuIAQGziBxVlBnDdIy19FVO9TSEBu4KTvBiV4Zf+2SK+mTUHVpCzvLAe3m4
         Ktbumc5XjhCmGz00OvSpVztylqVlUKxFGFstevTuo+TPY+b0n9eYJSONu91NECNpShAH
         9RGpm3xJezNLocioOm5iU3sM2lDDcsMw310zn595UMq1LWwN0ulrydqqJHwiPAbHESFw
         zrju3OrpqjJEEqic29aCcV14U+T5Sxjz2sd2ZCFZTt4RZ3pOoPIZs59kESGkdOVNnLQ4
         9c9A==
X-Gm-Message-State: AB4q+uEIsnh6iEuJPvz6SXBGwol3TLETL6nf+2ymxM3d3/gS29BIUJ19
	BXKb88P4wiZa/MSQ4BQYqQYdQ5mQU1BjuNfpv4DspNG/ynQ5hMlXua5R2WN36YoP
X-Gm-Gg: AZFdTZes0niDEzzUKer3+Qwqr/HhZTmUlZCjCJH5JmP7SttGGm01stxgfwVRcQ9evcb
	yzfF0VoX590DKdVujlbwVTk/mxcIsV7iYushZmzjLgMDvI2oBcGCPfhCy6UCSsiXr+Z+5QEVRth
	VZD9hFk4O4EynMfZVYZF9zXcv8t5XMf4WM8XiOlNx9Weq4l01wuZwD20gCBa0820Aw5T0AEgIjd
	yGQSNc4HP0NIlnBybPgL+XIODNTYBxntD9kexqSbrTnY0wmZgQDOHfqJIHS867w+BXfxJPu1air
	eHc2UcByJdlOr3NwFQRNFLDPVX5LO2iclYWLs8Ymqq9uEhzQlefg2rnQkLhiX+NQI+Lc3c/HuIj
	WCs/H0zWnG+y0Wzc4wJmasm8o1GcF/nzK7xamqhOY55EbN96N0uN2hmmkR0hGmDF1WT44czp/2E
	CJkpfFOgKw7QNBTR4wY2mq469eNKg3MHLWb7wB/CDJcICq5ThgpTN67iimBIYfEp10cw5JOn9Tz
	zqBiakLOIQtI7p7g4nfkZSRfuqJlyh5DxdtDIKGNyDd4ybZnA0B96AdZ8Pywbmzo+D7F17z45it
	DJpVB0T0RlobewScXVYo6Fv858YJbvFS72XPeVgfBgnjMSDXrDItrzkDQnbelOWkQKY8FhwtYxe
	ZpV+1Rb4+W2Ce0sU=
X-Received: by 2002:a5d:6f0b:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4ed710a2cfbmr3748723f8f.27.1797600256545;
        Fri, 18 Dec 2026 05:24:16 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:15 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/6] lib: add software multiply and divide helpers
Date: Fri, 18 Dec 2026 16:24:05 +0300
Message-ID: <20261218132407.1828293-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
References: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052418_718335_9F339499 
X-CRM114-Status: GOOD (  17.40  )
X-Spam-Score: 2.5 (++)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Add portable implementations of __mulsi3(), __divsi3(), __modsi3(),
    __udivsi3() and __umodsi3() behind the GENERIC_LIB_* symbols, following the
    layout of the Linux kernel: one file for the multiply, a [...] 
 
 Content analysis details:   (2.5 points, 5.0 required)
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42d listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Rspamd-Queue-Id: B7ABD205BCF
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	R_SPF_ALLOW(0.00)[+mx:c];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 1sne9yqn1ef97x5aytbzgbir1yun9cme

Add portable implementations of __mulsi3(), __divsi3(), __modsi3(),
__udivsi3() and __umodsi3() behind the GENERIC_LIB_* symbols, following
the layout of the Linux kernel: one file for the multiply, and one for
the four divide and modulo entry points that share the same core.

There is no user yet, but the code is architecture independent and this
is where the rest of the compiler helpers already live, so a target that
needs it can select the symbol instead of carrying a private copy.

The matching prototypes go to include/lib/libgcc.h.

Ported from Linux commit 87e387acd8eb ("openrisc: Add gcc machine
instruction flag configuration")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/lib/libgcc.h | 10 +++++
 lib/Kconfig          | 15 +++++++
 lib/Makefile         |  9 +++++
 lib/divmod.c         | 94 ++++++++++++++++++++++++++++++++++++++++++++
 lib/mulsi3.c         | 24 +++++++++++
 5 files changed, 152 insertions(+)
 create mode 100644 lib/divmod.c
 create mode 100644 lib/mulsi3.c

diff --git a/include/lib/libgcc.h b/include/lib/libgcc.h
index f7b9be61f6..563c46ba9b 100644
--- a/include/lib/libgcc.h
+++ b/include/lib/libgcc.h
@@ -45,4 +45,14 @@ long long __ashldi3(long long u, word_type b);
 long long __ashrdi3(long long u, word_type b);
 long long __muldi3(long long u, long long v);
 
+/*
+ * Software 32-bit multiply, divide and modulo, for cores that lack the
+ * respective instruction.
+ */
+s32 notrace __mulsi3(s32 a, s32 b);
+s32 notrace __divsi3(s32 a, s32 b);
+u32 notrace __udivsi3(u32 a, u32 b);
+s32 notrace __modsi3(s32 a, s32 b);
+u32 notrace __umodsi3(u32 a, u32 b);
+
 #endif /* __ASM_LIBGCC_H */
diff --git a/lib/Kconfig b/lib/Kconfig
index d0ba742c92..02cb6f97e5 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -239,6 +239,21 @@ config GENERIC_LIB_LSHRDI3
 config GENERIC_LIB_MULDI3
 	bool
 
+config GENERIC_LIB_MULSI3
+	bool
+
+config GENERIC_LIB_DIVSI3
+	bool
+
+config GENERIC_LIB_MODSI3
+	bool
+
+config GENERIC_LIB_UDIVSI3
+	bool
+
+config GENERIC_LIB_UMODSI3
+	bool
+
 config NLS
 	bool "Native language support"
 
diff --git a/lib/Makefile b/lib/Makefile
index aef9add482..6f1d0d7870 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -114,6 +114,15 @@ pbl-$(CONFIG_GENERIC_LIB_ASHRDI3) += ashrdi3.o
 pbl-$(CONFIG_GENERIC_LIB_LSHRDI3) += lshrdi3.o
 pbl-$(CONFIG_GENERIC_LIB_MULDI3)  += muldi3.o
 
+obj-$(CONFIG_GENERIC_LIB_MULSI3)  += mulsi3.o
+
+divmod-needed := $(or \
+	$(CONFIG_GENERIC_LIB_DIVSI3),\
+	$(CONFIG_GENERIC_LIB_MODSI3),\
+	$(CONFIG_GENERIC_LIB_UDIVSI3),\
+	$(CONFIG_GENERIC_LIB_UMODSI3))
+obj-$(divmod-needed) += divmod.o
+
 UBSAN_SANITIZE_ubsan.o := n
 KASAN_SANITIZE_ubsan.o := n
 CFLAGS_ubsan.o := -fno-stack-protector
diff --git a/lib/divmod.c b/lib/divmod.c
new file mode 100644
index 0000000000..ed19552510
--- /dev/null
+++ b/lib/divmod.c
@@ -0,0 +1,94 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright Altera Corporation (C) 2026. All rights reserved.
+ */
+
+#include <module.h>
+#include <linux/types.h>
+#include <lib/libgcc.h>
+
+static u32 udivmodsi4(u32 num, u32 den, int modwanted)
+{
+	u32 bit = 1;
+	u32 res = 0;
+
+	while (den < num && bit && !(den & (1U << 31))) {
+		den <<= 1;
+		bit <<= 1;
+	}
+
+	while (bit) {
+		if (num >= den) {
+			num -= den;
+			res |= bit;
+		}
+		bit >>= 1;
+		den >>= 1;
+	}
+
+	return modwanted ? num : res;
+}
+
+
+#ifdef CONFIG_GENERIC_LIB_DIVSI3
+s32 __divsi3(s32 a, s32 b)
+{
+	int neg = 0;
+	s32 res;
+
+	if (a < 0) {
+		a = -a;
+		neg = !neg;
+	}
+
+	if (b < 0) {
+		b = -b;
+		neg = !neg;
+	}
+
+	res = udivmodsi4(a, b, 0);
+	if (neg)
+		res = -res;
+
+	return res;
+}
+EXPORT_SYMBOL(__divsi3);
+#endif
+
+#ifdef CONFIG_GENERIC_LIB_MODSI3
+s32 __modsi3(s32 a, s32 b)
+{
+	int neg = 0;
+	s32 res;
+
+	if (a < 0) {
+		a = -a;
+		neg = 1;
+	}
+
+	if (b < 0)
+		b = -b;
+
+	res = udivmodsi4(a, b, 1);
+	if (neg)
+		res = -res;
+
+	return res;
+}
+EXPORT_SYMBOL(__modsi3);
+#endif
+
+#ifdef CONFIG_GENERIC_LIB_UDIVSI3
+u32 __udivsi3(u32 a, u32 b)
+{
+	return udivmodsi4(a, b, 0);
+}
+EXPORT_SYMBOL(__udivsi3);
+#endif
+
+#ifdef CONFIG_GENERIC_LIB_UMODSI3
+u32 __umodsi3(u32 a, u32 b)
+{
+	return udivmodsi4(a, b, 1);
+}
+EXPORT_SYMBOL(__umodsi3);
+#endif
diff --git a/lib/mulsi3.c b/lib/mulsi3.c
new file mode 100644
index 0000000000..4a9c2a3cc7
--- /dev/null
+++ b/lib/mulsi3.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright Altera Corporation (C) 2026. All rights reserved.
+ */
+
+#include <module.h>
+#include <linux/types.h>
+#include <lib/libgcc.h>
+
+s32 __mulsi3(s32 a, s32 b)
+{
+	s32 res = 0;
+	u32 cnt = a;
+
+	while (cnt) {
+		if (cnt & 1)
+			res += b;
+
+		b <<= 1;
+		cnt >>= 1;
+	}
+
+	return res;
+}
+EXPORT_SYMBOL(__mulsi3);
-- 
2.56.1



