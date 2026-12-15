Delivery-date: Tue, 15 Dec 2026 16:36:38 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdUZy-002G3s-1c
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 16:36:38 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C691E201DA2
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 16:36:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xKtiD8RH;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=F5G9bQNT;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797348994;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=TnVIfSwN2mDDGD1m9QREpVP0SrNcmXbGb+vavieOeCw=;
	b=frrspWvnLgRyq8Ub70nrcxEdkm7LvGNchkbKTltHBuSqEpHsoQQgCXh5tpCsXMYM6HZ1/x
	GzDH5fDF2z6FpuqlVsCJ2uLsiToKLCjPNXjiKgB7X5aOgk40GXsaLfWOSP2jRli4IbCbaf
	Uf5L7HbVIL5FyZYi0od9eMxDTWPT0LWz1jnvvgNmu+JoAl9CVgZ6Iphv9eoTOqM7XHEb8V
	O95Wm/cNeObLn+ihgi5cGQw1JacqyDIFx79oGjr9GsEt845eN/EdVNr1ia10oEf0Tj1jiZ
	s4BqQcB+kOWziGOR7FtOSF+Jrcafr2++wWYBFBZv/v5po8yU+CIhuAWUnGphyQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xKtiD8RH;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=F5G9bQNT;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797348994; a=rsa-sha256;
	cv=pass;
	b=RG0Rfp68Ggv6oguRcbrhQ64hnDEoZsE0HDpN3hux89sJR4W27VTvTaQK4X/HEYGivo4KCq
	VNbC3DAFAvTEEElT0uHFYIxNbof3+6ZEoLEjR//7dAzo60uNklwyxyiUk3uVOPeFGrxpWw
	mmPfqZ3VzvcIFP5HOEVVG4VQK+n5HqrKw8EJbV2HliMVBK308XkaaNPgBBzpRYiahj/Y2n
	jC1Df/uy86pIZ2RQ6YNHxwEUWe2nMUaA1xyQHhWqMyAhNrPvDOrDPJa587Tsot4uTiiNlB
	XYmy72Kz0Vihs5j8Xln0ygqiEX44EcL4JFpRE0kk1SEg2D0t20OTLpFLYaae6A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TnVIfSwN2mDDGD1m9QREpVP0SrNcmXbGb+vavieOeCw=; b=xKtiD8RHKm+QO3
	bGiBWRIEY3zbcyw7on9ElwWUDsdInSxU4wj02kAi/9/HOk9n/CwnaeITtNZZoIgQBb07s1vXH+Ucz
	Zv2XoMKx4tZRHFf8eCkPzYOsVSsCIrN7au9ExZqejSXbeD+1peFSdxJgFwSnXIKYEQNdBJZ1cUx4D
	/MJO9oFQofh2mWw8M/CfKKGhPjp7V2wXwjr4MdeT9S2gozvKWuxoUwAvjhHP45hVS9Q1GiMQUl2yd
	tZcg4mh0EtS9ZiuCf06NbbAjWOLq5xsHrGBoPGHz6vL/n/7dTVk1VkodaVpI2udaos18oqJw4+g+u
	JPjgsPQp+a16EQJkgDOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUYl-0000000B1hU-3ZT8;
	Tue, 15 Dec 2026 15:35:23 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUYh-0000000B1gt-3IJq
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 15:35:22 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 85DBD205C73;
	Tue, 15 Dec 2026 16:35:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797348911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TnVIfSwN2mDDGD1m9QREpVP0SrNcmXbGb+vavieOeCw=;
	b=F5G9bQNTYRxJHeSPI7981zizKB/5GeEK+OkjLGgB3YIOXrM9pppfdTcozSRpku+jTIkoMd
	duh2uPYBqhx3OcUPdpsdTAeOxermuokQwslLNRZPnpHHPC2bvG62sxZwM2rPGOmvr5Fv66
	P2JtkNrQrjwFDKmVtsMuOYiqZCPRNrgEj8AvOYOqQWZTje6n+v1ItgY21sqJkEeMtHlVoq
	OnsWFDXhYKaC/UwSwzyx5MzndBEQvLMBKQGC58vCm7kqE9TZf7RyyLxB3rcYJt7GVPr/kn
	4p05k0hqFS03t/lAEMEyox4ivqCWeXRE5KF98+fuNiK7fGmlzkt9oWTj+hEkyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797348911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TnVIfSwN2mDDGD1m9QREpVP0SrNcmXbGb+vavieOeCw=;
	b=CvvIQnSVEDO1CHJxHltkG80UT1gLaF/JGQRhTvkfMXjSthEIdyNrGdTY8kjJImJ+wXIET0
	ey+vytxbLebvNhOnmeKAu/hSlbdlDCw13TS3ltE2jkJ7Q4DQCnOVccYUyHCAycGhGkMH99
	stUOWRnvLtZjlqeYJomuItvWUdAvDyNAa4xdAb39VKKY3rCPh681TW2mDRp2wwojxUB8iv
	RWhpT3pU26abMlRZ8uvcG7Ze4jU+J/CMEkMY5jfzlcY6bwOGX32RmLvAwyVgJb8h6YEyeS
	hPW6pSkxIWCR9SOmCS+2j0erOB+O2SD0tSyaHAqaiX5JvTUkZ4o2LAV3N2HtTA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797348911; a=rsa-sha256;
	cv=none;
	b=S5vHQjkRKrCZ5Ql5OzIPPjjukjCEeaDdOuQiXuZSmygYpXsh81vG5F7/0XP+V2b+lOSmzO
	M/v2v/6ompKibVKrXujRr3VdKLVhBmFM63DucabfbaVV2TJiLGLQhKTLEenMFKbZZGEYRv
	99X76H0a//naeSYFq1vtKKNEsxmBdbCqrYmmdAeFiKWUaoMHB7i+wNeGlhlxJ00cHbBh8r
	I1ORNqmSnLQKMcoQ9zqSreyrZs7KAJZadvarRdWyUdxC+mn71/wUR0bsFje82Ku8UkoFOE
	q56FS529wA9zZF4MjkrATEiqgso7MIIruSzzTnJPy9Zv1M3wZLeM653ZY5EIcQ==
Message-ID: <d0b171e2-9170-4b33-aee5-3a8c4e8d7460@pengutronix.de>
Date: Tue, 15 Dec 2026 16:35:11 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] ARM: digic: remove the remaining DIGIC support
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org, Antony Pavlov <antonynpavlov@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
 <20261215141036.2225194-3-eagle.alexander923@gmail.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261215141036.2225194-3-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_073520_581229_0CE7C5AD 
X-CRM114-Status: GOOD (  31.14  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Alexander, Cc += Antony On 12/15/26 3:10 PM, Alexander
   Shiyan wrote: > The Canon DIGIC architecture is gone since 95484f3b88 ("ARM:
    remove > canon-a1100 support"), but the GPIO, serial and clocksource drivers
    are > still in [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: C691E201DA2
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
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:antonynpavlov@gmail.com,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: nemtc467npyia5mxna5owdf6f5hrtx9j

Hi Alexander,

Cc += Antony

On 12/15/26 3:10 PM, Alexander Shiyan wrote:
> The Canon DIGIC architecture is gone since 95484f3b88 ("ARM: remove
> canon-a1100 support"), but the GPIO, serial and clocksource drivers are
> still in the tree. None of them can be built anymore: serial_digic.c
> includes mach/digic/uart.h, which was removed together with the
> architecture, and the remaining Kconfig entries depend on the no longer
> existing ARCH_DIGIC symbol, so they are not even selectable.
> 
> The device tree source digic4.dtsi is orphaned as well, no board
> includes it and it is not part of any build.
> 
> Remove the drivers together with their Kconfig and Makefile entries and
> drop the unused device tree include.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

FWIW, QEMU has basic support for the DIGIC, so if $someone is
interested, we could resurrect this.

If no one is, I agree with removal and perhpas we should mention to the
QEMU developers that it can be dropped there as well if it has no users.

Cheers,
Ahmad


> ---
>  arch/arm/dts/digic4.dtsi      |  45 ---------
>  drivers/clocksource/Kconfig   |   4 -
>  drivers/clocksource/Makefile  |   1 -
>  drivers/clocksource/digic.c   |  84 -----------------
>  drivers/gpio/Kconfig          |   4 -
>  drivers/gpio/Makefile         |   1 -
>  drivers/gpio/gpio-digic.c     | 167 ----------------------------------
>  drivers/serial/Kconfig        |   4 -
>  drivers/serial/Makefile       |   1 -
>  drivers/serial/serial_digic.c | 127 --------------------------
>  10 files changed, 438 deletions(-)
>  delete mode 100644 arch/arm/dts/digic4.dtsi
>  delete mode 100644 drivers/clocksource/digic.c
>  delete mode 100644 drivers/gpio/gpio-digic.c
>  delete mode 100644 drivers/serial/serial_digic.c
> 
> diff --git a/arch/arm/dts/digic4.dtsi b/arch/arm/dts/digic4.dtsi
> deleted file mode 100644
> index 051d8aad44..0000000000
> --- a/arch/arm/dts/digic4.dtsi
> +++ /dev/null
> @@ -1,45 +0,0 @@
> -/ {
> -	#address-cells = <1>;
> -	#size-cells = <1>;
> -
> -	compatible = "canon,digic4";
> -
> -	chosen { };
> -
> -	timer0: timer@c0210000 {
> -		compatible = "canon,digic-timer";
> -		reg = <0xc0210000 0x1c>;
> -		status = "disabled";
> -	};
> -
> -	timer1: timer@c0210100 {
> -		compatible = "canon,digic-timer";
> -		reg = <0xc0210100 0x1c>;
> -		status = "disabled";
> -	};
> -
> -	timer2: timer@c0210200 {
> -		compatible = "canon,digic-timer";
> -		reg = <0xc0210200 0x1c>;
> -		status = "disabled";
> -	};
> -
> -	/*
> -	 * I don't know real max GPIO number but this page
> -	 *   http://magiclantern.wikia.com/wiki/Register_Map#GPIO_Ports
> -	 * says about 93 pins on 5DMkIII.
> -	 * Assume that DIGIC4 has at least 96 pins.
> -	 * So resource size is 96 * 4 = 0x180.
> -	 */
> -	gpio: gpio@c0220000 {
> -		compatible = "canon,digic-gpio";
> -		reg = <0xc0220000 0x180>;
> -		#gpio-cells = <2>;
> -		gpio-controller;
> -	};
> -
> -	uart: uart@c0800000 {
> -		compatible = "canon,digic-uart";
> -		reg = <0xc0800000 0x1c>;
> -	};
> -};
> diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
> index ef4ed6f820..a86bb63516 100644
> --- a/drivers/clocksource/Kconfig
> +++ b/drivers/clocksource/Kconfig
> @@ -20,10 +20,6 @@ config CLOCKSOURCE_CLPS711X
>  	bool "CLPS711x clock source" if COMPILE_TEST
>  	depends on ARCH_CLPS711X || COMPILE_TEST
>  
> -config CLOCKSOURCE_DIGIC
> -	bool "DIGIC clock source" if COMPILE_TEST
> -	depends on ARCH_DIGIC || COMPILE_TEST
> -
>  config CLOCKSOURCE_DUMMY_RATE
>  	int
>  	prompt "dummy clocksource rate"
> diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
> index 3850abd6f2..af3deb6112 100644
> --- a/drivers/clocksource/Makefile
> +++ b/drivers/clocksource/Makefile
> @@ -3,7 +3,6 @@ obj-$(CONFIG_AMBA_SP804) += amba-sp804.o
>  obj-$(CONFIG_ARM_SMP_TWD) += arm_smp_twd.o
>  obj-$(CONFIG_CLOCKSOURCE_BCM283X) += bcm2835.o
>  obj-$(CONFIG_CLOCKSOURCE_CLPS711X) += clps711x.o
> -obj-$(CONFIG_CLOCKSOURCE_DIGIC)   += digic.o
>  obj-$(CONFIG_CLOCKSOURCE_EFI) += efi.o
>  obj-$(CONFIG_CLOCKSOURCE_EFI_X86) += efi_x86.o
>  obj-$(CONFIG_CLOCKSOURCE_MVEBU)   += mvebu.o
> diff --git a/drivers/clocksource/digic.c b/drivers/clocksource/digic.c
> deleted file mode 100644
> index 38c4bd7dd2..0000000000
> --- a/drivers/clocksource/digic.c
> +++ /dev/null
> @@ -1,84 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-only
> -/*
> - * Copyright (C) 2013, 2014 Antony Pavlov <antonynpavlov@gmail.com>
> - *
> - * This file is part of barebox.
> - */
> -
> -#include <common.h>
> -#include <io.h>
> -#include <init.h>
> -#include <clock.h>
> -#include <linux/err.h>
> -
> -#define DIGIC_TIMER_CLOCK 1000000
> -
> -#define DIGIC_TIMER_CONTROL 0x00
> -#define DIGIC_TIMER_VALUE 0x0c
> -
> -static void __iomem *timer_base;
> -
> -static uint64_t digic_cs_read(void)
> -{
> -	return (uint64_t)(0xffff - readl(timer_base + DIGIC_TIMER_VALUE));
> -}
> -
> -static struct clocksource digic_cs = {
> -	.read	= digic_cs_read,
> -	.mask   = CLOCKSOURCE_MASK(16),
> -	.priority = 60,
> -};
> -
> -static int digic_timer_probe(struct device *dev)
> -{
> -	struct resource *iores;
> -	/* use only one timer */
> -	if (timer_base)
> -		return -EBUSY;
> -
> -	iores = dev_request_mem_resource(dev, 0);
> -	if (IS_ERR(iores)) {
> -		dev_err(dev, "could not get memory region\n");
> -		return PTR_ERR(iores);
> -	}
> -	timer_base = IOMEM(iores->start);
> -
> -	clocks_calc_mult_shift(&digic_cs.mult, &digic_cs.shift,
> -		DIGIC_TIMER_CLOCK, NSEC_PER_SEC, 1);
> -
> -	/* disable timer */
> -	writel(0x80000000, timer_base + DIGIC_TIMER_CONTROL);
> -
> -	/* magic values... divider? */
> -	writel(0x00000002, timer_base + 0x04);
> -	writel(0x00000003, timer_base + 0x14);
> -
> -	/* max counter value */
> -	writel(0x0000ffff, timer_base + 0x08);
> -
> -	init_clock(&digic_cs);
> -
> -	/* enable timer */
> -	writel(0x00000001, timer_base + DIGIC_TIMER_CONTROL);
> -	/* start timer */
> -	writel(0x00000001, timer_base + 0x10);
> -
> -	return 0;
> -}
> -
> -static __maybe_unused struct of_device_id digic_timer_dt_ids[] = {
> -	{
> -		.compatible = "canon,digic-timer",
> -	}, {
> -		/* sentinel */
> -	}
> -};
> -MODULE_DEVICE_TABLE(of, digic_timer_dt_ids);
> -
> -static struct driver digic_timer_driver = {
> -	.probe	= digic_timer_probe,
> -	.name	= "digic-timer",
> -	.of_compatible = DRV_OF_COMPAT(digic_timer_dt_ids),
> -};
> -
> -coredevice_platform_driver(digic_timer_driver);
> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 7cb3c7610a..16662bc1e2 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -24,10 +24,6 @@ config GPIO_PINCONF
>  	  on the GPIO line without having to interact directly with
>  	  the pinctrl subsystem.
>  
> -config GPIO_DIGIC
> -	bool "GPIO support for Canon DIGIC"
> -	depends on ARCH_DIGIC || COMPILE_TEST
> -
>  config GPIO_74164
>  	bool "Generic SPI attached shift register"
>  	depends on SPI
> diff --git a/drivers/gpio/Makefile b/drivers/gpio/Makefile
> index 218e229ab2..44dfa147ee 100644
> --- a/drivers/gpio/Makefile
> +++ b/drivers/gpio/Makefile
> @@ -6,7 +6,6 @@ obj-$(CONFIG_GPIO_74XX_MMIO)	+= gpio-74xx-mmio.o
>  obj-$(CONFIG_MACH_MIPS_ATH79)	+= gpio-ath79.o
>  obj-$(CONFIG_GPIO_DAVINCI)	+= gpio-davinci.o
>  obj-$(CONFIG_GPIO_CLPS711X)	+= gpio-clps711x.o
> -obj-$(CONFIG_GPIO_DIGIC)	+= gpio-digic.o
>  obj-$(CONFIG_GPIO_GENERIC)	+= gpio-generic.o
>  obj-$(CONFIG_GPIO_IMX)		+= gpio-imx.o
>  obj-$(CONFIG_GPIO_LIBFTDI1)	+= gpio-libftdi1.o
> diff --git a/drivers/gpio/gpio-digic.c b/drivers/gpio/gpio-digic.c
> deleted file mode 100644
> index 10e0f5787d..0000000000
> --- a/drivers/gpio/gpio-digic.c
> +++ /dev/null
> @@ -1,167 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-only
> -// SPDX-FileCopyrightText: 2013 Antony Pavlov <antonynpavlov@gmail.com>
> -
> -#include <common.h>
> -#include <malloc.h>
> -#include <errno.h>
> -#include <io.h>
> -#include <gpio.h>
> -#include <init.h>
> -
> -/*
> - * See http://magiclantern.wikia.com/wiki/Register_Map#GPIO_Ports
> - */
> -
> -#define DIGIC_GPIO_IN_LVL	1
> -#define DIGIC_GPIO_OUT_LVL	2
> -#define DIGIC_GPIO_DIR	4
> -#define DIGIC_GPIO_TRISTATE	8
> -
> -struct digic_gpio_chip {
> -	void __iomem		*base;
> -	struct gpio_chip	gc;
> -};
> -
> -#define to_digic_gpio_chip(c) container_of(c, struct digic_gpio_chip, gc)
> -
> -static inline uint32_t digic_gpio_readl(struct digic_gpio_chip *chip,
> -					uint32_t offset)
> -{
> -	return readl(chip->base + 4 * offset);
> -}
> -
> -static inline void digic_gpio_writel(struct digic_gpio_chip *chip,
> -					uint32_t value, uint32_t offset)
> -{
> -	writel(value, chip->base + 4 * offset);
> -}
> -
> -static int digic_gpio_get_value(struct gpio_chip *gc, unsigned offset)
> -{
> -	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
> -
> -	if (offset >= gc->ngpio)
> -		return -EINVAL;
> -
> -	return digic_gpio_readl(chip, offset) & DIGIC_GPIO_IN_LVL;
> -}
> -
> -static int digic_gpio_set_value(struct gpio_chip *gc, unsigned offset,
> -					int value)
> -{
> -	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
> -	uint32_t t;
> -
> -	if (offset >= gc->ngpio)
> -		return -EINVAL;
> -
> -	t = digic_gpio_readl(chip, offset);
> -	/* Port direction (1 = OUT, 0 = IN) */
> -	if (value)
> -		t |= DIGIC_GPIO_OUT_LVL;
> -	else
> -		t &= ~(DIGIC_GPIO_OUT_LVL);
> -	digic_gpio_writel(chip, t, offset);
> -
> -	return 0;
> -}
> -
> -static int digic_gpio_direction_input(struct gpio_chip *gc, unsigned offset)
> -{
> -	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
> -	uint32_t t;
> -
> -	if (offset >= gc->ngpio)
> -		return -EINVAL;
> -
> -	t = digic_gpio_readl(chip, offset);
> -	/* Port direction (1 = OUT, 0 = IN) */
> -	t &= ~(DIGIC_GPIO_DIR);
> -	digic_gpio_writel(chip, t, offset);
> -
> -	return 0;
> -}
> -
> -static int digic_gpio_direction_output(struct gpio_chip *gc, unsigned offset,
> -		int value)
> -{
> -	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
> -	uint32_t t;
> -
> -	if (offset >= gc->ngpio)
> -		return -EINVAL;
> -
> -	t = digic_gpio_readl(chip, offset);
> -	/* Port direction (1 = OUT, 0 = IN) */
> -	t |= DIGIC_GPIO_DIR;
> -	digic_gpio_writel(chip, t, offset);
> -
> -	return digic_gpio_set_value(gc, offset, value);
> -}
> -
> -static struct gpio_ops digic_gpio_ops = {
> -	.direction_input = digic_gpio_direction_input,
> -	.direction_output = digic_gpio_direction_output,
> -	.get = digic_gpio_get_value,
> -	.set = digic_gpio_set_value,
> -};
> -
> -static int digic_gpio_probe(struct device *dev)
> -{
> -	struct resource *iores;
> -	struct digic_gpio_chip *chip;
> -	struct resource *res;
> -	resource_size_t rsize;
> -	int ret = -EINVAL;
> -
> -	chip = xzalloc(sizeof(*chip));
> -
> -	res = dev_get_resource(dev, IORESOURCE_MEM, 0);
> -	if (!res)
> -		goto err;
> -
> -	rsize = resource_size(res);
> -	chip->gc.ngpio = rsize / sizeof(int32_t);
> -
> -	iores = dev_request_mem_resource(dev, 0);
> -	if (IS_ERR(iores))
> -		return PTR_ERR(iores);
> -	chip->base = IOMEM(iores->start);
> -	chip->gc.ops = &digic_gpio_ops;
> -	chip->gc.base = 0;
> -
> -	chip->gc.dev = dev;
> -
> -	ret = gpiochip_add(&chip->gc);
> -	if (ret) {
> -		dev_err(dev, "couldn't add gpiochip, ret = %d\n", ret);
> -		goto err;
> -	}
> -
> -	dev_info(dev, "probed gpiochip%d with base %d\n",
> -			dev->id, chip->gc.base);
> -
> -	return 0;
> -
> -err:
> -	kfree(chip);
> -
> -	return ret;
> -}
> -
> -static __maybe_unused struct of_device_id digic_gpio_dt_ids[] = {
> -	{
> -		.compatible = "canon,digic-gpio",
> -	}, {
> -		/* sentinel */
> -	}
> -};
> -MODULE_DEVICE_TABLE(of, digic_gpio_dt_ids);
> -
> -static struct driver digic_gpio_driver = {
> -	.name = "digic-gpio",
> -	.probe = digic_gpio_probe,
> -	.of_compatible = DRV_OF_COMPAT(digic_gpio_dt_ids),
> -};
> -
> -coredevice_platform_driver(digic_gpio_driver);
> diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
> index ce2655b84c..42cb13f471 100644
> --- a/drivers/serial/Kconfig
> +++ b/drivers/serial/Kconfig
> @@ -129,10 +129,6 @@ config DRIVER_SERIAL_CADENCE
>  	help
>  	  Say Y here if you have a Cadence serial IP core.
>  
> -config DRIVER_SERIAL_DIGIC
> -	bool "Canon DIGIC serial driver"
> -	depends on ARCH_DIGIC
> -
>  config DRIVER_SERIAL_LPUART
>  	depends on ARCH_VF610
>  	default y
> diff --git a/drivers/serial/Makefile b/drivers/serial/Makefile
> index d83ff8c351..5d9bf62ec8 100644
> --- a/drivers/serial/Makefile
> +++ b/drivers/serial/Makefile
> @@ -18,7 +18,6 @@ obj-$(CONFIG_DRIVER_SERIAL_OMAP4_USBBOOT)	+= serial_omap4_usbboot.o
>  obj-$(CONFIG_DRIVER_SERIAL_AUART)		+= serial_auart.o
>  obj-$(CONFIG_DRIVER_SERIAL_CADENCE)		+= serial_cadence.o
>  obj-$(CONFIG_DRIVER_SERIAL_EFI_STDIO)		+= efi-stdio.o
> -obj-$(CONFIG_DRIVER_SERIAL_DIGIC)		+= serial_digic.o
>  obj-$(CONFIG_DRIVER_SERIAL_LPUART)		+= serial_lpuart.o
>  obj-$(CONFIG_DRIVER_SERIAL_LPUART32)		+= serial_lpuart32.o
>  obj-$(CONFIG_VIRTIO_CONSOLE)			+= virtio_console.o
> diff --git a/drivers/serial/serial_digic.c b/drivers/serial/serial_digic.c
> deleted file mode 100644
> index 48e9cd3248..0000000000
> --- a/drivers/serial/serial_digic.c
> +++ /dev/null
> @@ -1,127 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-only
> -/*
> - * Copyright (C) 2013, 2014 Antony Pavlov <antonynpavlov@gmail.com>
> - *
> - * This file is part of barebox.
> - */
> -
> -#include <common.h>
> -#include <init.h>
> -#include <malloc.h>
> -#include <io.h>
> -
> -#include <mach/digic/uart.h>
> -
> -/*
> - * This driver is based on the "Serial terminal" docs here:
> - *  http://magiclantern.wikia.com/wiki/Register_Map#Misc_Registers
> - *
> - * See also disassembler output for Canon A1100IS firmware
> - * (version a1100_100c):
> - *   * a outc-like function can be found at address 0xffff18f0;
> - *   * a getc-like function can be found at address 0xffff192c.
> - */
> -
> -static inline uint32_t digic_serial_readl(struct console_device *cdev,
> -						uint32_t offset)
> -{
> -	void __iomem *base = cdev->dev->priv;
> -
> -	return readl(base + offset);
> -}
> -
> -static inline void digic_serial_writel(struct console_device *cdev,
> -					uint32_t value, uint32_t offset)
> -{
> -	void __iomem *base = cdev->dev->priv;
> -
> -	writel(value, base + offset);
> -}
> -
> -static int digic_serial_setbaudrate(struct console_device *cdev, int baudrate)
> -{
> -	/* I don't know how to setup baudrate :( */
> -
> -	return 0;
> -}
> -
> -static void digic_serial_putc(struct console_device *cdev, char c)
> -{
> -	uint32_t status;
> -
> -	do {
> -		status = digic_serial_readl(cdev, DIGIC_UART_ST);
> -	} while (!(status & DIGIC_UART_ST_TX_RDY));
> -
> -	digic_serial_writel(cdev, 0x06, DIGIC_UART_ST);
> -	digic_serial_writel(cdev, c, DIGIC_UART_TX);
> -}
> -
> -static int digic_serial_getc(struct console_device *cdev)
> -{
> -	uint32_t status;
> -
> -	do {
> -		status = digic_serial_readl(cdev, DIGIC_UART_ST);
> -	} while (!(status & DIGIC_UART_ST_RX_RDY));
> -
> -	digic_serial_writel(cdev, 0x01, DIGIC_UART_ST);
> -
> -	return digic_serial_readl(cdev, DIGIC_UART_RX);
> -}
> -
> -static int digic_serial_tstc(struct console_device *cdev)
> -{
> -	uint32_t status = digic_serial_readl(cdev, DIGIC_UART_ST);
> -
> -	return ((status & DIGIC_UART_ST_RX_RDY) != 0);
> -
> -	/*
> -	 * Canon folks use additional check, something like this:
> -	 *
> -	 *	if (digic_serial_readl(cdev, DIGIC_UART_ST) & 0x38) {
> -	 *		digic_serial_writel(cdev, 0x38, DIGIC_UART_ST);
> -	 *		return 0;
> -	 *	}
> -	 *
> -	 * But I know nothing about these magic bits in the status register...
> -	 *
> -	*/
> -}
> -
> -static int digic_serial_probe(struct device *dev)
> -{
> -	struct resource *iores;
> -	struct console_device *cdev;
> -
> -	cdev = xzalloc(sizeof(struct console_device));
> -	iores = dev_request_mem_resource(dev, 0);
> -	if (IS_ERR(iores))
> -		return PTR_ERR(iores);
> -	dev->priv = IOMEM(iores->start);
> -	cdev->dev = dev;
> -	cdev->tstc = &digic_serial_tstc;
> -	cdev->putc = &digic_serial_putc;
> -	cdev->getc = &digic_serial_getc;
> -	cdev->setbrg = &digic_serial_setbaudrate;
> -
> -	console_register(cdev);
> -
> -	return 0;
> -}
> -
> -static __maybe_unused struct of_device_id digic_serial_dt_ids[] = {
> -	{
> -		.compatible = "canon,digic-uart",
> -	}, {
> -		/* sentinel */
> -	}
> -};
> -MODULE_DEVICE_TABLE(of, digic_serial_dt_ids);
> -
> -static struct driver digic_serial_driver = {
> -	.name  = "digic-uart",
> -	.probe = digic_serial_probe,
> -	.of_compatible = DRV_OF_COMPAT(digic_serial_dt_ids),
> -};
> -console_platform_driver(digic_serial_driver);
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



