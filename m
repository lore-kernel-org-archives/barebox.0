Delivery-date: Thu, 17 Dec 2026 17:51:58 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeEhy-002xqQ-2i
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 17:51:58 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 33628202965
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 17:51:54 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=R0Wd+GR+;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZECZjYSE;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797526314; a=rsa-sha256;
	cv=pass;
	b=E6KRVlmBTr8qtKH2ctFWqnyHDIfG3vYgy0VHjgkapOmFvEj1FitVwh86QYSUZ+NfHTBcEQ
	eZdLgMQavFl/OukS1g/2Ozjbf9FauDKYbkwnHYMkkZXhafdm5Rb0sfZsX9j5fNLUWjlI28
	5RjYV35BiSgSqaoISIPhuAheLDoGWVvkKcyiMpxOLM1aiL04zDfAimq3HkSjZFvAl9ACFL
	uBKj40I6Arelo2lobGBYmknrg3aFfzNWtHi7PpmjdbLGXjIYzzALCOQAx6AzGV+srZfwxY
	sv9CjWNyGsE2E3bOM4ah65JVXyfsf1Q26Kn9OpDvMcbakzznf3DdavoVJJqTUg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=R0Wd+GR+;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZECZjYSE;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797526314;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=i+bmsxK+E7FvaUhyPhMlG5pUrZNLSg+dQdIdfSKTnUY=;
	b=Flcn1Se3qlT1r4QcFPUsDMT9oeOlB4As6s/wXPAB/H9X9YN6/Sn9G82boLV5jNJcveD0Ih
	chRyR+Kb/XEiGo+AeSfs7bp4MhDBjDCGKupkzXT3IsXIhD+16GlCi/C4eOaROXsSahuGye
	nlxviTwa6cHZ3zyYWCae/ya184Hi+x46mmQ8kNtMZxGayAMT31lnK4NDTZxVlChEwvejoO
	E/q0gUN0NVbj73IHyrTLP8N9XxIzIvzLJwaTa2ZA7H4dKrWNOBTAbYM+hSEEHyH8lXgREU
	hmmmomRzuXT+p9sribH1jE5NRCgfbzXxXlcGpqF3Uvwwl2lrCO4GsulbKwe8ew==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i+bmsxK+E7FvaUhyPhMlG5pUrZNLSg+dQdIdfSKTnUY=; b=R0Wd+GR+KgUqXU
	qnUotRwrFEcDfOqHxnwpvGOsbyf9312OH5kY0kw3eXeywXGa6KZU/g9EwFsaLl2kG63XeHYFQAiMq
	QyamxP+ZSmZDg4WVTms8xD2Cs3gWwDNIgMYLBUObxu4Ks+/UKh2vcaYxfTuTRZQgaezoNIz5Furwi
	PZeXftImMV4LvX79E28jTaYZM8+DS0M5+nD28QXur6t+jv2QdRF9eMrFsNoXGLGY1IFZ/pp1fXqLs
	7EkCNIPmBtAhR6xCsr2/XSVxENaG9u/H1zmTFX1/mt4/9UwOUSrbCLg+eJoLIUBz6BY7wdQANeyut
	GSu1cBzsm9LRbFYpopbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDuc-0000000HGl5-2VzP;
	Thu, 17 Dec 2026 16:00:58 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDuF-0000000HGaH-0zqw
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 16:00:38 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C52B3200563;
	Thu, 17 Dec 2026 17:00:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797523226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i+bmsxK+E7FvaUhyPhMlG5pUrZNLSg+dQdIdfSKTnUY=;
	b=ZECZjYSEK/kkO9Op/+1XuC/L9hXIwzJvPf2e4bUG/S6StHxjvAr08aOtkB7tpbCMDnGOHX
	xUfh1dUMdaWA/C+7s+d6CtJB6Bca5w2EwU3UwuYbSsyjiOaZZnlV3NX3OG4+haSr0UxqLS
	qdBoTa4XDQLEFxUSNP44Aje00KmPD7Fwyn45xmJWVHdDzrwbJl5tNdH/WBlj93/+fatRvs
	op1GC6sdKNx1BTODb9A2qYLLylTA4vy0T6xFPJTeg8Uz0KcysNxBrSqRA7iW8BejZWdrPi
	MLmvJm52OZiklE1wsukevlN6Kwy3txqd5QPj5RSMI4XyVgmVCpVs4y4tLCVIgA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797523226; a=rsa-sha256;
	cv=none;
	b=F6HSOBVjiOr1+vNOIGJRp812cWkQFtFkKV/siEfVwzALYy3sBBM2P8LP6m68v4UfTh2m3h
	vCVtzBLxRIHrNBwIgkRbnOqzMVwC2yw0OGCxJW5Julj4w1PjegXbUYlVv8Ej5E/dMEapdO
	vJpjNuRxb2wwtFG7oUzRxa++9aaZ0ElYREckXpIBSVL9DAmb6U+YbQayCxhnYeUqRS9k0F
	5qIl69zxhFxVDFffMXxqcpGB3FmVZR5DY1gbD0ZNe9//D2V/c4uiIcRFNt9b4TtykTREuS
	/km5S8Uv+pvDLIVT3uVM2dBI/z/X5j/GoL5BZOdB5pV8UHIPFw9uKRWrHFf+iA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797523226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i+bmsxK+E7FvaUhyPhMlG5pUrZNLSg+dQdIdfSKTnUY=;
	b=VOHhe7t5+2r54YBKmzVl6dRLRFpza+AMQOaA6w9B+k8E84VHPoIs150ZKGl2UMOrCI4sUO
	gDbqcCQt3kJR7/TSAY7vBSUHbp5j+6+ECD5F8mufwk/+/1Xf5fsUqJ9JKHmIdQW3J1u1eZ
	pWPcdzVoCasWf1yEl08q7YsdDPxp2buaFesmAbsY+SkFhRV+U/B4cgHJRUtQk61DoRJIg4
	HMdQrelgF4gibJpOeQJjcxYJfHeJ0yNSL+fjdDxrO/ljtmW6PVutHQ4IYdyGllBzOCWkBy
	/M3j4c2cVN0b+IzCuZ5FK83bpVI1geiR1f1FEp0o0FiawW0RqyvRWFPKajp09A==
Message-ID: <e3df6ddd-e268-4e90-aa1d-82a3dadb0df4@pengutronix.de>
Date: Thu, 17 Dec 2026 17:00:26 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc
 defconfigs
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_080035_495814_C20CAC3B 
X-CRM114-Status: GOOD (  25.56  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/17/26 4:41 PM, Alexander Shiyan wrote:
    > A series of fixes found while building the powerpc defconfigs with LLVM=1
    > next to GCC. > > Three commits are about the compiler: two hand written
    built [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 33628202965
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
X-Stat-Signature: a8y9gmq9dq3zosck17jwjdzfqd38f8hf

Hello Alexander,

On 12/17/26 4:41 PM, Alexander Shiyan wrote:
> A series of fixes found while building the powerpc defconfigs with LLVM=1
> next to GCC.
> 
> Three commits are about the compiler: two hand written builtins that clash
> with the compiler headers, a flag that clang rejects, and a set of macros
> that need cc-option and as-option probes.
> 
> The rest is about the linker scripts. The QEMU ppce500 entry code was
> placed by a wildcard that also matched the init section, and the output
> format has to be selected explicitly now that the mpc85xx boards share a
> script.
> 
> Two differences of ld.lld are handled once for the architecture in
> arch/powerpc/include/asm/barebox.lds.h. An object that only GNU ld loads by
> itself has to be named with INPUT(); this covers the entry object of
> pcm030 and the entry and reset vector objects of mpc85xx. And an
> unmentioned exception frame section is placed wherever ld.lld likes, which
> moves the entry code away from TEXT_BASE on pcm030 and eats address space
> the DA923RC image does not have, so the section is discarded. The mpc85xx
> script also masks the address after the reset vector, because ld.lld does
> not wrap it back to zero at the 4 GiB boundary.
> 
> All six powerpc defconfigs build with GCC and with ld.lld, and both
> linkers place the entry code at the same address in every image. The rest
> of .text is not byte identical, because the two linkers order the input
> sections of the read-only data differently, and the image does not care.
> 
> checkpatch reports errors for the two new macros. They are false
> positives - the tool parses the linker script syntax as C;
> `--ignore COMPLEX_MACRO,SPACING` brings both patches to 0 errors.

I haven't looked through the patches yet, but I notice that you did not
touch the Github workflows: Could you extend
.github/workflows/test-labgrid-pytest.yml with a LLVM-enabled build to
counteract future bitrot?

Also, is LLVM for other architectures something you are working towards
or do you just have a sweet spot for PowerPC in particular?

Thanks!
Ahmad

> 
> 
> Alexander Shiyan (9):
>   powerpc: remove the __arch_swab* and ld_le*/st_le* builtins
>   powerpc: probe the compiler flags with cc-option and as-option
>   powerpc: make the hand written assembly build with clang
>   powerpc: fix the place of the QEMU ppce500 entry code
>   powerpc: select the 32 bit output format in the linker scripts
>   powerpc: drop the sectoff relocation from the got2 fixup loops
>   powerpc: name the entry objects for ld.lld
>   powerpc: mpc85xx: wrap the address after the reset vector explicitly
>   powerpc: discard .eh_frame from every linker script
> 
>  arch/powerpc/Makefile                    | 11 ++--
>  arch/powerpc/boards/pcm030/barebox.lds.S |  5 ++
>  arch/powerpc/cpu-85xx/Makefile           |  2 +-
>  arch/powerpc/cpu-85xx/start.S            |  4 +-
>  arch/powerpc/include/asm/barebox.lds.h   | 30 ++++++++++-
>  arch/powerpc/include/asm/swab.h          | 68 ------------------------
>  arch/powerpc/lib/crtsavres.S             |  5 +-
>  arch/powerpc/lib/setjmp.S                |  3 +-
>  arch/powerpc/lib/ticks.S                 |  2 +-
>  arch/powerpc/mach-mpc5xxx/start.S        |  4 +-
>  arch/powerpc/mach-mpc85xx/barebox.lds.S  | 18 ++++---
>  11 files changed, 62 insertions(+), 90 deletions(-)
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



