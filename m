Delivery-date: Wed, 02 Dec 2026 16:47:18 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYmYA-005aY6-1s
	for lore@lore.pengutronix.de;
	Wed, 02 Dec 2026 16:47:18 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id F00B9202853
	for <lore@pengutronix.de>; Wed, 02 Dec 2026 16:47:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=WKcZVkYz;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QYQbYMV0;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796226434;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=3mE2VqBkdqUxd7iU1BgkAy0PvKCUq0WRcnsSIwk+U/k=;
	b=ZvrtbXcIaUywznJxQY1XOjWPU2OiILYlmcrcBoQfaeHOM8xrR4dHd8VU99kAt3Jcr+DKcl
	pyhJSmZ1Tsr9I9XtGGfXp6E2QJ6eJc3+XCwq9Vj6PbHo+ZADpkGUvIGEatK+CUKqpcUOaR
	cd2GOQ8nxA7Tyaf1IETGXSLXx5CffJllt8wUOJfkRME8onEuLbIAUofP5gZ9i1NknTHcko
	O32rvbEFNRXKZHUhU9jct5WtZ6lMY4rWYoO0b7QeFOwWAunqG1KOF8Tz5mSnuY5LEescAA
	8GBAiostqJXYYDvPDTfVI7otW+VVT98tlS4JSrrQWezK1N4w5l3hRU5JYpdbtg==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796226434; a=rsa-sha256;
	cv=pass;
	b=UaOd53O/CdRrHTX/EPVOR+2Q2sw7rqyEzRr6JwiOtYTQG7emi4inmpD2VJ/FljlU3rkYYr
	nWuE+Uo1gejxiaOqX1EGY9XLr3eEBXuOx8QfUy1dM9BShzy0zkuNaaEpqjvbhNbdxvskkm
	3XSOeoKiXg7E+l8jY/ozyQT1j2GfF7m/EZR0MshXjA3spx4s2jEV324yAguO99gatx35tB
	WdVtXrwdY3bZF3nQrFL24ybCvsx5WeL1Rrow/zEJSJQg70EMNIXNDxLdB1K+uZmhylM0xJ
	eboUOuIp/p2XnH+CdKaxbqGR0652caYrrZvwYCqyW+WR4fTliJzSPO+rdlcmLQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=WKcZVkYz;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QYQbYMV0;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3mE2VqBkdqUxd7iU1BgkAy0PvKCUq0WRcnsSIwk+U/k=; b=WKcZVkYzZLheLT
	EFP1NmSvZXmREHmkChT6z52A4Pq8BA3dkjoqf1M3PqWqC2DOcftmkcmCxjzR2s1u/aGUwTtANI5H8
	aiGWaTSlIq9tNIM2bK+4VP6DJ2bvJMLZoBBawAHoiH5bcf6HZj+DoSnlp3zsHwXoAPi+guO+CDwtG
	eKonEv6icZAT+OWYDbacdrgT++Gjue8jMrr7zFVt4eAf+CWmKfl9/cpmBcjcARZRyZccvxwDcsCPf
	RJs8t8jZfo2ZFrTtid62gxYp57ULeJF4g4pBYZWWHxGMsJuv7OJ/t1CvhZi7dQsn1cFnWKsCH7c1C
	Pr1xOBm2eHp6mgxWl8Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmTC-0000000C0md-3NcD;
	Wed, 02 Dec 2026 15:42:10 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmT4-0000000C0lf-1PDW
	for barebox@lists.infradead.org;
	Wed, 02 Dec 2026 15:42:08 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DFCA2200033;
	Wed, 02 Dec 2026 16:41:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796226116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3mE2VqBkdqUxd7iU1BgkAy0PvKCUq0WRcnsSIwk+U/k=;
	b=QYQbYMV0MevveTUiiBi1x6psFqNywCj4lcgZ10xDha+ZVnDTYVqK3AzS2cn/klDmWI5kr8
	emt7jMCwnGBszGa1RJmN87l9ohbaNFa/qFdSqOvysda136vM36T+iBJj5fkmWXyhJIBo0V
	nROV1C5CzYg0pq5EvhUK0DzDyJbfT2Lf2ZR5TBC3lZOla7agmZd1ZbZjd0AKF+nSgdlUJ9
	KgL0Ak874ANIlKOtENYKraiCMUW0zmRPghjYBY3XfJdPH4jWQmroeibLrj4l0ozb4jvLIo
	86wV164ndepxtpGRixKcypF2gOIk2uU6r7eN22WDA0wnN2hiTM3wAWB21rveng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796226116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3mE2VqBkdqUxd7iU1BgkAy0PvKCUq0WRcnsSIwk+U/k=;
	b=Te2PHBGYDYl9vxwEP9jbEZp7bQjyJFTaW5AP7nDBzvOhb08XStjGorv1G/+nrbH84B2OOu
	bWZFEZ6hM2SIiSSvI98ZrMJMNwCctFQcFTz5Ra3KKYFtMD/EcDEnnX3CMtK3gXtigOmV3e
	CpYTB/cDvImNs7b4TmXgEWO6ScnrCRvL0/0T0KdWLwEiaaxZWo0nWK2FX55l4ZPnJyUnvB
	H0tO5DPgLXD1z5tYCYQzCQHR5CDLv0dr4MNMnZi2oUPBDS/7dxvRxWrzbcP1x3tSM6ISx9
	ogx14lzbquf1+CtEleXjrroqXgtnj9Bg/f+w6mVRZPvrbGK2M7PbbVhDgv+3UA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796226116; a=rsa-sha256;
	cv=none;
	b=CW0LSAeszJKtBfN1K2B3Dy9bA9iyDeTpepm7hGm4rVcoLx5G02elYnq8f6GeuoTU+DgpKE
	eXaryRWVajFxoFFZ7xNHPAc1359nkZjsAqBsC7JvAZZ50rqi3tS6vTZIuXvdiAxwfSMErm
	q8LnT+F75t9p6RZC9XNQV0SMEEXXXoufHptG7mGXYRJwije8UHw8A3lBfd8nM6mXb4tI1N
	Loea143cKvD2yy514JQTnOOW3CW4Mw5c8llmiFA6tjR3xbLTdntSAwRB604YGq/lqLi7L1
	k6ooVV2B5VpLBAUv1q/OA8MD5vNwTvvaTj88BzEDGDzBMlJaf4+MvbAhihFO1g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
Message-ID: <e0c49095-d00b-4f78-9d4f-8215ad787e73@pengutronix.de>
Date: Wed, 2 Dec 2026 16:41:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] ARM: nxp-imx93-frdm: select DDR timings at boot
To: Freimut Diener <f.diener@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 "open list:BAREBOX" <barebox@lists.infradead.org>
References: <20261127-imx93-frdm-2cs-ddr-v1-0-64f5a99b3e4b@pengutronix.de>
 <20261127-imx93-frdm-2cs-ddr-v1-5-64f5a99b3e4b@pengutronix.de>
 <d2f5d91c-41e5-4713-8c48-7abba9655f4a@pengutronix.de>
 <87bj73d7ed.fsf@theta.mail-host-address-is-not-set>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <87bj73d7ed.fsf@theta.mail-host-address-is-not-set>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_074205_374632_EF09749D 
X-CRM114-Status: GOOD (  14.11  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 12/2/26 4:33 PM, Freimut Diener wrote: > Hi, > > Ahmad
    Fatoum <a.fatoum@pengutronix.de> writes: >> On 11/27/26 10:42 AM, Freimut
    Diener wrote: >>> +static const struct { >>> + u8 density; >>> + str [...]
    
 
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
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-0.995];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: F00B9202853
X-Rspamd-Server: mx1
X-Stat-Signature: ywmhwt5ehch78cum1cerho4osz6kgews



On 12/2/26 4:33 PM, Freimut Diener wrote:
> Hi,
> 
> Ahmad Fatoum <a.fatoum@pengutronix.de> writes:
>> On 11/27/26 10:42 AM, Freimut Diener wrote:
>>> +static const struct {
>>> +	u8 density;
>>> +	struct dram_timing_info *timing;
>>> +} frdm_drams[] = {
>>> +	{ 0x4, &frdm_imx93_dram_timing_2cs }, /* 8 Gbit per rank */
>>> +	{ 0x6, &frdm_imx93_dram_timing_1cs }, /* 16 Gbit per rank */
>>
>> U-Boot also has a 1GB DRAM configuration.
>> Any reason you skipped that one?
> 
> Actually, NXP dropped support for 1GB from uboot-imx in the same commit
> that the new 2CS timings where introduced.
> 
> While upstream U-Boot might have retained that configuration, it was not
> included with the last import of timings from U-Boot and, to my
> knowledge, there has not been a public release of hardware that actually
> uses these.
> 
> Should we include these anyways?

No, this explanation suffices for me.

Cheers,
Ahmad

> 
> 
> Best,
> Freimut

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



