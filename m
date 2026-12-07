Delivery-date: Mon, 07 Dec 2026 13:03:26 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXRF-007HoC-32
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:03:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3EB64205A51
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:03:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wVDI9xwX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YsCir5i4;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645005;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=5t3+BxNfPtcbfcSSxDpSqcj124Uo7qbEEFbsQOC5l0E=;
	b=XAUJS6LFkr2URTEKGBOLDodg4vHr5Y/JOAq3jAcppmA2ZTKO0D+1KFP3gpuG3tGCJpRJj+
	aCRLzrmYTC4vFYLzwLMfhbOgXFj0VbA+vaNSf7P8W4TOVTq6t/S8Vzj/JBbuDZs3xE9CDM
	mBCi7zppHmnscopZuzfqtx2yPWxwzx8ee/+ng9nm+KLjuuDnV2W6FjfbEBFv28vzGUpphe
	u8gyCwDH/RBN37a7hAXfjbZmj4wFTEIpB+0ZEXC44bQqKo1YMa49+Q6dAix38/71JsCJ9Y
	EsS9AKk8D9cO/YFDtxeViO8rhZSQa8HhbFv/crHd/u4aIarXGBLu6RN9Rm42oA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645005; a=rsa-sha256;
	cv=none;
	b=JRpi+ZbXPEDgBM6PowzAKyC0jas7Q3RaxGxSzuqqrQs4L6RDj3OW57dnIThnXY090z1ais
	cG05YdBp/wwCUnu6mehs1HO5FqnxpLgf1680nJXgVARIDDST8JsFEkVUjlmEQKmXEO1siK
	cEBFX8g2SRV8zuIizswIcS1dhXQkFl6S+RUP7UVom4gtRRGXRC57JoA9fiWGub3qiPMYp4
	9oHqSd3hrCAMs3hVIgqHzdRaC9nZbfg37Qb94CCksUnf+erPzQXZ/T9rhSzp+FFo1cKekO
	sT2/9UsspenWgPbRyr8t2IyriB+Wkb5+3gEmRnRUvqvKQGSFi3k/toqW43HwLQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wVDI9xwX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YsCir5i4;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5t3+BxNfPtcbfcSSxDpSqcj124Uo7qbEEFbsQOC5l0E=; b=wVDI9xwX+4h7o/
	CDAI4qwRrsWH8bV5xZOtf2ietNmX2TuMtLaNAbXOXVi6JS3aXJxx2CM8h4JYadrkU/yxe4LQfeNNH
	mzPSviImg1fRgnvQ8z6A/TFhH84QVY4X+ZFZpdzUYlrhOBjPUXvmaBvg4DsCmo52q1GcKvSwkp6Sv
	w9urzM6hklTrWJHg2DW7uxitQ4ptD1FshAGCHGKFLAvUXXt3qNlt/6g3J8SelTEeD8S09gQvPA8Tb
	e/eNoSQGJto7I5P0daBzK6tNf1erAm1Pv4wsvOgQPK578/FbN42UCTfOW4lKqc5zpk6AFTzh6givf
	sJ60mEXJdJH/92J8XJoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQB-00000005UnH-1Wg0;
	Mon, 07 Dec 2026 12:02:19 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQ8-00000005Ukl-1Nqb
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:17 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so27464585e9.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644933; x=1797249733; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5t3+BxNfPtcbfcSSxDpSqcj124Uo7qbEEFbsQOC5l0E=;
        b=YsCir5i43r0fwS6wHkn+CzfYWO0TT6Q9HvrPJkVtI+EGOo8LeROkEcf5EqOGqEFf+s
         EbNZeHVDMOla/pYYiaKOaRoVO6tGhNHptezv7WLOQ3HN7z2lh2MlNLmKERHELuBNmKGh
         yyRL5i8UBTNy5H++g7/Pdo73ElwIf/ft8N0w6Xu4oXlfCfB2SNXlW1A7AG4XMb1Dsexg
         5aBv0DQqkG0SJFoVg0xM/ixmZgx5BagiYjvbFM/N60Ttuv7MHUNUxlKt76sg1sJpAoGW
         WV6PtklVp5wcuR8/33iMKhoNaN4MO/ytII37sbSh9lcS8wE5FI72oW9y+XUW/94PCZeW
         E1XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644933; x=1797249733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5t3+BxNfPtcbfcSSxDpSqcj124Uo7qbEEFbsQOC5l0E=;
        b=ZlAoTW+2ZoF8WufY1V5lgYkebTSfHJUV40Qlehdjom6nyPa6jasEHoh/VvCTuWKbsl
         fObkLLpe8QAP8neAsEWdd2MOC2hBY3wIQleg+a+YjOXVmPgyGFqcW5FNNJZQ0tq7w53p
         Yg+szquLPJUVzSTJT//p4w02XFqFzM8/y+dbTNFlwtMXOQ8KM/sRz2O6fV+sY58BSV27
         9P3AIETFhK0N68jMKz4KydVPjxqPJ1Ah5bC/sbjhwcVABmMinGzpjjrgNKnJkmG6uE/4
         K460Bjqv9atGa1aJiTkl08L1gjRTFYjNN//46VgGbfuUjcrW2ffowFvLxiMorpkibnmu
         o7jw==
X-Gm-Message-State: APuU4Z+uUKeMp9RmySjtLOWkMsR1RHoNhe6guEkbOKX5nxMM33Ef3l9j
	wYTAbOvVhNn7r62XxOYXHZ6z5dKhkCuIGfzhEZ904V6pjBuj6/zwEi6ixeKkZF39
X-Gm-Gg: AZFdTZcm9sY+9xnupEKhNZE7GMbVDbtKAb2RykFhuWPk2/XN0JNVZAK+FAcz/+CHJek
	cqvadtfXN3XJTNV7nPNuJEfjjM2Kaq3wMdBK4Mrq6Qcguls8+9oAJ+6NIQBIbb83wguUC0DGbhy
	LQkVBDZ0LG53lsrnXsd5n0081nn/MouCrvAII0siNi3HJ5CZOyQcD5L3u+KZYwMRhEhrHycu2T7
	bjKPQvnNeoHkulkmGJvwYEFJAEtfvhbSwq0MFGfVayTU8IXLmFlGWbnw4hlO5zl0lDd0G1KkVp9
	PoxTFZk9ymK6PLx7+ktblDez0i7qJz5Ijn0xJXq5qMpBYmhlcOK9afK6wzXu93GsaQUp/5F2sf5
	qsReq3Q+7ftgX8z5R6LR3qIqToIum8SfvmIzKr+AigHldaxLuDfQE/p+9AmpAcezyNsN3y/Iu3q
	0+Zupa5rIjtyIQJPF5I6RsJjd3NlVl4TruvA2TMATkfRCWw2nAqGNn1X+b/CZqmCEpAy1dnqyCe
	RvAkCvCLPmAfoYjsSmgjmoO3jvSwHmRuC3Qx+UUjf8lmTjivyVrHlT4uzVP/yI2xRMZ2d1KNdlS
	0ePgC27KnTO5LwuLfgrx6RBsz3ukTcJosg==
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr206960935e9.19.1796644933205;
        Mon, 07 Dec 2026 04:02:13 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:12 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 03/30] mci: atmel_mci: use a 32-bit mask for ATMCI_IDR
Date: Mon,  7 Dec 2026 15:01:38 +0300
Message-ID: <20261207120205.1383217-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040216_383728_699C3614 
X-CRM114-Status: GOOD (  11.84  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  atmci_probe() disables all interrupts by writing ~0UL to ATMCI_IDR.
    That is a 64-bit value on 64-bit hosts, while writel() takes a u32, so GCC
    16 warns: drivers/mci/atmel-mci-regs.h:138:16: error: conversion from 'long
    unsigned int' to 'unsigned int' changes value from '18446744073709551615'
    to '4294967295' [-Werror=overflow] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:330 listed in]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::330:received];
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
X-Rspamd-Queue-Id: 3EB64205A51
X-Rspamd-Server: mx1
X-Stat-Signature: udmsy49rbep8pbfki5d8b9jds9kzu6dq

atmci_probe() disables all interrupts by writing ~0UL to ATMCI_IDR.
That is a 64-bit value on 64-bit hosts, while writel() takes a u32, so
GCC 16 warns:

  drivers/mci/atmel-mci-regs.h:138:16: error: conversion from
  'long unsigned int' to 'unsigned int' changes value from
  '18446744073709551615' to '4294967295' [-Werror=overflow]

The truncation is harmless because all 32 bits end up set either way,
but with CONFIG_WERROR=y, which randconfig enables through COMPILE_TEST,
the warning breaks every x86_64 randconfig build that includes
CONFIG_MCI_ATMEL through COMPILE_TEST.

Use 0xffffffff, matching the mask the other drivers in the tree write
when clearing a full 32-bit register.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mci/atmel_mci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mci/atmel_mci.c b/drivers/mci/atmel_mci.c
index 65e53d7202..ebe3f65eca 100644
--- a/drivers/mci/atmel_mci.c
+++ b/drivers/mci/atmel_mci.c
@@ -155,7 +155,7 @@ static int atmci_probe(struct device *hw_dev)
 	clk_enable(host->clk);
 	atmci_writel(host, ATMCI_CR, ATMCI_CR_SWRST);
 	atmci_writel(host, ATMCI_CR, ATMCI_CR_PWSDIS);
-	atmci_writel(host, ATMCI_IDR, ~0UL);
+	atmci_writel(host, ATMCI_IDR, 0xffffffff);
 	host->bus_hz = clk_get_rate(host->clk);
 	clk_disable(host->clk);
 
-- 
2.54.0



