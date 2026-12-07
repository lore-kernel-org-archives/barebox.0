Delivery-date: Mon, 07 Dec 2026 13:07:15 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXUw-007I5z-3C
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7479A2022D4
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=37Z43vvn;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Y680V/8K";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645234;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=xE6S+sMuAAcSXX99zrab9/K2BQ3No2h9sSWlG3kKbbs=;
	b=gc2Pe/eV3RC2Foh1DaQZEyv102LTGvgvlUI8+aNL3gIFUMEMW+ir/D8WPR7XjBIVuXTRWC
	urY1KoPp8NRKzGogKRSfT0Et5h6WPAj2TcqVrBtiahNfovlONRYsPN22fch1m9pR4yvzRe
	N1T6Pv8AayefoEM7AExxWPreNMiadlTObpf3iqwwDWOeoKVX/UwLRBZ8Gscs+hsqfAN/k1
	blhE229bD05pZq6XTKoIzM9xO0XpiU/5sxd1MLP7c93us92pG68fZQRdRIAq1djHARlWrW
	6CG4vbuX2F1EnUqlmFcHqkUvtJzf4YgddgbMu9gAV3Pcd/yMLtH4qiNPeP1FHQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645234; a=rsa-sha256;
	cv=none;
	b=Q1HKihWRjeF6hJUnj1LdTsvHfMxkQ0foM3/H+KPJqO0fWk2X+HIMvveFXMMQptA4Nyik8t
	5HyH5kiIF3TqUbsLX0SPAqJ9FI35U7KRCnC+z9D2fMc1r4lT5t7IdmzkH6zmRTNHETXoMU
	u/JuJm++7zDMmxCktluwb4mOdnoLj7WinB8YwCFBtsTZqVwV/dcXkXd5PVEezLvTGwTuib
	Td1eH41VViXxQKXY58i0FwLfDJ4wqWixrzoGUgCZa2u1onrdbHtdXpQ6GdaGNA2BP9NaRZ
	yYXNojkls3nHGbUaNgLHCXHOcQQlW3fpIp5ag2lP6FpTU7eHxTVAaecrcuK52Q==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=37Z43vvn;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Y680V/8K";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xE6S+sMuAAcSXX99zrab9/K2BQ3No2h9sSWlG3kKbbs=; b=37Z43vvnQfM0Tj
	jbGqJcZNzs+A4Az7oZQx2/K+/wWJs3UE8uKvkx0CE9nPc+R5Sp5yVHcIdhHzHIgJxlUeQWkC+Fsbt
	xgGtaS4Tryat+jlW2kANK5SdqrskKI6n1ZolCJpHfrLIh1p9cws3zHOo3mTj+iY02j4fx7aKnItoZ
	yftCO72Yt93VAr87S24Bj5gAYFJbGVkw1KZ6/WNcciN2TCJskWdWn57NL2MH40o32Wh2Kg8KjlLnD
	iXEY9ebuRS3aE+1zTw6v7m5rSSJVWaYuUpBjR6GLTtsMnUqkiFp0dkwkPAMOJtWcAPxa5FXTY9PH3
	P9WaUU+WuOlrF2L+Epmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQF-00000005Urq-1KM9;
	Mon, 07 Dec 2026 12:02:23 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQC-00000005Um0-12AB
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:21 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso3875868a12.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644936; x=1797249736; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xE6S+sMuAAcSXX99zrab9/K2BQ3No2h9sSWlG3kKbbs=;
        b=Y680V/8KqyNxWtzYocZy0apk0s/7FZ9r2ldJ5cB5dEeiKoiOOx/Wgcw8rX7szkfpvA
         nzi0gwkVAcfcKB16+KICwSSblMFpRRa8+ui5l3H3tFdYKEyChhct9j4s4XWeA87U/Sd0
         AhBK9uzoi4zXiuQzoKDRwf02t+3ihEADqSZ6EQLajodO59qyO6j0GqIlB0p2mi3mpbNz
         jjS2ep8itb4GnmBeWiHeqzp4ZxFB8dHd+sW+cxSUEC07jdMNvx6vhTOlG0/ogSobpmpM
         xDiyZ5Dd/bXxnw1BC6dSdMCdv3rXTZNQ/BN//Q4yKZL/xNegwMkboWjQq25NmgbsHB1k
         Ewbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644936; x=1797249736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xE6S+sMuAAcSXX99zrab9/K2BQ3No2h9sSWlG3kKbbs=;
        b=nFMHrXV8W4VoibQSvZF3qXT4hvfyDq9A/SR6OLFXPeSUgC4O7IXnIumu22lsPNASLE
         dCgKQgq4/9uLg4C1pDZ8wTsPxM6wPYtzmFChc0MOhkgROkUyUFkWFmST9BZgeimLlcDa
         02A6s8pmCsOVdx7XujkdFtUMoJanHmVW1TXcdqC8fTL1UDgpAjmynX9MpzyQjgxBoYdL
         l00mq5jO2UUewGHP5oloBsfYDIem166s/UkIZAOPcrBuLfnmaxiz4tCV7hW1TdzeO3wC
         kzG5K5H8nDfz9aaM7PHO8SYHXmbdsFayGL5ymPWSBXIEuEabBPyugTPNYyDuLYNSwOPi
         +x6g==
X-Gm-Message-State: AB4q+uGMdrefk16YzMFX3vfX8Xn8//27Mdn9aveDvXL3qkedwVTsBoN7
	Rql2M9V/LN0Q3YvFffyOSfaSYGqDNopkwjHCSanbMLjwqw1YLFy/qc2CS49ucPDZ
X-Gm-Gg: AZFdTZf2n6CiC+O6PyWfRP3DYz3zJbSjrOnGQN2BQH9hL6WolHcCgWuQAX9JYlXnUMG
	m/DIWmozG7e72xIpXiHMmeHnGXorCPpEWivKfgfBos4oLNBAaYOSYSbzPOGSI718nF5/nXgKcKP
	jWJVpJtbqykAEb3MLP15TUuQHndquG7hi012xiW+dI1NCyQGKArD2BRRWyzDvtMhe/JXJlo9kdL
	RiRSm4KNOvfRXt+BFj75NTUfdx+bCgXMkqP96b9P0Ghhq4iTZPAaon2rFg4oC1TBF0Ba8+PMr3K
	KkQ/ZwR8spERnRoKwDDrDUynzMdzCHpMYYK6TYws6WeWTQh71+CqKa8ElErEcOUH5AMPPvXsCN9
	B9EMJ8m6xYohRmMJgm/xByTkukr8JhWDmuEGjd5/tjuYueCjj8EZP4dSFnWrmVU3uD5HTNOvpBg
	1jKolJ9FG+6OHQ1oZ/xRblHE2sZOIMQCpsML/+vx9knMX/S+WOfyHHr5YrFpQI3N3GJAbYNH/OQ
	MD1fxHwcXoBHJ2vamnAwm070MA/FbPQVp/rsZRRH3VmSrsPgU+iV9+y617Ff3oNP3ngiWqHsuox
	7BPTPn3XUtIZd1na2m7hRupBopiw/06B1w==
X-Received: by 2002:a05:6402:c74d:b0:6ba:583e:8ca6 with SMTP id 4fb4d7f45d1cf-6bcc1c0d108mr5515405a12.30.1796644934416;
        Mon, 07 Dec 2026 04:02:14 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:13 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 04/30] net: ksz9477: allow building with only one of SPI/I2C
Date: Mon,  7 Dec 2026 15:01:39 +0300
Message-ID: <20261207120205.1383217-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040220_315416_745B8793 
X-CRM114-Status: GOOD (  14.82  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The driver can be probed either over SPI or over I2C, and
   Kconfig spells that out as "depends on SPI || I2C". The code, however, uses
    both buses unconditionally: device_spi_driver() and device_i2c_dri [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:52d listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::52d:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 7479A2022D4
X-Rspamd-Server: mx1
X-Stat-Signature: ff819znpgcp46pyombuwy7qnadm4ms85

The driver can be probed either over SPI or over I2C, and Kconfig spells
that out as "depends on SPI || I2C". The code, however, uses both buses
unconditionally: device_spi_driver() and device_i2c_driver() expand to
nothing when the respective bus is disabled, leaving the driver struct
unreferenced, and the regmap is initialised through regmap_init_spi() or
regmap_init_i2c() without any regard for what was actually built.

A randconfig build with CONFIG_SPI=n, CONFIG_I2C=y therefore fails:

  drivers/net/ksz9477.c:491:22: error: 'microchip_switch_spi_driver'
  defined but not used [-Werror=unused-variable]

and the mirrored CONFIG_I2C=n, CONFIG_SPI=y configuration dies on
microchip_switch_i2c_driver at line 498. Removing just the unused structs
moves the failure to the link stage, where regmap_init_spi() is undefined
because REGMAP_SPI is only built with SPI.

Mark both driver structs __maybe_unused, like the dual-bus MFD drivers do,
and guard the per-bus regmap_init calls with IS_ENABLED(). Both single-bus
configurations then build with -Werror, and the dual-bus configuration is
unaffected.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/net/ksz9477.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ksz9477.c b/drivers/net/ksz9477.c
index 950eb89c09..5eefce3bf4 100644
--- a/drivers/net/ksz9477.c
+++ b/drivers/net/ksz9477.c
@@ -391,9 +391,9 @@ static int microchip_switch_regmap_init(struct ksz_switch *priv)
 	cfg = priv->spi ? ksz9477_spi_regmap_config : ksz9477_i2c_regmap_config;
 
 	for (i = 0; i < KSZ_REGMAP_ENTRY_COUNT; i++) {
-		if (priv->spi)
+		if (IS_ENABLED(CONFIG_SPI) && priv->spi)
 			priv->regmap[i] = regmap_init_spi(priv->spi, &cfg[i]);
-		else
+		else if (IS_ENABLED(CONFIG_I2C))
 			priv->regmap[i] = regmap_init_i2c(priv->i2c, &cfg[i]);
 		if (IS_ERR(priv->regmap[i]))
 			return dev_err_probe(priv->dev, PTR_ERR(priv->regmap[i]),
@@ -488,14 +488,14 @@ static const struct of_device_id microchip_switch_dt_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, microchip_switch_dt_ids);
 
-static struct driver microchip_switch_spi_driver = {
+static __maybe_unused struct driver microchip_switch_spi_driver = {
 	.name		= "ksz9477-spi",
 	.probe		= microchip_switch_probe,
 	.of_compatible	= DRV_OF_COMPAT(microchip_switch_dt_ids),
 };
 device_spi_driver(microchip_switch_spi_driver);
 
-static struct driver microchip_switch_i2c_driver = {
+static __maybe_unused struct driver microchip_switch_i2c_driver = {
 	.name		= "ksz9477-i2c",
 	.probe		= microchip_switch_probe,
 	.of_compatible	= DRV_OF_COMPAT(microchip_switch_dt_ids),
-- 
2.54.0



