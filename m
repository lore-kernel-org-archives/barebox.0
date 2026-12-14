Delivery-date: Mon, 14 Dec 2026 15:56:23 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd7TT-001v6p-2o
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:56:23 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3DE17200A6A
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:56:19 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kmf1nvlR;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=czqSF2gP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797260179;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=dvwIQBNm/O94wMdbHrhxUX0HzQjab52SFZyu9+fj7qo=;
	b=SiZ0X6kwHYyIR6hfUTBv+J8FFh4LZ0KBj3BBtyJW4Ahrzvqbd9l/9NtBtpL1Mhh+Tm6vOt
	g4MI1UdS9u/Mm1Hx4bFWuoF1OlqtukKYBVlPObjgAMgzBP65RlrMweYNXRrgXxwi+TiGSu
	D6CdSqpYwIhjJ1CwB6VdTeOs1yR9wMgP2fEVHJMh93pCD54Ii+vIEd/tDGucocVs7rTyhD
	5gUfxRthHyf0dDHWZVuNlxmH3Ar5bEoUj7PufcIlinA69d0njeTHbfgAxmjuFPICW4Y/Dn
	br+jjhLoDYNqx+GG8pCJRi6MrkGAzKr4+v/5WMlfT/rbWS+r8u7GwP1oOrjRYw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kmf1nvlR;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=czqSF2gP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797260179; a=rsa-sha256;
	cv=none;
	b=EVfA2d+ON5rNMiRu+WtlZ2wGYGTghXncE8Uf0wc2eKOkl/1vMaKz/rb/b+kq5wZQp+7Z8r
	zXCoZUevFNl80iZEC02XOsQKDuy44SCa5o2nYxSCFBUubYJu+S45aTfVo0/u33te6PM5iY
	s2o2tR/ksyFviMLrNlnUth/s3d6FHh1+q5r+FBPEwi979epx35A7OvdEzAVTP56Rewm3ag
	XjCCSCk2FBQB4RWJ35vV3k3hnI7cgdBuUrmolXPUvkEpChZ0SmfIO1C/pnvgvz1fYj5Hlt
	gRR4tR/o0VaDh3TZy3VVZOnhYKZoAc9G/jRHhf/UwNjG0CfYBLdeNqIJ8kGYag==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dvwIQBNm/O94wMdbHrhxUX0HzQjab52SFZyu9+fj7qo=; b=kmf1nvlR3heIur
	TQY1h/fva8hoEdO3I3e2lwnnwmI4IvttNMuZIiZKGh6D+gzLG/8HP5/WESF/OIHaQ1BQSzDVNyw3G
	7pgSL24+0mVqFTL3iTkSEE8/gH5R2TEC43dbz4YM5RYXYbBmri9TdBCwd63dlLuR0S1YdYpdQekRY
	and3itYlkDODG5VJz2w80Z2jhHDqpqWN3WbkAzc7LBqC1Q6/9moiCARyKCh+JTu7m4g5tqmAuLufa
	XW0p04shTqkNANtBuC0r+BSzli1TGgGVJ2c9H+RXYVquWKJu+QLjxLEyOgiTQ2o5ktT2QSKGJaQoZ
	wXI90zyXNaoUoPw03LaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qe-00000007nX6-3RFY;
	Mon, 14 Dec 2026 14:16:16 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qb-00000007nRf-1Glv
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:14 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24941345e9.2
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257771; x=1797862571; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dvwIQBNm/O94wMdbHrhxUX0HzQjab52SFZyu9+fj7qo=;
        b=czqSF2gPgWec9euIa2DIlTQE64PKQPK2wb6M/ZfWIIZAiWwxTfwkgwM7z2YepKy+kK
         GxHq8osHaxt1g9f6Y7Cf3SzVCIc/dROgV48A3A8wES5EnTJ7+/HRcEHGlSneozLUZEJI
         rs7U1ZSIjI+5uw0lwkPyYqwc5bgdqZIzw7dhdg+3tchp+TUoqJQjf5Li3BHMgwNgJ7e9
         M7GzKzwqpkmyZcPfp9QTKGQVw7jmAjsbRBptAqRCEHj6Fp+wAWRBfGryxuVceJ3W31tq
         bfmNSslAyYzqqsjhh9Liu/rNHEdG6ujx4vp5SRGaA3kjMdtdUhw0A7IoaV9MHgQUMrxg
         jdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257771; x=1797862571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dvwIQBNm/O94wMdbHrhxUX0HzQjab52SFZyu9+fj7qo=;
        b=Z7OWEbqZH934soYomc2rtoNvroy+4MyoG9EK3dwj78a5z89MnUIbMRaYuTLGfFDFE3
         vGg5KtWv5eSVfeIN61rrZO4N2+3LPfMCnsOxgdHEG6/MhjJ9DXGObC79PZ6Qh6ArkbvU
         4fl/kgRn8tumU31XFzp/Foe2bJJTezhpkSlJCUS+zAbrIqslYi9GqxAQ0awt5QfdxADm
         mma9uBk/IqbWi6VDudT6Vn2pU79S/wS/5w1fio93cjbW6Rysd0K75a9hFEj/2I1Tj6FK
         bSFDURBTnS7nFnToCajlsoucBLIpl5DUiPmf3uiBTRuYDt52sFUlPeQOa0nOaVewL7P+
         Kfug==
X-Gm-Message-State: APuU4Z+YIMV1gNkdxdwqtygmGMenPM14R3MerHRrUnm4ijMK0QPlS+7G
	gIro0lHSyxXPwdA+/EmbGJBMezF4sFJXbTIr1m0cHJeNqpcpc70X7Ie0tACmlmdE2ys=
X-Gm-Gg: AZFdTZfKp+Ct3aOM9h5q8iZ+N61uk0e8HIDynhWdtlPeuXsmHOu5ELzMowBaUtnFbYq
	vKzVyPHJ2fAu9gPCfIXTVRgWh0PJ1AoEIHARqzyh2L6EQHsv1vLRqHLiYQXMDi7KXICB0lGuce7
	aiuqkS4DZZGnQPyTTAdCX/APOelaVvr/46IJ/nmGjSz+WJX1Yzi73QQZsLaGB7FE4EtMU7QV3FQ
	VFgwNWQIXAgeLkn4Hm362rDLY53DjsHwz7aqYaKjNp5eFkJ0TRIRuh6G6IQofz3qNhTkazTcVvx
	MhxUecJSOHhbB81ZelkBLojTR84/FKX4bQg7bhr5QRcfJzVwcbb/UjUzG02x/HKSH2VocDQ+vPO
	E6xbU83KvO6CfjJRtpLKq8WrDYolsZ78TfwO6c8DhwlkNCWacyC6yjhXmGfKPa0mOx2yNMWy1IL
	GZhmFnNnmBmoRAdFnaZ10jO2NJEOa/ijQBo0EZ1By5PgihD6/VA3ou8bQoMAvMjjVPIM9R7tGif
	FMzxnXS2kOKc+wjluC4utqVInAtMP2wBzm5PIJ1Xef4/RcBB2f/HHQHYJPrjRAtDoCQTf3HWTah
	qImaIIzjm3m4+D41/f+zD2ZtwgLX4ikpaZU3OuZ1f6MWDGjmKM9ra/rklK9GdZP/PGB04Q==
X-Received: by 2002:a05:600c:c094:b0:4bc:3a74:5cd3 with SMTP id 5b1f17b1804b1-4bc3a745f6bmr70643295e9.5.1797257771423;
        Mon, 14 Dec 2026 06:16:11 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:10 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 7/8] soc: fix the error handling in soc_device_register() and its caller
Date: Mon, 14 Dec 2026 17:15:57 +0300
Message-ID: <20261214141558.395767-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061613_358270_CDC9443F 
X-CRM114-Status: GOOD (  13.30  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  soc_device_register() returns NULL when the soc bus has not
    been registered yet, while the only in-tree caller checks with IS_ERR() only.
    A NULL return would be silently accepted, and the pointer was [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:331 listed in]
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
X-Rspamd-Queue-Id: 3DE17200A6A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::331:received];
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
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: cuhqg1ahkaqxs3cukdnp6sqxuwwbbqfo

soc_device_register() returns NULL when the soc bus has not been
registered yet, while the only in-tree caller checks with IS_ERR()
only. A NULL return would be silently accepted, and the pointer was
never handed out to anyone. Return -EPROBE_DEFER instead, which is what
the caller is expected to propagate anyway.

In soc_bus_register() the result of soc_device_register() was cast with
PTR_ERR() unconditionally. PTR_ERR() is a plain cast to long in barebox,
so a successful registration returned the pointer value as a positive
error code to the initcall machinery. Check the result with IS_ERR()
first and only then convert it.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/base/soc.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/base/soc.c b/drivers/base/soc.c
index f3fe6528f8..b4a38b7b28 100644
--- a/drivers/base/soc.c
+++ b/drivers/base/soc.c
@@ -66,7 +66,7 @@ struct soc_device *soc_device_register(struct soc_device_attribute *soc_dev_attr
 		if (early_soc_dev_attr)
 			return ERR_PTR(-EBUSY);
 		early_soc_dev_attr = soc_dev_attr;
-		return NULL;
+		return ERR_PTR(-EPROBE_DEFER);
 	}
 
 	soc_dev = kzalloc(sizeof(*soc_dev), GFP_KERNEL);
@@ -121,8 +121,15 @@ static int __init soc_bus_register(void)
 		return ret;
 	soc_bus_registered = true;
 
-	if (early_soc_dev_attr)
-		return PTR_ERR(soc_device_register(early_soc_dev_attr));
+	if (early_soc_dev_attr) {
+		struct soc_device_attribute *attr = early_soc_dev_attr;
+		struct soc_device *soc_dev;
+
+		early_soc_dev_attr = NULL;
+		soc_dev = soc_device_register(attr);
+		if (IS_ERR(soc_dev))
+			return PTR_ERR(soc_dev);
+	}
 
 	return 0;
 }
-- 
2.56.1



