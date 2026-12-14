Delivery-date: Mon, 14 Dec 2026 13:30:33 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd5CL-001t6Q-1q
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 13:30:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0CD14201F7C
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 13:30:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=J0Ete53w;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=WxRoVaip;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797251433;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=UjstiE1wHrE4RMWZ0R+Qyfos6b61VTM9vWi8dK2B1Tc=;
	b=J994jChSY7Q0kYhMv/goanhWGpScr+SjzVgZuEStyYc3wRJ864TTJ5k4rZuHD0mYQ74oTZ
	xMgvK4uMwjxAuzxvH0Yes2DD17TCTQDM31ywmZ9D36IMJWAlGU0lJyYZf2UavSODbLnqdf
	mQwVlUtGouC0nUwmpae+5YE2STAqjKlGhwb1DTDFwLavcwKTW7woq8vhb5M50wvGVN+GPs
	iP9qLr9JocabCuJEDlwDtOsgYpmLlpmnK5ruX/ON2UfBgXffOdkY90YWRELRzo8nVjW28M
	4PSMMeWlqjqQupl1ugwzh2UHqxLqRlmXDjK6O5/cLJCoJRQOKPR1ezbhzRANSQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=J0Ete53w;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=WxRoVaip;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797251433; a=rsa-sha256;
	cv=pass;
	b=CuAcRBWWY9/b9p8MQ210LVkzvn/edVPG2NnmoJyNP9uRDludQh4kIhDg3LmELvlweClBDH
	18nPJhkjsoFkvhuxtnz3tPa2MJdKgj6I9IcC3U09/qpToZBMjChAABQdbc0MqSQ5nUGOYD
	OrznteVxof4fPg3SyFzNjY60POmStNYMeTRKhJd90GiyS3DYbY/8MNSSTTedkxCrWF0zO5
	iQx1+IPYbAq9h4fSdRMbF/8YPgV2BYEZExBtSd+sYRqAwriCtru1WvMiarxAn0r0kn4uoV
	0GzbhzpVkc6BUfbzA0XQ6cS1Dn4noq66G7Sjki7y+xNJYd5OD83seAoXmaQ8BQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UjstiE1wHrE4RMWZ0R+Qyfos6b61VTM9vWi8dK2B1Tc=; b=J0Ete53wJFGDaS
	Xra4abN0sB3rIfoBFGJf7DsJGBgm6WewEWVZ+XEl2n3JlimhJg8D085oveGOveeNamU2ClRuSmTFa
	xp3TWKdJeuM+FZF7T9B9Tf9KRDvPhG9uZ/3CedvTEYZlfXeN17vs+sz4R9fFHLnsmZxmAYnK+zAUO
	mSMPQIKctl8r/sqMl9F9Wse3hLTDt5+LZ3s5FQhc18iA8A9Kdm6vA67tx6IKsszDKU4G1lW3mmGg2
	jWt+WoMBph+5kea0Va9KggkNhg8bLlkYcAGjzcRGRqRPM+y2dSVuCUlZlnxMxv2xOEYPXRdx41HJB
	/Dmc8D5zXHmNYr9pu4/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5B8-00000007TeG-26oM;
	Mon, 14 Dec 2026 12:29:18 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5B4-00000007Tda-3c0C
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 12:29:17 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 70B3E200A6A;
	Mon, 14 Dec 2026 13:29:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797251351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UjstiE1wHrE4RMWZ0R+Qyfos6b61VTM9vWi8dK2B1Tc=;
	b=WxRoVaip2mL9EEqI8VtrEgFD+zNkfGGLPQ3TXAqlpVoKOyQtyucHY+C0lA/Yt0Wyxzj7zF
	juEIH1jEDbloTO7b5/KwPxUHlLElB1bIU5K6PxpDNYCssWjzoS0ZdRRZ7oPauJ/hiIlXig
	7pLzeR0H/m0xwR8RGkOAOI9f5UR2Cpiaxvmyq4X1/aaD9BBz40uhWP7F5o6w2z+Rtfg1IZ
	nl7pC97a8iIW4mz2UDXH3iXNAB/XVzwobjGGAjf/MlofypeQtcGsWX9tTy8PBXD+3O6ION
	sdoEYHLORh1+jyHzjycMLCPqYfgHng6IErttt2d4olul4DcWPriSlZdJ3oWeag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797251351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UjstiE1wHrE4RMWZ0R+Qyfos6b61VTM9vWi8dK2B1Tc=;
	b=f4T6IrWaarbQERDm0rmcCAxN/GSWy91koLtFqi4AexGcBu+lMGLfhGWGCAuoye7A58KJRo
	5PLPBBgm/WKBV7pEGQM4rz9mHcS1o25NK0LMn7V/ZvMKGUPig3MXRSbRjf8dCIjEQ2yeEv
	5EgBEgVt9+ye1coTuYprWDsrW+zKr1yox9kXeMPFG7BsmgIM54fm90o5+BrX3jLYRDGlSU
	W++ec5CoEpz37PQfG7rSnc0ajamb96cmgkfXd1lBAr0wHjY0dbqQqJsDO0KwG9any9pyKO
	FqUUxInh4XCu9RMbKXp89moDky81RgAvMCxtllbzGCsrR57flPEYUaM3zZP64g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797251351; a=rsa-sha256;
	cv=none;
	b=UBou7SqOv3LymrT3U9AGBbwMyqgNG91rMK8tRbGxHIj2biLJIsP0rthIvhEYU1bgtQzc0z
	Tc/FwIfj1+g9VVAMLd6OC1ppq0BqR704/S3hyt6iuZ5DPCNZ7t30WZzkhaEviohUHz4/9M
	gUQakrSGkYwwShyTqwTMKiHgOyt34YbquvZNNjqnwMHfK23aI8KtKaLDld6ChRLnw9n4J1
	94wQUlG7TWQrZS7PuWBiDP1uk6Ec5Lj9+RqfK8GUnJrcS1R1pTkIiZhsN+9Fq8b3AUogGr
	n1qWOS/+Uzh3da8oCDxTclslEUvtiifKe1AZg5tQ3/hEIRX6xpWovTEp9hHNOQ==
Message-ID: <6b8ce2ca-434b-41ce-a31c-43b99f23d9cf@pengutronix.de>
Date: Mon, 14 Dec 2026 13:29:11 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 01/14] mfd: hgs-efi: do not claim the name of the EFI
 loader's device
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>,
 barebox@lists.infradead.org
Cc: Marco Felsch <m.felsch@pengutronix.de>
References: <20261004011958.3255011-1-johannes.schneider@leica-geosystems.com>
 <20261004011958.3255011-2-johannes.schneider@leica-geosystems.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261004011958.3255011-2-johannes.schneider@leica-geosystems.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_042915_057401_2738FA47 
X-CRM114-Status: GOOD (  19.99  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Johannes, On 10/4/26 3:19 AM, Johannes Schneider wrote:
    > The coprocessor device registers as "efi", the name the EFI loader gives
    > its own device. With CONFIG_EFI_LOADER on a GS05, whichever registers >
    secon [...] 
 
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
X-Rspamd-Queue-Id: 0CD14201F7C
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	DMARC_NA(0.00)[pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ntoj9xbbiac43q4qt5bi8fgxzshsn6xo

Hello Johannes,

On 10/4/26 3:19 AM, Johannes Schneider wrote:
> The coprocessor device registers as "efi", the name the EFI loader gives
> its own device. With CONFIG_EFI_LOADER on a GS05, whichever registers
> second fails, and the EFI loader then panics during late init:
> 
>   register_device: already registered efi
>   initcall efi_init_params+0x0/0x7c failed: Invalid argument
>   PANIC: unable to handle paging request at address 0xffffffffffffffe0
> 
> Name the device "hgs-efi", after its driver, and look it up by that
> name in the GS05 board code and in hgs_notify_pp4() to sidestep this
> naming conflict.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>

I went ahead and cherry-picked this patch here:
https://github.com/barebox/barebox/pull/132

> ---
>  arch/arm/boards/hgs-gs05/board.c | 2 +-
>  common/boards/hgs/common.c       | 2 +-
>  drivers/mfd/hgs-efi.c            | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm/boards/hgs-gs05/board.c b/arch/arm/boards/hgs-gs05/board.c
> index 40dbecae08..f24a764e6c 100644
> --- a/arch/arm/boards/hgs-gs05/board.c
> +++ b/arch/arm/boards/hgs-gs05/board.c
> @@ -123,7 +123,7 @@ hgs_gs05_set_efi_poll_intervall(struct device *efid, u64 new_polling_interval)
>  static struct hgs_machine *hgs_gs05_get_board(struct device *dev)
>  {
>  	u8 buf[HGS_GS05_SERIAL_NUMBER_CHARS] = { };
> -	struct device *efi_dev = get_device_by_name("efi");
> +	struct device *efi_dev = get_device_by_name("hgs-efi");
>  	struct hgs_efi *efi = dev_get_priv(efi_dev->parent);
>  	struct hgs_sep_cmd cmd = {
>  		.type = HGS_SEP_MSG_TYPE_COMMAND,
> diff --git a/common/boards/hgs/common.c b/common/boards/hgs/common.c
> index c4a31a2797..0f95bf7bd7 100644
> --- a/common/boards/hgs/common.c
> +++ b/common/boards/hgs/common.c
> @@ -582,7 +582,7 @@ static int hgs_notify_pp4(void)
>  	struct device *efi;
>  	int ret;
>  
> -	efi = get_device_by_name("efi");
> +	efi = get_device_by_name("hgs-efi");
>  	ret = dev_set_param(efi, "cpu_rdy", "1");
>  	if (ret)
>  		return ret;
> diff --git a/drivers/mfd/hgs-efi.c b/drivers/mfd/hgs-efi.c
> index 51c0b7ffc9..eb7c267753 100644
> --- a/drivers/mfd/hgs-efi.c
> +++ b/drivers/mfd/hgs-efi.c
> @@ -414,7 +414,7 @@ static int hgs_efi_register_dev(struct hgs_efi *efi)
>  	int ret;
>  
>  	dev->parent = efi->serdev->dev;
> -	dev_set_name(dev, "efi");
> +	dev_set_name(dev, "hgs-efi");
>  	dev->id = DEVICE_ID_SINGLE;
>  
>  	ret = register_device(dev);

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



