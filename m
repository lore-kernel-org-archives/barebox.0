Delivery-date: Tue, 01 Dec 2026 13:54:06 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYNN0-005DbI-2n
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 13:54:06 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3F268202851
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 13:54:02 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=cXqlL5Tc;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=dr8SY3s8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796129642;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ud8e5QxsmWBwUIkGlf84057JuamhgQ6viMlpYFBhHT0=;
	b=TOzeDAMJxfrKb75dNo3HIIV0pbuXX87r1DWlQSM8BLCKsrJJb0FtjD1ZRXZDNgwxl3D3/J
	GJEaT6x/kYU5I5MLx/z/fLv7BUFr4qmtyjvy/39SK5ru81RRWYsQLYyp9WyxJdZZxwGYLI
	gUsfAZt3ZW5cU9w7fK0bY3kj59kPB0jujtzZa8P9E45BERlGa18i2DbYqXQxSixwQejdcK
	sgQdGQRFt1e60MxDXqoUizn1I5A8YUzFH32rbjLeG2TslqmT0RKGp3MQs+P5BWv5mJS12s
	w7HOQKy841el3RXeRiOHOmqalA/I/jTB0syKOn9qK2Xk5HeGre06nnkGpy2LXQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=cXqlL5Tc;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=dr8SY3s8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796129642; a=rsa-sha256;
	cv=pass;
	b=ElnGF8pJPNKF3sJdnml5mluU70sEWtbe2RQYf3VCOrRPoe59X80gos+IDN7dlTJ/9x4UaQ
	wdyof//XO4iPtUjQQSdXPY6SGfCc7z4iREUP7fDDgurtMqvy+KiGrLdmWIAVwMAgUDB7lN
	o7ZKWr2ESC65gn34PCdJ2wNFInr74WfH24q0Xxyey6WWd9SqVcelC8FKLUM+HHKQS2rZZ3
	9OtK3Ji/He/m0fqx5FPvkCjoW03zhjD+e/BVv809UY4Lz3JB4fsRiN4F/iVyevTvjrvwiP
	EW5csM4A2/0AWN/xnvUBxT0JCoP9q9tgTaNjRaknNtNsThZtW9VbcNwZxARD7w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ud8e5QxsmWBwUIkGlf84057JuamhgQ6viMlpYFBhHT0=; b=cXqlL5TccYd26j
	s7UFaOj733X/JLbBSPPaznLFGJw5FjnIkzL1cRJ4inMSYcXsH4O40/6u9q9IwhoIm2KZCpkxzbT81
	PnttNvsQV8vtyXb3xcTzKcE7yR/zfF76+VpwS3yubL7A7HZmfvyomJ29MRAH9+kqu7tzzVzg5Rc4U
	+iqcGaBpliPGx2S/UNvQ1fCvOjicGWWCvQP6b0fd8bu7C446/h+caTeANMFc7/3G1Z4BtJiUfhGYA
	VI6EPlFPZse4chRByo9Vfq7mE7sD/XmKaIU+vU7fgaR8jsqpqqmzqAG8Vc4LWRHw4jraykSlHNXlR
	Fyg0V7tTg+5etizRy8KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNLr-00000007qCx-0g79;
	Tue, 01 Dec 2026 12:52:55 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNLm-00000007qAY-1ZqR
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 12:52:52 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 51B2C202037;
	Tue, 01 Dec 2026 13:52:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796129564;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ud8e5QxsmWBwUIkGlf84057JuamhgQ6viMlpYFBhHT0=;
	b=dr8SY3s8g6Mm/b6grFFaer6cmfjE9y5ijrRdLt8oXZ99CiI8SStx6pfwOpoTWm1pMvBtTK
	OfWOTXkhUl+IQCSqfqawOlGpN7UHBrfFnGvrIIZe+vc2ZwNRGuIZYjilNZM45ZVNIgeI7j
	6dLs1U1fAoDqbghKuWc2kxZja+bBUUbYA2PjMvBLW3uvbadLI7f3LSuENRBB11ju/UvUBl
	3FV/sMQP2JJiiLbPHN0rOD85CtG7M33oFFtVCFOLNVgYmdvLrhHYkLrGEaOZaEX1fqueGN
	uW6AryL2X/efj7uEKbHxo5aEKqI+A0Ay3GF2FClbCymxY+5PScmGnrRTkFMGIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796129564;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ud8e5QxsmWBwUIkGlf84057JuamhgQ6viMlpYFBhHT0=;
	b=BKTpIQHrHmjOLDWvz5MhyFZbMEpHXpQu/xA/w59OpPtzZ78ToxXXhIpVCQJF/7Pz6PxnZv
	zfXb2/ce6RMd0PzUTjYm8/RZQSbX9z7G3X/NBqt6WzHwgywS3/W8TbnSZifWRn5SihLiVi
	v94lmtxo/i+Zdz2DE9vjlW+6l4XF2juFOINlVxED6DF/nUsmLh7nO4SSSt70jlurcdVpI/
	3FYtlNePkSt4q9KVDxuyyzgq97I9z/TIEgW6gTDjLPCsOLy8hzWCLSFuXzCpMUVYCSbASD
	8Y3ajSulK+izky+Z0a2eGCO8i3E4TsmmctQetyd19qnRKy+s/k5ohe8X3L6uOA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796129564; a=rsa-sha256;
	cv=none;
	b=cNux3n3582ZB9LlUwe91T21x5dCk3aUMtoi5RxSfNMEcEivMwQ7gjz42NBseHKvI23uZxl
	qVrRTrxgI3whUXpWgyt8Kgm6RmM5XA41qafzN8CaPpOLIakMCm9+eW0fusygYCLKmMmYh/
	NT7WCX4ovPYosV9wog39YWa09eVNQtA9BlZds9zxD3mHgYOvkJqot6l0+SJwbqSdSoczbu
	Spms4xhWAJlKAItYI5yI0NbVvhcsKoBLp2LhSu8X5MyCeTHtqg7IA97rGF/mUX9Wc9ezs7
	c39vdT+Zsx4Dd5duSAqRhqoyCSxjJcbaNC56ljj7/OEohPxVjRXBqzWf946YmQ==
Message-ID: <346b7260-df0b-4644-a676-a02a99966b1e@pengutronix.de>
Date: Tue, 1 Dec 2026 13:52:44 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] arm: socfpga: mailbox_s10: add certificate
 validation
To: Michael Tretter <m.tretter@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, BAREBOX <barebox@lists.infradead.org>
References: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
 <20261201-socfpga-agilex5-verify-ssbl-v2-1-36f8f7d9a724@pengutronix.de>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261201-socfpga-agilex5-verify-ssbl-v2-1-36f8f7d9a724@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_045250_572809_99F2CD68 
X-CRM114-Status: GOOD (  27.57  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello, On 12/1/26 11:37 AM, Michael Tretter wrote: > The SDM
    firmware is able to verify a certificate in the proprietary > certificate
    format against the programmed root key. > > Add a wrapper function for t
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
X-Stat-Signature: 8zybrdgsudggngz766b77s13apadxgsr
X-Spamd-Result: default: False [-60.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DMARC_NA(0.00)[pengutronix.de];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 3F268202851

Hello,

On 12/1/26 11:37 AM, Michael Tretter wrote:
> The SDM firmware is able to verify a certificate in the proprietary
> certificate format against the programmed root key.
> 
> Add a wrapper function for the MBOX_VAB_SRC_CERT mailbox command to be
> able to verify a certificate more easily.
> 
> Note that the certificate has to be passed in a slighly different format
> than what is produced by the signing tools provided by Altera.
> 
> Signed-off-by: Michael Tretter <m.tretter@pengutronix.de>
> ---
> Changes in v2:
> - None
> ---
>  arch/arm/mach-socfpga/mailbox_s10.c | 53 +++++++++++++++++++++++++++++++++++++
>  include/mach/socfpga/mailbox_s10.h  |  2 ++
>  2 files changed, 55 insertions(+)
> 
> diff --git a/arch/arm/mach-socfpga/mailbox_s10.c b/arch/arm/mach-socfpga/mailbox_s10.c
> index 1cf92813b5a7..11804969c29f 100644
> --- a/arch/arm/mach-socfpga/mailbox_s10.c
> +++ b/arch/arm/mach-socfpga/mailbox_s10.c
> @@ -287,6 +287,59 @@ int socfpga_mailbox_s10_init(void)
>  	return 0;
>  }
>  
> +/*
> + * The SDM firmware apparently has an off-by-one error when verifying the
> + * certificate. The passed address must be one word before the actual start of
> + * the certificate, otherwise the firmware reports a 0x80 error with response
> + * set to 0x2. If the first word in the buffer isn't 0, the firmware reports a
> + * 0x3ff error code.
> + *
> + * Therefore, data has to start with a zero word and the actual certificate has
> + * to start with a 32 bit offset.
> + *
> + * The downstream U-Boot and TF-A allocate a temporary buffer, and copy the
> + * certificate with a start offset of -1 in the source buffer. The
> + * documentation in U-Boot and the TF-A seems to be wrong.
> + */
> +int mbox_vab_src_cert(void *data, size_t size)
> +{
> +	int ret;
> +	u32 *buf = (u32 *)data;
> +	u32 buf_len = size / sizeof(*buf);
> +	u32 resp_buf;
> +	u32 resp_buf_len = 1;
> +
> +	ret = mbox_send_cmd(MBOX_ID_BAREBOX,
> +			    MBOX_VAB_SRC_CERT,
> +			    MBOX_CMD_DIRECT,
> +			    buf_len, buf, 0,
> +			    &resp_buf_len, &resp_buf);
> +	switch (ret) {
> +	case MBOX_RESP_STATOK:
> +		ret = 0;
> +		break;

U-Boot additionally checks resp_buf and fails if it's non-NULL.

> +	case MBOX_RESP_NOT_ALLOWED_UNDER_SECURITY_SETTINGS:
> +		pr_warn("Authentication bypass\n");
> +		ret = 0;

This looks quite odd. Can we have a comment here explaining this?

Cheers,
Ahmad

> +		break;
> +	case MBOX_RESP_AUTH_FAIL:
> +		pr_err("Authentication failed\n");
> +		break;
> +	case MBOX_RESP_UNKNOWN:
> +		pr_err("Authentication not supported\n");
> +		break;
> +	case 0x80:
> +		pr_err("Authentication command specific error: 0x%x (0x%x)\n",
> +		       ret, resp_buf & 0x1ff);
> +		break;
> +	default:
> +		pr_err("VAB_SRC_CERT failed: 0x%x (0x%x)\n", ret, resp_buf);
> +		break;
> +	}
> +
> +	return ret;
> +}
> +
>  int socfpga_mailbox_s10_qspi_close(void)
>  {
>  	return mbox_send_cmd(MBOX_ID_BAREBOX, MBOX_QSPI_CLOSE, MBOX_CMD_DIRECT,
> diff --git a/include/mach/socfpga/mailbox_s10.h b/include/mach/socfpga/mailbox_s10.h
> index bc0fd97ff0fc..abe770b8128f 100644
> --- a/include/mach/socfpga/mailbox_s10.h
> +++ b/include/mach/socfpga/mailbox_s10.h
> @@ -186,6 +186,8 @@ enum ALT_SDM_MBOX_RESP_CODE {
>  
>  int socfpga_mailbox_s10_init(void);
>  
> +int mbox_vab_src_cert(void *data, size_t size);
> +
>  int socfpga_mailbox_s10_qspi_close(void);
>  int socfpga_mailbox_s10_qspi_open(unsigned long *master_ref_clk);
>  int socfpga_mailbox_s10_qspi_get_device_info(u32 *resp_buf, u32 resp_buf_len);
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



