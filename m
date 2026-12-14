Delivery-date: Mon, 14 Dec 2026 12:12:55 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3zD-001s50-2j
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 12:12:55 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 68DDF2007E0
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 12:12:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=B1MbkLTI;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=gUc3EY4L;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797246775;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=kEVgfu6g7vejdyRKhWVLPWw96yHH/rAWRuPIFWMeMG8=;
	b=HFjGgNW7Zl1+dG4T7fBwHo5rsIKnc8g0vH6N7MLkHOBwqWA8JbGdmIN8oEgByFxLSJITEE
	sOqdJg7rV1schiMnwchY7jFCinnBumEhT33IOFX8CkCRB6aglZgMJDEr4URjqe/SpMy9s8
	HC6I9C2AcxCXUV6zW5g+zmhyNlrl49JG64PY+i6RGFd09zXYwCP011jnbXSgVhVgsCcXYz
	+bGtq5q4MQ0Nfocn8ot+nINMtflMDKtFwjSGnjqv5FRhynoM4MaU/zyRznR+Ea6gDWNvTy
	YAoBBczVC8b9jHuZ4p62AiNEphlSjJZSWqLtI22ZDauhqI61EFLp/zcs47eB4g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=B1MbkLTI;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=gUc3EY4L;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797246775; a=rsa-sha256;
	cv=pass;
	b=WcfJM9dADzLgpIpB85N9hbmaWmkxWThFS92xZYvlMgeWq/VPQch4/hJlv1xE7X+Zo3MxYH
	BiqJF2PTvvErxzSrsNBAwKH4HYyJ5MFov7g8DasI/YCjBPsT/LsZYJCVHFOqRApvSP3QO0
	BEouiq2Yiybs7joXKbNQra3McRQgx6lXu9YdTE7eogk36HG4JfDoCKeDlDpzwepPn32H+u
	GGx11vtaW+djoOriOdUkjhxOSPfH+vx4dpknyDL+x3ubBXxCLn6qjODJUFut0HiJFekfVy
	ZqaGKmTwW9S3ZBYvXTmBwcHgiO1bpyzxaSROL1TcO8xdDYOI+dXMTnSmUe1QvQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kEVgfu6g7vejdyRKhWVLPWw96yHH/rAWRuPIFWMeMG8=; b=B1MbkLTIU5T9cW
	BpC8NECVOPDGGZLrOtoRbrZJ9NVib8DZrjmSzDMbiWMdjCKZxgHu1Y8Wv6PGJ5TgAFf4ZXb4gLlz/
	mGxrAM1ko6xW9gRexi6MXrEYKZl6lQMLJkYCh68ikhUDRTU4foLU9vO+oYLbLE1N1cmXL8Tn7C6jE
	Q70Q9KmXocDYGh+2Snjpr8WMEgLPygYI4YGt6ndwizoy5A2Fwop0eLxrO8sKJTrt7x2om+JWxP7fN
	yBTseUhWPrYy7IPkoYx2oXnjnURO3yCwCyKp8JclBsdzxHvQHZ5qqdA1qzBBhXWfC/OXeC1bodamk
	tSBK/xyMaSnR/ty3prHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2d1-0000000710h-0Knm;
	Mon, 14 Dec 2026 09:45:55 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2cx-00000007100-2dYm
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 09:45:53 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8FDFE20065B;
	Mon, 14 Dec 2026 10:45:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797241549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kEVgfu6g7vejdyRKhWVLPWw96yHH/rAWRuPIFWMeMG8=;
	b=gUc3EY4LWepJP4IS0HNYRiO8y9UygqGxjE7fNl8UfAEZEKaWNnUHswD1cavhAbkIemDH5S
	7qNesBgiOroh7KHfZRDD8gFYoEApJftT0h1rlryVq2Ov0hzOqVDxZvA3IxN33iu24HiZuo
	9uiv4UPnvONP6QjYGKsTjTOBu8GJiadhwIioi2uiuw9Yby6wVctCFeBTkchK2ZJr1GAHSU
	wP1vIS3ox0w/t6CR4sd8KvVoosA4sbYnR/zFZrD1IgzKacfbQmXR0s67XNqpH2tf34LQZ4
	ZeTbtTD0LNd9tEhV7SfOB9aqWcx9FBA2nJBi2uLpdI78or+DBX8U+TRpcOM4Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797241549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kEVgfu6g7vejdyRKhWVLPWw96yHH/rAWRuPIFWMeMG8=;
	b=IplyFwBtgE50GAC2EfGad5DWMEdq6aCd4DUeP9cwDGTp5AgpBa2BqaxK8PZdnddkJBp7OU
	MJN5/fa97W49bEi9KQLR2s+6Uby4rhQIEBOViujDrYhirhpmF/lgqLmIQl7x2EwkISezbU
	7ai9o6ZLqIsHVZYaxK/RV2hXd4Hf1G01E3a/kGQpszAv4q08nnjE2NkcfPY6OERArCn8I8
	abzJ50pE8mrmvF/3VOuXmb5bAepIG1eqSrKmrVe06a+NUPHSQA10ntO20c2Tv/cvPMJUbm
	km/JEjFpuMfQW7Tyut/LSHw+MYb9HLWEQlJU7gyH8FCaDT++SFdxO6kLqTbPMw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797241549; a=rsa-sha256;
	cv=none;
	b=RixTgz3rLfluDygws0v2jnSPK104dTDbnTRYrhk5QhJNmTBwa/epZc2kbN3tHO4S+OCihA
	wAI0FWBI0B/FXAyS9OhsgLgByec2lOQm54w3bX6LyaERpWBWJPxm+WPAA/QYwgCOUPR7do
	nF5lwLwkp10VB8jokLb4EbwyE9ncIIzhnfUVdkRdMIr48piuXpmfulBbXdcYBGqjxx8ujj
	KQHhiQWxnYrQbLyIn6Ukp1fTsqkctCO6Mr/DyhPC1t5hjDJ6Z8JIGqnO1OdhhNiVaMMvs4
	XpOTAFoWXmE3YBSzyWo0jYHqjY4cxohhhq2Q1wOPnqEbYM0KrSAu9S879YEdkA==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 83515FF87C;
	Mon, 14 Dec 2026 10:45:49 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207141058.2166034-1-eagle.alexander923@gmail.com>
References: <20261207141058.2166034-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] mfd: rk808: support the standard
 system-power-controller property
Message-Id: <179724154951.733701.15390344980162956084.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 10:45:49 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014551_833482_7DEE9CD3 
X-CRM114-Status: UNSURE (   6.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 17:10:58 +0300, Alexander Shiyan wrote:
    > DT prefix-less "system-power-controller" is the standard property described
    > in dts/Bindings/power/power-controller.txt. Linux made it t [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Rspamd-Queue-Id: 68DDF2007E0
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.49 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.98)[99.92%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[4];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: cp5xbpox5dixnm1sfjan9odfufrip7wz


On Mon, 07 Dec 2026 17:10:58 +0300, Alexander Shiyan wrote:
> DT prefix-less "system-power-controller" is the standard property described
> in dts/Bindings/power/power-controller.txt. Linux made it the preferred
> spelling in 2a46cd97f401 ("mfd: rk8xx: Add support for standard
> system-power-controller property"), and all upstream Rockchip board DTs
> already use it: rk3568-easepi-r1, rk3588-turing-rk1, rk3568-radxa-cm3i,
> rk3588-rock-5-itx, rk3588-quartzpro64 and others.
> 
> [...]

Applied, thanks!

[1/1] mfd: rk808: support the standard system-power-controller property
      https://git.pengutronix.de/cgit/barebox/commit/?id=de306d1ed928 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



