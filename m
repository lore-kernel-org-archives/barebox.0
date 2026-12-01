Delivery-date: Tue, 01 Dec 2026 12:49:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMMx-005Ce7-1s
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:49:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 02B92201911
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:49:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=e8rZ22k4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=a9+ujFSH;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125795;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=+W/Uhmf2EKjdMfV4pn962A3ZssC/mmBE16dYGuIMOy0=;
	b=JfOmRdCcE2720X71fYpB+BOqhy0kZxncUnV8RppBSvVX0LHoldne2xskyBg+nLyRPQZ4C9
	4FpkL0F/rlTktfeLuoJGfUywEUtU/HPB9SjHmQN2SkHEQTRCdCDqXSKmKWwifWYcwbhIKm
	xNBIlHhYoGaHXPoWb/3W/yC4VkSdF85a/jzzERCxCiZ8nRc2TXEJXZzfzimC5PC9dcuQ5j
	8ujNmJISHI8SJ+jn5ZWoR+4Ajwls64nJ/ytEAycWfPHmeaEkiODas/R9DLFJqJ1KdUvRY0
	0Xq8HAlSArkI7IXKPrLXzfWFuMZKl0azVm4+sAusAiuZKPXdbUWetm86Cbsu6Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=e8rZ22k4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=a9+ujFSH;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796125795; a=rsa-sha256;
	cv=pass;
	b=CpUJOdw+6n0YhRf9Gg1YuCRueEBGjx7+f/YqzOnOmac2sg8QhKCu7gwJeLjVq20tlHCTBq
	5y3LqeM7Ip6S/mxZk60pqDV/Uv4/+LLKpg6UXRchROaWPJm+4nAvW3xEvnmAHK03bD0mlZ
	KA/tjlwn2AQJKMymiYeCHxEhFazCcLtc+ZIDtwFx9tpYxQPULMZHw7205wzJaHyh8c12fs
	35orJhOOjBlxm5OuBOAoTCjRq2a0mFqE4SK9AYxj1nQa4/zNhiK0FDtTClUs4kHrs45u2L
	wOsGS9bDQ6Z8rLIyn9P8XX6B44ZUMwpXP1f1rOLkAi8xqireR9UGoHKaIh3nCw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+W/Uhmf2EKjdMfV4pn962A3ZssC/mmBE16dYGuIMOy0=; b=e8rZ22k4+3o/CJ
	5Uryge+0JQPiU7k3pqtSBlrSi2ysHWosndlPcC9NdJMw8rjyVyiW0gcPv9xb9If8XYHSYTy3rdfuO
	VujV/ziGxtRxx3DtrX3pfozawqi1OKD338Cg/ZUUrP8lCDAbnr6ruk0hBsPV97aDq4y41w2a70cpx
	SuQe7luP4C01xSVhhRfbJJInOP706Tn6mfmjf29zOPuyiFEbRV/u598S0dU8ZoD0r2iaXoxqRJ6VY
	lGeK8VP9mqK0nlj6ZFJLy8Ipi6Mi2G9X1fSqQvmek3UiRZR6TdlbH3cw0SdSxNdn6hYk/U36RpWxt
	MS50lL9bG6/IJPMQ70UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMLt-00000007ec7-20Yw;
	Tue, 01 Dec 2026 11:48:53 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMLm-00000007eY4-1CpK
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:48:52 +0000
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:1592:c8be:8d91:2807])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 37D33201911;
	Tue, 01 Dec 2026 12:48:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125714;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+W/Uhmf2EKjdMfV4pn962A3ZssC/mmBE16dYGuIMOy0=;
	b=a9+ujFSHFUSduZ3SyVxQ+oqqykqR+0wwxl7wGSI+SNRoyX9vK3Zx3RRKAfi19D5bL7waPo
	90QNVo7jLtryaOZQO+XdQ3cvjslzeP8B3nschcV4Jbx6EWlwgJsNkzaJBlm0iJRmgZJxsC
	uAL4stAa5DkOISVBqNHCq28ePUOx2lOqs/0ZTJblVyRNPwkgAqmvnEBr/PIsLWvGYcbKgX
	5gChW8vx4s1RgT2lp0w8SiZZNuJ+VjTROEpKdUwy7nAXwh5pSsumy8O9u/Ke5qym06ZCpZ
	/IQxy6Ct7G6dNp/3oVb0TtnH5/L0Y+Bif9Y5TvmU4EeZWfV+9QWNc2fCq4fP/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125714;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+W/Uhmf2EKjdMfV4pn962A3ZssC/mmBE16dYGuIMOy0=;
	b=eMoNw5gyDr7vjAejUyEZSNzn4CCRaPIUw3aoUo7Tno3adgMqmZNSWKVxnRdBVsrv1Hfktg
	gAT3feQvd6lHNEmbQjQ5xQggjyw+m8/2cZ7jaOr9nB5+PfASmtPYjgZrGdlLPOM94OgSUv
	o4N+8SflKgZD1SRGu9nG+bCtZwQ9x8W2AyQehyTPyaH6r1Uvr7vwZm/nOa11EHIa1Qk5VX
	MKCzZeHKrEUB0BscjmXU7FxtIQ1Ao34hov3lfL/OCiWmiuJ9v6uP970NxhCQ81pyoFEEar
	tWV+gh4/1R4a6YrY/xC9mCodsqnPiIxQDfgIzFo2UOLGZlttaSkCH/a+USNeDA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796125714; a=rsa-sha256;
	cv=none;
	b=BX9pPOMKIwNMoUvQeOC5ZbGJ/5FoRk3yVVVVzn01W4G6AK6hmwfIUDgKTMYEnnV2A4fPUd
	RjG4R+5cLNKOLzxHN2yU7ni1AXImrXoDIxkgQCzUieA3yq0yaYe4AwYpUmJ7v0DEYALuwh
	iDwXyBDKrf/UbA8cAsxHtbH8OIJrciSx3xPQuxIuST3LgDfR+zD721YkjkYzD+mo1S4xte
	RbVTBOautVbWoLAM5ki0ASHXOWDWGxG+qjXCqVmzdCgbCkUP/OAQA9DDXgke2Bm3WKXArd
	Ql5vN+IUBukVPbA5he6QGL5oKw1uFzyeEB2LLpPWMIddajGpC7O3qJicDANP4Q==
From: Freimut Diener <f.diener@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>, Sascha Hauer
 <s.hauer@pengutronix.de>, "open list:BAREBOX"
 <barebox@lists.infradead.org>
Subject: Re: [PATCH 3/5] ARM: nxp-imx93-frdm: adapt the 2CS DDR timings for
 barebox
In-Reply-To: <d13a3481-6c5e-467c-a522-c2d70ef62781@pengutronix.de>
References: <20261127-imx93-frdm-2cs-ddr-v1-0-64f5a99b3e4b@pengutronix.de>
 <20261127-imx93-frdm-2cs-ddr-v1-3-64f5a99b3e4b@pengutronix.de>
 <d13a3481-6c5e-467c-a522-c2d70ef62781@pengutronix.de>
Date: Tue, 01 Dec 2026 12:48:33 +0100
Message-ID: <8733shte5q.fsf@theta.mail-host-address-is-not-set>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_034846_489805_F4300834 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, Ahmad Fatoum <a.fatoum@pengutronix.de> writes: > On 11/27/26
    10:42 AM, Freimut Diener wrote: >> Use the barebox i.MX9 DDR header and give
    the imported timing data a >> board-specific symbol so the FRD [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Stat-Signature: f3weqqgtpzu4ypiif7wtkmwpxuyae7fq
X-Spamd-Result: default: False [-57.86 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	BAYES_HAM(-0.45)[78.98%];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER(0.00)[f.diener@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[f.diener@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MISSING_XM_UA(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 02B92201911

Hi,

Ahmad Fatoum <a.fatoum@pengutronix.de> writes:
> On 11/27/26 10:42 AM, Freimut Diener wrote:
>> Use the barebox i.MX9 DDR header and give the imported timing data a
>> board-specific symbol so the FRDM board code can select it separately
>> from the existing 1CS timings.
>>=20
>> Follow the 1CS configuration by training only at 3733 MT/s, with both
>> 1D and 2D training. Drop the 1866 and 625 MT/s training messages and
>> remove those rates from the advertised frequency table so it only
>> lists the operating point that was trained.
>
> But why? Did it break anything to have these extra training points?

I didn=E2=80=99t drop them to fix a known issue. I was matching the existing
barebox 1CS configuration, which only trains at 3733 MT/s. I haven=E2=80=99t
tested the 2CS table with the extra training points enabled, so I can=E2=80=
=99t
say whether they cause any problems.

Matching 1CS alone isn=E2=80=99t a good reason to drop them. I=E2=80=99ll k=
eep the 1866
and 625 MT/s training messages and the corresponding frequency table
entries from U-Boot in the next revision, and test the resulting table
on the 2CS board.

Cheers,=20=20
Freimut


