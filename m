Delivery-date: Wed, 09 Dec 2026 16:24:22 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbJWo-000Cov-20
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 16:24:22 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 148DA205BC2
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 16:24:22 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hu17l+kb;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=fIIE8BQt;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796829862;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=pPsi4pMR461/Mtz8dBplB32kvYMlXxT5a2acEa6H5mg=;
	b=asVks+iTijLqiDTtxoytzFYWMd1RmwlJBpOKfDUAig22McEnA2NR9+VAmD6hnBK2PQc4fW
	3B/EvYcBpaLcxuZyCQ7JboN17o8PsoPqk1QQiV8NIR5xeON1ZXoHB+BQaxmhKylvF4Dunl
	yfB3lRnmVChgmNSP9+b6jbEp/BvzB1nLbWBfUEb/icYv4Y3fJ/xI7mobYZdm9wX23DR8Dg
	w+oAq4XeDMLPrdva5zTM9VMn36HMBg3Cbt6RXvcbPUL++Og8GAVa5RZIyiIeIlrtDqlUHy
	COJ3ro1f+bqZjEncJzrdct1FFqX4yOL3dwZjbjSDp9dIBOozHncWPEea5wa2TA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hu17l+kb;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=fIIE8BQt;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796829862; a=rsa-sha256;
	cv=pass;
	b=X+R6Y4FbriDRse+suRQlgrXBV/sNAYwlietjz3bD9Xx4EG9nrzksWU094YmbS04bI+fwoK
	+yIQfYxEhY3TAv2a0kQUM1OUHyJKKszmnzwbB66m3P8hCrv66Wht2E/LvzyM4iJV7Ff6dV
	fkwXzeC17XyaNX7xaJaPkkB8TyqSMOHSn9C24gH0VA2vedl24b25HqhHglu0Zqd8u5PVBP
	mELYwCZ5lyMOjnmWApdz3/OS+Hkkcckj9qlcfTBAtMr+z1gzZKZJBWWp0i8idaT2PDpzhS
	vxD8XGJ7E3JHSavaDqVJJ6ecc2/Gb1MCLT4LwAkLJEPJiNqUfth62zqA0C0PVQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pPsi4pMR461/Mtz8dBplB32kvYMlXxT5a2acEa6H5mg=; b=hu17l+kb27rQAU
	fGAnSKgPjVLfZ+orpo8/pE1rZ0nRRsk0pd7e1Cta36AZe5J8sSG1O1auXG1E4IJwTRYJv/rBR3yc6
	LJuh+S2hajaxxu0Ju1gSpP7pnfGsGts47uylMNYKQx/5wdmXMnGTRlfpge65fJQKYebNIafPJ+BX4
	R03kYHUtYd6aw/9SuAmsqt0+rA164XErkGp5FKrlXOZlfVPKXJnXGploJNLU1UIL6CKnTVy99RwkP
	8ZUwElIMixI/o2LoeXw/ZZEbfI9F2UFg4knKduBO9Wze6q5J9rJHRO6nkG2czeTZvcGV4U5TXrXaa
	WFSPjtx52+2gw08bINjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJVo-0000000CQGn-2WMp;
	Wed, 09 Dec 2026 15:23:20 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJVl-0000000CQFZ-3OMh
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 15:23:19 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9E2BE205B83;
	Wed, 09 Dec 2026 16:23:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796829794;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pPsi4pMR461/Mtz8dBplB32kvYMlXxT5a2acEa6H5mg=;
	b=fIIE8BQtYh/IaovO7b0/1yuSYgbY2vuFl/qtE2X+0R4NXX7Kd0siYykrXZtax8Dtt0cdV0
	HMujODJHgeaox+jBYUZKBR9fqB9+NIN9fFyJMXMjq1TFWm63uBLxFxfogWIYLYHLsbwKuu
	KfbrKn/PrjSGtaP++kx1HVGn1aO3nT7gngim2ZvUE99M5uSMYlz3HtYWJ1jArySktNyDds
	DkXgolYXuNc92S+zBKwtsNtjIyb/SVYhQ6ZCCoihZEKda72NB7L67UEG0rNFkSv3eTQHXA
	7pVbJePoTyoYDdC+Zgd4E616dUsQNoU5VVJJmf4LnPGCM6RRuxvahmxXy4TGYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796829794;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pPsi4pMR461/Mtz8dBplB32kvYMlXxT5a2acEa6H5mg=;
	b=S9Q4wiDD4tnWFSNiiNXRaCy0I+6ZvH6IhAvPjFC/w20ebm/pRgdZTLC0DTIpvsvcGDSGkU
	qJXQbZ5GauLuR+3urVtLmsZl7kt8S/jVPE8CWrOBnQWx6Dcb5Z0X12X3miTsBumMdamimX
	zcfZdO9SkUoyKQUydP19kurVJdaJLC8m2QBtT5qqF8lOqT9kIhEN6esnCMs/LBZYFiF/Wa
	v1k6BLnPZSG95q+PPkuGBF8QmrJ/02dby5clLjfM6CyBR/Q9B1D/szj5vy8aYSuIi5znj5
	0fxJPgHiB28YWQdafyZsah9Tive/aks6HZUqfiwPY7z6rdPFspO0rQoN1lmuFw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796829794; a=rsa-sha256;
	cv=none;
	b=eZiqCnFKt9r8iS8UkgSV/Kr8hPUhzxr5J15GwS5GsRfC6Za7psG3oABsIi7zbTT6hVBv3D
	EKYLbirqL4efOzuiSejYiKL5sOmJol1ryrzlUY4FTxQ5ZMbYNIXmhHNNuBcUWleHCoN+VU
	6SJUL+EtM7ABzYsrqPrN1pL+hWBCu5TIRXU1JqGPDsIt5U/acqea9jfP9kDZgYBgMVL377
	/YcZVWB7T7XTW37+RAn6jp8mb/uiGjWJ9VqT7lz0MMnDrRHMk5Kyy/VoRsfwxEYcx7cjOg
	jCFAeq73Yro1KU5sVr9ObkIP8r1diQUYvC5QNwKZN/m6bYPbjZhBLkvmFjzrhw==
Message-ID: <6dda96e7-f645-446c-9c80-0bd19891ddde@pengutronix.de>
Date: Wed, 9 Dec 2026 16:23:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86: efi: place the default environment into .data
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261209151414.2888359-1-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261209151414.2888359-1-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072317_999092_7799320E 
X-CRM114-Status: GOOD (  22.29  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/9/26 4:14 PM, Alexander Shiyan wrote:
    > The default environment is emitted into sections named .bbenv.rodata.*
   > by scripts/Makefile.env. The x86 EFI linker scripts do not mention that
   > pattern [...] 
 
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
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Queue-Id: 148DA205BC2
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
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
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
X-Stat-Signature: ottoakqbe7y3huion8spnhygsdcgae4b

Hello Alexander,

On 12/9/26 4:14 PM, Alexander Shiyan wrote:
> The default environment is emitted into sections named .bbenv.rodata.*
> by scripts/Makefile.env.  The x86 EFI linker scripts do not mention that
> pattern, so the sections are not attached to any output section and the
> linker places them as orphans after the end of .data, i.e. after
> __bss_stop and the _end symbol.

Could I nerd-snipe you to rename these sections, so the parent section
comes first? eg.

.bbenv.rodata		-> .rodata.bbenv.
.public_keys.rodata.	-> .rodata.public_keys.

and so on. That would be the cleaner way to address this.

A goal of mine was also to make orphan placement an error and place
everything explicitly. That would be grand. Especially for LLVM support,
where we will want to have the section placement tied down, so it
doesn't differ between ld and lld.

Thanks,
Ahmad

> 
> That makes the default environment invisible to the image bounds known to
> barebox: everything after _end is considered free memory and is handed
> out by the memory allocator, while the environment content still sits
> there.  On a 64-bit EFI build the sections were placed at 0xc2540 while
> __bss_stop was at 0x9e700.
> 
> All other architectures that build these sections list the pattern in
> their .rodata output section, e.g. arch/openrisc/cpu/barebox.lds.S.  Do
> the same for x86 and put the pattern next to *(.rodata*) so that the
> environment ends up inside __start_rodata..__end_rodata as intended.
> 
> 32-bit support does not compile in this tree, as noted in arch/x86/Kconfig,
> but the ia32 linker script has the very same problem, so fix both.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> ---
>  arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
>  arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> index e9b820de00..a5765ee776 100644
> --- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
> +++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> @@ -38,6 +38,7 @@ SECTIONS
>  	.data : {
>  		__start_rodata = .;
>  		*(.rodata*)
> +		*(.bbenv.rodata.*)
>  		RO_DATA_SECTION
>  		__end_rodata = .;
>  		*(.data)
> diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> index 3b50715c85..3357ac3283 100644
> --- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> +++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> @@ -41,6 +41,7 @@ SECTIONS
>  	.data : {
>  		__start_rodata = .;
>  		*(.rodata*)
> +		*(.bbenv.rodata.*)
>  		RO_DATA_SECTION
>  		__end_rodata = .;
>  		*(.got.plt)
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



