Delivery-date: Tue, 15 Dec 2026 15:13:32 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHY-002Exi-2Q
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3B161201A7F
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=AndJDnJ8;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UuQ9bELV;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344012;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=WtDaqk5NsES2YxT/Bl6FTFncwKJWCRnL9OKzYhaBXYs=;
	b=IlwzkzaPmKYri+i2lSs4XK7vHh1kgpNe17ZAi0Dis0qeQMBGNoY6dhhilrXw+fcWom5Brh
	93eNXpeMzbYi8TDTgkOlrXlpH5f2OSuJtWApqZqRh7sejRg0jwkq0L8Qw/y73WbHVF7ro3
	Nt8TDai5phvt2ujNfHaXh23+IfprzyvkAq2ICjOwflIn4nk52fhHb/r1UnNXUsUNfD7yA7
	okKjzAGVwVJy8VmCvfy5pVmeODQLJcR1SwQ20UqadybJZ7ySxM9mExo2qbFw/GwkFq8TnI
	5bSQlAPlLEUPXzw1mTxPKghZCkjCggj9UTWT3Mkxkn9Ml5EzCWoG4FYmmd1d0w==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=AndJDnJ8;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UuQ9bELV;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344012; a=rsa-sha256;
	cv=none;
	b=DhhZdnh7C+rpELkkNoJEdZIE//8Hq+BNg4X3WNJ39g4nMfYVKctdcEmE+JOYqw36A/5Q4/
	jLhCcFotbqgsX2Q8boOmfQFbtGywlGs15U42MO17swxvxn2mFAbOvokFwkHh66swon16j5
	vbXDC1Z06RUDppottmxwjYjHpSpmVK7kxUCv7NdLTxXnRzcvbBia4gq868hCKCOQa679Iw
	c0nba/sUOyZmhDLs/1ZCrWS7sdlIlgt9gqq+kL1me0MEfaO1TkG3MYvRumyuVHlavEhNen
	QVDwIfnU5DsF/iviCOY2jS6ZMT9ib7lvlgl5Pi4vpaeC57yDg1j0faxwVJW7kw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WtDaqk5NsES2YxT/Bl6FTFncwKJWCRnL9OKzYhaBXYs=; b=AndJDnJ8xquvlF
	jxOoEkFoWzjGZ0hNjQ1yz1zCcykkDIDAKpfCRQ2obqC9Qg+WWcFI/c08p334l+GOXC7JwJL1GTlUJ
	ZOixdMV5R8VAj6fLF3laNRQNlm3HBv9dEOdGMhdw4vWoQo0NBdQM7iiSKwL8dxnEbNW2T8PENsLp0
	LKoFO3KgaaZ+tn09amWdr6wgx8nDAu0ol2fOqgtUIjt8Yhd0Cnx1V8xoCVaqSxn4f/nCfSY7x3yfZ
	+GzPOr/AWUl2XlF6Qhd+3b/HLm7Kv9I6MrpRRmKm0r9+KePL1Uu7Q+WvdZv2dkvEquOmzCQlDj6mT
	eFICgix+rF4rsAXqL2HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFI-0000000An9o-36vy;
	Tue, 15 Dec 2026 14:11:12 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF6-0000000AmyQ-3cau
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:11:06 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso8690021fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343859; x=1797948659; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtDaqk5NsES2YxT/Bl6FTFncwKJWCRnL9OKzYhaBXYs=;
        b=UuQ9bELVRaIohAB/3tQ5mNFW4yzLnQ4o9Z87zSINj2BPMgw2xEuq04qQDtM7oYcduh
         lU6cCipwFU9WHdmzVrq9pmSlSohKwM6BJXYOWsVyfRbUPTrJ/k2qiTFWYfJxb6efn4xU
         DWQoudokUG5agYqkduAWIfUXWBjocZ9YuGtLzFq4CTD12GtZfbe1Cl486JvzLQKS7+er
         baQj0VKLHojNXkFW/LCPRmZmGBgE7ZDytkFbFtr7gPzHDHWoirbH/6Tj3M+E5as86HSt
         vz560REdQyofkO2M/zKWxpty7aHrFmMXLkE7v48e55FkTJLN72xsVfXm33rOvApep/BC
         AiMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343859; x=1797948659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WtDaqk5NsES2YxT/Bl6FTFncwKJWCRnL9OKzYhaBXYs=;
        b=2jcNdbMcbhPQmJUuhhcTUZ39IzeQnOR0cJM6EY2tWTv5h29J/3rDTCSb4h4H9jkwUW
         0m1V/G0QI1XtVJzP97KPe2rzYz3SxtJe+l7gkPEZLlzAmL0eqhGuYLlSCe26Pl5lAmAH
         RdVbM5/giJTzo3blWWr7NgucZhgkTxvcU84aUTaNoHvI2avNVIjwYj9vYIQW5v3I10S2
         8NWAgzwrzLk+hLdyImsmH+wJpxcymwwxM9fXcCf1x/rY1xjrhPiJRVXmyiqOHH/P6vOS
         qebI2ykGoYfqAk3fqlJtaqZC3B6NtkNX2Egbx4U/SBTwdYUqSxTTcaSgT2FrW1RuAwiA
         RbZw==
X-Gm-Message-State: AB4q+uGyvzTcor+kz+IZi7dQT3xVsrpycRosNvhSTaKLuFg1+3Xcuc4q
	/llGtNzvAHQLJWDtRSPaTBseAHXWYaYYMAeguyrmJ+zdwsKdN69CV3+B/H0q7vlJ
X-Gm-Gg: AZFdTZdDqejwope6rlNhXmlUi/x8j4pkq+bliEoO6+uUYpXoPa1jKAQ9VRcyg9wr2eA
	hKpxPxK7b+tnQ7+JUlho5BixrwUk17Q8iGrBk7KghhRNk/jPNfUmLq8H4P0aG63W1WWF+NW3/v5
	OjIq0CxxT9RJmZLw3bVoKTsq9ogHBOIb+EbZ8NWUKDS3JUkosJVEKGRAl/bqcIQGIillY1Obh/o
	DdahGL/F0P6ZjaqLAlp9fW+JkPae3bsYfUz9j27MHkYRWvZ1KxKEUqTHAnlxbnxFRFl4CTgv+pu
	xj7kHzhzHC1oItTBGr36P96MKhjy1XKVD7nIHzSVx3/fSp902GfgVdhTol56G/g0xhgCUkDzFlJ
	K3dt72FGZzoHpE/3wMFvzIhig6jNeQQCv83YusRNUjQfMD6eb8MBm+wUanjYUMV4CRqRPo/wAJD
	TlpC+9F1E9DPVQrVC6fLR3rVYb2yWRWhvS37BZias6vVoS3JtGgYcVldfyt4D+wGEG5tyOzlKc3
	AG5wjRbbL8IGmXj5A8PZxp/ATTIaa82XpfliTkttiU5xpvlK2CXUYxBxqjDfea/m0zDTY8U9RWW
	TEMNCCEPMLk1x/FuiMWuT/hsmx2aE4qjTVNTjomjwsv1yejMvtwY5fG3bSwv+1+pP7y6Qz6Jk16
	pDxhLqWsDJs3rPnI=
X-Received: by 2002:a05:651c:1b8c:b0:3b0:2e25:9f59 with SMTP id 38308e7fff4ca-3b87572c50emr8358601fa.24.1797343858876;
        Tue, 15 Dec 2026 06:10:58 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:58 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 16/17] pinctrl: rockchip: drop the unreachable RK3399 support
Date: Tue, 15 Dec 2026 17:10:35 +0300
Message-ID: <20261215141036.2225194-17-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061101_561779_D75474A0 
X-CRM114-Status: GOOD (  15.79  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  RK3399 support was removed in 045dc2101a ("ARM: rockchip:
   Remove support for RK3399"), but the pinctrl driver kept the whole RK3399
   description: pin banks, pin controller, mux routes, pull/drive stren [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22c listed in]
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
X-Rspamd-Queue-Id: 3B161201A7F
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22c:received];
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
X-Stat-Signature: b1fnkqypyxcqbkqctmsamganjod1ho1m

RK3399 support was removed in 045dc2101a ("ARM: rockchip: Remove
support for RK3399"), but the pinctrl driver kept the whole RK3399
description: pin banks, pin controller, mux routes, pull/drive strength
callbacks and the of_device_id entry guarded by CONFIG_ARCH_RK3399,
which no longer exists.

The DRV_TYPE_IO_1V8_3V0_AUTO/DRV_TYPE_IO_3V3_ONLY handling stays, since
it is generic drive strength code shared with the current SoCs, but its
3-bit mask no longer needs a RK3399 name.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/pinctrl/pinctrl-rockchip.c | 144 +----------------------------
 drivers/pinctrl/pinctrl-rockchip.h |   1 -
 2 files changed, 3 insertions(+), 142 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index f0cf4b9361..432ceaa62e 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -868,14 +868,6 @@ static struct rockchip_mux_route_data rk3328_mux_route_data[] = {
 	RK_MUXROUTE_SAME(2, RK_PC0, 4, 0x50, BIT(16 + 9) | BIT(9)), /* cif_data5m1 */
 };
 
-static struct rockchip_mux_route_data rk3399_mux_route_data[] = {
-	RK_MUXROUTE_SAME(4, RK_PB0, 2, 0xe21c, BIT(16 + 10) | BIT(16 + 11)), /* uart2dbga_rx */
-	RK_MUXROUTE_SAME(4, RK_PC0, 2, 0xe21c, BIT(16 + 10) | BIT(16 + 11) | BIT(10)), /* uart2dbgb_rx */
-	RK_MUXROUTE_SAME(4, RK_PC3, 1, 0xe21c, BIT(16 + 10) | BIT(16 + 11) | BIT(11)), /* uart2dbgc_rx */
-	RK_MUXROUTE_SAME(2, RK_PD2, 2, 0xe21c, BIT(16 + 14)), /* pcie_clkreqn */
-	RK_MUXROUTE_SAME(4, RK_PD0, 1, 0xe21c, BIT(16 + 14) | BIT(14)), /* pcie_clkreqnb */
-};
-
 static struct rockchip_mux_route_data rk3568_mux_route_data[] = {
 	RK_MUXROUTE_PMU(0, RK_PB7, 1, 0x0110, WRITE_MASK_VAL(1, 0, 0)), /* PWM0 IO mux M0 */
 	RK_MUXROUTE_PMU(0, RK_PC7, 2, 0x0110, WRITE_MASK_VAL(1, 0, 1)), /* PWM0 IO mux M1 */
@@ -1774,65 +1766,6 @@ static int rk3368_calc_drv_reg_and_bit(struct rockchip_pin_bank *bank,
 	return 0;
 }
 
-#define RK3399_PULL_GRF_OFFSET		0xe040
-#define RK3399_PULL_PMU_OFFSET		0x40
-#define RK3399_DRV_3BITS_PER_PIN	3
-
-static int rk3399_calc_pull_reg_and_bit(struct rockchip_pin_bank *bank,
-					int pin_num, struct regmap **regmap,
-					int *reg, u8 *bit)
-{
-	struct rockchip_pinctrl *info = bank->drvdata;
-
-	/* The bank0:16 and bank1:32 pins are located in PMU */
-	if ((bank->bank_num == 0) || (bank->bank_num == 1)) {
-		*regmap = info->regmap_pmu;
-		*reg = RK3399_PULL_PMU_OFFSET;
-
-		*reg += bank->bank_num * RK3188_PULL_BANK_STRIDE;
-
-		*reg += ((pin_num / RK3188_PULL_PINS_PER_REG) * 4);
-		*bit = pin_num % RK3188_PULL_PINS_PER_REG;
-		*bit *= RK3188_PULL_BITS_PER_PIN;
-	} else {
-		*regmap = info->regmap_base;
-		*reg = RK3399_PULL_GRF_OFFSET;
-
-		/* correct the offset, as we're starting with the 3rd bank */
-		*reg -= 0x20;
-		*reg += bank->bank_num * RK3188_PULL_BANK_STRIDE;
-		*reg += ((pin_num / RK3188_PULL_PINS_PER_REG) * 4);
-
-		*bit = (pin_num % RK3188_PULL_PINS_PER_REG);
-		*bit *= RK3188_PULL_BITS_PER_PIN;
-	}
-
-	return 0;
-}
-
-static int rk3399_calc_drv_reg_and_bit(struct rockchip_pin_bank *bank,
-				       int pin_num, struct regmap **regmap,
-				       int *reg, u8 *bit)
-{
-	struct rockchip_pinctrl *info = bank->drvdata;
-	int drv_num = (pin_num / 8);
-
-	/*  The bank0:16 and bank1:32 pins are located in PMU */
-	if ((bank->bank_num == 0) || (bank->bank_num == 1))
-		*regmap = info->regmap_pmu;
-	else
-		*regmap = info->regmap_base;
-
-	*reg = bank->drv[drv_num].offset;
-	if ((bank->drv[drv_num].drv_type == DRV_TYPE_IO_1V8_3V0_AUTO) ||
-	    (bank->drv[drv_num].drv_type == DRV_TYPE_IO_3V3_ONLY))
-		*bit = (pin_num % 8) * 3;
-	else
-		*bit = (pin_num % 8) * 2;
-
-	return 0;
-}
-
 #define RK3506_DRV_BITS_PER_PIN		8
 #define RK3506_DRV_PINS_PER_REG		2
 #define RK3506_DRV_GPIO0_A_OFFSET	0x100
@@ -2726,6 +2659,8 @@ static int rk3588_calc_schmitt_reg_and_bit(struct rockchip_pin_bank *bank,
 	return -EINVAL;
 }
 
+#define RK_DRV_3BITS_PER_PIN		3
+
 static int rockchip_perpin_drv_list[DRV_TYPE_MAX][8] = {
 	{ 2, 4, 8, 12, -1, -1, -1, -1 },
 	{ 3, 6, 9, 12, -1, -1, -1, -1 },
@@ -2794,7 +2729,7 @@ static int rockchip_set_drive_perpin(struct rockchip_pin_bank *bank,
 	switch (drv_type) {
 	case DRV_TYPE_IO_1V8_3V0_AUTO:
 	case DRV_TYPE_IO_3V3_ONLY:
-		rmask_bits = RK3399_DRV_3BITS_PER_PIN;
+		rmask_bits = RK_DRV_3BITS_PER_PIN;
 		switch (bit) {
 		case 0 ... 12:
 			/* regular case, nothing to do */
@@ -2928,7 +2863,6 @@ static int rockchip_set_pull(struct rockchip_pin_bank *bank,
 	case RK3288:
 	case RK3308:
 	case RK3368:
-	case RK3399:
 	case RK3506:
 	case RK3528:
 	case RK3562:
@@ -3655,74 +3589,6 @@ static __maybe_unused struct rockchip_pin_ctrl rk3368_pin_ctrl = {
 		.drv_calc_reg		= rk3368_calc_drv_reg_and_bit,
 };
 
-static __maybe_unused struct rockchip_pin_bank rk3399_pin_banks[] = {
-	PIN_BANK_IOMUX_FLAGS_DRV_FLAGS_OFFSET_PULL_FLAGS(0, 32, "gpio0",
-							 IOMUX_SOURCE_PMU,
-							 IOMUX_SOURCE_PMU,
-							 IOMUX_SOURCE_PMU,
-							 IOMUX_SOURCE_PMU,
-							 DRV_TYPE_IO_1V8_ONLY,
-							 DRV_TYPE_IO_1V8_ONLY,
-							 DRV_TYPE_IO_DEFAULT,
-							 DRV_TYPE_IO_DEFAULT,
-							 0x80,
-							 0x88,
-							 -1,
-							 -1,
-							 PULL_TYPE_IO_1V8_ONLY,
-							 PULL_TYPE_IO_1V8_ONLY,
-							 PULL_TYPE_IO_DEFAULT,
-							 PULL_TYPE_IO_DEFAULT
-							),
-	PIN_BANK_IOMUX_DRV_FLAGS_OFFSET(1, 32, "gpio1", IOMUX_SOURCE_PMU,
-					IOMUX_SOURCE_PMU,
-					IOMUX_SOURCE_PMU,
-					IOMUX_SOURCE_PMU,
-					DRV_TYPE_IO_1V8_OR_3V0,
-					DRV_TYPE_IO_1V8_OR_3V0,
-					DRV_TYPE_IO_1V8_OR_3V0,
-					DRV_TYPE_IO_1V8_OR_3V0,
-					0xa0,
-					0xa8,
-					0xb0,
-					0xb8
-					),
-	PIN_BANK_DRV_FLAGS_PULL_FLAGS(2, 32, "gpio2", DRV_TYPE_IO_1V8_OR_3V0,
-				      DRV_TYPE_IO_1V8_OR_3V0,
-				      DRV_TYPE_IO_1V8_ONLY,
-				      DRV_TYPE_IO_1V8_ONLY,
-				      PULL_TYPE_IO_DEFAULT,
-				      PULL_TYPE_IO_DEFAULT,
-				      PULL_TYPE_IO_1V8_ONLY,
-				      PULL_TYPE_IO_1V8_ONLY
-				      ),
-	PIN_BANK_DRV_FLAGS(3, 32, "gpio3", DRV_TYPE_IO_3V3_ONLY,
-			   DRV_TYPE_IO_3V3_ONLY,
-			   DRV_TYPE_IO_3V3_ONLY,
-			   DRV_TYPE_IO_1V8_OR_3V0
-			   ),
-	PIN_BANK_DRV_FLAGS(4, 32, "gpio4", DRV_TYPE_IO_1V8_OR_3V0,
-			   DRV_TYPE_IO_1V8_3V0_AUTO,
-			   DRV_TYPE_IO_1V8_OR_3V0,
-			   DRV_TYPE_IO_1V8_OR_3V0
-			   ),
-};
-
-static __maybe_unused struct rockchip_pin_ctrl rk3399_pin_ctrl = {
-		.pin_banks		= rk3399_pin_banks,
-		.nr_banks		= ARRAY_SIZE(rk3399_pin_banks),
-		.label			= "RK3399-GPIO",
-		.type			= RK3399,
-		.grf_mux_offset		= 0xe000,
-		.pmu_mux_offset		= 0x0,
-		.grf_drv_offset		= 0xe100,
-		.pmu_drv_offset		= 0x80,
-		.iomux_routes		= rk3399_mux_route_data,
-		.niomux_routes		= ARRAY_SIZE(rk3399_mux_route_data),
-		.pull_calc_reg		= rk3399_calc_pull_reg_and_bit,
-		.drv_calc_reg		= rk3399_calc_drv_reg_and_bit,
-};
-
 static struct rockchip_pin_bank rk3506_pin_banks[] = {
 	PIN_BANK_IOMUX_FLAGS_OFFSET_DRV_FLAGS_PULL_FLAGS(0, 32, "gpio0",
 				    IOMUX_WIDTH_4BIT | IOMUX_SOURCE_PMU,
@@ -4016,10 +3882,6 @@ static const struct of_device_id rockchip_pinctrl_dt_match[] = {
 	{ .compatible = "rockchip,rk3368-pinctrl",
 		.data = &rk3368_pin_ctrl },
 #endif
-#ifdef CONFIG_ARCH_RK3399
-	{ .compatible = "rockchip,rk3399-pinctrl",
-		.data = &rk3399_pin_ctrl },
-#endif
 #ifdef CONFIG_ARCH_RK3506
 	{ .compatible = "rockchip,rk3506-pinctrl",
 		.data = &rk3506_pin_ctrl },
diff --git a/drivers/pinctrl/pinctrl-rockchip.h b/drivers/pinctrl/pinctrl-rockchip.h
index c86929fea0..a783c98c58 100644
--- a/drivers/pinctrl/pinctrl-rockchip.h
+++ b/drivers/pinctrl/pinctrl-rockchip.h
@@ -197,7 +197,6 @@ enum rockchip_pinctrl_type {
 	RK3308,
 	RK3328,
 	RK3368,
-	RK3399,
 	RK3506,
 	RK3528,
 	RK3562,


