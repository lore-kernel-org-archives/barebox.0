Delivery-date: Mon, 14 Dec 2026 11:37:40 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3R6-001rPe-0y
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:37:40 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1E6112004C1
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:37:40 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nCRl1Emq;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=TjNX2rX4;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244660;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=7Y7qD/qKafeXcDHqwDXVMHURIoZYlUvZgRLY4iyWdUA=;
	b=ZBKu9/iztRU1ByWLt0HE+CY4LEGO/U7w7+ZtHHdbZIoZIdFoabZu1koCnzoGVFDKrTeBz7
	9ZEASj0DZyqbZZQgLcipkb/+RHDdO5gejgHAGhdCShgjq753YB+qkKB/XI/2rHIfrITuaa
	xn6goWLQLQtLtK4CDCQNETMqQ7qoy9bJBoiXBPINhFF1Smei9tngkEfNH3qB/kTXCHgRv5
	zO8G4bRrK4NSBTmM51Qjzd28Ifn5SZ9Q1VAAtFUWRgyQK0kU3FYCiITLP0ToZ0AkZOsKfo
	dz/wLpA1DPG0ZIVCH0CNGG/H0zJCpPuqsX73qNOD49N4CxeOlVAmLmdneYcHIQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nCRl1Emq;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=TjNX2rX4;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797244660; a=rsa-sha256;
	cv=pass;
	b=Y0XogzPIhvUgmhvL74K3z0UzxPq/VktKgAtUN7RxuJeHNaHwdZTyUT5SGJN/WZwoS3eLqF
	zzd0CBEJyMXs84W/aqaIK+2XzKa+AAl6POlqA80fGrWnmxLHbD8kysHO8/AYGWqOLh5x0y
	/KoqrwKQIqd7eXmSQWWH4SzTbQWtnug4yhjFULh8xuzBbWpLy7sytBcHisI/a6cs+HE0xd
	Crb1oNfYTBrEB+JQ3NIQllgVKDkHK8OaWHh/0HMq3ejY8svDcxlpdKeQft316xqtMhNT77
	ipl3UrrhtzPA43r4apYYvWySm0o7zGgCrh9sEn/t9XxFKh4qsZXJibhRwm4AFg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7Y7qD/qKafeXcDHqwDXVMHURIoZYlUvZgRLY4iyWdUA=; b=nCRl1Emqkj2Unb
	Zd2i9+D5As614+tZSWAkXJ3Y4g3qhLm+ZPDnxW+Kp0J3JDO4e2LiLoD/Foq6ZxpOHfwcQyEOtdOAW
	5jdkWt2hMb/JeIXRTAh9JLgRXhsuGmVEu1yOIyhL9II2Y73y/B+T/8GvABQYTAMhd39zIRfjYqg9g
	dUzBioh10ykL8uNqA6bFr1in7oZyS+qGS9ATtcsw7j5oGl1dz5eQ1gewWX4NJLtd76GMZnUPjhNsK
	xdp9GV+ueFmqi19HVSFXpHyjuytRwOOajJX7Dz6XsFOYlx8Lu89QBzN1q3kW++PzcIhXdM9MQdFrz
	FIJVNpW6MCJtdA7wW44w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd31s-000000073zR-3gnd;
	Mon, 14 Dec 2026 10:11:36 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd31p-000000073yX-0yFw
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:11:35 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F3B88201ACE;
	Mon, 14 Dec 2026 11:11:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797243090;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y7qD/qKafeXcDHqwDXVMHURIoZYlUvZgRLY4iyWdUA=;
	b=TjNX2rX4os7e0jbWPpNKi1eV8y60OcSinvLAqfQZes4niX6Dch0HTO44arSNvfzh9Mz7oR
	9jJkSBvoyvIuF1o79G9IgOkDXL1rEXmncdvQMDl1+0CGKkNdzT+OziapEo5PlSSeByqstE
	1xMetnSUsJsIxmq2vHGrSNLbLgHR/BtdWob7XWl1mYeiTpe/3tsHDycVjz31goZdTVIrxh
	G/bpdRQe/0WJ6T17dQ+c6+0o89tvDq1e1qOYmMpCxPPbvLwo+phnKRzCpBVfxoj+abbGUl
	3BfjUjxgRjXmEjSsnpNgLRuFPuuvGlrR7Ya3sDw3EQmNHD6wG5hMB50TgnhbQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797243089;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y7qD/qKafeXcDHqwDXVMHURIoZYlUvZgRLY4iyWdUA=;
	b=Z53TslP8v7plVVrkJNuGi3550mWwkWfY7jXNf1mqtXkeJqR5J+yS1iC0NUgY7Yzoua6G/3
	L3HBfrKjAuUmHehd5EudEL6xihBsJifxojYBOvRPA9mZgfx1m8ChQLfTVMzHIXe4pO0QN2
	MEex0HQUrq/hN5vD+TK36OWVXb36ywAkSf7VSWti8PelCntVcZqBLhn7NN+rksxX2zfRDn
	2gltfta3K/PKEHfKfdIgRbuE7424ubCtN6EgGclEN9NAWmwCRXtunMNpK8MbiwDShsHvnd
	X6xPkJ9LiYCEYSWTuKsGgnjVjacDaNqofQ/uEEP3TDBWUL5FvisFg9zwZF2yRw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797243090; a=rsa-sha256;
	cv=none;
	b=V1njCEILRgUHfLaoP4fOR375rD48RSukfQIOy2RW04PhQpOW76awSM3XlzZVYF9Ph8Pf2g
	kSRuIt7F07YysKrQTeRaT7kD63DAdeygNniHTGZNkfO3KYoX+im7ez0JTXc436wdCSi39H
	i21CquWxdpUowXP5dn7cxbbQoxay8VtPP9RyXpBQDrdvwu4GTEbuRExUlTMYLFedQwi8Ne
	FwpyFWLV4+afgZilyEb5/KDJ5FDRlC/uWCm7XJaBFqMVNcNRIJPiKVr66XfrHKLoeEDOZ9
	c6pHuyzgKtrIwXSy85TClYMJRJo8g2nXD3aYFakcO5e49/2O0lQBpq+6dH6YXQ==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id DC9F7FF873;
	Mon, 14 Dec 2026 11:11:29 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207134648.2130956-1-eagle.alexander923@gmail.com>
References: <20261207134648.2130956-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] checkpatch: force the C locale when calling git
Message-Id: <179724308988.741109.15012444220099034939.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:11:29 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_021133_424940_848011E8 
X-CRM114-Status: UNSURE (   7.06  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 16:46:48 +0300, Alexander Shiyan wrote:
    > checkpatch resolves the commit ids mentioned in the changelog through >
    git_commit_info(). To get English messages out of git it override [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: 1E6112004C1
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.39 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.98)[99.91%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ixhcttd5wq9jr1539859y47fhehzq3g4


On Mon, 07 Dec 2026 16:46:48 +0300, Alexander Shiyan wrote:
> checkpatch resolves the commit ids mentioned in the changelog through
> git_commit_info(). To get English messages out of git it overrides
> LANGUAGE, but that does not change LC_ALL: with a locale that is installed
> in the language list but missing from the locale archive, git prints
> 
>     warning: setlocale: LC_ALL: cannot change locale (xx_XX.UTF-8)
> 
> [...]

Applied, thanks!

[1/1] checkpatch: force the C locale when calling git
      https://git.pengutronix.de/cgit/barebox/commit/?id=22ce53c143f5 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



