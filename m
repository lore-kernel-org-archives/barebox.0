Delivery-date: Thu, 10 Dec 2026 18:13:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhi3-000amS-1n
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:13:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0028D202AD3
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:13:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=e8MuDFS9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GE7pDEh8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922811;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=u7yArHuLpc+qIny9F0cH0AVATLAOl2kWtCXd2T4vJlM=;
	b=d/+wXpxkcBr36Xu+eu4kjgF+iOD+xWoKdkcfavMKf3wL2cLJlrRGmkRG+Vi1aeS6oRdwGj
	NaMtcDLNHWfrRztYTDW5N19PI85NV9ZBETeEk6y2jJ/JGDXGhntS99RmJtUAWlZLVqC2K9
	DqHuPKxRp6lwGMQGUmH/712S+Lw9QYEwQcrOMOYdNY+ShIsKb+pWGZC/03jnTeq1XFmSQB
	O8CPoo42JEWsN0h3zYu1mOyCbkAqOaypLg31dOosl6l/IrrAcuwuxfF1e8njjujjVdkPev
	TD3iNv1cdj7C1Jsfbt7FC2UaKILfzf6qc7SQPT7kkaul3ZOJujLXs+ouMlAzrQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=e8MuDFS9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GE7pDEh8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922811; a=rsa-sha256;
	cv=none;
	b=fKmIeY+o+agKP6K138M9pB6VA3fDFKRfKkoIBghGmy/F2dosmPuWTQdQJT/bMNH4lgR8Lb
	/ji5a6pTo1do9/xjHIT3+WxMrq0ZelsIHzj8rgeSSwcTPD29Ez1jpc+El3bfbkmupbCnpc
	bWw81MPjb/lSfyTrNJN1AGdwtr2idirSP7pwEgrqllviUg8BZvaXG1I+Qt+IYSeU+uX30i
	wJh2QMZCtPkEGk+/cx1kN1X0fB1xn+GtiRq8ZDROY/SpSSHe5QoArFPzpb5DXmTZGfkG9I
	xmsxRdqPKXTBLIPw3YJxalPfxOGN6cD5T029CbOkCd/kRs0dsdxYw7DR0dHo2Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u7yArHuLpc+qIny9F0cH0AVATLAOl2kWtCXd2T4vJlM=; b=e8MuDFS9I97Og3
	pZxdCf+xlKqxDg1TM7hCgE+gkq54vakNrKEjQZ5sTa9uJ1qxCkgtNne2snMdXfeZIxmm+vUDZkw4T
	iQ8E+S82EwbFeklmp0Fd7uaY1TzzHAXPHrwLIxZMmU3dtszP32lfh6YCIzaQeoEND8uzjkwqR10mr
	Dmiec6Varw93X2vEQtF9l1zfcvChEoIrutdhwbbYm+73KGTglcOfuupKjXm9ZBdCckTVMDBovxWa8
	BQV7XU1N4VoKdXbNYC/Mr4sdGybXKreFTPRYueiyRtCP1L86dDCnxgOM23wYkU5dUUhnwFZlhBRbh
	+I35FZIcmA+GsTub3JJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgj-0000000G61i-0wmp;
	Thu, 10 Dec 2026 17:12:13 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhge-0000000G5z8-2zLi
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:10 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so575641fa.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922726; x=1797527526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7yArHuLpc+qIny9F0cH0AVATLAOl2kWtCXd2T4vJlM=;
        b=GE7pDEh8gOxeHYXGb7VKeTY2TTdiNghqm7jwMjE2qrSZAW+jUxo0IxzWkGC2ewdl+o
         qHnKLDd65I3NxBniB6kdv0evlfdZVYjr/QsS/Tjinrgo02iQYI90BNW/URpkjvXJEwnj
         Mb29/pRlk0O5KiT0qZBT0GhnZQeDPo4xuTGU3CRrs2wW8C52edUS+cIhDvRhXLV2WyQJ
         1qqjeoyHAc0JBpuXPxdaaaCWdQL82L3f7AJJNvnGMKajk+Vp4gOIS6btQdZM6xg5UNd8
         TBOM7MQVPvhTwEbqeaIJEITuL734cyKLWfityr+xB/DfmwM7bCXS8jH8MfwVuA0tix/1
         YZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922726; x=1797527526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u7yArHuLpc+qIny9F0cH0AVATLAOl2kWtCXd2T4vJlM=;
        b=TeI9a1xlg6JFoCHYOIndQ2gCy23ffyl/XzuzulVSLQjUZPcHa0UG7gXRBXSuFcrmLr
         wRo7D5TymeR6O7EG86k0Lz0JqOdG+aRnpqj1O6714gpfdTXlhjFf3PUQyAYzu4syaELd
         BjUHzCvviTkRN5eLI2SxfADmAd/PbsAUghwOuPq3dvmplGZsEusmVEY2kE0nG1gwzSFg
         J873L2MJz6teAqClDR/lhrCt140S5LcYdIJAVF7MKDWd9FLrAgY0UKs/z27RZBdcO9Vk
         M9HYWlj20D2SO1ecV9CoWUdy1eb0Rxo1BkMLGUf6d/qvd+9iQtv3PAsxcZwiUWu70gbI
         Pw5g==
X-Gm-Message-State: AB4q+uGtvzSo21y5xvI07/OnBifJAs7sx1rdNnW2VlXSEhUn+SqevBzr
	6m4rXwWkEBcmKKu4VJL2E/IjgT3Vj0IAZC5E7Qbf+J7DuKsy5kU+z1QHuiUn/jGq
X-Gm-Gg: AZFdTZcioR1/MEx3+zn16meuS1Th/1E71az6t3itXqcptADAaTJMd3U5n4OpQRf1GR6
	PIOrPqD1oXX97QFFTf+2ar0r3Uepz3TLaA0kFSruyo628VWaP7v+pYFpmuTrjP3nIxiR+4BuSR8
	fDuxmZFGcVVuF2T4Tu8XPi3Lt8cklZmObI9Coqb3jD74+5dFtjifCo8o3GZEW+Y/XTZfPTuo11L
	Qw0Buw8cM6rdki+jdK41BF2vdlQKKKSDJSuh5Fth6ZKBNW7XuZHPiCd/ezwYXPb+93rUyo68CDS
	jrlckRZLDXB8tefRJx1hf5QQr45C0NjP8ZLQMgXv7mmpL7d7fLaxApGNpvmk2P/PGkLjUOgKpxY
	EmDqPmlQYvTRzzNSt05F2OClLDNYd6i5UpllEDiRExd67gbwTb+TeW6UCAB2E9w2vaAPQwcczb0
	O8FtcQSLpONhH9rtGmLcZpfhlBghkRH2Dq1Wx31BvKWEa9q4QhdD9uDditJRH8fjWAktcyo3Drh
	7q6qSK6Bh2iYSL422XwhcrWDLUzGznphwSlf52kRqyDOILkwepznQw5/j4sjMSmntePHcjpZq0G
	y+ZR8Kptfo2g2GPRPcG+/fPtjiQNcCwMvOdAyAUdcvNkdn0V3wyQTno=
X-Received: by 2002:a05:651c:3127:b0:3b0:22b1:5f5f with SMTP id 38308e7fff4ca-3b19074c2b6mr6870871fa.2.1796922726230;
        Thu, 10 Dec 2026 09:12:06 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:05 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 01/10] ARM: clps711x: register the bus driver with core_platform_driver()
Date: Thu, 10 Dec 2026 20:11:48 +0300
Message-ID: <20261210171157.1073216-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091208_758396_43CA5136 
X-CRM114-Status: UNSURE (   9.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  clps711x_bus_init() is a plain wrapper around platform_driver_register()
    and has no other purpose, so the core_platform_driver() helper expresses
   the same thing without the boilerplate. Signed-off-by: Alexander Shiyan ---
    arch/arm/mach-clps711x/common.c | 6 +----- 1 file changed, 1 insertion(+),
    5 deletions(-) 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:236 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 0028D202AD3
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::236:received];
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
X-Stat-Signature: b9mu6tp7rzg9xd4rn7mohr9mdsnstidf

clps711x_bus_init() is a plain wrapper around platform_driver_register()
and has no other purpose, so the core_platform_driver() helper expresses
the same thing without the boilerplate.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/mach-clps711x/common.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/arm/mach-clps711x/common.c b/arch/arm/mach-clps711x/common.c
index 06912b2619..6f2d5832f1 100644
--- a/arch/arm/mach-clps711x/common.c
+++ b/arch/arm/mach-clps711x/common.c
@@ -144,8 +144,4 @@ static struct driver clps711x_bus_driver = {
 	.of_compatible = DRV_OF_COMPAT(clps711x_bus_dt_ids),
 };
 
-static int __init clps711x_bus_init(void)
-{
-	return platform_driver_register(&clps711x_bus_driver);
-}
-core_initcall(clps711x_bus_init);
+core_platform_driver(clps711x_bus_driver);
-- 
2.56.1



