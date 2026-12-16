Delivery-date: Wed, 16 Dec 2026 09:44:16 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdkcS-002V4F-1z
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 09:44:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 05DD9205A4C
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 09:44:16 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=e3f8BMMP;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QCv41dE+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797410656;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=E8omF4FHnDFebg7BCLgnrK03dyzyE7SZWq3XgCBwnQs=;
	b=KmdnIfEC9JgMAcNKfGqzRZPiwGgGaH0Y3nsMhVwDHsJKIERVk38E4Nfq0zb+RNTnLHIqXz
	+fR4W+mSw4C1O8Q2yHofuT0DZKqRlgarnX9Nf6vckEhTPQby0zxXa2zmL81mILIAGR+kN3
	PmpzCO3Y5IQTQ6v2cXH0v4bwExMlCX9M9O1egU2q6svw7xMxz2PDaOWNgKOk1f4RNa3E9H
	xnkj0kPa9MxRyvuy9CimWu6ORnEYNcTiwJ3APVARn7RgEpdBrMYdJI3hB8uy6BItakBl35
	acsyhEirvs7Tnzg6Xn+fLwHBEkayrBYQUdyoSyBhEZAonejPc0ztLbxB+kjW9A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=e3f8BMMP;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QCv41dE+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797410656; a=rsa-sha256;
	cv=none;
	b=IRNVPmG7bLkQvBZKxhHUsEf7hkyYiX3tNkhpHe6aIlVKdRf6cxFQ7RHeqcs4UYzw8yItTQ
	BQoO1k5lmw6VlD+ypcmCc2z3v/iIfEkDx0FIIQZNZTBNOqSds5qIKQBkOcnh2i0N6UktQI
	NlPaDRrtnoft8v5kfdF2mvHHnpL1+snIQ3nFhjH4OwjDue1U1S29cnMD+Xfw7h9MLxodV9
	iP7xyePZndXwbrvG96D26iu4cnKK7HEKHUsQT38Ct5N6YN76KoXUugB4SbHFYvu3MD8AOg
	RtVRm60KJgoSpSSvd3ZUV98D7a3aQ1yyXMNcJ1PrCNGMItCCY369EbXOYiPqvg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E8omF4FHnDFebg7BCLgnrK03dyzyE7SZWq3XgCBwnQs=; b=e3f8BMMPXVg4a0
	yWL2wf5WtWOzPHH0TDL4C4zqA5ihY/l4CYDk7GXKm45IVrWyguV7VM2P5kHLDDu03XbMFaZNBm946
	mmGrsPR78+Qmw6DwdN3rS0P2ysmLua6XkWmR28jLPP07mtsmyoS2clpq+KaXgaOiZ4++Oi3wnUavz
	HALziUj4ZNtM4J7mmFI7WBNBQlU+NUFW7aMpCV9RdIaE6iRFL/CtLbSzRhHBUG447z+GcaarqpvUT
	eeOcrQx+g0J5wkbWuQygcWhpKnnf47fXX+Vnj8kINxhMtP7bWngXWq/BGV3gEWrNYy2TGlP0ses5I
	8AV+S0siE4tkMg0AmHqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbU-0000000Cz5s-1YiT;
	Wed, 16 Dec 2026 08:43:16 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbR-0000000Cz3P-1rQz
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:43:14 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so1174185e87.1
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410591; x=1798015391; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E8omF4FHnDFebg7BCLgnrK03dyzyE7SZWq3XgCBwnQs=;
        b=QCv41dE+bN0Y1gZrc1nPo585/eb9qER3uZ3pEpv4ndQrfXpLWObqnGIJrmMYRKHo0q
         zShrjWAjY5bT85Uptk0r7tL9bwlkZ8pGS7bQSLuGJPwrRP7fHk42IAKWvKgNdp/LcqH9
         n++k8w3NZ2T8ggSuLZEHSOljfUDqGSSzK4x/NsuCSSZ+joG7xv/H4bXomA6R9DJ6sDVH
         na94y9o3NDThN4Lp/v4a9r1tidr5B4jy0ikRBZ1BViPvgYis4R6KfnSTJfIvVpSKMDa5
         whEVB+H3MXTvSIM6QWCuasFiyC1PXj0uyMixGYfHpW63pwYI8HLb9SRcLD728BVROXnX
         2Q4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410591; x=1798015391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E8omF4FHnDFebg7BCLgnrK03dyzyE7SZWq3XgCBwnQs=;
        b=VeN1Pxj5s0hIl1jgstE21P/As4wL87FHmYQ0nqQdEOsDNOSlNCwt3HEZVRnmXCcU/b
         6vLAHBMhwtoqPIa0yzlTxGCbUdCMDvr4ymSNP5r4wp2IVj5qiVr7kJjbgj8QTT76Nl0Q
         9zCHBTY7O6fu0cDG7Ifa4L5d41SEhQcUilZEK18Y7UHMpFXO/C2Bh2pdeQ/nhLZmb1U2
         QRK/jXlNzCbPsiEXRHyNqCqTAwapQevoIldoL2ojTd14yEE64j/jqakDYnb0A3mD/JnG
         Ruv2SWxsvsWCYs2st1tB4zpUIw7nDgie17AU5p0jfB/ivvM3nVfuh7aduabjzuXgnf0f
         lrrw==
X-Gm-Message-State: AB4q+uEU5JhLpHG/SudZCe975D12fBvpYiGQ6VnFWAjisrARX+RT8P/K
	+1CwQ23HeEcmBwxqFmazp7FGzm/CutO+7XtZAyWni+SMxMkoYi+8sCSerFmihu59
X-Gm-Gg: AZFdTZezpICp+ax0UfrjQL7v3AW/qDPueyo/5lRsCybx9SeHVr5KpF/EeU0eyW7rYaS
	7YmY6RbgHaLNew8G9dozd4LsEBjw/vqAZ3rnoq+kg2THt5HSChZoVduLi1JELbJYSQuJONc5vd0
	WZe0Sgj+JaM5CeACQE4PXCWMUNlA+uGD1fSdtHEmnrZ4tQU8GrxiWGC4Yq45qu424IFDZxxQHtE
	wypFoYB7BH+yTMf+ymvgmNtOL5Y/qLxer3aa5pJI0hOFydLDtcbgEXGgBBzYkjLKh2zSR2YZGP1
	toRqBzfJ5BprUEOOHPTGPDTpQRi3ZZrEyb5P+bgI3Mgl0e9p6s3fBqHatVoFWwOyL6g/8ARVVXx
	IXiYROojOQYXkYJu1inu9OeAWFTP9PdOpaWCDXVDX+e/qn3CUGY0eWl9CoFWHXpQ7wV6D4O5yV0
	Mq2D2ploCfmK3MfT5EgJ3+VdSd2EGzTDcr5YrCo5sIeKF93Y5Cfg7ubsOtky/bmif81t1rUW2KS
	QTR4NJw8NTEv0hKeUwwuERgGiZObV0TjIo2QtTG1t1rfemJ2cs8lwxAxvjNc+9ipwUKXl498TZG
	1oyVIsdwKyMC3R9pT1MNUPUUxjEtMeBfMriDD3997qzy8YfjeAc+pDN7s3nsKPshrZR7c+/LPXZ
	x5zl2ln1iE60FaDTpGNu47ACgCNzNJGd1TLRz
X-Received: by 2002:a05:6512:1193:b0:5c1:5c9a:fd9d with SMTP id 2adb3069b0e04-5c54dd4887dmr409731e87.64.1797410591054;
        Wed, 16 Dec 2026 00:43:11 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de894da8sm4608811fa.21.2026.12.16.00.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:10 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/4] kbuild: skip an empty BUILTIN_DTB_NAME centrally
Date: Wed, 16 Dec 2026 11:42:59 +0300
Message-ID: <20261216084301.3677911-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004313_498110_90A759B6 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CONFIG_BUILTIN_DTB_NAME is a free-form string without a default,
    so randconfig can enable CONFIG_BUILTIN_DTB and leave the name empty. The
    arch dts makefiles then contribute a bare ".dtb.o" to obj-y o [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: makefile.build]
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
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:136 listed in]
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
X-Rspamd-Queue-Id: 05DD9205A4C
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::136:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: og31xpj66ughrf7dybzw16nkc1tgioa7

CONFIG_BUILTIN_DTB_NAME is a free-form string without a default, so
randconfig can enable CONFIG_BUILTIN_DTB and leave the name empty. The
arch dts makefiles then contribute a bare ".dtb.o" to obj-y or lwl-y,
for which no rule exists:

  make[5]: *** No rule to make target 'arch/mips/dts/.dtb.o',
  needed by 'arch/mips/dts/built-in.a'.  Stop.

Both MIPS and openrisc had to grow their own "ifneq" guard for this.
Filter the empty entry out of obj-y, pbl-y and dtb-y once, in
Makefile.build, so a new architecture does not have to repeat it.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/Makefile.build | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/scripts/Makefile.build b/scripts/Makefile.build
index c863190e7b..3841c7c4bb 100644
--- a/scripts/Makefile.build
+++ b/scripts/Makefile.build
@@ -60,6 +60,18 @@ endif
 dtb- 		+= $(patsubst %.dtb.o,%.dtb,$(filter %.dtb.o,$(pbl-)  $(lwl-)))
 dtb-y		+= $(patsubst %.dtb.o,%.dtb,$(filter %.dtb.o,$(pbl-y) $(lwl-y)))
 
+#
+# CONFIG_BUILTIN_DTB_NAME is a free-form string without a default, so
+# randconfig can enable CONFIG_BUILTIN_DTB and leave the name empty. The
+# arch makefiles then contribute a bare ".dtb.o", for which no rule
+# exists. Drop those entries here so every architecture does not need its
+# own guard.
+#
+obj-y		:= $(filter-out .dtb.o,$(obj-y))
+pbl-y		:= $(filter-out .dtb.o,$(pbl-y))
+dtb-		:= $(filter-out .dtb,$(dtb-))
+dtb-y		:= $(filter-out .dtb,$(dtb-y))
+
 # Device tree overlays barebox applies to the live tree on its own
 ifdef CONFIG_OF_OVERLAY_BUILTIN
 obj-y		+= $(addsuffix .o, $(overlay-y))
-- 
2.56.1



