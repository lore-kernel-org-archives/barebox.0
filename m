Delivery-date: Tue, 08 Dec 2026 14:08:29 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xauvl-007fGl-16
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 14:08:29 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 908C42016CA
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 14:08:28 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gXzZL1w7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=atV3ofiS;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796735308;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=WijKw3wlAbjtmzSo9sJU3QcBQECYi4JvkwWvTlq3Jcs=;
	b=VSlvpmI50N+6PKgGdDDaG0R3IC0qbvPC9YsWbew4cwWCShrDh82gcRDyv1b56xNGe8dimu
	ZsUftrPdpVII398WcjHPqKISb/JKfnWuxiKgS+T/rQGs52OMQKXPSuWt3zG6r6PDfexclB
	ceHw5CK9NX3nZS9seLCtK1pN73oSLbgqK3Gxp3/mT09spoINFM8DjA2J27VZiRYUQMUmw6
	lah40QbEPF4/qWbhlif0DSg/pRO8jVLCnm1vcvymF+ns91/rOH4BJ5oFOLLJCOMajz7wRx
	0r2y0UWNmPNw7whcBOoy/E/g6cPmb+GKQqpBxxOupnYQAp2eyGRck3wDk0s5UA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gXzZL1w7;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=atV3ofiS;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796735308; a=rsa-sha256;
	cv=pass;
	b=UYYMnwvAoTd68T5Om5hLXQjwyNgmoC3Fn03n6Tclhb0qopuEXohe4TWNWD0pEkJ+j1atEg
	qvu5M25iX83XmBbX+QuhhN/wJopP7JaHHs360NG84qHbhJ7SHWhKsbmTePMCDTXyu1HMmO
	kYmzgAML7d4zXnIS6repukWa74y3zMxk+C78ZJpmPleiDUmTvDDRf3FNBmhUEKYl5jz+b+
	Vk0n8cuM7dxmg27Wk1zC1qZIEPGqroZJ+ycB6FZwQYzn72dm7Koi/IAZ7mbRag6621NKZu
	qlf1465LdpvDYU3a6s+B+6y5jJJTPlTjzeeNODhQfsYMuOdtboMt1TfftOiyQw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WijKw3wlAbjtmzSo9sJU3QcBQECYi4JvkwWvTlq3Jcs=; b=gXzZL1w7rCf6cg
	v1Rx1dfpQw78VEBsUnpavMChpveZs8MacqF/KBYJPJbDnUUzHSRKlMOc20d3xUKJ3jbdL3edT7J1u
	wz6K7R9/fxxbO36Aosqj2ySAEJuFnrO+Cnv2hjDF0ceLZ7BI+XiKSUTXy5yA3FY6yOuPSdDu8UkGJ
	R5HImRPpeevwTgXnTfLUzi701nwvLhxsUNafiQ5a2Q0G6TDjlxA3E6+UhyvIXJLOhTLc0dS05hkGx
	3f7u1pMl22nY/qR014UanSY3CesZzVkoqseIYmfOZsUDxoBdHV0H8HzjwQqplubgLCGwS657JCRPh
	Lvi3Rjs3tIFoPdWciqVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauuZ-000000092nn-1BLY;
	Tue, 08 Dec 2026 13:07:15 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauuV-000000092n1-2v2v
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 13:07:14 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6F16C201ACF;
	Tue, 08 Dec 2026 14:07:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796735228;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WijKw3wlAbjtmzSo9sJU3QcBQECYi4JvkwWvTlq3Jcs=;
	b=atV3ofiS/QekR+zuxxrSz6xJNgZKaLAYEmTepfOdIOc1QHDaYGZzriK6SgrDPGTkHrQ+vH
	u8wOCs764OzqBhmM9LtoumJ0RczHySkaKAtOpNeC7/H4w0F+gNY/y0r5Jy+eKq8RAE7pcj
	zfaLuYMknLL0fSuw6aLN4YO1RgiyHR/IVB9rIey9m2eQTsKgjxyryROJKTgDBcDO5BwTl5
	6by3aLc1kuXuKAGLKE+NJxINoBlI53tK7Xrz5mgpLle2+JN362SYhSvypwSan+N9oC/DKc
	SB+Ntf6xKFn/G2kYhPVGsuzS2U95tDJDqVQEEmYHdpSIfvoOh41yUWTWfvKluQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796735228;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WijKw3wlAbjtmzSo9sJU3QcBQECYi4JvkwWvTlq3Jcs=;
	b=OmOXOsCegtSD8YjJbvVGHEQEN/qYmkZyn7aloDWZ84DrSkfVtoH/FG5oTqzwniATxe8isL
	tPXEtSvAIcOgtLm/E6Lms2Tl2PbQOcGtD9cjRnpDai+6HCT1YNNPHpjvsKKn2YF4z3ErJi
	lp/wRA29vlhdvnC3cvg7GezDbhFMtiqmCMTW2nFWmpSp1W8VZFgxWFeCM85u6NMndn2aoH
	SH91Dl1JX+Bc8LYcQaSfOm9V2UPuHIoksy/ve2vXI5FjJOnLhUNLp+iN9HIg5NcC+VOeuj
	oej3bVIUZ0TlM8yjwiFRiPFEopjfQ2V5cF79MMg+AdQF2u3FSJyNzAVK1/IXaQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796735228; a=rsa-sha256;
	cv=none;
	b=bCDgdfK30Pg9dPy3kORUA7loD3UMTIjJxdNx6z6i8qRUhy7U9w7y/fvdpRRC3VaU3okLaK
	XcCEE6G8o+4cpn4fk+JWqIMM7TSB4UwOuV6hH3jkZyyLM9UgL31iClGSBv/PH5Kly2pYDu
	oW//CbSBxmZi2//spIOGWyKC5RZEGaDy7Qv86/FPCIy30VOKiWzuDaBvW7fgmFI3A2myHM
	KJFyqKrluhyh7bpxgGL5EvWvk7wpgdgTD9jXKQea++rUeESMadIjP2uBSyyQ8GSJjTcYwW
	ZOyUMQNEFwCQtXULiUIeT5KGOmPkOT5eEH/M600kdQkhhpU4kpiOll/NGnrvug==
Message-ID: <73a396c9-bb84-4ecc-89bc-cd543993fcf4@pengutronix.de>
Date: Tue, 8 Dec 2026 14:07:07 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: dts: rpi5: make power domain optional
To: Andrei Lalaev <andrey.lalaev@gmail.com>, barebox@lists.infradead.org
References: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
 <83ff3f9a-475b-4e4e-b191-fdcfe1075606@gmail.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <83ff3f9a-475b-4e4e-b191-fdcfe1075606@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_050711_997691_C351B6A1 
X-CRM114-Status: GOOD (  26.44  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Andrei, On 12/8/26 1:45 PM, Andrei Lalaev wrote: > Hi
    Ahmad, > > On 08.12.26 09:13, Ahmad Fatoum wrote: >> Linux commit f1f7eb59c418
    ("arm64: dts: broadcom: bcm2712: Add USB OTG >> port"), imported with the
    v [...] 
 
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: 35drqzp1dmmr1dh9ss7ipti67n7aqp7y
X-Rspamd-Queue-Id: 908C42016CA
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:andrey.lalaev@gmail.com,m:barebox@lists.infradead.org,m:andreylalaev@gmail.com,s:lore@pengutronix.de];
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

Hello Andrei,

On 12/8/26 1:45 PM, Andrei Lalaev wrote:
> Hi Ahmad,
> 
> On 08.12.26 09:13, Ahmad Fatoum wrote:
>> Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG
>> port"), imported with the v7.4-rc1 dts sync, enables the RPi5 DWC2
>> controller. It is the first node in the RPi5 DT that references the
>> firmware power domain controller.
>>
>> barebox has no driver for it, so with deep probe enabled, dwc2 would
>> now probe with a "power domain not found (ignoring)" warning on every boot.
>>
> 
> With the default rpi_v8a_defconfig there is no this warning because
> PM_GENERIC_DOMAINS is not selected (and no RPI specific PM driver).
> If I select it in mach-bcm283x/Kconfig, then I see the warning.
> And it disappears when I apply the patch.

Ah, good point. multi_v8 enables Raspberry Pi 2-4, but not 5.
We should still suppress the warning for those that would see it if it
turns out that there is no issue.

>> Whether the firmware leaves the USB domain powered has not yet been
>> verified on hardware. If it doesn't, we should disable the DWC2 node,
>> until the driver is ported.
>>
>> Andrei, can you check?
> 
> Sure, I've enabled only host mode (according to the official
> document [1], there is no OTG_ID line on SBC):
> 
>   CONFIG_USB_DWC2_HOST=y
>   # CONFIG_USB_DWC2_GADGET is not set
> 
> And it looks like the USB domain is turned on by default
> (I've connected Type-C Hub to USB-C port):
> 
>   barebox@Raspberry Pi 5 Model B Rev 1.0:/ usb
>   usb: USB: scanning bus for devices...
>   usb1: Bus 001 Device 001: ID 0000:0000 DWC2 root hub
>   usb1-0: Bus 001 Device 002: ID 2109:2817 USB2.0 Hub
>   usb1-0-1: Bus 001 Device 003: ID 0bda:5411 4-Port USB 2.0 Hub
>   usb1-0-3: Bus 001 Device 004: ID 05e3:0749 USB3.0 Card Reader
>   usb1-0-1-0: Bus 001 Device 005: ID 0bda:8153 USB 10/100/1000 LAN
>   usb1-0-1-3: Bus 001 Device 006: ID 0781:5581  SanDisk 3.2Gen1
>   usb: 6 USB Device(s) found

Oh nice. So could I have your Tested-by: then?

Cheers,
Ahmad

> 
>> ---
>>  arch/arm/dts/bcm2712-rpi.dtsi | 4 ++++
>>  1 file changed, 4 insertions(+)
>>
>> diff --git a/arch/arm/dts/bcm2712-rpi.dtsi b/arch/arm/dts/bcm2712-rpi.dtsi
>> index 1ee16ba527f1..9da7b2113763 100644
>> --- a/arch/arm/dts/bcm2712-rpi.dtsi
>> +++ b/arch/arm/dts/bcm2712-rpi.dtsi
>> @@ -12,3 +12,7 @@ &clk_uart {
>>  &sdio2 {
>>  	status = "disabled";
>>  };
>> +
>> +&power {
>> +	barebox,allow-dummy;
>> +};
> 
> 
> 1 - Using OTG mode on Raspberry Pi SBCs, 2025
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



