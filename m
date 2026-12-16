Delivery-date: Wed, 16 Dec 2026 11:14:34 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdm1q-002WkX-00
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:14:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 96F85205A25
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:14:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=adWWe5D7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=JwD3957P;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797416073;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=oBeeNWVlEo5VsJzjRX9eub04F0Hyp0/YKflzBt7+Pig=;
	b=hGG06NDHgRfkOIlWhWpTwQhMZqXftCLkzBHGdynrB4/u2aUoHKFHWrXcdwmDZYqDUcwBzY
	KM9SNXOIz4URWvUPlP/McyWAL+6I8kJE9zqByFCcEgNcImbTz2fB97k3efDiGKWwCBL7mj
	SXCvyaCsdsgJxk+PscX4MiWnHFiaSrkQd+elpQrN35qISViwyhz2ixheOX0HIUhWyitvCI
	LbAi6ZLiGjlzxD8QLflR3qru+I6VeJCgCn/Fp2hQv6h9YAdvOohgiAMU+TBviUz+kNZnhK
	EwokBZqNJR9+gGDjP6Nwwgo/A/HCil8yDrqUtsuWYMnv2GPJ9ASjGdoxa8nmbQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=adWWe5D7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=JwD3957P;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797416073; a=rsa-sha256;
	cv=pass;
	b=IO0OMBWrZBxgETxmsRiMXEI2Ma5NHGUJCxRlDetY+hVWlXt1RcZcOZ4vFozvKAyfodh1vF
	TtcuTgCUL5qoMNDrLX6bKkK77mO413ZaYyEkzlK2BaxXvIfPWgn+IRSVQtoeUZDyK5RHhR
	62LMCdTbYGsFo54leliq8D/BQ5rQ3yVVkWD5an1oOHPv44X/sYbh0Ltrws1swGgazOK4x/
	ETh3mtBXoFjCX6Cc21TdbWjnCZ6LPbQc3AS3gqdW5ywypmBuqNGd7REfryMv+zLwZbsdIZ
	/8pxptslhDmaUkk7qyaVqKv1uyeVg7v2dfwfskkgZxQMgUVUJMJUu6Y0HF6lxw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oBeeNWVlEo5VsJzjRX9eub04F0Hyp0/YKflzBt7+Pig=; b=adWWe5D7vVFfGn
	lMGN3krbpdAWXN0UklspE2JC0E0vDcaTHnNbDZZI6HkOfFeCptoWsw/1864EzIFOjY+LLN/5pDxiv
	GIP++yqcshfUs5gVvm4LRilPFD9gor485Wl4bsw01C4hcyhUoPBS82JAg8SSDcAkIb74BsSOZ08sK
	RpIcF6fVondtf+gQnnC82oRoMJdZVswSEBB2UVB40qynMBPe1/FtnLmrz7N+9JaQhJWhxv/1zuX7F
	A5h2XLr1JvEmorqaSNK2I49VVUNBmNky0yxWo3kRekWtRjJWSSpzdsuuo6UBEnlQIM6B7PlmVvGTO
	XqYyoegxkubstJvupXPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm0o-0000000DKwJ-0QnG;
	Wed, 16 Dec 2026 10:13:30 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm0k-0000000DKvE-3Muy
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:13:29 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E8BD42001F6;
	Wed, 16 Dec 2026 11:13:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797416005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oBeeNWVlEo5VsJzjRX9eub04F0Hyp0/YKflzBt7+Pig=;
	b=JwD3957P8vBlbJlCaG/4UNoV7mM3bLMOArwF0O8j9iS1Ng8CnpD5b9epna7gQ9IKoof/aw
	zaoVMM2TWIZPIVfPicV6nuGRwNr6uva4p77sH+9SIbfy2VM6Zw2EXhmVhSazEisOvBMmzt
	bsTNcspSz1Ls9c9v6P5G8ffilmyvP/3PwFilrtMDL8ziqgOn5Ag5APxojoRacX9U2QSLrR
	18VpfgTRuCmG2YkXEU96ZKnbmDfj+Ru68+YjL685QBDYbqiAIH6KS2NnM9oTuEvooV7/+w
	ibyCSKD2Hc4vZTqtTiSalYLSMOmw+3tgDPbtNqkFvw/5Mi3CUuuVP3lcQfDI4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797416005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oBeeNWVlEo5VsJzjRX9eub04F0Hyp0/YKflzBt7+Pig=;
	b=FX0Q1HnzfDqeTY9K7Z2E589hh3V1y/r9Zf87jouqh+f8LslUKaoRsJWvc5rVgLjKz9V9Uc
	GVC9mLz8bEKi+J5GvspfCjxyo9Xol9IvGZQHffgb+0NUPbrilPWwcpsw4Zcqgt+4zVkx54
	aHubO99NhokBzZdsbewrdt0Q+1m6DwFxj/5RgR7dSEQPVH5vehypkY07SVAxmRk/BcFgqY
	bCMuW6xqa4y7l5H/cSCJyd8df3cyHOk6EwbfA15v9udsUHVJli18onQ25GT6zlgFQ1m7M5
	nn8hbkNpnlCi/ziUSzw+GrMoKMFXUnumciubGvbRMpDkJgImzi7gLif2Qoyjsg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797416005; a=rsa-sha256;
	cv=none;
	b=foe0x1LZQI3uiaEdEmTFgtCst6iqovW25j4Xy4CTOH4PBtwItEvPnr8yzc+2/H+shQGsQJ
	YVjVPVcEhDrHDmkS+A61fVUFotmN6HBAx5FknoJpUqkHcYJANfB8iQ40v6ICc21nBHBRV4
	8popEq1YGO9SJvtIOTTMqtC8HxQYG689B1PzLe8MxP86N8740sWW5+zrRO5u/ym4CMJGXN
	tt+Xy3A/jFKmIzuu1dCXqz5a8E+f9O+2CB77e74CIMZQGRdPjVJCoxF1HHx+7rwFDnF8Da
	f21lpDyG9bHJ6SY/SQSutqUEZAdpqnZJ54q9JSXo9wpQ6LRpd53zlpbLY6uLJw==
Message-ID: <10032028-b033-4e79-9215-8e71b078d1d7@pengutronix.de>
Date: Wed, 16 Dec 2026 11:13:24 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [ANNOUNCE] barebox v2026.12.0
To: Sascha Hauer <s.hauer@pengutronix.de>, barebox@lists.infradead.org
References: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021326_993838_D76756B1 
X-CRM114-Status: GOOD (  10.59  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 12/16/26 10:35 AM, Sascha Hauer wrote: > - When barebox
    runs as an EFI payload, it gets the new global.efi.bootargs > for bootm'd
    EFI applications. Not quite: global.efi.bootargs allows barebox to [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 96F85205A25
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
X-Stat-Signature: qjpzc4aud8utkugjzjfnodcoi4f6h4z3

Hi,

On 12/16/26 10:35 AM, Sascha Hauer wrote:
> - When barebox runs as an EFI payload, it gets the new global.efi.bootargs
>   for bootm'd EFI applications.
Not quite: global.efi.bootargs allows barebox to set the boot arguments
passed _to_ EFI applications. This was one of the last puzzle pieces
missing for proper UKI support.

> Device trees have been updated to Linux v7.4-rc1.
Should we have a policy in future to do -rc dts/ bumps on master, so we
collect any fixes that accumulated since the first import and after next
was merged into master?

Thanks for the release!
Ahmad

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



