Delivery-date: Mon, 14 Dec 2026 08:10:01 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0C9-001oS6-0g
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:10:01 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 019772002AF
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:10:01 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xuXhaFL4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QxJWpoN+;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232201;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=d5DTpHn0x8dCUdEXiI4gwuyelHgiTCK5bKJ0Ceo69wQ=;
	b=ENoOffq8nFhZHO3iHeS0DC2Hb9NKFdbft/ZlnfhvCFeqEvDkymS7+dUyNhqw4+ugWSnW0k
	xFfljiL71XX8nf7YsuYlvdizicKJ4/kYmTCH011P2ERdHbCdhe97/KSLUaQeUziCLwSNqw
	evh86TqrXH6bwLZlUuOyDK0Mr7c0+iaPbJEZNyVR9CaAMwTk006HOSqAtU/lhOUQdEPL1O
	XvwxrKUZWhi9RvWIxgpVPAElJ9IQYjD1SumUqMgnfwEUDueJ8CQb2A5qau0aJOFgs90OVZ
	eIkXOeb1iUSRNIyfObtwOMFwwHmSWh/PQuIetPA5VPeZ7U6XZflGu3hs5Xo+jQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xuXhaFL4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QxJWpoN+;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232201; a=rsa-sha256;
	cv=pass;
	b=fWRm1FmqaUJIpWhdhD0SccRkaVlMF53TBFKIpJSUT3/0m4ISrCooAQQ7joWJ63B2wVy3PQ
	ZIdV57hLS0o4+kxI78BAQE34RaqNXO1uJ5xp08qve4J+1rpumm060ORDwUWaLX5RdwdxdB
	oTTwWJsCkaWaggNzrhrXMr9cdSfoXunrnrF2/s/J9lxxo6tRiaZgTnlHR7S82mARmm/WW6
	PMFSoyOOKeAE2IcqdRe/dkjfvdbH/wxLanhicTzEFLxeIkgI3CMQFEFfAeByXEHojTHo1u
	VLpxcFiD+Ij/Xwl4jahC4VJWuC4cFompQDlRCZqSiiEkj0gTgu+Y5A4vy5QSyA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d5DTpHn0x8dCUdEXiI4gwuyelHgiTCK5bKJ0Ceo69wQ=; b=xuXhaFL4SV/wk1
	S9Ma+l8sSSALe0oL6eF3ZyjFqJAfmH/NVFC9qyA1b4L81CYmTx/cOwcXkGG68syT3/dqVnmcSVrmU
	20bsCPxrNttbw9BHarr4a8aKwqN2jwd2eV2efFPWRLrpEoU20EFVZHUsg5GGV4Ddxjk+1lxDIrVZZ
	QS3nRABuAsIon+XeGV9d59Bh7MCcnCSVhwD+q5rzhi5B9X3bX8UB/P2Chy5ohkiQB4XA904n2Fx1b
	AkHjQqMEpLvh3h5IWzsSoVLzaMExYIgNxPTNismxuIj13RgJ7jxcEbCY7O77p5wBtNFrmfc15w+kk
	FBEPMTgUzmwjopb+ls5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0At-00000006Ofu-061U;
	Mon, 14 Dec 2026 07:08:43 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Ap-00000006Oes-3dky
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:08:42 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 970E5200A6A;
	Mon, 14 Dec 2026 08:08:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d5DTpHn0x8dCUdEXiI4gwuyelHgiTCK5bKJ0Ceo69wQ=;
	b=QxJWpoN+Lphz65Sz6V2r9lYKaA9g6DXgZFfLWPy+qYZXSGhyCXEaozL8lHr7ybx7f8fmfv
	cKF7Mo8r66aGpLTizLVCxXiS3ZvbDdJIrbNNUGZbMbJGgFlfjO/dw5pyMFsYJsr9g9bXUu
	+/C2fMpvw4sollD5hH0GUvZb1+M5Zz6V8iy9qSobCoVYBRcnXHwh4SPpqsPF48qygFctyh
	yT3G1GOQusjbXXuGV0X2LkK9MCWgjmUNJY0f0ZN80HeaAYQSHhuF4zIEwSBsc8sy94Wpru
	c0VlSZWOdb9exQHM9wN0+m49QyBl6mv1Mmkpgof2tgHXpz6OkmMLZKZYvK76mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d5DTpHn0x8dCUdEXiI4gwuyelHgiTCK5bKJ0Ceo69wQ=;
	b=gpZjGpPjkD7UBmbAWQ7wOv8Qf7V/d8PEmcZqSL985Sk2hfwLZ6dbdhXvS9nyLdxf4gAQ3O
	85/ibhEciQC0dkiBvyz2VPTo9GBIjHHchKDpqO7w8nFiYdvroKmO/Csu7fnUhcwsrpCWMA
	iuBa1iTrjEui7FWKLbk/iisYxs6Z0PQK2dPfQhCOBKsmKhh2HswJPju0u8zLEz4cxZSI95
	T1p3obiuUy7xKN16A6EQZ4qvtSuqQj8+VBd3kAE2EefDnz4yfHAlVWXl6Qm+X5WtKO7LEr
	9FTjNTyCVvznbWGIZfZh1yhEJfr5vnH2be3yulGqRB1QsSaD+7ZHl4/k/e9fMA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232115; a=rsa-sha256;
	cv=none;
	b=I1ADvJiRvTr7FUW70zBEF01wY00Tsad7gyZJf0AZCKiU+lysMYne9ZHriZX+LJM6reKZ7b
	aRfwlYDTfecIbRBs+CbZijIVQAs0aA6CvHYwPXB3LtSG6QxH6a+6GzDA0mqxNy036Sx9JA
	wuBcDBIr2yOgxNG8gwN2+mwZJTys2IsCb5JZ4qExQqHDJ+FH9rE5pQcj6p0RPXWWeL75Ar
	HkkcQJ/9JBmVsqQKMvCi22TMQoaB9mdvrUSMJNbS4h3fJmu/60qKqnD3DYTSO/BsAtcRF0
	Xty+NVfwZMVkYFtmhuhqcUhbAatiORELevCAHeCPZ9hBh0kPyerAnzp+2Lxo6Q==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 8B5B2FF89B;
	Mon, 14 Dec 2026 08:08:35 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261211163941.2838065-1-a.fatoum@pengutronix.de>
References: <20261211163941.2838065-1-a.fatoum@pengutronix.de>
Subject: Re: [PATCH] mci: sdhci: fix wrong value for SDHCI_INT_CARD_REMOVE
Message-Id: <179723211555.706664.15187060304903624071.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:08:35 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_230840_354279_5095AC41 
X-CRM114-Status: UNSURE (   8.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Fri, 11 Dec 2026 17:39:41 +0100, Ahmad Fatoum wrote: >
    The macro was added along with some others to provide SDHCI drivers ported
    > from Linux the same constants they are already accustomed to. > [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 019772002AF
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: buqxd7eha9pa9to3ftu57ym6u34m4p5o


On Fri, 11 Dec 2026 17:39:41 +0100, Ahmad Fatoum wrote:
> The macro was added along with some others to provide SDHCI drivers ported
> from Linux the same constants they are already accustomed to.
> 
> This introduced a bug: SDHCI_INT_CARD_REMOVE (Linux BIT(7)) was wrongly
> mapped to SDHCI_INT_CARD_INT (BIT(8)).
> 
> No one is using this macro yet, but avoid future issues by
> fixing it to use the same value as in Linux.
> 
> [...]

Applied, thanks!

[1/1] mci: sdhci: fix wrong value for SDHCI_INT_CARD_REMOVE
      https://git.pengutronix.de/cgit/barebox/commit/?id=7eaa734f229f (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



