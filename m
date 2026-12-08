Delivery-date: Tue, 08 Dec 2026 11:04:47 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xas3z-007cVL-0D
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 11:04:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 870C3205B67
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 11:04:46 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vPxFa+o7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="cDYIoGO/";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796724286;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=qXx6Qd2UPaU8teCqvIXvXR5gYK8R0JW7fRSuQ+g7bjE=;
	b=Q0Adbnkg7AUbasrp5LRBBCoNdelLUsySUbTmVYOV42+3cBMeP67zEEmZI8YU/r+vunY7o7
	CJPSCG+5QaL52agTXeYw49/iCCfibykXthijzNxmp05UEA3louXIUSUsrZRFq4VdlSlO17
	b22IFgnkaWmcpFdE9YCW5BLW52+TY4iDF7MPL2UPtObX/XS0F47ER7LzkiaLTThHM2rT+A
	CMayHOf4ZjHjoZsRlJ50TBQ94FVCeS/6U+7WAEbWpuAFqDktWYMGPNpk7Heecx1ZQPmBLH
	L+ZWmX/VtUkS45S/xN1/MnhRxbZMoPe2ylP3ra+XWZGMrUXllYGVxrqsoxX9jA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vPxFa+o7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="cDYIoGO/";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796724286; a=rsa-sha256;
	cv=pass;
	b=g35GfwGrcoFAgQcuSHlWhH7OP1qnxBl1iLlAY9s0T0SAoLUMIawOGiAXIqhXt4EqSxz4LS
	PNUrzBND3OKzPOKEe+KXHWdAmflktcsdyzAWLb3+mwODTbNjCNUQAFE9/xa5wLS0DQBQ+a
	qNlptfByFGwerowhxUB8s7tf/OBi9EKAVbf/tJ8qj4grbI36PADkErhDC89uVj9d9poGib
	+vtyeVUHlmXAya6Q8CEfuS609/N76Yix6gF55DI/l9CuSkX//G6LlB+HrYX03cS8RZG3sL
	Q8BjlnrLnB7vybR+/gYbi4UZ4ur1S3ri6h1Xywspo7RZSA4yp+3X00fVQB051A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qXx6Qd2UPaU8teCqvIXvXR5gYK8R0JW7fRSuQ+g7bjE=; b=vPxFa+o7eyaw//
	RDW5jV3rd3GmWymlDOtWDgj/3eZIaP4Ychi4U9cdb9GPOcfeiTBJl1sUvBKAWtiHaaHxaPEVGC3mg
	42JTfpKezxDemoi01Mv6kbNj564kIOMxp7PcvkSFcKRXiEUs6GDCSXs1Wnc9rzZC7x9HZh7J79h9M
	E8H4o98pQ7KdG9tPEIJtpAxXmsPWKr7XMdlugoE3m8QZf7B9aHO/cyBfW2bW/5Giass/26jt2F9xq
	QGSlLGhCRMepH2FFRrFeO0uTz1V1q1jyMu+XVyqI+BTpzFvHFnX7a34zpcHDGvkW7+g+hRQnFPLCK
	gaGnHju08432v7epb9gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas2z-00000008iIc-3rtO;
	Tue, 08 Dec 2026 10:03:45 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas2s-00000008iHr-36t1
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 10:03:41 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E69A2205BD6;
	Tue, 08 Dec 2026 11:03:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796724217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qXx6Qd2UPaU8teCqvIXvXR5gYK8R0JW7fRSuQ+g7bjE=;
	b=cDYIoGO/EU6xrDzOnTtpCbpru7if20zfNJBspB96RfaLgMFy3EKBsOUFpUbKr8pagHMrJE
	DXXze1WdenUkh5M2EPNr/BMLVnozooXyGVpVRCJZy/9NwXOneSOZ9JR9Zb1336U5r9hjnZ
	VP9GAVav/Kf1ffJj1oBraIgHFTeP/xZXXhhSjO6wXG4FGJDEcBm00ZzCGbc++o15RsDjId
	e56wGX6c+KzxhWzVJvvR7fNoFlr28mh+tB9SEGTZt79egkwiTdHSgFXEKml0CdRMEP8JGh
	xaIOT39cugDD10cFm09X5wEJa7qUFumsm1vQ75EfylHILXjicQHFjBXilUCPsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796724217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qXx6Qd2UPaU8teCqvIXvXR5gYK8R0JW7fRSuQ+g7bjE=;
	b=TcxJPh7LuSSqVl2BV/F+g65akwqPUDPal9S5nogXvpAFZmRXZRcXHeXma1njm6Aq+QPPa3
	4OKcI25bx5JJHSiE76Us3fW1L7rNXPkhzZ6sjHJ73MQh40e2YIjP0yF6A9lzmBX7HVstA5
	4qxBBZ2LFUgmpasJBJHZVaC37an2FBxsNfLFDpToxA7ghUfoeIBhipAOlg7GgS4Ju5oqUC
	mfGhtNN9Gv7hnTgzGFfnyGdINeVExQ9/FhurysX66jJj2s45UW2fLMfZAIA/Anf7pgk7Ju
	oiDYK7/cWNt33LD+fOt/mX1Xh14MpalZZeO6iDvMZV+QdtNbeHUChbiJM9YJbQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796724217; a=rsa-sha256;
	cv=none;
	b=YbDXVOz43aWMgMpkm+1Q61bD+fDLMWqbHkV4rHjNRm15Q4daxh7nAsbdJzfuUPn1BNsbDU
	L8aM1NZOa7ynqr6elXt9OtEaR6C7wfeg/kfopqf7srhtxoc55gLRRlSiG+mQnF2og5/sbQ
	SSBdi82tnYS8qfr8P4dGSky6fgigv6GgKJ9mdckgBd7kfI6U2sCQVeOel5KVKeMYeAUCVs
	yAjzk6C0l1wqXqB18iN5tf4VY8HKAbzpdpJpGaWtnDBw4k2Qw7R8YigM8/THY7M1hpz+pY
	19wS52NZxKWAOTyf4w0z5buP7TmQg4A3NWwN3ZbWzPDlF8eNTlY+L+Q79pVo+Q==
Message-ID: <35cb4f55-2a2c-4092-bead-7eed7c7a60b3@pengutronix.de>
Date: Tue, 8 Dec 2026 11:03:36 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mci: set the default cdev name to mmcX
To: Marco Felsch <m.felsch@pengutronix.de>, barebox@lists.infradead.org
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
 <20261208081444.2240770-2-m.felsch@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261208081444.2240770-2-m.felsch@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_020338_933220_0CCAA950 
X-CRM114-Status: GOOD (  21.18  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Marco. On 12/8/26 9:04 AM, Marco Felsch wrote: > All
    current MCI drivers are OF based except for the new sdhci-pci > driver. Most
    OF-based systems have aliases for their mmc controllers, so > mci_of_parse_no
    [...] 
 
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
X-Stat-Signature: wybm3wuf33rkdu8um3894mwz5tutzf58
X-Rspamd-Queue-Id: 870C3205B67
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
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

Hello Marco.

On 12/8/26 9:04 AM, Marco Felsch wrote:
> All current MCI drivers are OF based except for the new sdhci-pci
> driver. Most OF-based systems have aliases for their mmc controllers, so
> mci_of_parse_node() sets the name to mmcX.
> 
> Because the PCI driver has neither an OF alias nor an OF node, the
> default cdev name falls back to diskX. This naming scheme dates back to
> the early barebox codebase and is far from optimal.
> 
> Rename it to mmcX instead, as the hardware is known to be an MMC
> controller. This aligns with Linux, which registers PCI-based MMC
> host controllers as mmcblkX.
> 
> Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>

Sorry, I think changing the name is way too much breakage, even with a
migration node.

I don't mind some new global numbering scheme that's more Linux-like,
e.g. starts partitions at 1, uses mmcblk instead of mmc and you can opt
into or out of it, but changing all disk (e.g. on Raspberry Pi) to mmc
is too much regressions for my taste.

Cheers,
Ahmad

> ---
>  drivers/mci/mci-core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mci/mci-core.c b/drivers/mci/mci-core.c
> index 2aebc4ff1e5a..c2789daf141e 100644
> --- a/drivers/mci/mci-core.c
> +++ b/drivers/mci/mci-core.c
> @@ -3148,8 +3148,8 @@ static int mci_card_probe(struct mci *mci)
>  	if (host->devname) {
>  		mci->cdevname = strdup(host->devname);
>  	} else {
> -		disknum = cdev_find_free_index("disk");
> -		mci->cdevname = basprintf("disk%d", disknum);
> +		disknum = cdev_find_free_index("mmc");
> +		mci->cdevname = basprintf("mmc%d", disknum);
>  	}
>  
>  	if (!sector_buf)

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



