Delivery-date: Fri, 18 Dec 2026 15:39:57 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7l-003GfH-2N
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:57 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 28436200194
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:53 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ursMD2LM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v0AxDRDY;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604793; a=rsa-sha256;
	cv=none;
	b=UXPy7L6h1W5zAWDxhhDRu7q2hpv+A/6gDNmTxdSvBn8dbrvE0fTqgyqfYqlDxv3YP4cMLr
	awE00H5f5TN/BfJEe/aYljewqnXtTFH+oOqe4PxQeyx4J9hAgfQNqrNYD6HJgo0TeeNVq2
	OocTs8MxmvtD9C/k1+w3KLnehASzI9LSSJ8XldoYDvVy92lz+roP7pA+ZplAJqXg4oWEkj
	Y3RaptkXudZjE93OnnaV2cBlmzxoagBkQi1TCtHL4I76qvTTCJelI5J+WvRfcJFw88qjY0
	WdoKNG+8fhBKG8E7UFnd9zMaPttO6SFAcKk1rIuQIfYqgqkMyu72r2gZ5Yprog==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ursMD2LM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v0AxDRDY;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604793;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=AG+prChbXIW/ruynKFoAgyIUQ6bPUjVLOb2mAcwNbLM=;
	b=cfXuuCVB1rHZPHEmzUbtDqIiN94+MCnYQG/AyRiH4nE8aO39psDePocuYpipxwl/0KnBxK
	Wn1Clu8M9Z2wfy9WGflpVOStfOXoSaJ3kU+VvZI54zLOzDaWnvkza70/E5uN0HLioqVff5
	aZCw7mTLREkuzX0DGSGTBV5MunqH0EHYLBPaHOlgUTaXnk5qpgNKXr3qQYWwOmC6HB57uy
	R5YNCbRN7lf3KXMaJwtmX+COZkf0J7JhCeWkyHL2+9aaadpkHGQwDAnRasifNlsg6nRMBL
	aoUl9r2pefwWDHNatamuGQdYKPD/bQf59NZd6XUtkZPIqVv6uJ9tSnvbgCZnFg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AG+prChbXIW/ruynKFoAgyIUQ6bPUjVLOb2mAcwNbLM=; b=ursMD2LM2TI7HI
	wJYmaFAi2V0c1t5oKc+xsunXyK8htJE9a9oUK9JQwLg5SsLlhVd8t9nYnarg/1jXDyJVRcH6hkPrs
	SppO4QSlZle9g8UEroIgWwyKpmHnIUMOS60iS6ZjM8qRTt3Vvm6t0rsBz8/WGnT3PG1KMA4DEFqOl
	AiId44dLwVudV4Nj326BXyDeAD48+AuN39p8u8aS3LJwsUIaPf7fSCJ1oKJ/0u2LuWICX3WSEk+aV
	HADVcAZfwfAKKNo9Pm55Ly4Ev7aMsgfFCu2q/uAJ0HemknsB/NBMQEEZP4dEMlW7SWI17AGjrmf3H
	JzujCcQ2Q3CVW9i8bBMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6c-00000002nLD-0N9b;
	Fri, 18 Dec 2026 14:38:46 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6W-00000002nF5-2j7L
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:42 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16867555e9.2
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604719; x=1798209519; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AG+prChbXIW/ruynKFoAgyIUQ6bPUjVLOb2mAcwNbLM=;
        b=v0AxDRDYBnnE2OkdWz7YQi5qv28VQ4hjIOF2JsOMFNlHkIM1oQURJv2Fzu/lMz7uMN
         ZDesiVmtpXKwt7XqcFpmQnoS732gpyFUt8+5Ki15KMPQvcUPQO3aKo+biTv3rPdos7Sh
         dqXHwYh+Fwm8luBJk8Hbdok3rVU7KyKcUO7u6FBvNhmXOo417x4+HUtM0ReREF67pwmQ
         2UDfvMQLGF/De+a45FcdA/9j4oz6mEBLf5m+L/AyjI9O2yB3b3b+AhT/jS/+k0tSgLpi
         1cPE2SL7cFzoMzTSLodTROEP7eUydf3f8mrq7ivePLN2gkuM7zGRXSRhKMjrSUmpc11t
         ZP6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604719; x=1798209519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AG+prChbXIW/ruynKFoAgyIUQ6bPUjVLOb2mAcwNbLM=;
        b=XfOMaBCtM3TPyDL4SxJys0uWkihZn5OLP/XZ5v+ZTu5hqbePj9i1SfV2OXGmKRxbXP
         gLhL8z7dJXKibfe4286lcNrRvAEazCzDaCzDjiaQjEvr/fYOsyjhmzVxMGl862/IO1u6
         eG3f+ZzyptV04szd0ZdOuT+/hp81yR7hbztnX4VRaTOdqlF+XZyEsFkXZbttl8CQyqLz
         dR8Xvbf8RP59f//8uHk9uoPdNhU2A47hy6Uy292iA4+tTlORBe/4hI79FeGxurpxiKoy
         Cu2tfVepnIcgd3JUZIpZRRoK+ZRBDkcjcmOq8Nl2T8YtKNH4yGo+k8GCVOJ2/TtlgxLN
         8Bmw==
X-Gm-Message-State: AB4q+uHSd67qitQwoBiJtRz309/HJLzq+sSmAbhQOnOWCU33TA/L7Xa2
	xefJdkJkVC8YX3pAu/LtDOEThQrS/0LKy4QHaHW753n4pRfoydi8fZCVV38/444W
X-Gm-Gg: AZFdTZd2m+Kry+wuql4ymSjVBT7lvs/y2Yi/i/JSccfshCL6Q0R+k+ogs/DMVDmrCRa
	Nqpe8qIFNEQhOt9PVrxecQugZC+CT7RA7m3lRBfv407KLYmTIcnXPvx92d/Ur/qU70uGmqoLiW4
	J9OLM0gIvWM2rsSGV1KPQUuaeWdLyP4GOBJOHcsXn/m6qBxwQzcFF0wPxsZxp8xwBAFGcwqbPgI
	9JS8/t+xzwHnNPvI0fky3BAblZ3qWrvD4bVEmO4WII3iOkT7wAqCXGa9qvWyk0mewEHflSzmdZg
	PSlu4EcJLTcfg0HYQHkD72jT4Zyv1mesh2XlZMBa+TAV4cBrwBttpLWOS7IH69kBn1XXU0Y/PtN
	2JzEYJzjyHlmHwwxOADw0pMbhmFo2AYHQPu+gQl83LsdRJrECXgA2e80Jt6GR3CHdIke/VFur8x
	jbH0kX253NTkEHhEdKFBrDYBRvlAtp3XgKxZMN0WKKnHi6GCdN1GtBSIto2/5XI1cW1QGRcWAGS
	xjbex//yyMAdWDU4WBO9pAsecUj65+6uv4b2d6sv+zhi7rgiJgi4TveMLtd6wXYIa0dJM6MbQMg
	aybvTF9Px9De/M7NEA4YF1Eg83LxIvGoDPjghlxYdgjdTC2juHaisXlyFJ4LLwMZjGk2QyUUXTM
	PazLnGZFay3lWhDz8
X-Received: by 2002:a05:600c:37cf:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bda2ffc593mr63425965e9.32.1797604718615;
        Fri, 18 Dec 2026 06:38:38 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:37 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 08/13] MIPS: XBurst: select available CPUs
Date: Fri, 18 Dec 2026 17:38:15 +0300
Message-ID: <20261218143820.2840195-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063841_438592_8BAD3C87 
X-CRM114-Status: UNSURE (   8.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The XBurst machine selects SYS_SUPPORTS_32BIT_KERNEL, but
   the available CPU models are selected by the boards (CPU_JZ4755/CPU_JZ4780)
    only. When MACH_MIPS_XBURST is enabled without any board, SYS_HAS_ [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32b listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 28436200194
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32b:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: jdseqhoiibgry48kpswbt6cq5zomuzo6

The XBurst machine selects SYS_SUPPORTS_32BIT_KERNEL, but the available
CPU models are selected by the boards (CPU_JZ4755/CPU_JZ4780) only. When
MACH_MIPS_XBURST is enabled without any board, SYS_HAS_CPU_MIPS32_R1/R2
stay disabled, so the "CPU type" choice is empty, CPU_SUPPORTS_32BIT_KERNEL
is never selected and the "Kernel code model" choice offers nothing.

CONFIG_32BIT then stays unset and the build fails in lib/elf.c because
ELF_CLASS, which is derived from the code model, is undefined.

Select both MIPS32 CPU capabilities from the machine, like the other MIPS
machines do, so that a machine-only configuration still resolves to a
32-bit code model.

Fixes: 3f022853727d ("MIPS: add XBurst processor family support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index a6fdeff8f4..463be264f5 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -137,6 +137,8 @@ config MACH_MIPS_LOONGSON
 
 config MACH_MIPS_XBURST
 	bool "Ingenic XBurst-based boards"
+	select SYS_HAS_CPU_MIPS32_R1
+	select SYS_HAS_CPU_MIPS32_R2
 	select SYS_SUPPORTS_LITTLE_ENDIAN
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select DRIVER_SERIAL_NS16550 if !CONSOLE_NONE
-- 
2.56.1



