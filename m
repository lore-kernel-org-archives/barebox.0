Delivery-date: Fri, 04 Dec 2026 07:55:29 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNCb-0068Zo-0n
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:55:29 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BF0D9201E6E
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:55:28 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BVdtpRry;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=d05nYMlW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367329;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=uE7vDVd2uvdWTZbn33bXecUiAQ9U+kkOWnmeYdGjZZI=;
	b=G/o7dUf9gu8XnZ1pYyW3aTR2HkwLQ3eHf3Ai0ckvD4wlSWKJDqCdWlqprr/2urbCtf8y6i
	Im6ZI/mOyW0QBAA1KI+ClGaZka9LLc8zV94pjn/5Ss+vJVyx7gROT5UPFY3Eafy/bGeAeV
	VxuyU7QHjQEt75n4V+1eVlYq6I5bZFEQ+K1sxN+2Hi910DcxxuIQkGXPBheSSsnedWFV7N
	XeQ95CLU11pMjJKQNIg32gOLQtRzTlpT4asQ+ecPZskOUAnkWwSA4oMcuRouhkskNJjVdd
	UMY2l3zQGQcjIf/QoaYEnFYOhXP/YVEW6//kuGUkyx0/tz9Wngh4x5/NubEbBQ==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367329; a=rsa-sha256;
	cv=pass;
	b=P8HSJZ6fTVHlNgPdownx9E2PnLm4u84D+9kXxs9XpOhDx7kHzMRWzR4HjrFvxXbYmIxfqm
	LovJr8bp8oe5lK1w15DdceSoiyNqeGDzstfVbvI3LRwJQitpQhN+z1v3mvlI7uY0qnfzRA
	Ifud+x3searFmY23rO+hCWWyVd+Zr2y8Df0rt0f5mYTZPxbg4TRmNYGfDXAsaAqhroLNS3
	zIOdUzOlHD3lsQ1HOBtYs5CjPteCU5cj0ZCYAwvSQh4l6rVOYV4Eu9N6bsnCcZ1U2sPVLz
	fYf8lXY7JUWmfmXlU34hYfhYwB0VLZ1xbHhCJulHMrXRjDVFjRLQEiyzHE8ZqA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BVdtpRry;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=d05nYMlW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uE7vDVd2uvdWTZbn33bXecUiAQ9U+kkOWnmeYdGjZZI=; b=BVdtpRryb+zs3O
	bsM2RmtuhNIp2G2GcM3DI6wByleSkm9mL9tSxnR3ja+jc0oSmAsZ/6S4mCQBpDv5YwX4ufSnAK5Bg
	lkZiMglT3POViauzSkQzlDPVcoxm250VaQ3iNE5PVQPNE2uQae/G9TpggAstOfGHPTnn11/0njQhg
	lc7ds/z7DX05ulfsKU1xa9L/Qra99dKt5v54S/20iuK508J412In+6Dlt0I/HmpCwckc7QvPlVPW3
	bQRx/zhUuChzn3x7Mdaxc7xjC3tHtTCRmCjoihNSxCu9hwsrsIQnWnZZmQ93pwxagauv5/5qHLK4f
	Z6gELGwb6clDRCVQDPnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNBI-0000000GqsZ-0Zu8;
	Fri, 04 Dec 2026 06:54:08 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNAa-0000000Gqnf-31hI
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:53:43 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1DC63201A3F;
	Fri, 04 Dec 2026 07:53:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uE7vDVd2uvdWTZbn33bXecUiAQ9U+kkOWnmeYdGjZZI=;
	b=d05nYMlWmkVV/nWfBMQhiC0IiGtBHXmS5o75ljptktiInwuBnCdpBBkDw1IitwQg5Xx1ST
	UOrAupkYbY7MTBcvaJtDpleJWFlnmKTfO9Chz/tDrhStEP/PhN2Kl75W8g0nkgFwsKw8Fh
	hHK73KEXzTQ5XYqLkKZFp8rgw7ZkFMbCJTbCRWkzkD93BZK5p2lfdcB1vF1yX1dnBhgLj8
	PAIYM53/rGYVONx6UG809WZrUGqNXFIcCg2DLaiXWWNPLQBBKOCN5Vw/KufPyjfjYGd3BS
	szkT/gsMiBuBgHJu/bACQ1l1ZTWCg3mRS+v0BB2cZwyTzMyKrnD63zxQFDfj4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uE7vDVd2uvdWTZbn33bXecUiAQ9U+kkOWnmeYdGjZZI=;
	b=HUkpoTk+b9xtr7FOUJcmF0DGDpIRpprWW2iOGTHqHRHnMWACwyJWKuIlFJt6Ulvwy8fKQ9
	fLyldf9tPMx+K4azAZ/V4fuXXKUB4OxkwOvBDu2hN1MHZvy+Gpz9ply9iGQ09vdCh1HEFJ
	2JY+QARKWd1iPUN5b5CAEfaoNKh+Pj5fBntYKxSi+kZ3ICCP3pe8MJbxWP0TAbryFpHD20
	xcvJQsLMeNb+E1/aBsNSRXG5DdKaOhVlBmQb2eKrxwErXdOQteu+kB0f2Xk/UB2qu8U0sH
	GPCRhB8kODlDOaJm30yS88sXeb0e04efQ0U/sWjBHyOnY7vEYU1oIL8qEO8wVA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367203; a=rsa-sha256;
	cv=none;
	b=G0mdv6f63XZh73UG1NTpOl3MVW40ngCX+WEoace/RWGcMXNRHSvV1/vtaKdi8LAQcu/hsJ
	DqaB3qK4+WJvo1KS6dyfwDuPrKSNnAG5FDawpPf80lfKLkPwOgyE5DxrDgQFNf2m1eLIR+
	rAUbr8hqj+hU9z26z7nBfZCSnFMa/J0WplxAldm+vY0Wwuk5joO6YEIHWwqbYDL/RPYVtB
	kQ3TDwemsC4A7X0fAgpLiApW16eRkcJViU4PujBaJt1sAW2ilyYa/nUiwTUyZD9T0fHTlV
	qi6X+QPCkv9tD82R6j1ZLvjzWwg/Zzt05KH8dVLndTpr3ZWtoXGif9H/KjV69g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 07789FF86F;
	Fri, 04 Dec 2026 07:53:23 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201092000.162265-1-eagle.alexander923@gmail.com>
References: <20261201092000.162265-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] nvmem: fix Kconfig dependency of the Atmel I2C helper
Message-Id: <179636720301.1233440.6038854447053915891.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:53:23 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225330_467607_FC62B2AF 
X-CRM114-Status: UNSURE (   8.59  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 12:20:00 +0300, Alexander Shiyan wrote:
    > commit 0837819622a2 ("nvmem: add support for Atmel sha204(a)") adds > NVMEM_ATMEL_I2C
    for atmel-i2c.o, which uses both crc16() and bitrev [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.98%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	MIME_TRACE(0.00)[0:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: BF0D9201E6E
X-Rspamd-Server: mx1
X-Stat-Signature: 6t86j9igxdcdgjjpyr6eba3w9zc3bjxb


On Tue, 01 Dec 2026 12:20:00 +0300, Alexander Shiyan wrote:
> commit 0837819622a2 ("nvmem: add support for Atmel sha204(a)") adds
> NVMEM_ATMEL_I2C for atmel-i2c.o, which uses both crc16() and bitrev16(),
> but selects them in the wrong symbol: NVMEM_ATMEL_SHA204A selects CRC16
> and BITREV while NVMEM_ATMEL_I2C selects BITREVERSE, a symbol that does
> not exist in barebox.
> 
> Kconfig silently treats an unknown symbol as n, so the dead select is a
> no-op. The dependencies only work today because the sole user,
> NVMEM_ATMEL_SHA204A, selects CRC16 and BITREV itself; any other user of
> NVMEM_ATMEL_I2C would fail to link.
> 
> [...]

Applied, thanks!

[1/1] nvmem: fix Kconfig dependency of the Atmel I2C helper
      https://git.pengutronix.de/cgit/barebox/commit/?id=cf22a6f41719 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



