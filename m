Delivery-date: Mon, 14 Dec 2026 16:08:10 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd7es-001vPu-0v
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 16:08:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A4ED5202AD6
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 16:08:05 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=N56OeUiQ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="asoOS/rp";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797260886;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=64ry00LOy6wBg18RE/P3Dy1VAV3VdoZJnHLCbDhqwmo=;
	b=GFxIGqljaOXtMgE8IBez/H3Lbe/FDv9oGqe++mgBhsmljVhbaofejYmbiC7xJiBqHA5B6V
	AJBLjJpVEk/f57y9ATixWefM5w/4rYhQDeIpQ3X3yGHYvs7v2B21f6RYIvaxReYWaDvuyp
	VyyoAgickawUWCfY0/qc5Z9kal/E4/WVCYJfejO+jMyOTmBSeDDAJl530Wj9uxhPfRK3X+
	J1J4Sg7gpq2wNfFSDYv2GUIh1m/ZOV5f3ovDnSLR7wmYtLpDNW4Rn48U85mriRajh62Yye
	TCMWyapOfev0ZaBB+jD5/GzeXF7Gu+mNe2TfWFO0e9hbuvb5FHT7ou62eWgylA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=N56OeUiQ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="asoOS/rp";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797260886; a=rsa-sha256;
	cv=none;
	b=GOPkw+8Yx2sIHOp7UUOgLAuHbQfhEVZUh6yzIB2wbrMSsLTHN7MPbcCtPYP9jGBaIZQERN
	xJuSE0mxtn0eQ2RiYBbiODYXrvB3KAX0ixCxAcKEL+i2IYk6fGdEtK1oVLUbyPESarTWUa
	8kIaH4fBcjvWjjgWdXB248YxlXkbKZjd6HnOBQKNcHS+9OiwF8fh8f+5Ey2Jg6VfPiabMR
	e92bbHd4VgkLqtnpeBZLIu1c4Npsn4lT11KT3rerPiCSiL/++NUvXxzJjNTQn/Db5unCuX
	q4mpEIk3iEXYCkSmj0N2iZOt73aztr8JJIKhTE1d5HRdX1Xpt3UtHf84Wx3CuA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=64ry00LOy6wBg18RE/P3Dy1VAV3VdoZJnHLCbDhqwmo=; b=N56OeUiQ3Bg4e/
	Gm/++JSc2NZsP48f12q6E7RVPhOCSMklLfDYa8ApntHoYJnPFQvHZBkgShUNBZ3HHSX/hKL2NH/le
	wpxWyag3QwfTkDo5yuw8XTLLXW10eSM31BJupEh7fWBKayhORbDcf2e/yZ5J6i8Mihr6klIZf/CX+
	PlZVioR6GrBrBgeVYxnUIriSawFXTI3VapaYZ6W5lnWvB1Qt2LWuBFgaSZ6pE++s+k49SF6vTYegv
	yWuV00im1xFM3E9adt9czAowep2g/yvEyQ4vr+tNOny2ILhmvmFGLBB4Qe5LUeOfuQdU48fY8MnNS
	DDUTOlj7CUip0mHhmycw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6ou-00000007n98-2nEW;
	Mon, 14 Dec 2026 14:14:28 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6os-00000007n6T-0BRL
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:14:27 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24922055e9.2
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257664; x=1797862464; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64ry00LOy6wBg18RE/P3Dy1VAV3VdoZJnHLCbDhqwmo=;
        b=asoOS/rp5NxuwcYqasK1k8KCd5l12C7gPCm7ea5UNJjVnoGfpyCr3/DiBvrps27TTo
         +1kbQznr14Nk4LzGatywp9+9xxdwYHEj3ovcFtiHJUS2lxd46308uhyTz9XGbpSkbcde
         GUz+f6xlvv+3PZcGwV/yCNYjlaYaMfMvexDPSOzSjfSjnCs0MsWpy7vbHM93TXJr4aHA
         iP5IuDyhdfyXUQqoFot+GZzbM4KaeEA7HUvnneOfn5tc24JPmqOjTaPdP8MQZiNvM+4/
         SUHVe9CzgSgtgpl363QIMRI+sA1y5RCjIEoBfz5BHd9G3e74IkQtCOByyqklhcMVW1lB
         I0yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257664; x=1797862464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=64ry00LOy6wBg18RE/P3Dy1VAV3VdoZJnHLCbDhqwmo=;
        b=0g8zfZT3hle+hy+jzayg5XiSmtE2WDkRB+aXXkZ5r0r1L8oBmkIDHDHjTxQE4VQIzd
         9e2t3GUEtPdhnibddOVIRm1LBZYpeRB9Cgq8aZzJoSrKx0NDoE3slSvkW6kg6P3RaURh
         kDU/7hLoILRWsXZbMVi3ttQK0pIvCHk8Qbj6GWfthXbav63wvEAFDfYr2wOcztNS4ubK
         h/GiyLhwSRHiHToxDYtEzHiwaDWDoBAiv8mKetV7SGPc0n7Pk68Ss8EbDDLz3CvXnToM
         AdEEGwP+LxGOQpFjaab/0LgjUPlU+z2LBslKVtcmvvZ8PzA90xMOv0dQOyM9q64kla8G
         E+jw==
X-Gm-Message-State: APuU4Z+kh/iqQl3U1sOWdSolNKa6G9NEniwAZlKP/EKwGPQPMYXqx7Tm
	oBS9MQkA5NkLUe25MYV7IcFjL0dUGIzrzUUhipuxoZ0gmayQF7RiDMg1VhiqBGp2rCA=
X-Gm-Gg: AZFdTZfQXekh6t+8RGhOTk7aFVlj9T/kuYEdCMnCFs8HEeN35UlDaXEDetN27SwU9RC
	d6ZcvVuGG4b0rFXNwfaJ80cEct960fag7F4CmKnBQjMRXH0X9ycJjBDeGNdrMmmyiJYEOwO1m+q
	8NAOc1t5lqBMQalzLNZqGP1q6IFtQjQm0SxH+W8Ae6kxyvosre4A0RbHw/fqMThyMe1rjMNZypE
	6YK55lfQ7Ou8+mKptr6tXfQxLI6cqqBjGQerR7W0zEt7nqPnXC2hzqYlw6hF2c4pfeJnxTQdbvV
	87Rfz5aOXjKNlnJz44I7bUbfby3sqUZJjxDBDRLPtVaQG7Y+l7FWmTQ5A7hZEwWRma3CTi6PrJv
	GzyA9EEOXlPo9c6QhtpouUkpo2JjGhdstFiAW1r7Z8bCVeST+/E+GBCCDZld/eH5ZL5+o6KhfKw
	DIVHDgTY+0OFR+JlAYYOcnE047Ey//9K8cpiVO+/5E+BY3+/oqts0bW66qkuV37rBvcKNt2TZtM
	Hd3/mtmiUBRAXNxeHP9grB0ZuaTY33bwjENO16bgQK5genM041VrpO5yDP+bCE3yU/U6pSOgmB+
	Ncz22vy7MQb9PZvOrXFgo8oYAek29SG0QMxOHwOAmjZTANxR4lwGcjTyPViGQzbjN75+nw==
X-Received: by 2002:a05:600c:4e90:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bc368c4678mr113353285e9.21.1797257663873;
        Mon, 14 Dec 2026 06:14:23 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm1364975e9.6.2026.12.14.06.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:14:23 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/2] phy: rockchip: allow COMPILE_TEST for the naneng combo PHY
Date: Mon, 14 Dec 2026 17:14:07 +0300
Message-ID: <20261214141407.395514-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141407.395514-1-eagle.alexander923@gmail.com>
References: <20261214141407.395514-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061426_089216_40CDAC05 
X-CRM114-Status: GOOD (  11.68  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Every other driver in drivers/phy/rockchip can be built for
    compile testing, only PHY_ROCKCHIP_NANENG_COMBO_PHY cannot. The driver does
    not use any architecture specific helper, so relax the dependenc [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:32e listed in]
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
X-Rspamd-Queue-Id: A4ED5202AD6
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32e:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: w1ogjacjbrrachx8tncxhkjdikjxtwhi

Every other driver in drivers/phy/rockchip can be built for compile
testing, only PHY_ROCKCHIP_NANENG_COMBO_PHY cannot. The driver does not
use any architecture specific helper, so relax the dependency.

PHY_ROCKCHIP_USBDP is left alone: it calls of_usb_get_maximum_speed(),
which only exists with USB support, so enabling COMPILE_TEST there would
break the sandbox link.

Checked by building sandbox with COMPILE_TEST and the symbol enabled:
the image links and the driver is compiled.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/phy/rockchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 970ab3e0fc..55eb3f8eee 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -18,7 +18,7 @@ config PHY_ROCKCHIP_INNO_USB2
 
 config PHY_ROCKCHIP_NANENG_COMBO_PHY
 	bool "Rockchip NANENG COMBO PHY Driver"
-	depends on ARCH_ROCKCHIP && OFDEVICE
+	depends on (ARCH_ROCKCHIP || COMPILE_TEST) && OFDEVICE
 	help
 	  Enable this to support the Rockchip PCIe/USB3.0/SATA/QSGMII
 	  combo PHY with NaNeng IP block.
-- 
2.56.1



