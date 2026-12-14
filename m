Delivery-date: Mon, 14 Dec 2026 17:27:17 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd8tR-001wVR-1T
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 17:27:17 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CF060205C70
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 17:27:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GscyoNDQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="TL/7m8dX";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797265633;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=uyt1a6WR2y98quJPLb8cP1m95Eav4JnGzBe1T7U+0d4=;
	b=LYxjBXSY/KBR5Z9C6OQbiH6ZDP6fY7XgSEYb6J6l99uG83EqahTQLJ3WeAj+T6i6h/CGcc
	/edHOffk9TJl8+PbhZfyQFrufKbvGGTcGz/xK+rYu3drpdKYm0qyLqVc6Ds+Uh3lTnsMzm
	VIL/zleLfQiLCt51Ptb1qxUkvHYYuf6JjU7nbQnYcUV65HsacdLCUbk5bTNr8CzmAFk9uF
	6T4kR3YtUK4fpox+q7NJSLNrciVENjWU7UeqWyulVy3s9xDwoE/NysqE0lvErvMy98CnE+
	Rqo4jWT1is2UbWQliqjtj7cyiaQF3AqEz+pSaTqGwU3YipIoZdceqSwjRaeQFw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GscyoNDQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="TL/7m8dX";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797265633; a=rsa-sha256;
	cv=pass;
	b=L8PlW1YsRWwS2TWr7up3255yGLChQ0ZKi8VBQa4u5YigCC3ZbR1pJ9+w/bqa6h/L+FQRs8
	nbchn6SsyRWxktk5gifC/nVe+WBnD8R385gkF4YmuZeXH8ZbhnfpOTbuvoT/nuAi9kGyag
	vYYQ+Oqs1V/veQNEH/DN17Ha8KNhsJ+5LeNHUsnUYYwy9lZNBxQXsFYxW3/kIFlluZDrJX
	qK8+dKMzYH87mw3IL1k+Xa0RAE3WyZCYAwrrZP+LXVMoil9GLlMNz/Cyq4Pi59WHRXgRzL
	pGvBeKlH7qlrPsEn60aUSlxM/DQlAuvUdFpCyCreIjCxPOTVRi6xk5+3N0Mj9Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uyt1a6WR2y98quJPLb8cP1m95Eav4JnGzBe1T7U+0d4=; b=GscyoNDQ1n8j6i
	2ag0Z3GZyP5+1pchLZ7mR/EwBKlurICDDF9FJ/5LFt+CYS/P5Fv2YuDuwQtbwQ25R+4e9eFVdjkFu
	hsz5e3DWJ6TW4Y+5TCpBVYDTeExf1TlW3mbI/O6iLw+7wmaIaWZ6xRM+kNAon1FoWokovnmLDYGIX
	D1f6250zjx+KQYW/hATiTEldWpMPvpigJYkUqAOHb+BK/9zgWAUSZPfxMOQRj7bj5j4RplAgAdIi3
	I8YdgVuHXxFdGj6KWYD6RWN0DKxKwzGoCYcQMUa/TDEqQZoREX7Onec3z4nZUGG1ZjURIaeCq94+r
	2lcIfSwJjgLkFC6tvMNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8s3-00000008BRY-0Vl1;
	Mon, 14 Dec 2026 16:25:51 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8s0-00000008BR5-1E1m
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 16:25:50 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B4D4D200B4A;
	Mon, 14 Dec 2026 17:25:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797265541;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uyt1a6WR2y98quJPLb8cP1m95Eav4JnGzBe1T7U+0d4=;
	b=TL/7m8dXT2Xq0hxZsNKf0yVd3KJYdBDCY6KgdWwV5eWLwNylAbZnJmFqNDVtHCR3Xcc11w
	XJF+NtLjUiJCIAmVYC5a7OUGp2UdhebqmbegRUNOpO1IXwBJcZmP6U3QazUZhI3DZi+2/O
	M1aTdzA1cO3//SXUgWEcnVSHq2U4jHkpo3Y9/ijzaQxI2qClyxHqXyHhzIOkCvARIFNduj
	mXCZd+XyUzdd/n5lKD/1oDa7rzWgcJfUuUKgkL4c82chSbkYZD5AW8hbnBV/DIR+asTr2i
	zvbLI8myMCbJL8TniAtKTidbiyJP+BcN4tEgOhJ7mBtUZgWwfOMMchrAhJSFoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797265541;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uyt1a6WR2y98quJPLb8cP1m95Eav4JnGzBe1T7U+0d4=;
	b=aAg9wLLmOOLr1bOH9Vcc//zRc+Vj5GIQmci4oox2d/PeNCuX/a+JsCwyNuhjXPZg+KHjeM
	HB+to30ktL9NYJ4vUUtKRLFUMd2GBnJF1gL0vEjofdoFUjhlPZAj9jgr3LjekptZT8dl7k
	NWp77Xl5OUMVy4MBxTx2rOOKN1vYwfG207ad2V7gUJG5c5t5GL1uhZlbSmZwoUNrtXtu6N
	dIXwgbYVyTj9asDeZzz8/i583izG5atpCdXFUvUKfn3x1XpmApejd0IP1WEjCBbVLDCF9i
	LvkIuQDVAvdpagsNgeEpkUjHeeqFa1RIZipu/Sy6Crwb4MPZ2+njvfh6ZdW8OA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797265541; a=rsa-sha256;
	cv=none;
	b=Dx6M4s4vmuC0NuaViApzf0mVzswJhnyYbNvTHXYaQ4puv1Gk1XjkK9OxT4JF6XMlsO7Zz8
	5Zye1UDaMy33bt8a+ASfK1vgyshPKsEzeBCYPW++t8aM/k1D0srXWYo7/DkIY4AholDpqc
	sr5ZgKsploJI5IvYdUzzrwqgM8ILnGiwgsWBZDAaxHYk6+bwZVsCda7dHZSypmaB4Z7WJx
	ex2hrHaT77/ZCabYTzhtfj5oXTHiE/vBoEpGK2dRsPonKm//7xoZKf9FyTuWW+RLgt3K/F
	ZC9Z/GsJjYquVSRlXAog9Q3wwP7ZQtUFnQftEFZHwP0n4A3jdSXLcey5Rf99lw==
Message-ID: <fbd52984-7b07-403c-a20d-2684458ce0d2@pengutronix.de>
Date: Mon, 14 Dec 2026 17:25:41 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86: efi: define _end for kallsyms
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>, barebox@lists.infradead.org
References: <20261214-v2026-11-0-topic-x86-kallsyms-v1-1-bafd1c4cd27a@pengutronix.de>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261214-v2026-11-0-topic-x86-kallsyms-v1-1-bafd1c4cd27a@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_082548_482428_CE6FA574 
X-CRM114-Status: GOOD (  19.28  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Steffen, On 12/14/26 2:15 PM, Steffen Trumtrar wrote:
    > With CONFIG_KALLSYMS, the x86 EFI build fails to link: > > kallsyms.c:(.text+0xf8):
    undefined reference to `_end' > > is_kernel_text() in common/kallsyms [...]
    
 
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
X-Rspamd-Queue-Id: CF060205C70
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
X-Stat-Signature: 73jwhyf88ue51do3ps9ww91p9qb66h3w

Hello Steffen,

On 12/14/26 2:15 PM, Steffen Trumtrar wrote:
> With CONFIG_KALLSYMS, the x86 EFI build fails to link:
> 
>   kallsyms.c:(.text+0xf8): undefined reference to `_end'
> 
> is_kernel_text() in common/kallsyms.c checks addresses against _stext
> and _end, but only _stext is defined by the linker scripts of the x86
> EFI payload; the ARM and RISC-V ones define _end at the end of the
> image.
> 
> Define _end behind the last section of the image, .dynstr, in both
> the x86_64 and the ia32 linker script.

There's already this patch for it that Sascha had picked to next:
https://lore.kernel.org/all/179636744411.1233938.699552789336631498.b4-ty@pengutronix.de/

I think we need this on master as well?

Cheers,
Ahmad


> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
> ---
>  arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
>  arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> index 0a3b6ef947..5d34957b36 100644
> --- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
> +++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> @@ -79,6 +79,7 @@ SECTIONS
>  	.dynsym : { *(.dynsym) }
>  	. = ALIGN(4096);
>  	.dynstr : { *(.dynstr) }
> +	_end = .;
>  	. = ALIGN(4096);
>  	/DISCARD/ :
>  	{
> diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> index ed2ddd5248..b7252cd297 100644
> --- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> +++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> @@ -74,6 +74,7 @@ SECTIONS
>  	.dynsym : { *(.dynsym) }
>  	. = ALIGN(4096);
>  	.dynstr : { *(.dynstr) }
> +	_end = .;
>  	. = ALIGN(4096);
>  	.ignored.reloc : {
>  		*(.rela.reloc)
> 
> ---
> base-commit: fada7766edf96c47eabf554373b055d77b2188ed
> change-id: 20261214-v2026-11-0-topic-x86-kallsyms-86d11cdce2c7
> 
> Best regards,
> --  
> Steffen Trumtrar <s.trumtrar@pengutronix.de>
> 
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



