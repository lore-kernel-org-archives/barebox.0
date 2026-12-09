Delivery-date: Wed, 09 Dec 2026 18:01:33 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbL2r-000E98-0h
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 18:01:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AD228205C5B
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 18:01:28 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GL4Llg4z;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=WgvkDMh+;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796835689;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=zcZh95KmtxA82yZ+Bte4bDF6Fj6FXjL0u+mVpFlK3Jw=;
	b=Jvk5SfLDffT6V2K6PFSnYWDQdiOnMyh6tA5+J07zxI9iFWMG1n6oljzf6Mp2SU68kVVfHp
	6Hn8JmxXXc0t282Es4ImwM6Ir/mUh8kcliiZVlMCmEgT6CxRqeTp5YgaqGmzn1O6djSBjK
	os912gjXelXz6bc2iTBrhHhD1mHmIMHe77QgSdvdxPrGBC7kbjnJ4PQIh6CXVzC2FoCvtu
	ardaNCap0OFJUPw82Xo2bfQj34146R3ObzjVOfKL8Haj2hTPLAcqlAS2LzzrnFUuGxeJy1
	DpZAssHhgGy4fjRcBDYDI164NDC6N426kIlZPmkWDMPQO4uj+llnxNnAoH10tQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GL4Llg4z;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=WgvkDMh+;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796835689; a=rsa-sha256;
	cv=pass;
	b=W800np8WoSTm2odN1jpZkCHxzO1QYtMbq27MPoFXZR4bCfRXIEvSAaOCwvUxC0k4qLHa53
	BxdveiujmiN0zYwivzhYFkgiMuRCssJIqXBfEhx0aP3Ih7Oh0TJf1U/vIUSzK9YY+lg/JA
	pinv9hpnkV6GFglcQBltRWPmIU9Y0z9+JLE26YzZke9qlk4gaWi7UYM4QINObRSLD9lCCP
	mdSU/0EFkiih5pEQbWMtEr6DXbxKbXsiDmmzSI9xhw0pIv0aGqwKeRqSCLh/MuqwcDOTuQ
	RcFkVrPbOHD9pu0i1j6yz2T2wDqVPNItfUJAIA89gJHKn4ln4/gAqoIggQW6ag==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zcZh95KmtxA82yZ+Bte4bDF6Fj6FXjL0u+mVpFlK3Jw=; b=GL4Llg4z9BBWK/
	pgTae39/9cs1/LLkNyLhZ9aEx+trFMhd9LiUDkeh4aLopzu8fZhCth33ivMpLTGZZo7S83eYDuaPF
	9U8Zp8jAC2Ti/CMXwC3k2z8z5R7WzjomJG230VRVWAnXhHsa18DPYooTzMeUhE3Sj4+cG/IeALoUt
	SMhXn9tSW+BMStyZV0QNUQU5XtWpojnBWZVVXxXw+nvjJzWpb8193gvCSVAmva5Bp3fb5NT0s4IqA
	pfWXf7Qw/5XURH1RudA6RGaOyNKEeYq4GuMaajTe12dxJ3cKl/uBo9XM2DinPH86GmONHetWgOqa8
	VMUODGuM2svoZJ65P01Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1c-0000000CmRV-16GL;
	Wed, 09 Dec 2026 17:00:16 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1Y-0000000CmNx-3YrV
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 17:00:14 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AF61B201892;
	Wed, 09 Dec 2026 18:00:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796835606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zcZh95KmtxA82yZ+Bte4bDF6Fj6FXjL0u+mVpFlK3Jw=;
	b=WgvkDMh+lrZQXacq2yila2O1cNtu75UiFLPJMcKSE+/D9/5vu7CuJbuuASm/TsdB16HyIB
	h1B9QE9IrBmBoownRFp0YsgawK7ta4yR9fLjbdw+Ijq9h8sLt61PXueg++pnUN4q6H9rRN
	LlaogfuzdjswfQ6+ciKLTzEVLG9J6nofBK+DdE0Ewb3ydij8OuOKekQHkSZ5a3KHSR3mwV
	kQkkOps6o5E1/sfOjTDXnECHfs/ar2jATXFats2jpsLinLll23IBqyuaIdyJKqGY5a64/r
	z0jhjLAUFMGTg7zwV+rB5pBkMwj74CBqsRVzdEczm5tQu8btoRhcMtRbrEiBmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796835606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zcZh95KmtxA82yZ+Bte4bDF6Fj6FXjL0u+mVpFlK3Jw=;
	b=R4k2CagrCSLBo7IuX53Ymv87Nm5rsyLZgd9hJ5ehq3VkQSbnxT6TrcVdtO462sV1idQIAP
	JoIJ4cA5uSwcQsr4cdA4G5J/abIoCgAqLbuCsWepaF5xXk27DNTCp/1bn2bNJnKymcl5xW
	BOSVPw8TSuLUg4V+scnTT2z8QH3NPqMy7Vyovi5uS1y8Uio58DroL5l+yxP2xLGs5epM1U
	rr0zMZFnFOYYuZ+kFrjVvrm0+ip7HMR5BulZdauzyG90z8fbSAGnvvJgRck8m9wGJaia9p
	KGvfrSPb1QZRXvN+PQUO6I+yycJAquzH/bq4AX7HV4Urf3BQ6mAwoCchotgNZg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796835606; a=rsa-sha256;
	cv=none;
	b=Z5ZEsDD3mK07F5RdaE57a0FA1XHxlRuv1n8rwEFtPDhGmB+oC1vgsocSbo/4Q04gWWHH76
	2RRHyZRmsOBi3T1moBe6wDfsAp8YS7e/RT1gnw4a8DWnBFqMveDbcwP/HHktpP1lLSxNTI
	ly8rR5koQ1iEnWcDnMEFObjH4AvVIShSc0oJy+cTDRflJumwncs7Eb7/hZOiq67f2SdQsc
	hFLMNGsKpEdK4sDr0FkGNLcLxB4BaBJ6vCSUQrOaeKcrVCGcYQv10IYYofU+6IghVIKQrT
	MSE5X75zDxutYziy5ZKrojcNXFIgEHzthclxGoHqUaJ3/uAXRvXtWDoLwT1ICg==
Message-ID: <b555054e-9d15-4ab1-865e-2e7b463cbb4a@pengutronix.de>
Date: Wed, 9 Dec 2026 18:00:06 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] env: emit the default environment into .rodata
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261209161034.3266392-1-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261209161034.3266392-1-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090013_064038_30F361C5 
X-CRM114-Status: GOOD (  20.21  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/9/26 5:10 PM, Alexander Shiyan wrote:
    > The default environment blobs are emitted by scripts/Makefile.env into
   > sections named .bbenv.rodata.<name>. Only arch/openrisc lists that > pattern
    expl [...] 
 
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
X-Rspamd-Queue-Id: AD228205C5B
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
X-Stat-Signature: tf5runsuppfidttatzud8c1r84upsbdf

Hello Alexander,

On 12/9/26 5:10 PM, Alexander Shiyan wrote:
> The default environment blobs are emitted by scripts/Makefile.env into
> sections named .bbenv.rodata.<name>.  Only arch/openrisc lists that
> pattern explicitly in its linker script, every other architecture relies
> on the bare .rodata* wildcard, which does not match it, so the blobs are
> placed as orphan sections and their position is up to the linker.
> 
> On x86 EFI this is fatal: the orphan sections end up after _end, so the
> default environment sits in memory the allocator hands out, and on a
> 64-bit EFI build it was placed at 0xc2540 while __bss_stop was at 0x9e700.
> 
> Name the sections .rodata.bbenv.<name> instead, so the common parent
> comes first and the regular .rodata wildcard picks them up on every
> architecture.  The openrisc linker script no longer needs its special
> case.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> ---
> v2: Rename the sections to .rodata.bbenv.<name> and drop the openrisc
>     special case, as suggested by Ahmad Fatoum, instead of listing the
>     pattern in the x86 linker scripts as v1 did.

Thanks!

> 
>     The public key sections keep their .public_keys.rodata.* name: the
>     wildcard *(.rodata*) in front of BAREBOX_PUBLIC_KEYS would match a
>     renamed .rodata.public_keys.* first, leaving __public_keys_start equal
>     to __public_keys_end and no compiled-in key registered at all.

So let's move *(.rodata*) after RO_DATA_SECTION and reap the benefit?

Cheers,
Ahmad

> ---
>  arch/openrisc/cpu/barebox.lds.S | 1 -
>  scripts/Makefile.env            | 2 +-
>  2 files changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/arch/openrisc/cpu/barebox.lds.S b/arch/openrisc/cpu/barebox.lds.S
> index 3473181b02..726a9ca080 100644
> --- a/arch/openrisc/cpu/barebox.lds.S
> +++ b/arch/openrisc/cpu/barebox.lds.S
> @@ -50,7 +50,6 @@ SECTIONS
>  	.rodata : {
>  		*(.rodata);
>  		*(.rodata.*)
> -		*(.bbenv.rodata.*)
>  		RO_DATA_SECTION
>  	} > ram
>  
> diff --git a/scripts/Makefile.env b/scripts/Makefile.env
> index eb17900e44..e615b67a73 100644
> --- a/scripts/Makefile.env
> +++ b/scripts/Makefile.env
> @@ -16,7 +16,7 @@ cmd_env_S =							\
>  (								\
>  	echo '\#include <asm/barebox.lds.h>';			\
>  	echo '.section .note.GNU-stack,"",%progbits';		\
> -	echo '.section .bbenv.rodata.$(subst -,_,$(*F)),"a"';	\
> +	echo '.section .rodata.bbenv.$(subst -,_,$(*F)),"a"';	\
>  	echo '.balign STRUCT_ALIGNMENT';			\
>  	echo '.global __bbenv_$(subst -,_,$(*F))_start';	\
>  	echo '__bbenv_$(subst -,_,$(*F))_start:';		\

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



