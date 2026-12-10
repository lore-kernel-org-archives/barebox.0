Delivery-date: Thu, 10 Dec 2026 11:22:00 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbbHk-000TkF-00
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 11:22:00 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3325F205C58
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 11:21:59 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=w5CVsDY7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VKVkbGed;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796898119;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=NJ/GkGnU5gEtc2N5QO98isG+JwdSu+Wp77LbuiQfeHo=;
	b=OKnRGJZxGtBagNmM+YsKiWhR4MkPfBXgpL8M9OuqHOOIdv7LBxGJdmTNdkLRirs6kueKus
	WrgFDRQsN/klzQe8IDOuYZ7nFXqzdCkJ1JOhz1lnRoYbqUI0GejlGCZSXo6mSJT4Urvi6G
	saWxaT9Bf4Q8XaqYinQnmU14qWia+DgkDDBtNRN81fvivf3HcnBvV1wwucAdEGDbDiSxXi
	Gzcud+JXFCcy20wSqFYqNKnwZZOJckSekRHMrgHcAW0022ElbnJyCfwMPOSmYpn0MLItJq
	waBP5fScCCCNgp3PLErOx+OjqAxnQIVkKmhHH+IKJWjM3RxF+9Jm7RCy4lKRDQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=w5CVsDY7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VKVkbGed;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796898119; a=rsa-sha256;
	cv=pass;
	b=UG3uxRTHQJ7x1grqdA0zPEmMf3cxrEpT61pJYWLXO3niPcMJT5hhBUUHevx8+1K/TsY6OC
	90FPA4JyOoqGe465pMMGnQFrDWvsH7V4XI+7mGYe353gyrxmsefLaYttJEBuLpXomiQ2B/
	wSRYU3fCPw1rIq3DxLtZjVIQ6U54FxmxcJbo3SnWwTnyNASMLEN/5bphhggJIS2Trck2MS
	trdp5wlsMy1ETH4DJeavxRO/6BJPWXzYzgEq7DxNsN9SN2vyPlNXGUO5DmwI8EIATTYNQY
	NtuMJcMpSnYQJRVG9jHvK8fnKxMzQXk4+xPh2uNMeQwsEwZ9SC1E1CMJyM5yrQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NJ/GkGnU5gEtc2N5QO98isG+JwdSu+Wp77LbuiQfeHo=; b=w5CVsDY7Z/vI9H
	YO4SaOjgfqKjt3Wz2vzTbjqysS7C+10fHXx+40audaRh6k3jHyHaEcnFcfUqQF6ahg0SQ7F2jcvEe
	qFFzD3E447vbDbmdfLUTWyBWNolPYaiCaCvPbPEfZgglpnRlaUlwGrmzpy50g/qIqaYPBGu7SeuOL
	9OlC907iCIwBEURvmAa7e8PTfN3nqMV/0S/UFyxK9nHZSVtIEDwjQomDLztH1ReTGK2oDHtaoyfhw
	zpVH6E5m9COfMab+BSfqJe47RCxVAhfwDWS3Un2YLfnPON5aNeYD32YYpe+f/3QpLQAlWP5HgJOcJ
	g8yPqPpRewbXCrx10T3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbGS-0000000EXUw-1GN1;
	Thu, 10 Dec 2026 10:20:40 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbGN-0000000EXUP-0rUM
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 10:20:38 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5FA562016E8;
	Thu, 10 Dec 2026 11:20:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796898031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJ/GkGnU5gEtc2N5QO98isG+JwdSu+Wp77LbuiQfeHo=;
	b=VKVkbGediBbrwzFzLO7X+PGzeICB1YmU4XDknw4iw7Xg2/Sxrfrwhi4xjL2/P0eWdYPVta
	vFz5j7cwPFwfvaxCg5II0eA5tx9TOJLybzhN49XzsGbJaYLnfZHqAkCdlcA4uHEe65UZtJ
	/tlC1Nvqp9PDp6PTCxICRTL2/SixVtRIMTNHKTi3kHtoxp/Hzq7nPHWB3o46UtTe0nwZJ2
	9ZARmrfrqf7kpVFTeDmGt4y5Tke2UDLDkTVeO3n+j/1RzFfwptnyfvkgiB4iOP/HmON7bu
	M/cCznNw9/DGRAhdmf9NrVGE4zv/tbB149RwrjTGqcFIeujTzTl8CjleciaReA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796898031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJ/GkGnU5gEtc2N5QO98isG+JwdSu+Wp77LbuiQfeHo=;
	b=FQGfDBzcDliGewNC0ljbXIc16sRdRPVQus+49O1BUj+e9E9X7NIDJorQ3fAmvcUnWSbCcd
	xJ6KppuupYXwAW2W8rH+tAx//q3KxCSwT0UGM9yvJ5TRNgPHTL+br+qg/1i0GDiHKYbWX1
	MwJ6wP1P54DXLV9q4RztwwEMAnD9WeawTztiBsUiEjR6av50bXxX5hHaZpx9qKtqNDjPEW
	gy6UzVO4io6OJ8dyMSasykIUqZqa5T7y09XC+rird2G1/i+C0wUdby06ZyYdChseV1XTsm
	/jsIzMiJtHsXqvTA4vhJYqTdx2DJ4BvhVZ6PB/ieD1XIyLJoO60vytQrTPrwbw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796898031; a=rsa-sha256;
	cv=none;
	b=WEuXEw0HIaItVHTRL5X2snIJCZcX8zCVwYNL80pcwp4awpNmQBEJ0Lk6doOmlQFbS5kbIc
	kDZs0wFddQe9xBl0UQttpitTSH0qjbS/CzXrNTbV/46lG89P0VxKu7i03sLPcEc69Jh4F0
	Dr9JrlCXPja76z95Eo0NbQr9Vk6Ye4AWyMWtuS8m3mKXV2hC8qFMndDB55xNugFU4pD4vZ
	5miNPwgCjiCHx1yw9XTqi6TGpmVaw3fxJk1mo1QNebb5D082Vgh4jOEfs8ZCB+xUAb3GQG
	zhEE23IwW7MYRa1PgK+4w1WQdkDgYV153yGaN6Hx298xHh0QSY7+QDOG+thDpA==
Message-ID: <a68a34b0-aa81-4b15-900c-daaf2e35821f@pengutronix.de>
Date: Thu, 10 Dec 2026 11:20:31 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] eeprom: at24: verify that chip is accessible during
 probe
To: Marco Felsch <m.felsch@pengutronix.de>, barebox@lists.infradead.org
References: <20261209224135.3100008-1-m.felsch@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261209224135.3100008-1-m.felsch@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022035_415487_4B2FBF6F 
X-CRM114-Status: GOOD (  18.72  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 12/9/26 11:39 PM, Marco Felsch wrote: > Perform a basic
    sanity check to verify that the EEPROM is actually > accessible by reading
    1-byte. Linux does the same sanity check for all > non-ACPI platfo [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 3325F205C58
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[3];
	DMARC_NA(0.00)[pengutronix.de];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: sqbr7fbqikots3pifd8hf7gzcjm37bba

Hi,

On 12/9/26 11:39 PM, Marco Felsch wrote:
> Perform a basic sanity check to verify that the EEPROM is actually
> accessible by reading 1-byte. Linux does the same sanity check for all
> non-ACPI platforms.
> 
> Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> ---
> v2:
> - Link to v1: https://lore.barebox.org/barebox/20260218124307.2358552-1-m.felsch@pengutronix.de/
> - Don't cast at24_read() errors into ENODEV
> 
>  drivers/eeprom/at24.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/eeprom/at24.c b/drivers/eeprom/at24.c
> index 06a2a4b22697..acd7aac6e4ae 100644
> --- a/drivers/eeprom/at24.c
> +++ b/drivers/eeprom/at24.c
> @@ -373,6 +373,7 @@ static int at24_probe(struct device *dev)
>  	unsigned i, num_addresses;
>  	const char *devname;
>  	const char *alias;
> +	u8 test_byte;
>  
>  	if (dev->platform_data) {
>  		chip = *(struct at24_platform_data *)dev->platform_data;
> @@ -487,6 +488,11 @@ static int at24_probe(struct device *dev)
>  	at24->nvmem_config.size = chip.byte_len;
>  	at24->nvmem_config.id = devid;
>  
> +	/* Perform a one-byte test read to verify that the chip is functional */
> +	err = at24_read(at24, &test_byte, 0, 1);
> +	if (err != 1)
> +		goto err_devfs_create;

What error code does this return now?

Thanks,
Ahmad

> +
>  	at24->nvmem = nvmem_register(&at24->nvmem_config);
>  	err = PTR_ERR_OR_ZERO(at24->nvmem);
>  	if (err)

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



