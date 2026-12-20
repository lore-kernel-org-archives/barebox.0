Delivery-date: Sun, 20 Dec 2026 21:26:08 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfNTr-0040vP-34
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 21:26:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6BFC6201E7D
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 21:26:07 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yJmEcOio;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a5x8xkry;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797798367; a=rsa-sha256;
	cv=none;
	b=W+7E9tRoedKOQurUjfstO+s2hrseKXqW4o7A4074bBKlNubrQTTHkttOANDVQx37Jxgiey
	50P4i4P7pM8o/lreoAcM4WyaHX7rJxqCPbfVFscxyndnlcoYoKt1s7aljOq1nLnOsjEF8w
	xodsrazqbA8to0tOWpNb65z0ajOJ1Vb+SqkI/A3JofHhHnSvToMRvXmj0MOOlkyONNJAA6
	Gb+w/k6jz1Dk/VuYLub+Q/NLWcL7KFGKrEE+zmOAJ8tJAWO3wt9r019rxH7BT4ph+Xnozh
	AiiT2V62oUX6lAkE/Luim0JajWsohmNWZi4EzzdzBzRlqNAOUyxB40AkIU1pWA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yJmEcOio;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a5x8xkry;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797798367;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=9i0czvnCbrr82cykf6dihzBvh6g0ZOFLOrC4gDa3Sqw=;
	b=decAnrUK5LwdFARqBn0+gXOzGltJlVdDbsUlIzbzJG+fUOy59SDfeOTdUb7RmO2DtIXbI/
	0DSCeRcAP7zNSaEgGuP//xxndgtxhS8WA7sERFgrS1WBkhWyd10bizL9L21wKWtJCTBCTH
	FdsG3nr0d9a6Uwr1Y8fAP/K46HTHNEyuPCYhQHvsGNOw2zfzvq7D+mBXje4+9t28k8ruzy
	HclsKxGQEecnlQOt4vOJSKyLuVGojf8Dg+7MsWhNlFQPZGWXG7v1k5W0fifoQ1+rqU9gRL
	PWTJY3i8+CiVNSk7nNF96XqOzz+dDY29n7IIbZWRa7DWaGN9US8jKjz7jCBcsQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9i0czvnCbrr82cykf6dihzBvh6g0ZOFLOrC4gDa3Sqw=; b=yJmEcOioe9IeYb
	umsGm35v7X48eYx0c+2TWacmbTaMTz/ZsprCqOP1rBu67EM/bFcKd2aJPsiEkKTVLLqslMEkMj7sK
	XjGhKBjPSNI2B0DdW87I6JYlj6PLwhHL4Jd8y5kODQrRta/IDpXR+Qztiean76g0e8Cpu1/jOWwqs
	qrLn7zMdlA8kpdLNUknnUXteIMZsw+3iYWhBjsaWxuKCwRQkWi4+nH9PYuj054E2ld2J2uKDTCZxr
	iBtKiyYFb4nuoybHLLbJ4mQ/1kIFOm4UvuVSOLWPJsCtufGXZ3p8ocK94lbFjmNCuGKJghcaP/Vk5
	AaRSyqwe89Jz3ZwYjmsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeL-00000006jC7-2wtJ;
	Sun, 20 Dec 2026 19:32:53 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeJ-00000006jAX-0jrp
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:52 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1501063f8f.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795169; x=1798399969; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9i0czvnCbrr82cykf6dihzBvh6g0ZOFLOrC4gDa3Sqw=;
        b=a5x8xkryatVH4b9WpHXhpgx6QXXQxR0/ElC3dsjuZudn/JR4s1ALM0r4TWi/OO60jP
         2z5O0g0gTX/DAHNowWZt4oOa34OLq0MKWQ0r4yeRjm/zSdaTR5rc0TN4UCjjBZXOyOT6
         85ii31AMOc08ScxikLZLx/WYtTdkeJ5R9eGuf17HGOGUdLeXMxHA/lhAi65Ivbh9gQM/
         8ldvtuze8j8Th79VjR/sdwjYRWi/cuX91iZAcrFhc0GcKOrMMVaErAXMwT6vXuXNMsh0
         9xf7+Zg/8gEw5Anmb+oKoD437heKJWTdM3bimmtEEY//ShJWtlYTVPkdzjqg9l5Hb4gv
         giXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795169; x=1798399969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9i0czvnCbrr82cykf6dihzBvh6g0ZOFLOrC4gDa3Sqw=;
        b=e11jo2uLk/dTvCGgy1VJ1aF3CzKMhO4XOCOARfgHc4fwplOP27RMljnTxsBZvd1BI+
         sRZXDaOK4TSr/XAL5bOc/i6YHImSSGLydjhYlCXB+NeULJCxFwKZ84kIDw24rHyMMj5z
         EKmS0Rzumcog9l6Stabd/ZXGLUcSKnpl1X/6iu2b0vbFKKdQ59TWRE//TOCqRdbtZW4n
         XF2YVzwo59jTBhDa1FML/Emgbs7Jqv8pWAxxW3IdPfzhVIX8uS/6+w5ww9/zN1UiBiqY
         MVq7gEcOd+h1vN6ioRgkU2I6okj5AHoZ3zI9jLex2R/EzvwcA/aX3zk/ldxJ09SVr/M1
         NCTQ==
X-Gm-Message-State: AB4q+uFl4un8Pbg3VAcTwwIQRGDMNFD6DLTEPUglpsN6th3PwpKtr1zV
	sRfuySbgi+C4kI4uu7cTHtYGlfveMfAYv3KcXemV9HBnZDzaO4G1asf8tatmClWs
X-Gm-Gg: AZFdTZcT52ht2Skv6ahKwaFaxewMv4NAvnwFd5gLMWEQbXo5pa8L3QqT3w5epz+P7hJ
	iDbwfH5738l9B9Sod2aK8/AdodwPqr8l+8Mbs8IYFtT7Yqo9XXDrWFhLzhM78N/3P80OChihaC5
	E4ty4J/i6NbP0GDGBzrn9h4tIaW1W2sU2wNSTI4SKJUCeEUuZMw37Lm4Qf0wHMOhyto43jnskLx
	evHhX7OGEQvHTDhGM0wz7qfTiY7yy6uOwwfzYAVEsCpAfkaDUXwPeV4qOuwDa10fHdNf5sjAUAU
	QlTt8JPp/242wG2atx5O64HyUAjUl2RyWxjsCsR1J07sJ1OSj/7SCKZvfHpJATY/1aTAvBUontE
	ixaMANKnfYEzJ80spf2jEmnycv4nG8zQ6tKj+IOWT09Ehc6aEMLTjJd8mRYpA08v+UFmte7h1Js
	QtD9QVBmg87tHcxCXAG8MwawYCpHPtx+m4Km8Xv92AbV78SPTm70fHkXauNQbKoHtyL4B7OcoOW
	MHL5BMjXibu8YVIQCRPUfq4QNwa+Njm4eIqunBigRev1qr7a0ZiJx77CMDpFyEjx14sQSe1MfOR
	AIagjpNRQhDjRh8whJg1karJDb+FhcrbRB3O3CRxSs83GB4VvKjbgGEGqIWOI2ikvBNSpLi2tfT
	es3+XtZMJKdfk
X-Received: by 2002:a05:6000:2008:b0:4ec:278:9e1f with SMTP id ffacd0b85a97d-4eef68d11f2mr8891624f8f.12.1797795169219;
        Sun, 20 Dec 2026 11:32:49 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:48 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 01/12] RISC-V: select ARCH_RV64I for SOC_SIFIVE
Date: Sun, 20 Dec 2026 22:32:31 +0300
Message-ID: <20261220193242.4121126-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113251_243557_77F31A31 
X-CRM114-Status: UNSURE (   7.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  SOC_SIFIVE is the only selector of CPU_SIFIVE and its sole
    board, BOARD_HIFIVE, already depends on ARCH_RV64I. Nothing else provides
    a device tree or an image for this SoC on RV32, so enabling SOC_SIF [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42f listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 6BFC6201E7D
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42f:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: y5jjtdhbpu6b1p9deybp9psj7376sdb1

SOC_SIFIVE is the only selector of CPU_SIFIVE and its sole board,
BOARD_HIFIVE, already depends on ARCH_RV64I. Nothing else provides a
device tree or an image for this SoC on RV32, so enabling SOC_SIFIVE in
a 32-bit build yields a SoC without any board and an empty images/
directory.

Make the dependency explicit, matching SOC_STARFIVE and
SOC_ALLWINNER_SUN20I which are also RV64 only.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/Kconfig.socs | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/Kconfig.socs b/arch/riscv/Kconfig.socs
index 0d9984dd28..0f9cc44392 100644
--- a/arch/riscv/Kconfig.socs
+++ b/arch/riscv/Kconfig.socs
@@ -50,6 +50,7 @@ config CPU_SIFIVE
 
 config SOC_SIFIVE
 	bool "SiFive SoCs"
+	depends on ARCH_RV64I
 	select CPU_SIFIVE
 	select RISCV_S_MODE
 	select CLK_SIFIVE
-- 
2.56.1



