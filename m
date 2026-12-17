Delivery-date: Thu, 17 Dec 2026 15:46:55 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeCkx-002vd0-2x
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 15:46:55 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 457762001FC
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 15:46:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=YGA0MZex;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N42NBmfV;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797518811; a=rsa-sha256;
	cv=none;
	b=fEHCcPg5EanoBDBMqM2TdCnk+3UIQI+P9w3tKgBhWiyLoowT3rjyD6teiH92A8PxYjOr7i
	65EbcakaUs8Eo0ThJ4OEkfPZEvt6kGzJaK89FrsC0i0mI5GltLyPF4YmZkbFzHRecR761K
	8r7MHGm6bXo1C13BzJMmA5eADxaIX1W8spp6ijEwuIpRkuEMtzvmRzz1IAQLRm5Ndlb1ET
	Ad7VVzX455EOVr17PXAIbmHdmd4D38qP60pISvfbB4cgp5LGcxUD1dV7NHF3Rc0U8MV0gr
	Dh1x+39eqeH0c+z3fFfaPGfLUec4yYDjcsUAWFWroy4uOKLQU/jYNTmeWKbeEg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=YGA0MZex;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N42NBmfV;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797518811;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=M2G6u5bwUax9/HBt91qZVzUe3v1Xk/URhI0IjDCAMjc=;
	b=BM23BYJPHEDM4eWKOtSXnFMveF3aY9wDuSNcy4mfJAi07pDWlNWBkOG7ZhKdW5mJ5hEsXh
	3TqVfMxsTePVKwwiDEsU6iW5ZsqrOyudSdnvColoYyGwUw7whVCYrVS//yEEE/oy2iTrDR
	t2JMVeyiPUmNx4eQqigeCnMY3JCNjrg5nAR0tqGyo6aUuNc8UBDAftNpq1Y6u5RelQHjGy
	OvNePCJ2QOKZv9fpG5vQbw6ZLznA6GiPmsSPMhfcPuvDPg7/IM3i16oGPSVo79Wi26YZ/m
	T1gekDkteaScp2a2Nrtg3ixIopAoxmOgxxzrNO1QXMEZPFzuY8gKIQRIFvKohQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M2G6u5bwUax9/HBt91qZVzUe3v1Xk/URhI0IjDCAMjc=; b=YGA0MZexrO+qCfHLxgB5hNOuEU
	Cc1qWXrn/1o9odef8D+fjt+iWGYnclj3wAaCgkn9oS9YmfeQ0/C3hwYSNrsT8X+Rqfs6y9Lh19d7q
	O4heyJcXCzymxH6Zb9Dd3hBwI9ifS/lTi4MoUWykdxVrHqolDuUsIxP1ta7Xerq0y5zzezN75xraq
	E2ZhEyG3iACe16LSrpAP9gwV3qIqRxJDFUxO2foPUkTUQRGJ9pd7eG87bDzGSPx0rO7llN7UWtYEv
	/q1B8dF8ILhqAcNC1olmTDjXHJhTvvtP6ilMzefCshlhaLOKcQULeEYgk/5eXbe9hiT+P7ZEf8f42
	vrox8Omw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCjb-0000000H76y-03Ga;
	Thu, 17 Dec 2026 14:45:31 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCjY-0000000H75k-0fng
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 14:45:29 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso201415f8f.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 06:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518726; x=1798123526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M2G6u5bwUax9/HBt91qZVzUe3v1Xk/URhI0IjDCAMjc=;
        b=N42NBmfVQPosEf1VrRnXtcG7GPK1thLjASmEa5He/wkIl3gf+oeBTLkJHWkg9uk0jk
         Yi1/C/4zq0hx4NdcGMtlrbyE991sb5htPFUmmTALQBBWqaMDGjo5XlbbYyFe70iJc0q6
         8w4s2UEu4EAyNOJIIPwVVGPJM36meXigYV12FXoZm2yi6wz2j0jUnfupfWl2NKnw6eDW
         9j5vyaOB9XPoJpnOPEODVxU1bKFUwmtbQ+5Ar8PkKYzFSwdP6NyVh2yW9uDNbKvrti4j
         RrIkfz+Dz4xCEpkr+XLII/Cl3aPpRzv8twc2LpUM98McgL4mcO03OD9hD/bRKsNaR8Y9
         U0sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518726; x=1798123526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M2G6u5bwUax9/HBt91qZVzUe3v1Xk/URhI0IjDCAMjc=;
        b=XZJhi1xenLFMrYOx2ioRCCHx/Vxqq5wKqkE/vAsQhTGHJVFr/9hJHAUawvAlIpKxXs
         hCn514LarlWjO0e8CcS1seZOWvdDvg7X33tYiccTtkFqv0KO0UYaEtYbK0nf3RgR20wF
         b9XH6/fD6zqQwyXuSzgyCUjxXXtyXvL4ueziEMjirIQRRFdtMKzuZ97Hjcem3X6ocVS8
         15ISAsURSgb6Oy2XdrgH/cEOR4p9OeLPnRKxcbPpk5IIGVEX07rZ9VN7El7abup7Ys6B
         9/twWqTXLL/+WvsXCosMP0Sn2ld0A3x7dANjZIvDgcYxuFwzcF+s+pusPsnRB/xq9rPP
         eVBg==
X-Gm-Message-State: AB4q+uEqROFpoMRsT0XhXngFbuRFywQXWywO0lHew5l/C84+jiVX2q6Z
	haqn3IJlC6MWTN4jCZjd0zxLQ9LXyB3O+8KB8773JvrneA2RFwZEWxIP5OFo5fkGb2k=
X-Gm-Gg: AZFdTZezsYqxd+yZ0V81tWQkYJeRA29uDXLIzkEmihJ8tDu0g53VJJiv2yFknsvDPMa
	zZ+yOEO2/WGV/BCNsGMM/7I+RqUAZkZeGPrW6h+WLCV5HVA8pRiU5X8t7XYGdNlM06mBKQT9XVO
	fVKH2ZFVva1/Vpezl++AX2vpnulcS51tuwYfQvjvUEsCJqDPdSPixbXJNLGRXlQDJHWnS1WbRUo
	NkuOWDthd633CcSzjt2IzJZsS2yHX90dM7rJSMuXMRQwvBh5a7oSXP+SCCej1ASS0+ShkmnRf3U
	oGnNOpS/+1w6GWb2bh/fGT2SzScGtvrOLcGVbLnSXSD5gVjvIroTE7IZ16oWyk3sZ+jFoeB2N/M
	8ZzCEiMEP+COubPwnLszuvlF3EEMlNlQE2UMU+bYgC9k7OtvcTUQ693qTNKCAoNNvos+MvP8oDc
	UUziff8vdwTjDVNW/D7Ru4VXOxVgCb+I446VkPbzceYvktBgykhqEuLBA9xZbQkb+wD1b03e2LE
	Q27A7mRjhOFNs0ETVcAPr5ybUXFg1oDnddwRmRTxNG+tmVRu7fOX2etxPyplnOdVmuFnycfnRq7
	Y5MWONDrxhIFY5Zieqrhxnx64eqBf7NVWtyahJYxBk0IcxYaL8TO3CdLA6zBLIc5hbR778WDXGQ
	CJdY2/qyjF3wX8Xw=
X-Received: by 2002:a05:6000:2b8c:10b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4ec17a6a552mr3109867f8f.0.1797518725984;
        Thu, 17 Dec 2026 06:45:25 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16006619f8f.44.2026.12.17.06.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:45:25 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] gpio: intel: pass a physical address to IOMEM()
Date: Thu, 17 Dec 2026 17:45:21 +0300
Message-ID: <20261217144521.2989686-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_064528_201158_493BCAD6 
X-CRM114-Status: GOOD (  13.58  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  IOMEM() takes a physical address and returns the matching
   virtual pointer, so its argument has to be an integer. intel_gpio_probe()
   calls it on community_base, which is already a void __iomem *, and t [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:429 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: 457762001FC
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: 7mg1hybd5b6zs7b9txbobo5uawn7bypj

IOMEM() takes a physical address and returns the matching virtual
pointer, so its argument has to be an integer. intel_gpio_probe() calls
it on community_base, which is already a void __iomem *, and the result
is used as a pointer again:

  community_pad_base = IOMEM(community_base +
                             readl(community_base + PADBAR));

Depending on how the architecture defines IOMEM(), that either loses the
address translation the code intends or fails to compile at all, because
the macro combines a constant with a pointer. The pointer arithmetic on
community_base is already correct, so the wrapper can simply go away -
which is also how intel_gpio_padcfg0_reg() uses the stored base later on.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/gpio/gpio-intel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-intel.c b/drivers/gpio/gpio-intel.c
index 61e63869e4..49b9c69704 100644
--- a/drivers/gpio/gpio-intel.c
+++ b/drivers/gpio/gpio-intel.c
@@ -177,7 +177,7 @@ static int intel_gpio_probe(struct device *dev)
 	intel_gpio->chip.dev = dev;
 
 	community_base = IOMEM(iores->start);
-	community_pad_base = IOMEM(community_base + readl(community_base + PADBAR));
+	community_pad_base = community_base + readl(community_base + PADBAR);
 
 	intel_gpio->community_pad_base = community_pad_base;
 
-- 
2.56.1



