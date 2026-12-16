Delivery-date: Wed, 16 Dec 2026 10:09:13 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl0b-002VN4-2V
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:09:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2BE5A20210F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:09:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Lzyq7Icx;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZBGtbbLP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412153;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=rSFzWKqu6n5SCx8S//4y1mLtmN3T8UCCWNeWq8pb4Ng=;
	b=g5/0+UAuhXh7P7+957RbbOj4p+ZH5012I8+btGlORGACgq8gq87w4TO1slTbAwe4uR/06S
	mV22bsNYdIwKrMqwtcimvBO6Fl2QsAO4zHi8FnHjnn2oY4KfHU73Czcb7VUkRAhpgIlVFQ
	Q72uicldERtWiH0LOxFaXfmv+9I6jcZoG5BGf8X2vFddnK6GMMshYgkZQHmadicOL4fSsu
	DuP4BOgtSvpDVjgDBgCVebOirHQMWGq3nJhYrPPFK8Hj8+ZlE9tM59qNgWBH11xFJ83H7x
	i0iRW4jZKhTYXDLeQ51TptXJvB3mLeusdZCtv3rRsUydwKo2Sqmwa3oHE/QYkg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Lzyq7Icx;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZBGtbbLP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797412153; a=rsa-sha256;
	cv=pass;
	b=XUO7HjR3EH0pQd8rzUU4SZUTDdjTxdm1nqVGLGqMOuMH4pxnvnCoXHtTytIabe7YagHCET
	YVUD3C/eUrRbs5RY+RKktclRMGE1/cx/rBfSYx3PXNrMlONsvRmG/JUrrIndtwU3M4nKZA
	fDNM1WM3BrMuJo+UnfoM4n8WvyATEpU/OITDA/tIRrnFvuy/Df+pBoGjQqUGruNqMgFJDE
	+jVOhn8jOM9uWOQFqDrmM05MGBPjlCIZaZ6LqImKQ1dyyDsRKsaoxL1DgO2v57FCEPSEXS
	jRNlQuh6vcs3+YtjFa0cIhA9fG5Cyf9vPCQlJlsums+DViTkJtr7FV+1kOK9Rg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rSFzWKqu6n5SCx8S//4y1mLtmN3T8UCCWNeWq8pb4Ng=; b=Lzyq7IcxCLFaUB
	5hWwvBwSs0fVfBbuRVyZQ/7vaHL0LMMIoqyt053SzPktZjpGXcAZeimHCk9WbdUpIdwHtsfSLy6sw
	EEb5iMxEZ+/9v06/7VfdTYtNec4aNqvN/VftcTpTBjWaQD/dulOj/5srEqEMqJJiLL0Y7EJUJjj/g
	bR1I/NG9sIPHpHIV62yLnz+Wnm859C2pF13GDSzN3pnFKTepaK8uAJ7il3zQ/mkCl/leD35UIbjT2
	BJ8Sr8ehHUBuQo+/NwHAga8+3Sz8f6c0LmhIm4/NB2jiEJl7I7OM0kM8jC61zuN0PTuhxlJ48Y71s
	YkMzyJW+hV/xYwqUixcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkzc-0000000D5Or-0Hgv;
	Wed, 16 Dec 2026 09:08:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkzY-0000000D5NY-3sBG
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:08:11 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 092B1200F7A;
	Wed, 16 Dec 2026 10:08:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412087;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rSFzWKqu6n5SCx8S//4y1mLtmN3T8UCCWNeWq8pb4Ng=;
	b=ZBGtbbLPkQygYlIqJEx/KitZnKo+/rFyHPoFBjpShqy3Ff/p+TJX8Uz6yA/tSlDUqsd974
	kotlRXTLgsbk8rd5mGUi+v2E6oKKSD0HQ05DtuAVoO62EoZ9H3Xu0jl9NRtM94oFHyrgTr
	rBk6TUoCq9PrIYkdOOts67tbxJ+j4vr9t4XMOed7WRbzvj7K8y7LAOgB8HYCv75Kr3ols/
	xhtdAeWRVYKmYRoLfcdZ5qyP5kbeFc4oJZ8LuiQ9mYJp4u+l5562Mj4/aTozvoSbxBKRDC
	IOH/1mgYLLpnsylS/7/7KpbiDwrHimBzMOoccIvhde1166vlwW7Jp6WG/T4tVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412087;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rSFzWKqu6n5SCx8S//4y1mLtmN3T8UCCWNeWq8pb4Ng=;
	b=I/PwHr15lVIApeRzSIzGk84i4X9fHEzHp0oPKnUb+udLXni/iNV3N8KH8FV+J4iQLEbx4Z
	h/l7yPGbpTXn2s8md3Y5bXiaG1+LcuUEXAdoFJKuXAAOzzWVHaDBo2lDlCdHP2NtDIKZ7B
	As1AqxTJ/NEAQs0Vv5Yrd6GBNHoo4cJpoj5vYyrQjB58rEFZUdkgBUw06xzEJJC+A8yBU2
	dN1iHsla6OPK1KGx5UUlt7SwI+QrgJV1YA8AET1vnlKqZ73QRa0mTong1uOKq/LymS0oaI
	0omdbQqK1C0APZWrP3ktKs6FVUwNohMOS0QuotCxMJv/YZppB3wRPWcQVzCJkQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412087; a=rsa-sha256;
	cv=none;
	b=W5qNDcck79+R9gyR8nRkZUxJH4+vJHcHesAAMORDM0LnqbDRSy8COwR640pKZyIxVhctm4
	gHSGwk65RuRC6cY5L5pd2dXBXJnGSgJz1qaLvgZtfob4YFC/cv0cDBsBZjC+bFXtmcg9Ky
	F+RHHqmBENvQT3foGW2Hrz/NkIWl8Mo5ENMbouUCzYZugFx1ZjZnO565aFv+0DNQfRFISm
	DNnNAzBEJAb+cRr+8IN9qYuqboArwq693oB3XtbMKqi43Y8GqHnPOS1uT/+Q9sozCCGowk
	EZjJICxAyVXO/M3JrRBv5u/yXF6syo/eQutEfJ3uEcHpJY1GB3KqqG6rFEoTpQ==
Message-ID: <02501d1a-b6a6-4862-8805-379b9247eed9@pengutronix.de>
Date: Wed, 16 Dec 2026 10:08:06 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/17] ARM: mach-types: drop machine types of removed
 boards
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
 <20261215141036.2225194-8-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261215141036.2225194-8-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010809_121775_427D938C 
X-CRM114-Status: GOOD (  21.59  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 12/15/26 3:10 PM, Alexander Shiyan wrote: > The machine_is_*()
    helpers are all defined with a CONFIG_MACH_* guard > where the helper is
   empty when the board is not built. A number of the > guarded [...] 
 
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
X-Rspamd-Queue-Id: 2BE5A20210F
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
X-Stat-Signature: 3ezk6b1gadsxykfgrqd3zja1i1ryomhf

Hi,

On 12/15/26 3:10 PM, Alexander Shiyan wrote:
> The machine_is_*() helpers are all defined with a CONFIG_MACH_* guard
> where the helper is empty when the board is not built.  A number of the
> guarded symbols no longer exist in the tree at all, so the corresponding
> machine_is_*() helper has been unconditionally 0 for a long time:
> 
>   CONFIG_MACH_ARMADA_XP_DB, CONFIG_MACH_BCM2708, CONFIG_MACH_CCWMX53,
>   CONFIG_MACH_CSB337, CONFIG_MACH_MX51_BABBAGE, CONFIG_MACH_MX53_LOCO,
>   CONFIG_MACH_MX6Q_SABRESD, CONFIG_MACH_OMAP3_BEAGLE,
>   CONFIG_MACH_OMAP4_PANDA, CONFIG_MACH_PCAAXL2, CONFIG_MACH_PCAAXS1,
>   CONFIG_MACH_PCM051, CONFIG_MACH_PFLA03, CONFIG_MACH_PICOCOM1,
>   CONFIG_MACH_VAR_SOM_MX6, CONFIG_MACH_VMX53
> 
> Remove these dead blocks.  Two callers have to go as well, as their
> conditions were compile-time constant:
> 
>   - at91_ether: the CSB337 MicroMonitor workaround for the "wrong" endian
>     Ethernet address order is unreachable, keep the regular word order
>     and drop the now unused asm/mach-types.h include
> 
>   - stm32mp13xx-dk: the early return was never taken, drop it and the
>     include
> 
> Note that MACH_TYPE_OMAP3_BEAGLE stays: the beagle board uses it, and the
> OMAP3 board support selects MACH_BEAGLE, not MACH_OMAP3_BEAGLE.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> ---
>  arch/arm/boards/stm32mp13xx-dk/board.c |   3 -
>  arch/arm/include/asm/mach-types.h      | 192 -------------------------
>  drivers/net/at91_ether.c               |  25 +---
>  3 files changed, 5 insertions(+), 215 deletions(-)
> 
> diff --git a/arch/arm/boards/stm32mp13xx-dk/board.c b/arch/arm/boards/stm32mp13xx-dk/board.c
> index f2cf995e16..dc8bbe9966 100644
> --- a/arch/arm/boards/stm32mp13xx-dk/board.c
> +++ b/arch/arm/boards/stm32mp13xx-dk/board.c
> @@ -3,12 +3,9 @@
>  #include <driver.h>
>  #include <init.h>
>  #include <mach/stm32mp/bbu.h>
> -#include <asm/mach-types.h>
>  
>  static int stm32mp13xx_dk_probe(struct device *dev)
>  {
> -	if (machine_is_pcaaxs1())
> -		return 1;
>  	stm32mp_bbu_mmc_fip_register("sd", "/dev/mmc0", BBU_HANDLER_FLAG_DEFAULT);
>  	return 0;
>  }

I am scratching my head why I had added this obviously pointless check.
I guess I was testing that the macro is indeed defined and forgot about
it...

Thanks for cleaning this up!

Cheers,
Ahmad

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



