Delivery-date: Tue, 08 Dec 2026 14:35:11 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xavLb-007foD-1C
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 14:35:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D5863205C6E
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 14:35:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rESKlXDS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CSL/65lL";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736911;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=X4Eqk5j28mZD5yLnlRyztVeXG927ge/1MqLlTIXr280=;
	b=apFLGkfdieZSRPjbnlP/J5n046DNyjWrReC7/S4sCm96Yr0q3CWcLC168HkxCNiKO5zHhi
	2fjvvqwrwqhG4lM1yg9/jQlumFy1phWHB9E5dbaYf4I8eVNYqK0MCimYt9Rhs6Son5/KRJ
	Zim2p1LCOrhFxIoFdoj8JxhidEA/T9kbvVYBeWX/tzAaKuHk6N9bEVYdZHJKs7L6JPKA8m
	ACIl5rPg3EdymjoG8P4CBW5imTnhS5Q3ocokJr46hn/vzLtiuC1UEjaSWuwsOdqz/5NOQ8
	a4s44+gHRLDtwj4jJ+V0mngG5G5F+2ikwWpyYV06TIE5/czR7u+B8Q/A2QMEEw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rESKlXDS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CSL/65lL";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736911; a=rsa-sha256;
	cv=none;
	b=UdOkvbCf9XSizVPO4tfYdPtbBMjq8toGRtfwTCa86ymfzPqR+//ypjkwLBGqdeO5ablqSJ
	uZ68dtAjdSvjHljufmK+7GxJ40gUKMhVrAOzGO0KjvFpZ4lf2xhxCVp77FzEXe6JWaczdS
	IjAivvdSLwGLHWisvf7dz3T8tTKVlPP0fAjEsaj3fj676srObBFiAKOf6BvjqeHcs1tfjP
	QOJ/S0X4dyRCB4Fb5UYsHzEO1JDp0CMem0ggvhd16DSb8MoC/pMl28CSHehho25IO0fEJ3
	rswpCUn+rD8BRreOy8IwQlCuKJZHS2tArFR30D/WAh+L8H0BjQbzWB5aTWeQQg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X4Eqk5j28mZD5yLnlRyztVeXG927ge/1MqLlTIXr280=; b=rESKlXDSu/KBHB
	mquN+QsjqANpJjERoT2lMYdQm/bUJnvon1y7yPPStr6lopTVZDSh4FjwmxbiqHXLFCanoAmKq+ihY
	snQrsxlJJQnAZZjvjQf5M4ILHYmBrTnHj3dqrd4h4+DF7TyKGf/ZG3PtMeMspN3MQcNJL8tS28a/t
	TNFk65KEQrUKH2YAwiP+61uNRGo4OLfcSkWN1R1BS+YCzoQqyUZa0jsVptIeo0ewITZpg5OL7DzlN
	yc8hqvMRdetVg9K8Ln5wnZ1UilXyvM7J2+Sj8EAoMu1NzfiGsCnWklppVF6Nv057EBtqstRNbZ2hE
	2pIvDvR6n8vut7N7UMgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavKY-000000095WQ-2ZBU;
	Tue, 08 Dec 2026 13:34:06 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavKV-000000095Vy-478Q
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 13:34:05 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so549309f8f.3
        for <barebox@lists.infradead.org>; Tue, 08 Dec 2026 05:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736839; x=1797341639; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X4Eqk5j28mZD5yLnlRyztVeXG927ge/1MqLlTIXr280=;
        b=CSL/65lLtPlGtensXUabbbHMvds6GNjs7jJCjVg0X8yznK6hbnIBHNeOYz+pnZaJKY
         fRohHTa3wJOEZC2wJhwvghT9TFC+qMKOlfDDNevZdKpU5RUiMvIbs6+4aH1h4/w3nfhP
         RthKvhgp4Mm8qoCQnBvY7P4mmJXVa96vvZVZ4CfTexGpYAT9oiGQRAt7fewBjlG+rHGu
         orVMNzr4uihoM3+CkK/5Y7QEmXFs5Cek3FTa9wha01bQz288BTdg3yh2q7KzNvits9QE
         15fQISJfhm4vp6Y/kK1OnttT1vwDsPGtIWqm7Y9qJS9RZWKE0zC8fHen8sfQk3lktVPl
         Agqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736839; x=1797341639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X4Eqk5j28mZD5yLnlRyztVeXG927ge/1MqLlTIXr280=;
        b=h5xXXfYU52iFmaBbqIMAnfPUBaBtJV1StpxvEpF63gj3+jR21edO4Ht95a60VTd2bU
         7GE7YJYziDQdEH6HOjAxsUPxrdwTlwyL2SvtEF13ovzOpdfCH6KYxO5fSMeWMHzNeku5
         NUDjeFqv6KJUwfB/XFccYEonS7ixIRRJg7fEaAy6gTtv2IXUQZPsjjp3p/X9SdK6Q+EZ
         MyKJBz/1W72oc7Q777PvhG71m7XTj0VPnOYhr7WDBiRoJIeRB2tl0FyeVvGCIb0rLTmd
         vsg6E/2UI1QPxcu1L4fC4RNxEdWADksrNuu6GteEsf03dn0VJzKHDt5IcyeCFqaCOnaT
         cIpg==
X-Forwarded-Encrypted: i=1; AL+hErFqIbmA6gO7Rl9Nb/vIA6rymjVJx4S9xxln3RVwxP4BeVx35sl8Yx/pQhhyMLjcNJ2PxO19x0wM@lists.infradead.org
X-Gm-Message-State: AB4q+uHNUZDk9DoXAi/pz/NgK62i2kBR2PXoyK0JT5m+ykXBdhNArrK6
	MVRtA5HusG8f2TBQoyVwm5zfvQfAbCF5IPZTGX94TxFwagLjT0yDiYCn+kGbJQ==
X-Gm-Gg: AZFdTZdJWvZQzflg2YroM/p9bWiX8r/glnnSwV12+wr6q5/RJZjQ/nhSc17DMmoN+qz
	OGKZKR6dEPl3IzJy9Qw4uxbupbXUM33IsL0x6kv7BfsN3SRGSvtNhXCGvnEY05EfWx/iwchIvSe
	9axIFWgk7PB/V9spP6g8csM8Mlskyxw3v/kEo/m/FwdbxnnJAUGhMyy7uBm1Z1yctuAMydvzIdY
	EU5hW4tsudXLwqEQZcQ/Juke1kktmdVtzTv5omL8AGziaw8nV6RBMNx2Ue4A5E6uSvrVh+vHESW
	VtmP6pswrH7SLF5/17Fh+J3qOBx6DVQlbONLnc1tPn7KdLrWOZtur192ChyHuggbWUhJl043iBM
	woVOGrQo+h//VzHWARFqvJPtukXqfZNMEijF0h1fLcjtsPgPCxJ/BkhYV9u3DRXv8uMQlIqe3R4
	JJqstCeOkndXSlHKN2oxRetu32YJUNvawNmQNT9Ym3n52+dMzjTcjCia8184ABxicUUlPVbQDbp
	q6T19kSeDt4ua90tAJ7+RACPuybK5lDC/Xdj3WrqQh1a+I6a7uATrNdsFp2ReVDWiX2JrDrMRuS
	L/IctqBJ4qCismcRnRCxAhjuK4qtO2Kq39ENnZ3RKJve9nbVVhlPs6pe5l/tNk/i3THw9r9sy8c
	7aMJlk3VlL1MNBXhRInKdmqDKApYK2mhK6XLGw3z4n7zwxqwjvsnlE/wsRY89qID0tqt2nSV1aJ
	Xs4t7QZVq+YlfFJoosFA==
X-Received: by 2002:a05:6000:1886:b0:4af:e519:ccce with SMTP id ffacd0b85a97d-4d1e2360516mr33564383f8f.6.1796736839322;
        Tue, 08 Dec 2026 05:33:59 -0800 (PST)
Received: from ?IPV6:2a02:8388:e6ca:5780:d8da:a3e6:4fe6:19b2? (2a02-8388-e6ca-5780-d8da-a3e6-4fe6-19b2.cable.dynamic.v6.surfer.at. [2a02:8388:e6ca:5780:d8da:a3e6:4fe6:19b2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm31926658f8f.11.2026.12.08.05.33.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:33:59 -0800 (PST)
Message-ID: <25206b64-7584-489b-bd67-e35db01bb43b@gmail.com>
Date: Tue, 8 Dec 2026 14:33:58 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: dts: rpi5: make power domain optional
To: Ahmad Fatoum <a.fatoum@pengutronix.de>, barebox@lists.infradead.org
References: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
 <83ff3f9a-475b-4e4e-b191-fdcfe1075606@gmail.com>
 <73a396c9-bb84-4ecc-89bc-cd543993fcf4@pengutronix.de>
Content-Language: en-GB
From: Andrei Lalaev <andrey.lalaev@gmail.com>
In-Reply-To: <73a396c9-bb84-4ecc-89bc-cd543993fcf4@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053404_088303_E81DA451 
X-CRM114-Status: GOOD (  21.48  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 08.12.26 14:07, Ahmad Fatoum wrote: > Hello Andrei, > >
    On 12/8/26 1:45 PM, Andrei Lalaev wrote: >> Hi Ahmad, >> >> On 08.12.26 09:13,
    Ahmad Fatoum wrote: >>> Linux commit f1f7eb59c418 ("arm64: dts [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42c listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [andrey.lalaev(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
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
X-Stat-Signature: s8s95y3mgd3qiaad5g4th8ym5stomamf
X-Rspamd-Queue-Id: D5863205C6E
X-Spamd-Result: default: False [-11.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FORGED_SENDER(0.00)[andreylalaev@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	FREEMAIL_FROM(0.00)[gmail.com];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[andreylalaev@gmail.com,barebox-bounces@lists.infradead.org];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_HAS_DN(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42c:received]

On 08.12.26 14:07, Ahmad Fatoum wrote:
> Hello Andrei,
> 
> On 12/8/26 1:45 PM, Andrei Lalaev wrote:
>> Hi Ahmad,
>>
>> On 08.12.26 09:13, Ahmad Fatoum wrote:
>>> Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG
>>> port"), imported with the v7.4-rc1 dts sync, enables the RPi5 DWC2
>>> controller. It is the first node in the RPi5 DT that references the
>>> firmware power domain controller.
>>>
>>> barebox has no driver for it, so with deep probe enabled, dwc2 would
>>> now probe with a "power domain not found (ignoring)" warning on every boot.
>>>
>>
>> With the default rpi_v8a_defconfig there is no this warning because
>> PM_GENERIC_DOMAINS is not selected (and no RPI specific PM driver).
>> If I select it in mach-bcm283x/Kconfig, then I see the warning.
>> And it disappears when I apply the patch.
> 
> Ah, good point. multi_v8 enables Raspberry Pi 2-4, but not 5.
> We should still suppress the warning for those that would see it if it
> turns out that there is no issue.
> 
>>> Whether the firmware leaves the USB domain powered has not yet been
>>> verified on hardware. If it doesn't, we should disable the DWC2 node,
>>> until the driver is ported.
>>>
>>> Andrei, can you check?
>>
>> Sure, I've enabled only host mode (according to the official
>> document [1], there is no OTG_ID line on SBC):
>>
>>   CONFIG_USB_DWC2_HOST=y
>>   # CONFIG_USB_DWC2_GADGET is not set
>>
>> And it looks like the USB domain is turned on by default
>> (I've connected Type-C Hub to USB-C port):
>>
>>   barebox@Raspberry Pi 5 Model B Rev 1.0:/ usb
>>   usb: USB: scanning bus for devices...
>>   usb1: Bus 001 Device 001: ID 0000:0000 DWC2 root hub
>>   usb1-0: Bus 001 Device 002: ID 2109:2817 USB2.0 Hub
>>   usb1-0-1: Bus 001 Device 003: ID 0bda:5411 4-Port USB 2.0 Hub
>>   usb1-0-3: Bus 001 Device 004: ID 05e3:0749 USB3.0 Card Reader
>>   usb1-0-1-0: Bus 001 Device 005: ID 0bda:8153 USB 10/100/1000 LAN
>>   usb1-0-1-3: Bus 001 Device 006: ID 0781:5581  SanDisk 3.2Gen1
>>   usb: 6 USB Device(s) found
> 
> Oh nice. So could I have your Tested-by: then?


Sure :)

Tested-by: Andrei Lalaev <andrey.lalaev@gmail.com>


> Cheers,
> Ahmad
> 
>>
>>> ---
>>>  arch/arm/dts/bcm2712-rpi.dtsi | 4 ++++
>>>  1 file changed, 4 insertions(+)
>>>
>>> diff --git a/arch/arm/dts/bcm2712-rpi.dtsi b/arch/arm/dts/bcm2712-rpi.dtsi
>>> index 1ee16ba527f1..9da7b2113763 100644
>>> --- a/arch/arm/dts/bcm2712-rpi.dtsi
>>> +++ b/arch/arm/dts/bcm2712-rpi.dtsi
>>> @@ -12,3 +12,7 @@ &clk_uart {
>>>  &sdio2 {
>>>  	status = "disabled";
>>>  };
>>> +
>>> +&power {
>>> +	barebox,allow-dummy;
>>> +};
>>
>>
>> 1 - Using OTG mode on Raspberry Pi SBCs, 2025
>>
> 


-- 
Best regards,
Andrei Lalaev


