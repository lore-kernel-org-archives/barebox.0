Delivery-date: Mon, 07 Dec 2026 13:07:14 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXUw-007I5e-25
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:14 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1C2FE20002C
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ySQJyRom;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="LoDQU+k/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645234;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=qBduOlBCsB6RFmPQkFSG74RB6kA3l+whs3CnAF3AMF0=;
	b=cXLar5lWPS/HRbf9lQAnsTyZKmry0DKqP8yZwokUSKNwEcI6K6H00yCgm6gGayEufONyRT
	wLhhX1DBRwuI4umsBMzlAbEfFAxc1nO2I34cGwdMQkkA8rfH4kssB2M/0UHFkqX5jaUj6H
	Chobnca+fEw/GQMEmxU84gczpmF7T1jeMYON9EaLUzpY4KHimxN8UqjR9Q0+ugGpxafe1v
	lsRqa8HY+kA5RxfeLcSsDfDkNgF7tdrcARIffMHYe9vwbCdoWuXKeI8JbRqNgzOcbAvynX
	wIV0KjCnP8jiKt6+aUPwVzHw0rk6T6EYQxitGMxLhjZ4yCiNw8BEL6uWaI/QgA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645234; a=rsa-sha256;
	cv=none;
	b=ZRItjc136DLauzp3zvAuAYzakm9bDohvyM2JeBaI+BDGV8+55Sni39s4231taMAXz99AXr
	G+sTtKkoChXGcLYLRAxO3iIx3/87bxVGEvBjcEhLxjfSZgq+Y23mKCrbwpfkNOHpezc1pN
	G3eNB+rX4A+mUjfAlhzRUgvjxGQf2Wk/TLNQRwjd1a8hRZh8ZDoWjLkzJHyx5QzOnTiaCG
	i8oylx3/4CiLlNFH7FmxVhKR603zyuH1WU1IBy1hW/ihiMBLj3pk/mMYrPEsXc8Bd0/EAK
	nn4JaYxDmHkb31xZbCiMvdsRmQPUSMtEJcXsa5DuF2sc8ni3zMB9YA8evZDUpg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ySQJyRom;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="LoDQU+k/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qBduOlBCsB6RFmPQkFSG74RB6kA3l+whs3CnAF3AMF0=; b=ySQJyRomip8ZKT
	pbJWTpuwGxYIiYCMIKqOfJNgBL938xu4t35K7d7qrAzvXhr0jktgetZF/vyX/r26LX5ERtLLmY67Y
	vdUgWkv6AolK/i6dFlYXrRvW1R3cIJZ/f4B3OIv6SSn5UOhqh/FIGrdyNUQgaSBEeonTGJN9nz9xz
	GgBV8vsImpCJiY8rGONZyey6/sv67+7EfICV6ivzubOlCJ+ChG8Rv2Sd8FEfbHx3/ghoQFtObBLJi
	ET1tFst6rjWzvPlZzid6VsFZkMatT7COnP204iaDSqVgaXoFvDKav5JHCShlhNBywn1Kkdxi0V6UO
	2mkuQMi/jb6MQwCPUaJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQI-00000005UwW-2Smf;
	Mon, 07 Dec 2026 12:02:26 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQG-00000005UpY-1Dpd
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:25 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5552e47aa3so125850066b.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644939; x=1797249739; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBduOlBCsB6RFmPQkFSG74RB6kA3l+whs3CnAF3AMF0=;
        b=LoDQU+k/vOM/703aEocmOBGDTL6714puZphxJXlVRAm0OCjYjPs0td3gC1T8b/pgUc
         YfQ6LJioCbGsGfS4lyvowZmmP6x1GNN5eiRaEsyzgqIpVNu11wzHEiIyuuUO4IghcfGZ
         6nTlt5VAJL6zUHuw6hrIgj1UWSKXlfv9HcER3Wal+j7RE2Il+6KzUdfWcnuJNgzYAzUi
         HWBLsc4aHb8uLBU9XGg1a4x8n3oNZJ26KHWUJsypEO7BHd0K3bTWPwPRrik/ZZ3Io8M3
         t1FmmhAhnFvE+JWpgMnScwBB670PI8r25zzxXJ0JKMhdZT+35VvVDwV1a3AjKQPsTw5L
         5rDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644939; x=1797249739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBduOlBCsB6RFmPQkFSG74RB6kA3l+whs3CnAF3AMF0=;
        b=tTeUujlNVAFNy/jHu/l3jqwvzZY86AR+LReW0HDgymt81Sf8LcSbPoxjpZF4NynRgb
         vvhxQvDXS9B7YIBiR5On+/ORg14WxnfFy8RzhWnrwlI7c8izZSvU1Vaeooo5potoBsGy
         bv2G64nCHPLQF3o4N2iGZVXO+mp/orKzStYv018QGoELIGlq72l65hBCPrN6XV30je1b
         iBYkEJyCErD9+Jm4fn6alzvkgPLawwsmnHNMSE37BIXnjnIN1DRh0ScccLz6+/cj4S7t
         hVTf19gi24PztCU0FEx4rMKCFXWS6S2w6pfm05rEnn0Gydr50Fwix0L2lVlT/TrUXjxC
         8NoA==
X-Gm-Message-State: APuU4Z8oWMr+XyWMYmhd8jtZ4gtIhzStA1QArG/vf2P0MEUaGoWWHO5o
	0h2wrsL2begeF0OKXgZ3oOSAMY9yqUSs5mfkXTCvPHm8IhEUyNg16Bor/AvE0UQV
X-Gm-Gg: AZFdTZegH5NIjDwLTQOVvJcnMEkqXd+dT5ZrvDDVNntnx/5dhCxpLZIR41rP761PJpb
	SaqlHdQ1lRVjXJdwLn7aYVWbcd0OWpFv/boPWmdJ6U7QJmGhrKlO2nuIquFhi4qFsOCk/O2S7Yi
	7t3XXOSjaZTbRhMgkDHYBTWa/Bf0Xc0l4wuxyfvWtDlV/I52nGrB/mK4Am/V5C8Q3Hmk4PqG1Pb
	0yXrJ3+LNHfVth8Fy3gSLAwyoGZArL0yugJw2wAxAVVvMiq7hlTtEm521N4vEU1cjN+A4M6KcJL
	D6E8DOGdmy6wZlgm5M+XRvbiXhDbx9ouPDN2B/Vu+ut3UZqKItSRKFzRC8WeOl0KUYjr6VT6Jjt
	QdE4TouGE8mIE2hYVcNYHdupgE87RADHhhx14b7vojhYYFtCHiEBLgeq7lyE+r476pILDx82N4a
	jsDXSncL+mlziq+iVJU8XOYcfEMWfOadx3tB3e660v2AS5mA/SrCbincDCQ5FoB9IgKyGp1PWhD
	XjtNpx67nt6Tf8pcuBxsC/ZM7BOtMr9jE7/KNYOU1k+S5ub+bQ4Q+tjd4IMHHzQAtZ4lxlGkGyt
	i1Piq3Zsi2+HSiqJZzhyUozHB07s/rhUpg==
X-Received: by 2002:a17:906:4789:b0:c4d:8e7:29b9 with SMTP id a640c23a62f3a-c5261ecb402mr575347566b.5.1796644939205;
        Mon, 07 Dec 2026 04:02:19 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:18 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 08/30] crypto: imx-scc: test the symbol that guards the blob generator
Date: Mon,  7 Dec 2026 15:01:43 +0300
Message-ID: <20261207120205.1383217-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040224_380146_40CFDD7A 
X-CRM114-Status: GOOD (  12.25  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  imx_scc_probe() calls imx_scc_blob_gen_probe() when CONFIG_BLOBGEN
    is enabled, but the function is only compiled into scc-blobgen.o with CONFIG_CRYPTO_DEV_MXC_SCC_BLOB_GEN.
    BLOBGEN is also selected by [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:634 listed in]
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
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::634:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 1C2FE20002C
X-Rspamd-Server: mx1
X-Stat-Signature: 8agr7pr9espmre4xqskjfrggapugpgqy

imx_scc_probe() calls imx_scc_blob_gen_probe() when CONFIG_BLOBGEN is
enabled, but the function is only compiled into scc-blobgen.o with
CONFIG_CRYPTO_DEV_MXC_SCC_BLOB_GEN. BLOBGEN is also selected by
CONFIG_CMD_BLOBGEN, which is available with COMPILE_TEST on architectures
without an i.MX25, so the two symbols can disagree and the link fails:

  drivers/crypto/imx-scc/scc.o: in function `imx_scc_probe':
  scc.c:(.text.imx_scc_probe+0x59c):
  undefined reference to `imx_scc_blob_gen_probe'

Test CONFIG_CRYPTO_DEV_MXC_SCC_BLOB_GEN instead, which is the option that
actually controls whether the implementation is built.

Fixes: b62a31a9069b ("crypto: add new imx-scc driver")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/crypto/imx-scc/scc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/imx-scc/scc.c b/drivers/crypto/imx-scc/scc.c
index 77cd8057f7..61c3b4030a 100644
--- a/drivers/crypto/imx-scc/scc.c
+++ b/drivers/crypto/imx-scc/scc.c
@@ -466,7 +466,7 @@ static int imx_scc_probe(struct device *dev)
 
 	scc_dev = scc;
 
-	if (IS_ENABLED(CONFIG_BLOBGEN)) {
+	if (IS_ENABLED(CONFIG_CRYPTO_DEV_MXC_SCC_BLOB_GEN)) {
 		ret = imx_scc_blob_gen_probe(dev);
 		if (ret)
 			goto err_out;
-- 
2.54.0



