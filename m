Delivery-date: Wed, 16 Dec 2026 10:17:33 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl8f-002VkZ-1o
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:17:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C63D8205A4C
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:17:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jKGpQGSP;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="F/EiYVIb";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412653;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=xJlcr/dsSPSMnM9nZimwGXgKdS4c7ZxqG8MQz19bTs0=;
	b=RIirgXZjiY90cGsWRtdiC+Na37nqPQkkGibbv+urj34fJDqYmmNWHL15xKWEzVP3m4loui
	2zstl3n4MmSmxY/qkRVndmo3A77NHSRGgoQQqwmVVwyk8KNaFbKyhR5N5JswFQYjMPqf1E
	YBzgTSvfnnz/PPNZLmEbl3BIjSE6bjsi51Oo5uTrtS4DYo4pF3DOv9bmI2F2RTiPBo26QE
	seAgYe4C2nrIA/4YR/p2dGjwO4iRVMlPcSmkBCNgx9LHVYMSf0E/Ig060ANbsT6j2Rgyiv
	WCJHl8W5JKRtGSp6G+wiKJmMghq2FLV7+l4BP+6axtvLKCofSzCmm1DAerCXEA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jKGpQGSP;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="F/EiYVIb";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797412653; a=rsa-sha256;
	cv=pass;
	b=eaEPxsw50EH6hyFUm9eftbymFSzeBHUa9W3yL0W/zClqGFXhPvDLzGwdHHqydqYoXeiTz8
	Ilz2gvXbi8K3TGRwMVhCslP/xJ1VowwfTRD7R3vBvLdJuAb26Goy4GYDDCAiCEo1A8qV1X
	XzumxG+lw3mWKdNbSdSIb0PFy5bsdk/5WEPqEaLrcReNJCIHWIE1X8GLZ5mfhnMb/2sY7J
	C3omujX5JTEWKEVSMC9f2VFzmC00Mf7Qe3ydrn3wF8J24TM/LqrgkBgwz2KbBYjUiZiJaT
	Og6NdJw17DFSCwsm8TAvcqgPK3Ls5TQADP8jBS1GWJs2cbRwaJEVMc6ZGlbfbA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xJlcr/dsSPSMnM9nZimwGXgKdS4c7ZxqG8MQz19bTs0=; b=jKGpQGSPmNW/cQ
	HkiNdTrNtcINJVaKbj7ebYrlJQq10Ff72PtU4L4QfydDydDH30i7JbhsfYwJqbSb/c8p84UUKygq0
	KkbBYHKlRCC38Vjwli3a8t8RP/Iun0pz7VKPhBXROMw0km9cPdMg5xhXN62+EXm3dU8iww792BFww
	PWQA0VKO1cnGyHoCvXeTAOcMi55zDpBCf27MIHNRDo8OXVy9057qY1NxgWwhyHFjKvpRIV3GkdUgQ
	XSfPGVi32q5hV20uKH/DPKgocL/CAZose+N6wn4tMK7Z5HSYSwBsOLetoPyZ7eeX68HNBMvqZkSZV
	Kf/mUbHE3+cxQQotSzow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl7k-0000000D6Jp-0rqd;
	Wed, 16 Dec 2026 09:16:36 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl7h-0000000D6JB-1CfQ
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:16:34 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8CF5D201F09;
	Wed, 16 Dec 2026 10:16:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412591;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xJlcr/dsSPSMnM9nZimwGXgKdS4c7ZxqG8MQz19bTs0=;
	b=F/EiYVIb+63/vc/BzgJGkjuFewhZXNj3z82PreXZZgWjmpcPqXYWMi1qzwNOx9TkBiXI64
	MKEr77YEP3yrgp0lPzKWxQdPmumAXAVvpj9xYnNEC6uH7EcMb3yD9cNcK1syIUTpHiGB2F
	TmfgOP7mLycIdfqaseJSnXRdX0OSs1VIjcdOl5EMHhkASQ88jiUqg2DENMPpArJvNmAtpJ
	byTEVchjs0KTh0WA9ZuavxpIkoF9UDD2E1Fjn+e+vVvxNCS6ZX8wpsPaN695+oXeu66EWy
	GArGhrKaAmdARMukbgmW6Y3M1GyeTeeInXx7I1tGxHsm6180h+KZoY4LiNwJiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412591;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xJlcr/dsSPSMnM9nZimwGXgKdS4c7ZxqG8MQz19bTs0=;
	b=RGF03Np+uOwExzcjqhhm3ZkgZQjx0cR6YzwRXty22Pg0y3r8mzV3GCuW1cF3ek+4KHvfHk
	UATIO0txtwcDJ4sRuOm0GWjKiyeVD0CE5LLkDTiXqYc3MVbU1D4HMKSEk7d7UKCzfV2g3n
	OTg0D8mD1r1pZG3UxYz0w1tkDg/4hAvPYfcmoY8NWW3X6xNOHlJUYuPUK6P88r/658x4IA
	iB2+Hr7W2S9N4aiRrai4ZOFvMAHLge+sjc6fHpVnf46v3OpH+ZyM1lsWM/ov5UMnisYbWl
	e+XmAEolO16i/fIQl+G9TOlg/W4eTx04WRpFHbInJxmzgGgpLNPqISk00XO6kw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412591; a=rsa-sha256;
	cv=none;
	b=Vf6CiI+IIO6rNKHQwc3/2LsOgRLTJVgAV42zh0E56BrL17a7ApTWIVtP+1oon03qUh5AUW
	1+4PCORw3eJWiKSwLz6OVVRWglqNyzojMqhjt7bUUiLD7A8zyOKhLERce81jaZHZwo5P8H
	Qw/nwz+65ez5x7PiTaZ9JnB9NRECECPteElhfsb65Y/iTa6UPXZQXAfPmGySwylz8QgJFe
	m6J/5QAR3rAW/rGRHOgWBsttW3HCmUJcKz4XHNu5y027boOV6Hfa+R1U45cLu5wo9YH/9K
	BvN1po1pmTc6VcUDfd8KWrYOdhBDYLfQW/EgdSvqg9ZtG0wjFmX8xXdZO2QSyQ==
Message-ID: <5b00a1b7-37c8-4cbe-81f9-0e333dfb94ae@pengutronix.de>
Date: Wed, 16 Dec 2026 10:16:31 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] tee: optee: restrict OP-TEE to ARM
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
 <20261216091318.3844392-2-eagle.alexander923@gmail.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261216091318.3844392-2-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011633_482068_3796CC38 
X-CRM114-Status: GOOD (  25.80  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 12/16/26 10:13 AM, Alexander Shiyan wrote: > CONFIG_OPTEE
    is a tristate that only depends on MMU, so randconfig can and > does enable
    it on x86_64. That is bogus: the driver talks to OP-TEE over > [...] 
 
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
X-Rspamd-Queue-Id: C63D8205A4C
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWO(0.00)[2];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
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
X-Stat-Signature: hgzk5fuk9znpj8pr8nxupykixk91guhy



On 12/16/26 10:13 AM, Alexander Shiyan wrote:
> CONFIG_OPTEE is a tristate that only depends on MMU, so randconfig can and
> does enable it on x86_64. That is bogus: the driver talks to OP-TEE over
> the SMC calling convention and the whole architecture is ARM-only. It
> silently selects ARM_SMCCC, which only exists on ARM, so the resulting
> build calls into stubs.
> 
> Worse, it breaks a valid x86_64 configuration. HAVE_OPTEE=y is now
> explicitly incompatible with EFI_PAYLOAD, as commit 567904d083a7 ("efi:
> payload: be explicit about incompatibility with CONFIG_HAVE_OPTEE")
> states, because the PBL expects OP-TEE to be located at the end of the
> initial memory. X86_EFI is a def_bool y that selects EFI_PAYLOAD, and
> select ignores the depends, so every x86_64 build with OPTEE enabled
> triggers:
> 
>   WARNING: unmet direct dependencies detected for EFI_PAYLOAD
>     Depends on [n]: (HAVE_EFI_PAYLOAD [=y] || COMPILE_TEST [=n]) && !HAVE_OPTEE [=y]
>     Selected by [y]:
>     - X86_EFI [=y]
> 
> and then fails to build, as EFI_PAYLOAD is enabled while the symbols it
> selects come from a configuration the EFI code can't be built in.
> 
> Add the missing architecture dependency, mirroring the
> depends on HAVE_ARM_SMCCC that the Linux driver has.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

> ---
>  drivers/tee/optee/Kconfig | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/optee/Kconfig b/drivers/tee/optee/Kconfig
> index 73e77d0559..92174a1a41 100644
> --- a/drivers/tee/optee/Kconfig
> +++ b/drivers/tee/optee/Kconfig
> @@ -5,9 +5,10 @@ if TEE
>  
>  config OPTEE
>  	tristate "OP-TEE communication"
> +	depends on ARM
> +	depends on MMU
>  	select HAVE_OPTEE
>  	select ARM_SMCCC
> -	depends on MMU
>  	help
>  	  This driver implements bidirectional communication with the OP-TEE
>  	  Trusted Execution Environment (TEE). OP-TEE is a Trusted OS designed

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



