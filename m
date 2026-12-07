Delivery-date: Mon, 07 Dec 2026 15:12:25 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaZS4-007Jw2-35
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 15:12:24 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6891E201911
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 15:12:20 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=FVzFiBrA;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0R2pYWlR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796652740;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=XIRo1goF6t5yD3GV3otvQjAIR3mRDYtUKsM+FO2bdvc=;
	b=fW5pPcHcz4dYK7OXyijpKmDV6J9KnUEUNYAU8TcVkowpdEG6B8FOGtoPj9zYkViPtDaltF
	BmiFgAA6jLqtatMIxlpv2v0K4n5S3YRFV+XcVrrSmcltc2QGSmYXS3FeOEa6i9jHFDK1df
	20sXNfQMK0mcbu1TUr6TGJjtbYKjiJwS2vsNWOcK61Hvkjg9ri7brL+XZ4r6l7S2dSEFOM
	9ehk1SHgcheVn2QzWBo+nGmlBhAlxDWlEicKY0XKgT27uvulpfabEJyLaxajwETVX6jiEG
	8V7qVf8YVh7j2D6HmGbSYlukFvtfAsrRlfyralF3/1r+U2onCcnSqWkcnyIW4Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796652740; a=rsa-sha256;
	cv=none;
	b=Y/jZIPPmNFbByWlkUUF0af67DQ8KhrTxP6cwanf66yaSzYQ4uqkS48ATwxMlTHosK91Xnf
	ax+Q9VSr/taG921S4eE85nisGbBTIGBUZCFEL8cVtkpjG/62NLP81YgQoTIrsnaR/pxLME
	csAd/THlUXKCDylw1j8jidqo/VsX+h5gpb81ALf0QdgJxbaX15DcfXEbsBkl6Gnw7s+d+I
	7xF4iJCs/JD5gdIdxRwh1hmDM9kBbyBtjRRwj6hNVbyroUYYR/HnMvhwg5GED6MYcHECfg
	H8DLm0P7KYDmFt4AztYbMhzRoToYEble0hit4PpQ3TWBfOUGLCN7vH0SicACOQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=FVzFiBrA;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0R2pYWlR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XIRo1goF6t5yD3GV3otvQjAIR3mRDYtUKsM+FO2bdvc=; b=FVzFiBrAqFq4G+bpJINlCQ0Rem
	tAGhuThrH9g8c1ImaCzGg01OFIQRnaZBqcrnGk0GU9Ge/AMQXKZ1u5GugDYLiyQAKwV7N+C5lw3rM
	q2UnkZe8GwhTu7RIuLMgK8QB1XlHh4kqjPsG1XfDFA9uolMzNm15hbImZgXL2FXKejZ/8fw8RyKLb
	2LSEsl8ay0xroaNvOinE3+pi2COqMGXyCONMd8ko/ukKKZro0FQirT9Yh7/1Zc3nJug/2URq27PL/
	HlHih2BerK7wlUZxCMU9S8T5NTABkNiQU2i5PkJ1A7Gwe61HTIdFfmquLs0a2LmhqIoUmbd1PyNnH
	UNBIBQhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZQr-00000005vU8-0gRi;
	Mon, 07 Dec 2026 14:11:09 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZQo-00000005vTM-2FrY
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 14:11:07 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2246353f8f.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 06:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652665; x=1797257465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIRo1goF6t5yD3GV3otvQjAIR3mRDYtUKsM+FO2bdvc=;
        b=0R2pYWlRp4/X7paMScUSRZWm53XschimCXmsQq/HIb6HE4zHltVFqUz0CCbLipEyaM
         +Yqth4KO1ACcursSxBzbjqSD5NCi55tgxnqm0Mgcdn19Cq7/pqOxPpLgmgIzJa4kbez/
         EAz6p+Kx85PqpIwkclFlU7UKUwi9kvFojzFczqI4EJbI6yC6ExWQ9+ySYwzPOv0UW8Ly
         C7NFwLHX8fone0itJGEalnekK6n3NVYuZSczxfmGsiKe8A13F70fHxCIszOKd1yjGKMC
         fJQUbv9VUVeGO39FQgSLFzVy4dwiZ0qb8C+v3TaA35ndEHc7n3IMdPQi3uDEam/fOEOC
         j1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652665; x=1797257465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIRo1goF6t5yD3GV3otvQjAIR3mRDYtUKsM+FO2bdvc=;
        b=qrzWDwWL69a3umhuhYjbDiY8Tjbt5+LZj2OBBkVv8cjYxjrWP9Kl+v6PPJJeGfz95e
         XrWlTHp0Ln1CaX1GtEEBPvEWleilewMqF9fUUw0MRWyx9OyYHcoGAYlUqd1T3golp/Ij
         j79YS+D3KehPB4zFDjrapKEdvtWio43jtE5JRzEEbovl4HivYvdLuFmOAsAhwauxHA/c
         TnaeeLGMrcHLNnKnV1Ww0EgzQMP+mn+po3qI0q7odrppBnTtNk2cQM8VlT7bKb3LPzCu
         fMdWM4oyr4P92dCQUA+Mqzj8uMHj4cvONv8r0s/IE2hfAs5KrxpMm0eMoLEu2AM7WSqA
         1zVg==
X-Gm-Message-State: AB4q+uG6m5S3mSmb25ZPVMlt8wjSEuyxIqYCTVmSxXnMIffVnCPxZ6bN
	c91q9CRR2l5e2y/WFVeGzW3vocH2f6MVRwvOfMUThmBNZU3GB2VNwPx0TktOMoXD
X-Gm-Gg: AZFdTZf+k8/4BL/N8EjKHJhW9M9hhsstVhSeQS4q3cj8zx/KlsMI6fEQtDw6YC5MYzE
	khl21AewkDXlgfZSx1XQzS95PkTH+NsuYDWj0pXW8yT+iT8S/yWGsYsvYggxCa9g0rwAkeeBfXj
	FBEOA91UGi/RQ2V7eExtPaiAuvAnrS8nJYVUIbibpABWMlfE2UZ+TYiMMykEXjZTcF1/RUVU3Jk
	qyh8GbjN8J1Uots0vezzP68eDUWdQJir6AuANm9VXEpnoKAY1ZAE0X4QZk0jSDTxvJ8tEFjqpjr
	iVVw36KQ9AjEVrn8FH913DT2rZKgGhjy7zlCce0CWxAHt+w5VUgmJtIm2EnfNZBDfWCrX9FEYn0
	g60gNsZD/yEUIVBiM1zkoIbV8HzO7JvvxChfyH/il2ooOFy/ZlBVh4nxKv5MgWYXODVK6VZAsGw
	kvWBz3hVCJT0mK8QD/YQFW/gz0JQdNjB6eyVw8k4Cy+BkyFZELWV5cyAl14lgQ6jbb5tLCEQyp0
	InWhlTH9Mh8yfFpcAgPw3/Xe+RAPiJsCHMitYFHgS2n6uWCHSCMFA0IP4nIa6gEzVrdG57wXlwo
	qq7K0qsiqlG5Mcc59g+Zpkc7YHoOMLbnKA==
X-Received: by 2002:a05:6000:2c04:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4d1e9c157bfmr20992579f8f.39.1796652664638;
        Mon, 07 Dec 2026 06:11:04 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm25067004f8f.35.2026.12.07.06.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:11:03 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] mfd: rk808: support the standard system-power-controller property
Date: Mon,  7 Dec 2026 17:10:58 +0300
Message-ID: <20261207141058.2166034-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061106_614797_F24041D0 
X-CRM114-Status: GOOD (  10.94  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  DT prefix-less "system-power-controller" is the standard property
    described in dts/Bindings/power/power-controller.txt. Linux made it the preferred
    spelling in 2a46cd97f401 ("mfd: rk8xx: Add support f [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:436 listed in]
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
	BAYES_HAM(-3.00)[99.98%];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::436:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 6891E201911
X-Rspamd-Server: mx1
X-Stat-Signature: jswjgt71jj9qndbbc1qyaxs35oha8jp8

DT prefix-less "system-power-controller" is the standard property described
in dts/Bindings/power/power-controller.txt. Linux made it the preferred
spelling in 2a46cd97f401 ("mfd: rk8xx: Add support for standard
system-power-controller property"), and all upstream Rockchip board DTs
already use it: rk3568-easepi-r1, rk3588-turing-rk1, rk3568-radxa-cm3i,
rk3588-rock-5-itx, rk3588-quartzpro64 and others.

In barebox the driver only tests the vendor-prefixed name, so on these
boards the RK8xx poweroff handler is registered with the plain default
priority instead of the boosted one.

Ported from Linux commit 2a46cd97f401 ("mfd: rk8xx: Add support for
standard system-power-controller property").

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mfd/rk808.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/rk808.c b/drivers/mfd/rk808.c
index d55bf10155..245d75e7fd 100644
--- a/drivers/mfd/rk808.c
+++ b/drivers/mfd/rk808.c
@@ -356,7 +356,8 @@ static int rk8xx_probe(struct device *dev, int variant, struct regmap *regmap)
 	rk808->poweroff.poweroff = rk808_poweroff;
 	rk808->poweroff.priority = 200;
 
-	if (of_property_read_bool(np, "rockchip,system-power-controller"))
+	if (of_property_read_bool(np, "system-power-controller") ||
+	    of_property_read_bool(np, "rockchip,system-power-controller"))
 		rk808->poweroff.priority += 100;
 
 	poweroff_handler_register(&rk808->poweroff);
-- 
2.56.1



