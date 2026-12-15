Delivery-date: Tue, 15 Dec 2026 15:44:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTlz-002FLA-29
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:44:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DE2B62021DB
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:44:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="ma/oDGyC";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g8oXUlTI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797345899;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=MDUYlSmRjwBjmpmsTmBkgX/ftb36E7IzwJKSCGE1K1k=;
	b=HE58Qq4ufPMRELAB7FlvXTyivsUixo6VdUzbV+TnArbZ0LyfaqOMOoXUmPkNmSapLmHuua
	zkcouJbdbf6+i7ToNOcHEyaJ4e6+GkfIqPeA1If1eHSvc2f8IFwcLvIufVePzqAulHAbAK
	/hYnniLJ2Bs7q/Z3bOKEK80tIzUxv2ha8pgeM+Ldj2EvFZS4szpCxOBz3bxfTTnNylnsMq
	CFIxVCsPg03idQNI7YmzpibfUsB0KrANHOfXDCtHFCilMP4v6HO/Wn5PRW5nS1rI2M0peu
	p7OEtYYsjHQVoCueitbMwV8YduMohlt/ezHa6fYCXSMAfKUjLz4ysdrHe1iz1A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="ma/oDGyC";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g8oXUlTI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797345899; a=rsa-sha256;
	cv=none;
	b=P4/F5tPMzelTpM5kfPN713zxQaGIhtdTfAWjdiQXxt9xe74hrrT8K8EjXMm1S/HkGccsMp
	s+Layd1vZVi0FCxWHHdXl3xXmN7+w1G67ZPKCjkkMTQeW8wZPbS4ifhXDmdYC7DDkVrcE/
	35jVK9t8Ue7YjtJc2jLZSfCnPTXbw9P+dOMXlQmqbLYZ7lcUflbq0AOM+bFRgR7xLlFhzC
	zJJ8Rh/8/jem0e3KgDcRjzEvc5xqzQtdOvFKn2OQqxhIbDGI2WD9JMEGmj/Th+gUhItf51
	ErAjtPbgEgEr328/SFXbV7kQ/WYyO0sEL4nebf98lEAe7ZZrPzCihJRiH6kH2g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MDUYlSmRjwBjmpmsTmBkgX/ftb36E7IzwJKSCGE1K1k=; b=ma/oDGyCdER/mw
	mo/LZn8a0UoCTGcGXjcavPXorZ1/89LxpBblMrSqzRExoDFDmE5ZtCfcDK/haa12xeGU0cNubHDQf
	FP1MEPIGdR2sBVhuQqD0I/7jur4iMNLPumqFfF3K17GtEU0qMP8t6Stnk2pEXWy2NK381eoUd6QGK
	kseLcuiWrlvtkfulgP7biaeqOHaqgPFmQYTpt1SjpAmIP299brPtxXSyVAJMkiWAVBIuEJ1agjbu/
	kcWOXJW33AZs69VzXYFwMBRchC7XJA46WZzCgfTbyDxsNozO14IXnBB2FGCs9oOhphRMnUE0MkJ7s
	X+gxLPtte/6KIxCZBqTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFI-0000000An8u-1mGa;
	Tue, 15 Dec 2026 14:11:12 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF5-0000000AmvL-0fJU
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:11:03 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso7077481fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343857; x=1797948657; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDUYlSmRjwBjmpmsTmBkgX/ftb36E7IzwJKSCGE1K1k=;
        b=g8oXUlTIXfyzwEwZCz5h/2ij0uEcTCun7qMpaXFweBhZAZ6rYOz9vVtrnd9o3zeIyw
         K3pKtUKnagW1zulA/cePE6hLrG316BVf23I2cSNBpD7ruTqaiOTOoSChfaf8xyBaL7aT
         kW6UCD+JtVmtKzThBgBK9Mx83oY2mhZu1m12pOeMDcWHyupvq/KtZMoxmD9WTkqZvm6u
         7TamNv3BBgZDBWQLXi1e+sdJTltJzN1Lz8tzKXF6MMjpBin/10teW3Pk5FzHZndre6ZQ
         N7YxZFAPT0X3zcg8eZrTXnN9jrOzvilsXjy+cUD4EczmCN77cVyWpCNTtRRRBjjvAImu
         PNKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343857; x=1797948657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDUYlSmRjwBjmpmsTmBkgX/ftb36E7IzwJKSCGE1K1k=;
        b=JimZDmkmMW2BRZq90ttD8+RqXQH0YsZsVapJ6YcZyWgYrGph7uXW1A8pm02Ou+CBmp
         k0lJEC9UQuwRiqMzvquRpx3ooWmzKA/S9ao4CTdCVXoxp/kaW+aj9HOnlKoRzGn2wW17
         bzofNLy6bsKPfBesX2Iu5zOWOhd2UlRFnNf/RJ/RFUUcaeFV1wobUyuGRQS9lih5EA+Q
         qG4fUi27qvHJdCKWXzmqe12TpGklUJ/Au44r4QrVKB94lJ/nqrWfiiQpmRVI/280/Wg/
         CrqB71USXuDtTVXAO3P/frsa4FngqzeSXhyl5WuaflHVLlLcGG3XkS1+pdfoE9VeTZOw
         ilPQ==
X-Gm-Message-State: AB4q+uGmDvn9Pmi/Z919Lo7iGkNLKZkgu5TZeKQUw13gqH/M/ovJ8QXV
	LVYnVoNn4Tljpc6FDzA5cIH1VAgKndz4HkU+MhHICHfroHIT39uatcYmnCAO2ovP
X-Gm-Gg: AZFdTZdvEZ7U+ZwlxjDEELPxHDsOUgcQbOntyuKbgYRP7s6cyqkoVuFgUeZYUxf8DoY
	e5YHs0uj4tU8zsghZBZ8UeNDp5ax16/oFIi2VDbEVBUuyvJe5b5Xw+7uilZH+KMpwqXjBSwhcZV
	a6C3lAwceLVrho85oLCU+Mjm9DTgzSoKkcYeoPFvjLgl7GMQQNLxrDXO5LzPQD9uNUFPM5FVB1S
	0ZD7UnrFqRISrKlapkqLKtPpyIb967SDRB2xvJjJks/T7/cqTKnNL+EY8y7u8bdF7eTJs96TNqp
	ATQ0myurewvxpxJBpH21hieBFpUr8vjS2cwiZdWKv+uBeclkeWNDYof0HHQCjFZx2Ud+cPMjz1Z
	qd+Pze/Kd2tChqNN4knn2uL3u1DvF8628lD0d3mYZU4VQubusnQYuRlw2DkoX4iaHCeWq/1gCSa
	9AT+Qbs43OgUkMCNRsQZrT9IS4Wj44P47/6acnJptvLM2md03zGgfza4JcSA5ZdwEf9kJ9Eyt0a
	eayrEnYhEZchuKxibhRBYngdLFDiNZj8sNmp50AFrr7a+Gk8whNPVmCrNvzNcRFqW7aNnzb7kaI
	GtgmmCpx/PxfcCHVemsDSsVesrNjseWjTTnIRGfjT2LYN1Wr9MLHeNu+SP2NJDpGEjvXGEZXI0H
	t6zeG1SqtJnLvGEB8
X-Received: by 2002:a05:651c:1b05:b0:3ac:e24f:aa11 with SMTP id 38308e7fff4ca-3b4c1ab9cf2mr29017341fa.7.1797343856738;
        Tue, 15 Dec 2026 06:10:56 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:56 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 14/17] ARM: rockchip: drop the now unused rk3399-regs.h
Date: Tue, 15 Dec 2026 17:10:33 +0300
Message-ID: <20261215141036.2225194-15-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061059_281606_648E3FA3 
X-CRM114-Status: GOOD (  10.31  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The header only provided the RK3399 UART, PMUGRF, IRAM and
    STIMER base addresses. The last consumer was the DMC driver, which no longer
    refers to RK3399, so the file can go. Signed-off-by: Alexander Shiyan ---
    include/mach/rockchip/debug_ll.h | 1 - include/mach/rockchip/rk3399-regs.h
    | 17 2 files changed, 18 deletions(-) delete mode 100644 include/mach [...]
    
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22c listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: DE2B62021DB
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22c:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: j7dky31ob9a1o3siiw9uacgwr798c8mo

The header only provided the RK3399 UART, PMUGRF, IRAM and STIMER base
addresses. The last consumer was the DMC driver, which no longer refers
to RK3399, so the file can go.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/mach/rockchip/debug_ll.h    |  1 -
 include/mach/rockchip/rk3399-regs.h | 17 -----------------
 2 files changed, 18 deletions(-)
 delete mode 100644 include/mach/rockchip/rk3399-regs.h

diff --git a/include/mach/rockchip/debug_ll.h b/include/mach/rockchip/debug_ll.h
index afd119db56..5efdf9b2c1 100644
--- a/include/mach/rockchip/debug_ll.h
+++ b/include/mach/rockchip/debug_ll.h
@@ -11,7 +11,6 @@
 #include <mach/rockchip/rk3568-regs.h>
 #include <mach/rockchip/rk3576-regs.h>
 #include <mach/rockchip/rk3588-regs.h>
-#include <mach/rockchip/rk3399-regs.h>
 
 #ifdef CONFIG_DEBUG_ROCKCHIP_UART
 
diff --git a/include/mach/rockchip/rk3399-regs.h b/include/mach/rockchip/rk3399-regs.h
deleted file mode 100644
index 6db082da9b..0000000000
--- a/include/mach/rockchip/rk3399-regs.h
+++ /dev/null
@@ -1,17 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-
-#ifndef __MACH_RK3399_REGS_H
-#define __MACH_RK3399_REGS_H
-
-/* UART */
-#define RK3399_UART0_BASE	0xff180000
-#define RK3399_UART1_BASE	0xff190000
-#define RK3399_UART2_BASE	0xff1a0000
-#define RK3399_UART3_BASE	0xff1b0000
-#define RK3399_UART4_BASE	0xff370000
-
-#define RK3399_PMUGRF_BASE	0xff320000
-#define RK3399_IRAM_BASE	0xff8c0000
-#define RK3399_STIMER_BASE	0xff8680a0
-
-#endif


