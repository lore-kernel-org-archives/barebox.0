Delivery-date: Tue, 08 Dec 2026 13:23:47 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xauEV-007eiO-32
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 13:23:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5DE7B205BE0
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 13:23:47 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tIsDkfmQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=X2lmiRP1;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796732627;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=x24Vdbv/nibcCeUhfuefxivKm0ueEIO2P3uaRVlr7a0=;
	b=fg0TMJ2GucqW1o5BrncSUHKjH5nNgS9LQ3hJ9z3VY1YkKck6ljO1QQSR26olD2X+uo66K6
	OfhXG8TLqqXIDZ2oN6Mpz6QdCezj1TULWxd57sOu8XciZiSRxSgOxAgCSwFmTt8pV5SXrF
	lsw+ngYBDBMadopE4W/ffgxRxO7LOn3UWjP/orUplYf4ogf7PZ86f+i3YYWTz/2v7DhBL5
	8SUXDJ7i5nrXftgJIxDxjqbPlPqXDTp0F0vKN9rqowAXC3lv+yy8rrmNGSsi7PZxs+Eaj5
	dQluk64GL0APUVUoj3u9v+pihesl8gHb14xJnb/esEemPJc+Ac+Fvt6wSbvkTA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tIsDkfmQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=X2lmiRP1;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796732627; a=rsa-sha256;
	cv=pass;
	b=Kt8CicUkTomgdInOuG4KoC7YED3/1wJfr72X0t0QJxkokisQGp7sNLdOk51ACzX+WUky6C
	Kxe6N3qHQkRaig5LRVkkv9reQ0tb7KMrSc1637chsDYbDwYGKCankk323bXPhxeaeQ/N5t
	/2/PpD8qDoxrtrcjavZlPfA0NFE/rs3q4xUV2CxGYeplmQRWXBkGtgJ+mpGnFkxstSKkjY
	qH0yVgMt04PeCm8q3zt5HOPmNeACkBWJNzwpUzz9fyv9Fy6pKsmtcOt1zilod8K07A9k5X
	g4DVNxX/RwgsZdLxFP4FSZalsqMaH053m0Wl+YWOO7m15pk1bTikRLIMtLjQ+g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x24Vdbv/nibcCeUhfuefxivKm0ueEIO2P3uaRVlr7a0=; b=tIsDkfmQw5Mcej
	2Ou+XxK68OgosO1Lz0qpbXSCjAshwewq3G7/QMLOOxdDwNZ+aaXQQa7hzsm2y3yH4AImC1yKalnPe
	tPbn4sLGwPMTs8v3kOP39VAYl+CnXU0K7Yo80nVn/b2Brt00zU10N7zpxoUEcC/Wsl1y1jS3NG3B3
	/IHweFRfpgbPzRCcWKSpjyM96KCTzUk4OpHL5aWFBV2NiiXW/Q+WHD8Xe4OQQz/Uj3Q0Zum14T0Nm
	+GbQtgxhybCXoGvBVZEKmjA+6EfaJ6Bm8UH3+xPAlMd5TkSMNGg9GdMwzySup2a8AT04I/sQgoJjn
	OsMSvgWPKbRY3SrKU26g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatpX-00000008u9U-1CXr;
	Tue, 08 Dec 2026 11:57:59 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatpR-00000008u7y-0bZ6
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 11:57:57 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 79F4A205BE9;
	Tue, 08 Dec 2026 12:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x24Vdbv/nibcCeUhfuefxivKm0ueEIO2P3uaRVlr7a0=;
	b=X2lmiRP1nPZGiqZGuZqR6K6XCsUzO6M9KAW4QD/2kpKUDlIXHWsZUy6VP2nAjUemgoRodT
	WPl6YU5jdyhi5wco0IKXc3HjNC53sQIV0R4UEs5Hl+o5hydd58TwNH+wpif5OIIVR11bgh
	OekH1j2GhfMMDu7Rm8vfKISqPuAxOfNkDf7wBnJRljOA610YVZKEp78/JZrWDkst+86J7M
	n5iq7zeYmQsDduuMtr0I+zWjKUx8JsEeTpOVN70em2UsMcu1x5a3ou8H39ImwHtYKmyNBL
	MlAkcxAHVe4FTfyAxXFBCeC5MSDO916vcZKhGZopO6mxeeuuRgz8ocYzclkRaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x24Vdbv/nibcCeUhfuefxivKm0ueEIO2P3uaRVlr7a0=;
	b=DlwxLY7gfwgXQ60Uvg7u2KBmnQ93K1UXPi4j8CLpE6RfnGHSxeExphCyF/sLVIEVX1prOU
	zA3MAoiKimC0qqt9UtRzRZXhJGPKCzE5aBcGgrx1RxBgjMQCSBJmIgIi1O9qJOxRrvYdEg
	cmbsCM1l4cDVOZLiIwMnFvqSKbMZxZK/kjZScKoziPUYb2JAYqkMe5PWza5P8I3JxjwDfM
	4uV81b735yDM2QZS4bd2Jqh0izeH8g6/wEEx2McX9PRnHb4W+SShwwtiv36eJKqTehrTGs
	/6lYyLYZMXf9iSo/pxyZgMrUED3r47/xaK4JaZ2yvyicpPrNZlsUG+97FyaAOQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796731071; a=rsa-sha256;
	cv=none;
	b=LQq7EIUB7vSTkIi9Rrhnxb5dDCer5XjMi4FeUfrm5pjeLbKrvn7WPHgZjudsywHXoO2Pmm
	jZ/n9jsz1RbaJtmLGARy+GlA9tzWiXp/Iu7FhfSwTCVHrbciGRwqwhTjR/niJzOPz604cg
	Q8qK0/MpWnE+rDSB4jrV2M/+4Q5KUvNRvereTk4CRmQ9QqE2sPzncYSp+ymacQ/8LvhxK7
	D1JiojFk3ZyX3QzqC7FbhofP2afw8Ge7mbIxNOGThFs87P1bSBbp8bB/IqK0tXrxOx9j9H
	FtrJjMdIbD6jxY21yTk+uxnMr5fsD/KZ3XgrlodUG7Rged99qRNeTL76vv1tEg==
Message-ID: <9e04cecb-06b4-4e69-9125-eb6b31ba5d0d@pengutronix.de>
Date: Tue, 8 Dec 2026 12:57:51 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mci: set the default cdev name to mmcX
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: barebox@lists.infradead.org
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
 <20261208081444.2240770-2-m.felsch@pengutronix.de>
 <35cb4f55-2a2c-4092-bead-7eed7c7a60b3@pengutronix.de>
 <wdsvn33tkcgzdpawb4ew7s4ws6vzfwblp6y5o73zx6a6wvojgg@hw7iqqqqpecr>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <wdsvn33tkcgzdpawb4ew7s4ws6vzfwblp6y5o73zx6a6wvojgg@hw7iqqqqpecr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_035753_481966_C932063A 
X-CRM114-Status: GOOD (  21.48  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello, On 12/8/26 12:56 PM, Marco Felsch wrote: > Hi Ahmad,
    > > On 26-12-08 11:03, Ahmad Fatoum wrote: >> Hello Marco. >> >> On 12/8/26
    9:04 AM, Marco Felsch wrote: >>> All current MCI drivers are OF based e [...]
    
 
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: xxsksktww7y8aquaj1qn96hxma34jn14
X-Rspamd-Queue-Id: 5DE7B205BE0
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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

Hello,

On 12/8/26 12:56 PM, Marco Felsch wrote:
> Hi Ahmad,
> 
> On 26-12-08 11:03, Ahmad Fatoum wrote:
>> Hello Marco.
>>
>> On 12/8/26 9:04 AM, Marco Felsch wrote:
>>> All current MCI drivers are OF based except for the new sdhci-pci
>>> driver. Most OF-based systems have aliases for their mmc controllers, so
>>> mci_of_parse_node() sets the name to mmcX.
>>>
>>> Because the PCI driver has neither an OF alias nor an OF node, the
>>> default cdev name falls back to diskX. This naming scheme dates back to
>>> the early barebox codebase and is far from optimal.
>>>
>>> Rename it to mmcX instead, as the hardware is known to be an MMC
>>> controller. This aligns with Linux, which registers PCI-based MMC
>>> host controllers as mmcblkX.
>>>
>>> Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
>>
>> Sorry, I think changing the name is way too much breakage, even with a
>> migration node.
>>
>> I don't mind some new global numbering scheme that's more Linux-like,
>> e.g. starts partitions at 1, uses mmcblk instead of mmc and you can opt
>> into or out of it, but changing all disk (e.g. on Raspberry Pi) to mmc
>> is too much regressions for my taste.
> 
> We're talking about MCI disk naming :) USB and S/HDD should still be
> disk. However, I don't mind keeping the name albeit I still find it
> confusing not using 'mmc' as default name for the MMC subsystem.

Many platforms still have disk as name for mmc devices. Use of aliases
as on i.MX is not universal.

Cheers,
Ahmad

> 
> Regards,
>   Marco
> 
>>
>> Cheers,
>> Ahmad
>>
>>> ---
>>>  drivers/mci/mci-core.c | 4 ++--
>>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/mci/mci-core.c b/drivers/mci/mci-core.c
>>> index 2aebc4ff1e5a..c2789daf141e 100644
>>> --- a/drivers/mci/mci-core.c
>>> +++ b/drivers/mci/mci-core.c
>>> @@ -3148,8 +3148,8 @@ static int mci_card_probe(struct mci *mci)
>>>  	if (host->devname) {
>>>  		mci->cdevname = strdup(host->devname);
>>>  	} else {
>>> -		disknum = cdev_find_free_index("disk");
>>> -		mci->cdevname = basprintf("disk%d", disknum);
>>> +		disknum = cdev_find_free_index("mmc");
>>> +		mci->cdevname = basprintf("mmc%d", disknum);
>>>  	}
>>>  
>>>  	if (!sector_buf)
>>
>> -- 
>> Pengutronix e.K.                  |                             |
>> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
>> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
>> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>>

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



