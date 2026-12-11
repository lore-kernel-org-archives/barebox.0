Delivery-date: Fri, 11 Dec 2026 16:14:18 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc2KA-000uDI-1p
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 16:14:18 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EFF46202B0E
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 16:14:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UiPqf3Av;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aih2s5+J;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797002054;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=RBXDaO0Mv52Vu8pskNKBBGIYe0GGMsHSPF0ij+cLcXs=;
	b=YZdwJKIqtR3qBU7EfPM5kYqGeDueUVejieMF1G9WwquyGvgCggE2k8RXQF/41zIea91JPJ
	RmQTcSdwErFaYRXMPwUZLhvONAQg7BGkIjCj72E39jxyJe/Q6phlctJwhICKQxfXJ6jZwZ
	C6ZiOYMPAj14MUx6wHLTqJBh2CCKrp0Famf80ZIipEO9vN2kroqVjuOnU/X/vWyprZvFaL
	FWH1CVDcuLt3ZZiCf3r2WXlOZQASy6B61Hnl+duoB2owBL0V/gVpD+UqUaVFRU6RCstf08
	QNcEG2AJ6mvecp53O/mCoOwBdzgZqKpKsR0kJiXhLurTBeMWIeeqvo6IMiUXZQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UiPqf3Av;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aih2s5+J;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797002054; a=rsa-sha256;
	cv=none;
	b=J7HOAVbqbUTQRXsDc+/SoRTe0nziTRWwAMeM/+1k25upxwX9P1C76xALgfG04kA50gDEdl
	VjQ7GJqClwcd+pXtyiz4IoSW5+3NfPcPeAosuZJ1Ehl76pot4TP4SAy0p3TMPhsl3GtQCo
	O9tLRWWwStFF6gSDFuSsiWbHW0vKcJ+nrTIQcSqRfcvX30gxr2ZuwV/cvif7GNcs2idTVo
	Fs2wGfp1gPnV+eb5qi21QirTEg3Y16m3DwSI9tDW5i/VH6hNIxc7UUm4ttDifAMNsVKqpX
	xP19Uv8b+sbw3eAkuGGQE+dPlgVc8DDYoSPoXV+QNeDl1Nml8Wfq5AkCH/BkBQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RBXDaO0Mv52Vu8pskNKBBGIYe0GGMsHSPF0ij+cLcXs=; b=UiPqf3AvaxyIRVPjOnvt1GulKC
	/BpxmaDSYbrqfTgWsn/aEm4FX0dUEpUuooWc1xEY7dAPNdWrpRoXhvqO8SqsoET3uQgsMR4VZ/nFN
	h45rO69sSCvnCuxB/n157d8qjwzhbhZNuQR71n8O9G0IGTc0A/cXj/Tp9xGDAGXRzOmWpSRggOOLg
	JrcpW0PMPzLU6l0UrpbIL5SDGWDRT/Nog7IYUWq/pQQl7wPnoi19aTUVMhq8vsNMc4MawcP0xGJ2S
	aLqG0Whk/KXNGbdGtK3KPp4al+BOxFapMdk9zvbBsASetkoEmy+kgSq74zXsVYyWIOdiGtmTSTYa3
	FMZGlzuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Ik-000000017S8-2GMP;
	Fri, 11 Dec 2026 15:12:50 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Ih-000000017Rj-3N0g
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 15:12:48 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso508233f8f.1
        for <barebox@lists.infradead.org>; Fri, 11 Dec 2026 07:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001966; x=1797606766; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBXDaO0Mv52Vu8pskNKBBGIYe0GGMsHSPF0ij+cLcXs=;
        b=aih2s5+Jk79FcUVdC1uzlqatLdyfhiVKjqf9iDojNfUn6n+ClHJj5eBXYBLMRDxf5K
         LDKBxc/q3Or7cAVRgZt//SJxGiw1ARfwbC+D6bE8p+ZgN2YkSkcBRq6s7jArDqGKMnY6
         7vKCEEDBOQMye8EIC1t3ewyBMqFXi+vmThs/nqIsCazbnjXWTWTrcVfh80iHZ1irNIR3
         vieJaejeY/Osjk5jjvcxFb6+rWoaamkcHUBNRF3Nt10qKGehZNzeP7ZP7Jb3L8QI9Prh
         3g2tQv52MrBFKxV4/mXfGuRz5bazgYTdX0wkvFca7atiCIbWv399901peYf2AI9jT/ev
         fNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001966; x=1797606766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBXDaO0Mv52Vu8pskNKBBGIYe0GGMsHSPF0ij+cLcXs=;
        b=JXowfSPnvjqw4N9/jajAO8yT8Cmy4EAoaRjfcnm4Hg+K5b7o8d6Hj5LGEQriaEw3Kl
         wD95zThOpzo8bgFrPF7skAv2rYcq3DZ2+damuZt/CaQw1Zh3jlSwGDYs5zCPAXy0l2gC
         OCcXD++ODB3K+MxKadIBNHN8VcuTot0QjBHnPLBQSLxYLD3aFQ3wZT4A2XROCYBCX52z
         C7vmt2OJ2AqFeRwnZq82pQcOBQl+oNFqra4mDmykoaZbFhF/5V30xBUWmsRBVJNLOsbB
         02fuIyDhY8Vgjp5x/xhcXCSz4dNJ4tS018er+f8E9GR/+NqE34YPgG8/VAiu5eVgj8CJ
         fgBw==
X-Gm-Message-State: APuU4Z8zelGCydHJe4vkPI6VFGPdwRukO3Kn7ALay8YZXQSQ8IAIVtos
	LMMzOzgi+ItrssbrYKAQLMcBXccZcYw6nLr4SkNn9ShWTqeBRNDCeOTE8/EAFQ==
X-Gm-Gg: AZFdTZf4R5dIgR8I4XJijK8IMvtR3Rkzl7ZO7Q2wjeiNHxopdM3yHG1Xyb/qGmSYMal
	c4gtfwcvQCaIe4d2nLjuE5z+VUHb3A1U1BiZMjsSctZfwlI5L4ibaHx4uojWKrOQXTq8KYP8kys
	RpKRLRYnVZCCaSFSe2wHPzrZxo+MMQjC8yk5p/NdBhVZrlIXXb8pqPDJt56vKjpltdzKGTVt9G/
	jHyXtVCLRMyxZA44aVJC0Ff0M5F7F9d3v5vNq5RF5FX2hMGZ1HAZMaZN7YA5LSVPCqYijdO8+hu
	NLs3Xwdsj7Gni1EOk4cj/6UzjOzslimblnntqmkTdRPjXvWNyw4TZSUv5Mbfw2GI7aBf6kHcf0/
	OsY2Aq0yK4b04Znkzu3JX/QRzxOIBC71zm+k20RiFPm2woYMRneFBV/bfPJ9O1W6w/lHBQosvH8
	86PsUMzzfJzjNp1sjZw8FNwQm88pw6aIUq0jPEAxvSfDpq/chtIk7skpvpPq1YH3RjTiKqLA5kn
	DIVahjGH+wmkDZKAfXZNIsHYh52vLkj9L3rA8CGJaEyncKeBA+GaA6YUVvDQpkbAkl7kgpfwSPm
	NPMqOVocJYDLVek2jjJOfTC7ri4UUg28OIf6iHir2yZ9TOghvhwDEFI=
X-Received: by 2002:a05:600c:818f:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bc2c958f25mr38109985e9.16.1797001965629;
        Fri, 11 Dec 2026 07:12:45 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3f7dc4089sm2939100f8f.42.2026.12.11.07.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:44 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/2] w1: gpio: request the pullup pin instead of the data pin
Date: Fri, 11 Dec 2026 18:12:33 +0300
Message-ID: <20261211151234.2819178-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071247_843410_60A378DA 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  When a pullup GPIO is described in the device tree, the driver
    requests and drives pdata->pin a second time instead of pdata->ext_pullup_enable_pin.
    The data pin is therefore requested twice, the pull [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
                             [2a00:1450:4864:20:0:0:0:436 listed in]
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
X-Rspamd-Queue-Id: EFF46202B0E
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::436:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: jc9c41ky4eymwzokq48aw8beekok8rc7

When a pullup GPIO is described in the device tree, the driver requests
and drives pdata->pin a second time instead of
pdata->ext_pullup_enable_pin. The data pin is therefore requested twice,
the pullup pin is left unconfigured, and the second gpio_request() fails
because the first one already claimed it, so the driver never probes.

Use the pullup pin for both the request and the direction change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/w1/masters/w1-gpio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/w1/masters/w1-gpio.c b/drivers/w1/masters/w1-gpio.c
index 20f79ae8df..788fed7038 100644
--- a/drivers/w1/masters/w1-gpio.c
+++ b/drivers/w1/masters/w1-gpio.c
@@ -101,11 +101,11 @@ static int __init w1_gpio_probe(struct device *dev)
 		goto free_master;
 
 	if (gpio_is_valid(pdata->ext_pullup_enable_pin)) {
-		err = gpio_request(pdata->pin, "w1 pullup");
+		err = gpio_request(pdata->ext_pullup_enable_pin, "w1 pullup");
 		if (err < 0)
 			goto free_gpio;
 
-		gpio_direction_output(pdata->pin, 0);
+		gpio_direction_output(pdata->ext_pullup_enable_pin, 0);
 	}
 
 	master->data = pdata;
-- 
2.56.1



