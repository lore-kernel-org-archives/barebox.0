Delivery-date: Tue, 15 Dec 2026 15:13:57 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHx-002Eyx-2E
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:57 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 36AC8205C79
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:57 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4G1JsLjh;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Sg/rpOLA";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344037;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=BOdKiBoopTZH59P8YBdICSLMJylqYLXLTPZivFTd4Js=;
	b=NJRmw+ESSblmIWsH638NTKP/OMoeIyGqwsJHs7ACSv5PpQivpRMy6ayKbErAaOagI7M03R
	3BGkczybrU2g/m3dnYrKPNpCde9yiRg2NiBeUIYEVWurPj73e/VFdn2+fEiVc+EU8EXryR
	OECKmQ9zeAOSldYDvC58kbre6/V9VUwYJWb5HAaSAJLcPJA7Y+Ggihl6o1K0PK6lwyKrX9
	QaneP1ua+gHmzT78RZUy8pUSSznaJAOwA5ypoop+nPAttSOtuULXmeEz9G6JHH+kPfyuf9
	I3kbeT1UwN3luVWR7W8WMJtPkM6JGBShB66EJqS7vy8mdS4KeS8heRoRNGGc/A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4G1JsLjh;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Sg/rpOLA";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344037; a=rsa-sha256;
	cv=none;
	b=JNmUxGWcv/IzkJOLvcPFSPT7CqLwnw5IKC5+rF5/fWcYQ7fkC3l01NFmDyMS1GV2rqZxMm
	rNX0I2PPBxNm8pfJwvWI9f++O5uUM69GQsLLz8xQnzqQH+IOyK42vj08ILqrj0EFZUkZEq
	pi83WZKXl5eixr+WF1sPNOOx7c/JwawQ/seWuzmINodJWaGw2XyhNzXomPjVkiKjHZ045U
	ciaKXVNwi3tjCs8WrHjyWphpQHKziKA3E6W4fr0H3+27KywZ2emSw87GmLvadM2nqyUu4H
	cHzv7AZ8PEXtGRA74+U9jjls94wHJ40BgKE8sp41WkNGkLypdKdhjRinRqZlTQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BOdKiBoopTZH59P8YBdICSLMJylqYLXLTPZivFTd4Js=; b=4G1JsLjhAUQdc3
	/70M53nyBPaOxJsbCa6cGpkkToxyaD9ZnXuZCTEoCeg5c3WzRkWwe5eqnJ0EeZcw8fFHqa6vGlstG
	3ZFUC/kwQbUqsm0wJbxKgTwWuIcH+A5lQ/lMUwvM8Rloq9+uk8nUFIP2yx/1+UIf9LJH4WY19myc/
	lA49dMD/fFfdr0qXzkuhFLK8yAQbG1gN8G4KZVYIaKNaFFIk2egYZLSruXYV1S2L1+g3YER4Ds6vL
	4l1b0HSiGPjX0NeWoOkHDqmzv+XYMMx1io4PbGqvX/Vty7xrV55tplvHhN4kwF/+Axa7lFeUewUHG
	26L3K7d8Qd2Mchdcfbbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEz-0000000AmpP-2HKj;
	Tue, 15 Dec 2026 14:10:53 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEu-0000000Amia-3rqe
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:51 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso8113091fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343847; x=1797948647; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BOdKiBoopTZH59P8YBdICSLMJylqYLXLTPZivFTd4Js=;
        b=Sg/rpOLAIogE9W0p18NU1uDSKbeNqxzczLQ26PAHgUdymrg89+FEeio8K10bIfYKUs
         Ioiw4sZdTMHZUfLU8h77hPM8BvLMMT/braa/SCGNyUloL/pHUsHw5SrPQwIWoZzUK6U3
         CMpFkwR7zLKFB/a8K6b2LzJ/kBQ2LuUr+H43YupcGmjoU1WzSucRCWV6eLCeWZN7yaXi
         h3UW4atoYjqtn8DwXdAd9oY0IwtlC/y1ZWsEyxSXP37i7yXNcPe8oldOor52eJV8ZHQD
         rT5pvTII2d8N11jCrxd87kbUr9npa4xribKgBFSlEpuSagFkeLqfmngEKHnsLiRDtKvp
         GedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343847; x=1797948647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BOdKiBoopTZH59P8YBdICSLMJylqYLXLTPZivFTd4Js=;
        b=EKD+HaH9wNAuUZEh81IwxAB7zY1XGZNA2qPljKQYggnS9Zn+WqMt/v8eb17ziu7EaJ
         fNgrFXpCZDtbBljh83VfDFKzD8x4rPW50+VsDkAYyDP96+3/3SMyK1zt5PQFVJ3vtYfE
         qSVIAUxxMui/JIgJn6XOpnbTSUt16TyQZfw0o4SRT1iK6ZvQn0nvBJdY0uJV+NlVf62m
         gJPLZ+8hdxmSv3H6em0vl1mHPIRan8/+bvn5EDobEH56DI79PjcIJ742+pAyQir33NOB
         3pFDE+9T/iJCUM0kmq/bMUXo+tQ00UOIEeCQ5XlDWVreR0TMEduNdJsKZ5O+LplDmQr3
         FvCQ==
X-Gm-Message-State: AB4q+uGeQ28Ja3+BEVt5IVspFw1knzXN2U89hrPQDidmVC4ckhuZNHrx
	gmpW6OJb73uvRgSshdmAJm00AVLjWDHtNF/MVo1pNoEhPy9pYo7U0Uq70yaR2WFm
X-Gm-Gg: AZFdTZfQ8n9VRPjJ/DJfae5iUlvwlPe9AcRuVBVA2X8gk3lI43MjoI/UDFUY1VNBaCR
	s9ysM64KcVeA7n23ZVHpg+L4SPOyJQyvjOlyZGETiPVB69p28i21u5iu3wcZtVhGj58WfBhVwQl
	gsTTYOZyTbd2+L9Go416oQeH84sOAI722JLyi79fjRuwUkjk9CftYZZftm2RyLKGtSfp0o45S/E
	OdHGPrMG1taAIT/w/LPFu0J6OJrYDvFTKwrCKT5IESR59agS51BtXOYCPkp62uuqG2mmc4gNeHp
	1JL46UvgFeo/Drgm56x7MGiC0gki4j4jAzCmTMEybkZgcVzN21Ghf48lu+ZfXmuG3DusAhqxGsT
	jYTHey2gQJVbIM1CM6ZkTHKqswDQz21O2CTfl6JSf0cOm95YL/bqeb1C1fwNGnPgf6Dtl+muZZN
	aiHCgSRtXJoWCigiNuK4W/Ch5CbSRsSxpYcWm5i3rH8da6Ks9HQYJtQrLycLo4/Qrh76hpB+Q+d
	2uRwPq8cNTOtCz9G1nP9mlXLqT6ZYGw1o68s0+r+1Zky/YVyNdsU87+DGRrkCds+Gz/n/oki0eM
	ac8lyF9h32JHEGesaTyIKGXZRUy5Zy/Csy6mbZiv/dsAiPiPgJvWn2uCZUoyd52oU/V/AO63AF9
	TFTRmPawme8VCGWo=
X-Received: by 2002:a05:651c:1a0b:b0:3b0:2733:a9c4 with SMTP id 38308e7fff4ca-3b4c2f1f522mr32061811fa.27.1797343846987;
        Tue, 15 Dec 2026 06:10:46 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:46 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 05/17] gpio: davinci: drop the reference to the removed ARCH_DAVINCI symbol
Date: Tue, 15 Dec 2026 17:10:24 +0300
Message-ID: <20261215141036.2225194-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061048_980170_3AC3DBFB 
X-CRM114-Status: GOOD (  11.65  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ARCH_DAVINCI disappeared with 6f93d4c8a8 ("ARM: remove davinci"),
    but GPIO_DAVINCI still tests for it, so the Davinci-only part of the dependency
    can never be true. The driver itself is not dead: it matches ti,keystone-gpio
    and that compatible is present in the device trees of the supported K3 boards,
    e.g. k3-am62-main.dtsi, which is included by k3-am62.dtsi and [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22a listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 36AC8205C79
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22a:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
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
X-Stat-Signature: 5wqmh8ag78wgyqpzosxzizs7x4zyindx

ARCH_DAVINCI disappeared with 6f93d4c8a8 ("ARM: remove davinci"), but
GPIO_DAVINCI still tests for it, so the Davinci-only part of the
dependency can never be true.

The driver itself is not dead: it matches ti,keystone-gpio and that
compatible is present in the device trees of the supported K3 boards,
e.g. k3-am62-main.dtsi, which is included by k3-am62.dtsi and therefore
by k3-am625-sk.dts and k3-am625-beagleplay.d. Keystone is not a
separate architecture in barebox, it is covered by ARCH_K3, so reduce
the dependency to that symbol and keep the driver available.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/gpio/Kconfig | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 16662bc1e2..1f3e4f19f1 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -54,11 +54,11 @@ config GPIO_CLPS711X
 	  Say yes here to enable the GPIO driver for the CLPS711X CPUs
 
 config GPIO_DAVINCI
-	bool "TI Davinci/Keystone GPIO support"
-	default y if ARCH_DAVINCI || ARCH_K3
-	depends on (ARM && (ARCH_DAVINCI || ARCH_K3)) || COMPILE_TEST
+	bool "TI Keystone GPIO support"
+	default y if ARCH_K3
+	depends on (ARM && ARCH_K3) || COMPILE_TEST
 	help
-	  Say yes here to enable GPIO support for TI Davinci/Keystone SoCs.
+	  Say yes here to enable GPIO support for TI Keystone SoCs.
 
 config GPIO_GENERIC_PLATFORM
 	bool "Generic memory-mapped GPIO controller support"


