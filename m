Delivery-date: Tue, 08 Dec 2026 13:47:07 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaub5-007f2J-0Q
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 13:47:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5D112205BED
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 13:47:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QiMNWxPF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ebKbMi6p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796734026;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=4ud6hRBFiXKt26DtRBc776D3dPuY5Crq2OoyNcrHrms=;
	b=YIwDTM0ejuEqQy5XT8Qo1mCJe6GdNht6PpaDEa93wwJ8o1BwZfnRalqS2QjD5RPCC2b/DC
	mjLII0hgDhJuCdGdp04BA/B2HAy7I64KcTFTbGzHDv8JYEqNo6o0VWNbrQ/Vul3mhyqvj4
	Q9Mj+XhlkzdYlT1mutE7AQzh95V3E7R/3CgJLRAEUppSUV3yuLvihFmYZMWxt3HJHnji7j
	8h5lhGMTwz/2DC2GzB6ahLBh5fwdaV0IWikjTN7dzY7sM938t40MHx0IM01TfVDQ0xoM+9
	ZIpQ/pidT4fVVRKB3oih6r8xgz+oQvYZ+8xBzw1hUSbda7CKnQy/HQd/B5u/Kw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QiMNWxPF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ebKbMi6p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796734026; a=rsa-sha256;
	cv=none;
	b=EVD2zmITgQjUEP4kas4Yb+vKNL5+rHpCeAaCGaRHB2uT0gE970cYjmQGV/oFgOT2rwlkBg
	mOG9DQ0u/PQvNT2M4EhQoEs+yXIb8c842AmB3bhTT1WZwufKrAi3hzC28DuI9JqzJtxiZ6
	8DfKwiIU5Z4Bh23SdjWILUdmGvVxe/2RNr5MEQWVVj6KcuLWS5xGwPWbn24PM4mQ9gkTvo
	YB6QDXYlBK/t/y6Ao7kkymyN/ihSkp8p15kb7/vDl2sKOat+q4RlKcADCRHinMOeSgvI5k
	2s7oRNMUYK3PqN6yPh6spk/al/xe4op4gjOwkHRmkbVL6+LBpr/QspaaKp3dHg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4ud6hRBFiXKt26DtRBc776D3dPuY5Crq2OoyNcrHrms=; b=QiMNWxPFTGtdpA
	cYMcHhakdpukBfpzR8kNQIiLai9SQbGgocBZfLrvgNBjd0c9v4Bo3ERlN4UNIyvRVzvu4dHJS/9f9
	rooXZIgv5Htbgg0BjZKtTjBSCDZgf602PpxLjaZspqp/iKf3PLypxzJp3gqCbVpMgrTzteqPuv5Dn
	wIRC5E/9hWBBJBmVTWuh2Jnqu9pi6YUTKm9PHt2zm5bNE73A2sZftkWT254Bw1cJ0YUYBDED690BZ
	uqemJY4Elxt/Us458XHCKojSmutCJnTo3sazM9JbQu+1NqLaVHcgtGKGCeU4DuQXulizjPG1UXHZT
	tnQ1Cs7Xlv/3km7IzvDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauZo-00000008zYf-2VL3;
	Tue, 08 Dec 2026 12:45:48 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauZf-00000008zV6-13UO
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 12:45:40 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so39260375e9.2
        for <barebox@lists.infradead.org>; Tue, 08 Dec 2026 04:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733936; x=1797338736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ud6hRBFiXKt26DtRBc776D3dPuY5Crq2OoyNcrHrms=;
        b=ebKbMi6pzIcL8FxQIIcDla5UszIK9+3nRrJU70gleWu7MLnDTzAH3AYGaUUUI41Xa2
         Kf1abCTwXQs5KRpGMBh/fw8TQHRsCfyO1hkuF7G9tR0X9D0rvmAZnZgsQHztUx9JNWlS
         InfPAYCRlrgA0H7KdAaJIbh7tmJz7t9gwF9bZGOYKYpE3+Qz99T8HcXkD0yEniZxLFNs
         VFAuxQTDHsIlqHqVC7dXNvQ+YOw05rk6NCh3elDQRygTjJurifzCmMoERMpkrNCihvWQ
         +ZQ/JoNSFPXMnVMJUes/S9pbERAd75R+ioexG5dQfcK+NiT2hUudoUBEQqS6d5dgONJH
         +FPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733936; x=1797338736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ud6hRBFiXKt26DtRBc776D3dPuY5Crq2OoyNcrHrms=;
        b=Dzc8OquUjKxJOMJyXA3ezNn/WUDnUszQYoTVz85jMxY/uAuLnw1odgg8Ec7QDTsaP2
         a0gswSUHloys+tH/ci3Hers6a67BB+VUva2BxJ1HPGkxhBP27EjBvQc+N1wlkWaegjic
         Ca01gBfW22kulRRKTqxBQgwr5LbGU6Xg/lTTsnAUrSFAvJ7nqFMjtrR3zHTHqbinImkT
         bzp57Zt2KH3weZKNEnnoVzXD2L7XzGfpccNMRLOvDTfWoFZhPjxm2qTrhhyHN78bzpCd
         zv8filXTonk11VRrxfXtU8l+4at22bEFBS70sAlNDxJZWW0vmQeWN2CEjfdtE2JklH6m
         uWTw==
X-Forwarded-Encrypted: i=1; AL+hErG72buS/1xadEtudU/fRE+edjmwQPVwQ+yUaU0Zglol0k1jMcZApfcl05bRP/cbczd9b/F14wzW@lists.infradead.org
X-Gm-Message-State: APuU4Z+KnPKCy396u0UNjDrac559v74HOPMOSdgUVoQ9ftuMG7Ctorhk
	7327IdDgnxSoXsNe976p4hfges5/tiGhbvoPe7KpjderA5dm4MCKm9YCX3ialg==
X-Gm-Gg: AZFdTZeJvD1ZEwLBzray7m4NSUtGgknnXtkkFOxFIQWtk2MeHVBP0eBe0DP4KXZ8zIV
	YgSnZh7/orgKuVBZ24qQGHqg2Op+A82VnfyQ896Nzdl23oykInCnt6DspfzIKErenkR00Q80j+q
	VbaiZymm6wluVTH4nL9v7StpjbfFNKpH1fnw/nseS8BLMf+ceBd3uR3YayJafaR5Y6STzsKr+kJ
	csAVd6vPjkS6+zlkaikoO+iKccCPKGzZUTkGFwwbLbnAOp6QBVrdVDuwh+Z8QA4PH0kEuBadXOx
	YaMnZa9ckuh4KHzOHP9evE9eWsqSiHOWUj4RHn6W67u4mKYrj/aIsQxLG50J3EMiOeQ7EYo2t+J
	fUvB9gFZzzEZCKhwu90Q5YKlfYt08VeUfRsYrk7N5E5VPHRRJufIImtjK5g4NRM40OBHjNrQh47
	LQmXohfbHh+86q8VIfuy5aOzN7e6KfxLZdHUnjRKtCtoSXn0Bk7kmri2VRWl7w6lg9mGbFvd8O9
	sRnYmhfiubPA8kcJP1qdKUXwombkE2yBut/R01YUUAsLwm+oN0IiAIiq/UOSh2fsq+oKKT9/+Kp
	KNmaulJRkV6PUfXo7r3BCpEKYJ4q3UyX3XF8g9X5AETilfhdUVFFugLtOcL/2xpLZQE9eIkGgEP
	yCd0Wf5IosU1WlN5SZWxixMgsnuZhAg74UQcfgLrzoG3T7Vb41cCQ/Q6akWVRglhF7FbvYll+W+
	GXPiZK5Irxpe9Av6vT8HLQCDIrbfrQD7SV+35SIgrX9D9kUGymrelESQ==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr272579915e9.5.1796733935467;
        Tue, 08 Dec 2026 04:45:35 -0800 (PST)
Received: from ?IPV6:2a02:8388:e6ca:5780:d8da:a3e6:4fe6:19b2? (2a02-8388-e6ca-5780-d8da-a3e6-4fe6-19b2.cable.dynamic.v6.surfer.at. [2a02:8388:e6ca:5780:d8da:a3e6:4fe6:19b2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30220sm70469945e9.7.2026.12.08.04.45.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 04:45:35 -0800 (PST)
Message-ID: <83ff3f9a-475b-4e4e-b191-fdcfe1075606@gmail.com>
Date: Tue, 8 Dec 2026 13:45:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: dts: rpi5: make power domain optional
To: Ahmad Fatoum <a.fatoum@pengutronix.de>, barebox@lists.infradead.org
References: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
Content-Language: en-GB
From: Andrei Lalaev <andrey.lalaev@gmail.com>
In-Reply-To: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_044539_312982_5DA6DCFD 
X-CRM114-Status: GOOD (  20.50  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, On 08.12.26 09:13, Ahmad Fatoum wrote: > Linux commit
    f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG > port"), imported
    with the v7.4-rc1 dts sync, enables the RPi5 DWC2 > controller. It is [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:335 listed in]
                             [list.dnswl.org]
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
X-Stat-Signature: ej6yb1uroinfcozgz3f7gccennujig8k
X-Rspamd-Queue-Id: 5D112205BED
X-Spamd-Result: default: False [-11.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::335:received];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	FORGED_SENDER(0.00)[andreylalaev@gmail.com,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[andreylalaev@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1]

Hi Ahmad,

On 08.12.26 09:13, Ahmad Fatoum wrote:
> Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG
> port"), imported with the v7.4-rc1 dts sync, enables the RPi5 DWC2
> controller. It is the first node in the RPi5 DT that references the
> firmware power domain controller.
> 
> barebox has no driver for it, so with deep probe enabled, dwc2 would
> now probe with a "power domain not found (ignoring)" warning on every boot.
> 

With the default rpi_v8a_defconfig there is no this warning because
PM_GENERIC_DOMAINS is not selected (and no RPI specific PM driver).
If I select it in mach-bcm283x/Kconfig, then I see the warning.
And it disappears when I apply the patch.

> Let's mark the power domain as optional like we already do for the
> older Raspberry Pi boards.
> 
> Fixes: f5b398d1ff53 ("dts: update to v7.4-rc1")
> Cc: Andrei Lalaev <andrey.lalaev@gmail.com>
> Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> ---
> Whether the firmware leaves the USB domain powered has not yet been
> verified on hardware. If it doesn't, we should disable the DWC2 node,
> until the driver is ported.
> 
> Andrei, can you check?

Sure, I've enabled only host mode (according to the official
document [1], there is no OTG_ID line on SBC):

  CONFIG_USB_DWC2_HOST=y
  # CONFIG_USB_DWC2_GADGET is not set

And it looks like the USB domain is turned on by default
(I've connected Type-C Hub to USB-C port):

  barebox@Raspberry Pi 5 Model B Rev 1.0:/ usb
  usb: USB: scanning bus for devices...
  usb1: Bus 001 Device 001: ID 0000:0000 DWC2 root hub
  usb1-0: Bus 001 Device 002: ID 2109:2817 USB2.0 Hub
  usb1-0-1: Bus 001 Device 003: ID 0bda:5411 4-Port USB 2.0 Hub
  usb1-0-3: Bus 001 Device 004: ID 05e3:0749 USB3.0 Card Reader
  usb1-0-1-0: Bus 001 Device 005: ID 0bda:8153 USB 10/100/1000 LAN
  usb1-0-1-3: Bus 001 Device 006: ID 0781:5581  SanDisk 3.2Gen1
  usb: 6 USB Device(s) found

> ---
>  arch/arm/dts/bcm2712-rpi.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm/dts/bcm2712-rpi.dtsi b/arch/arm/dts/bcm2712-rpi.dtsi
> index 1ee16ba527f1..9da7b2113763 100644
> --- a/arch/arm/dts/bcm2712-rpi.dtsi
> +++ b/arch/arm/dts/bcm2712-rpi.dtsi
> @@ -12,3 +12,7 @@ &clk_uart {
>  &sdio2 {
>  	status = "disabled";
>  };
> +
> +&power {
> +	barebox,allow-dummy;
> +};


1 - Using OTG mode on Raspberry Pi SBCs, 2025

-- 
Best regards,
Andrei Lalaev


