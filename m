Delivery-date: Wed, 16 Dec 2026 11:12:08 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlzU-002We8-2g
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:12:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1759D20013F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:12:08 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=DsWUwbAK;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Rp0OA06m;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415928;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=R5+vOlOO2ainh2aNHBJPX3thWYUc5R9rCiMhzOSWoXg=;
	b=CeyQ1zCKEfv3zRvxVa1rWM05H0s11IKvSrR+QiM5KLtTR31+cltA/MYSTjSyIz9l0hZEXy
	lyv+cFMuh6heWNPIMowiG1qr3cp+AQJTuf6jTvA1cV2HGS38kAiRAnULNJNzTq+kzq0qqS
	QNokhXpHmsvOTxuDzjbJYDGcfnfuqn09XZaorYWifUjR7lugmmylg+/BOyQci3oilNpIkq
	IQ+JQS646xKrovZjRYNugTz80Pa79bmM6wrDtUN+KmixVgT9q10twuXK4dnLrsZ5Ix9nBj
	Dk3x7ezOTvzPb46s7i4HIobCAPLoE2U70GL9kb9XDJsysYggDoHXiXOtANbDJg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=DsWUwbAK;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Rp0OA06m;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797415928; a=rsa-sha256;
	cv=pass;
	b=WdKOAc1qetbNJh1yxOz43BnPUCfzTxf/695DXrr3f7nFeAHAIPJlkBvJWSEGWxSj9WxfKO
	kT4djqXMT0tKNVJJQsUMOM9u04+Z+2KKdxENZLgxbr0N4RywqybGaLMkXOjPK4Ohnxx+B+
	qlMz2GV3AYWaO3ARs5+8tLPfqhs7hbrtUS4KidRgrZjufQo+PNzWhbS6qrtQJyiB0VCDTe
	idvgiBHv/KRh77pkM9v/YJlWxJejddeZsfpnLZXsxTWyNCpyjv2vDPpOGEnUw+yHQasfwZ
	qQRfmsTVUpo8xvRGBuAk/u1l39UHj+UlJqYkziuS6OtcH5WURtA4vd1FUPxBGA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R5+vOlOO2ainh2aNHBJPX3thWYUc5R9rCiMhzOSWoXg=; b=DsWUwbAKSRlQa4
	f3Y7Lly9VYZ87cC5Rw4Y1UI7ORkqoZ8GXtlIO0+3m9Dyq31+aDjZMtCpRUOeyloclJux6eRbDcNKe
	B4jNDwcAe7t0wJH6ftmCp7jxfVUEH4V6/dZsRkEq98p86SoJZzA+DLJ+ZB16cYlYk9MfR+kTV7cMn
	Ul3gzroivao4Xr1RhlZdMYARvI0MLJVRO6YIY1LpAG05UmJsRkVjQxNTcNU01si2B/psSuKY4qaFE
	zfp3wPZ+g52I1a7HCJ/q+uY3jLk2hUtmLpiN238Zb3JCHQOanbtkwEU9LjiAqpGx8/rQPnpUkACeX
	fJV2FYZ1cFcT68xBemDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl7T-0000000D6Ha-3x14;
	Wed, 16 Dec 2026 09:16:19 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl7Q-0000000D6HC-266I
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:16:18 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 879E1202968;
	Wed, 16 Dec 2026 10:16:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412574;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R5+vOlOO2ainh2aNHBJPX3thWYUc5R9rCiMhzOSWoXg=;
	b=Rp0OA06m/AATTUmdFkkCZ/RW8NNf6UekOg1PrntSAB/v6t51VLhk1KD2B7karJXBhofrMC
	2BkFIS1+w/aV6fm7XBsopcp9qhyQ9u9Rj1HjdJIF0c10bR+b3yPgLniu6mZf6tQH8f81sB
	wtVZ/PBERBmHLkqUBuQja7Xkd2RFRIZKolgvFCKkLCOUrhx4kPvu/bOKMRQHQNftHFdRvl
	HeDrbRmyLyXRwWnIJMLsQvwLp7pIoYIYwsQfzjJzR3lCQts3X1namXy6WX9dGklYn500U+
	X26M5721IL/ziBhtSwcisx98kamkeVqNXKnko2yF6gLZF5gtmMp3JKQBjhNAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412574;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R5+vOlOO2ainh2aNHBJPX3thWYUc5R9rCiMhzOSWoXg=;
	b=Aiaf2B/GIpuQHvFMavMC8b10iraAgdU4sJyhia9zKFWXAI+8kXt1Gzid6x1NQktUf9xds+
	74fK9O8xhKkwPFaxKIK8AfQsk1GKl4rj2dY3YlvsG6ZuhvSG+tIM16EQ2KF3d3u/bkoxRs
	fWspaZ9+OwsL6qlJzN7ZQULk9XilQFOurn14V4iyhV5tTIrqGLo29rv2GlApSmz2vR523F
	swmyUA3mOxlfQVQZAb/iH/1ZfB8eFhyDw7UP9RgqjTusux/OQQ+FicDGhSf2+cxooLpxhf
	ER0BdXyqJvaCxN7q5lc3VAMAsCaIQydcwUutreiZN2NCARSgn+ahc12hl2w/GQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412574; a=rsa-sha256;
	cv=none;
	b=WkSB0z6HcIBplFqO48+r9Vle8HEg5muxY2wHvIU7xFwN52nhF0VkM+XxaFKVvHj/o/BAKN
	C+8mongVdNpjHLJo23arp5bfn7k29HDpG3utrpoglRIKmf3ZIr2EOLhXJtYLdu2pD6KwRK
	AfbPLt7Wk5bxRfw8PE7dyxbhIqn0875+FBPqfWN58GThJ4uvzvqIorEEjqT/a7A1RzJeoy
	Xc3u7auSGNvmdSMg5MhGtPHZhMX7N4YyC1JcTr555mshTTAYKEqSAOTCqT5N9U75QRMGwm
	pTHdyowOw8XIcPGFyyu4bTifByDYvygIdaVNcPzQ2kc07bVZmjG20yXFToLQOg==
Message-ID: <eda501b8-83ad-4205-94d6-df5c63c9426a@pengutronix.de>
Date: Wed, 16 Dec 2026 10:16:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] tee: optee: sort Kconfig and Makefile entries
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
 <20261216091318.3844392-3-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261216091318.3844392-3-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011616_740673_5C52C9C8 
X-CRM114-Status: GOOD (  19.99  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/16/26 10:13 AM, Alexander Shiyan wrote:
    > OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the
   > symbols are otherwise alphabetical. Move it to the right place and sort
   > the M [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 1759D20013F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: zr41gzbm3n4xugeje8g6ygwbpucybq3h

Hello Alexander,

On 12/16/26 10:13 AM, Alexander Shiyan wrote:
> OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the
> symbols are otherwise alphabetical. Move it to the right place and sort
> the Makefile entries as well.
> 
> No functional change.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

Is this worth the downside of making git blame less convenient?

Cheers,
Ahmad

> ---
>  drivers/tee/optee/Kconfig  | 18 +++++++++---------
>  drivers/tee/optee/Makefile |  2 +-
>  2 files changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/tee/optee/Kconfig b/drivers/tee/optee/Kconfig
> index 92174a1a41..0b1078e735 100644
> --- a/drivers/tee/optee/Kconfig
> +++ b/drivers/tee/optee/Kconfig
> @@ -23,15 +23,6 @@ config OPTEE
>  
>  	  If unsure, say n here.
>  
> -config OPTEE_DEVFS
> -	bool "Provide /dev/tee0 interface"
> -	depends on OPTEE && FS_DEVFS && EXPERIMENTAL
> -	help
> -	  Userspace accesses OP-TEE via ioctls and mmaps of the /dev/tee0
> -	  device. This are no current in-tree users of this interface,
> -	  but it's useful for compiling libteeclient + optee_tests for
> -	  use inside barebox to verify proper operation of CONFIG_OPTEE.
> -
>  config OPTEE_AVB_PERSISTENT_VALUES
>  	bool "Android Verified Boot (AVB) persistent values support"
>  	depends on OPTEE
> @@ -41,6 +32,15 @@ config OPTEE_AVB_PERSISTENT_VALUES
>  	  pairs. AVB itself is not implemented in barebox, but enabling this option
>  	  allows barebox to use the AVB persistent value store.
>  
> +config OPTEE_DEVFS
> +	bool "Provide /dev/tee0 interface"
> +	depends on OPTEE && FS_DEVFS && EXPERIMENTAL
> +	help
> +	  Userspace accesses OP-TEE via ioctls and mmaps of the /dev/tee0
> +	  device. This are no current in-tree users of this interface,
> +	  but it's useful for compiling libteeclient + optee_tests for
> +	  use inside barebox to verify proper operation of CONFIG_OPTEE.
> +
>  config OPTEE_RKSECURE
>  	bool "Rockchip Secure Boot PTA support"
>  	depends on OPTEE
> diff --git a/drivers/tee/optee/Makefile b/drivers/tee/optee/Makefile
> index e89edc876d..a5ae55e67d 100644
> --- a/drivers/tee/optee/Makefile
> +++ b/drivers/tee/optee/Makefile
> @@ -1,5 +1,4 @@
>  # SPDX-License-Identifier: GPL-2.0
> -obj-$(CONFIG_OF_FIXUP_OPTEE) += of_fixup.o
>  obj-$(CONFIG_OPTEE) += optee.o
>  optee-objs += core.o
>  optee-objs += call.o
> @@ -7,5 +6,6 @@ optee-objs += rpc.o
>  optee-objs += device.o
>  optee-objs += smc_abi.o
>  obj-$(CONFIG_MCI_MMC_RPMB) += rpmb.o
> +obj-$(CONFIG_OF_FIXUP_OPTEE) += of_fixup.o
>  obj-$(CONFIG_OPTEE_AVB_PERSISTENT_VALUES) += avb.o
>  obj-$(CONFIG_OPTEE_RKSECURE) += rksecure.o

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



