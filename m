Delivery-date: Tue, 08 Dec 2026 11:52:45 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xasoP-007dAS-30
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 11:52:45 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2348D205BED
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 11:52:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UNdM6e43;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="MH8DXi/l";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796727165;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=E12j3Yb7pGiiaXBbjxK9a5tQsr68y/OBlvahDes/c8E=;
	b=MqJKswPFu+Cuj8RU4zP4mBk7sHnFoE/oc1vhBc31ZbHseabqqLritkQTYkQVO3OgzecMJG
	Wlosx4LblTejRhPzsbhxIiI9tsQJE6RgKz2ovHoQ6MWuCveMeH/yfBQOyms0rHjLGT5kCg
	JcCpUmVP9IsErmLA0OVfHq/V466nkdN9EHrKkasRMrmErU9hmEF7rLZLoWKlT6IePMO6u6
	G/UMHexnO5UvPxe72Ha+SLJ4MVBp0NoIzdXrJPuTUFq2WiGKAyrufo05RfBIkaXaaKk9Z7
	6IaFTl9ikdY5hYwriAeLKKdcko3teCJcG4uHDpwdTOSGywK/uwp4daantFqVNA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UNdM6e43;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="MH8DXi/l";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796727165; a=rsa-sha256;
	cv=pass;
	b=Bd+49RNbY2hHY4o1GqBEdU8iP8j2Hmwb/us5+IaAMLsGtvc0QoXp1cDvw5nw7IlPw2E9LN
	GVW1/sl+lY0i/CLse/WafLsUZevY0CZfwMIPcnN9rLM8R6e2NGpX2Ik7+Txl1cld3E+Dyn
	mazWHN31AqoxzjO0+H07L4NJKoZ63qnI4fGK41s4HTHz5qhuNZhUQ5cgzt0GJvodDY35NT
	sn7kdgYnvxNI0q7hROav8HP83e6C4yMLPfQ9ZXkrn3fVD2tBAfFM3ua836Nbfp1FRwIzp5
	arDGJqG3m0Bq234AWIVKygOJnGZUDLRJtXAHR1WYvMmT82uTA8BHs+dsag/BkA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E12j3Yb7pGiiaXBbjxK9a5tQsr68y/OBlvahDes/c8E=; b=UNdM6e43DibZfR
	ER9n0AtGdCFTRn81PtCCsdf2bqyqCIJm16xKP+2+BJqw5Ke1Jux6e4uBbI16b8Uu+FPGpr1UjFjba
	7DPI9dYSZ6IPjtAy6GsoCT7wSLcscAXnlltoY5VluDiooQ2TOBwmpn6ayaavl1fQdGmsgqgq1bIIA
	FZxWZvSTslQpZT0Kc/2VgPugKrzQXlTZaykILNyEv9hxyFI+yQEMHMLuklknDD7o5CR/NZvmr2psZ
	dxM670fOzd2Jp0UUxwi+85W3re1diYkiNkcVetyTFUlMTgb7Vnm4ffqiXImK9XqKomJWbJNmvmSvn
	czkRACqY5dBdcmlGUU2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas6g-00000008imi-0ajV;
	Tue, 08 Dec 2026 10:07:34 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas6d-00000008ilt-1THe
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 10:07:33 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 87E8D205BD6;
	Tue, 08 Dec 2026 11:07:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796724449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E12j3Yb7pGiiaXBbjxK9a5tQsr68y/OBlvahDes/c8E=;
	b=MH8DXi/l/j3Ga+/8TnO6pLGx/7XJrcmUKwUTJasu3nZqsy2DDxUSzmUL7iORKGQydazIzm
	fKuBqSiZ0Q8LnjmnV3+ICpcc5ITZ+KLMncm5inErcqYr3DuDFxgju/xx1uOUwe+zc7gIR+
	5h1umgXzu92VdZOeMhvUDtgwzMKuM2IVHhbOPeSYLj9gtoVsJhQj4aNemd7e42jkjheJ7n
	3/h3DiVH4bgQTxPOZPQyTMa6Xb9uy8c1bD783AAbcbNf35J4GqDgyE5A2LKk2skitqD/K3
	teKTjxaibqZCBBcAaEzG+/5TJTVCDMcq+aTAKVEImvTCEB1v6wkpkpCEE/YPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796724449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E12j3Yb7pGiiaXBbjxK9a5tQsr68y/OBlvahDes/c8E=;
	b=a0xXHdV+MeSXv6Nkin5Huznq+0TjXxf61ACuUDD96GXOUippoMpxcblUSv8wGTYQfGp19t
	9tDYtO7zwSbf4eECJMJ/v77PxfK6ZNEobzplOZLbZiSzumcE3ztT1cjwj0hEaAJN7AeNGh
	QPwqiL85bvVFksYK0On4oLU1TZu8HMiutZKUEr32fqDkS7RWAIkt1Vn0hduDb3e56HYfY7
	WhiRG5ZMnKfIXpvq9lmxwYHzSTBitJLbJCJhrpuNpnCN+A/MuZlEOhL0EjwBKcjQcuzS2B
	0WdCjyN+vkmeKLJE7fcGQ+1Xtmhq9oEOa8Hrf5fgxtiHukDDFOrru4O637m4AA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796724449; a=rsa-sha256;
	cv=none;
	b=evAiy7kz+QXMhlLHflflSUnc2mGXPKwopS24Zvv/louvEOdN/gYpOsnuU/2Pti85sJEgkC
	gukKGq9V5S9/L2Dmboghqx38USsmKRYdEgPHEEf2czj6MKMwWTDJwGnJ7RvzPeObyrE6GG
	5scvEZMsy7DaA6U9Efcf3y6qzTNbdCV2OQKGroRZZGnVY/palzXhNw8+ZPYTwDW0ZYjXa7
	qxur32mVrvoibeAPvUW/9leTegap0cjBuuwQCdNsT5jQHuH7t0QiZgtBJ9TGTjM49doQgE
	BkBBD4HHGzU4f7OTiitcmKl2P7LMJpGoofFr+ThQCa0GHbZ8G5iBFwMAioIXqQ==
Message-ID: <1451731d-6798-4506-af97-a937c9d3605c@pengutronix.de>
Date: Tue, 8 Dec 2026 11:07:28 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] kbuild: dtc: allow adding device tree overlay
 fragments via config
To: Marco Felsch <m.felsch@pengutronix.de>, barebox@lists.infradead.org
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261208081444.2240770-1-m.felsch@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_020731_830156_046BEBCD 
X-CRM114-Status: GOOD (  26.39  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 12/8/26 9:04 AM, Marco Felsch wrote: > CONFIG_EXTERNAL_DTS_FRAGMENTS
    allows an external build system to append > dts fragments to the device trees
    compiled into barebox. Device tree > overlays (.dt [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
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
X-Stat-Signature: 6afrnm3du3wy8cen1g877ea99k6nkhbb
X-Rspamd-Queue-Id: 2348D205BED
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_HAS_DN(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_TLS_LAST(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]

Hi,

On 12/8/26 9:04 AM, Marco Felsch wrote:
> CONFIG_EXTERNAL_DTS_FRAGMENTS allows an external build system to append
> dts fragments to the device trees compiled into barebox. Device tree
> overlays (.dtso) built into barebox, like the QEMU virt flash/env/state
> overlay, don't get these fragments, so there is no way to adapt them
> from outside the barebox source tree.
> 
> Add CONFIG_EXTERNAL_DTSO_FRAGMENTS, which does the same for overlays.
> 
> This allows buildsystems to adapt the barebox internal overlays for
> their needs, e.g. to put the state and env on a GPT disk. This is useful
> to align a virt platform with the real hw platform.

Applying fragments onto overlays that are applied onto device trees
passed by firmware is a very round-about way IMO.

What does your fragment contain? Is it not an option to have barebox fix
it up directly when it enumerates a SDHCI controller?

Thanks,
Ahmad

> 
> Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> ---
>  common/Kconfig        | 18 ++++++++++++++++++
>  scripts/Makefile.dtbs |  3 ++-
>  2 files changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/common/Kconfig b/common/Kconfig
> index 9adecfd2e465..e2e7ff27d8b7 100644
> --- a/common/Kconfig
> +++ b/common/Kconfig
> @@ -1473,6 +1473,24 @@ config EXTERNAL_DTS_FRAGMENTS
>  	  to add dts fragments from outside the Barebox source tree into the
>  	  Barebox build.
>  
> +config EXTERNAL_DTSO_FRAGMENTS
> +	string "external dtso file fragments"
> +	depends on OFTREE
> +	help
> +	  List of dts fragment files that will be appended to barebox's device
> +	  tree overlay (.dtso) sources when building the dtbo file(s). If
> +	  multiple files are listed, they will be appended in order. Relative
> +	  filenames will use the dtc include search path.
> +
> +	  Like EXTERNAL_DTS_FRAGMENTS, a preprocessor macro based on the name
> +	  of the overlay is defined (e.g. qemu_virt_flash_nonsecure_dts), so a
> +	  fragment can be limited to specific overlays.
> +
> +	  It is not intended that this is put into Barebox' defconfig files.
> +	  Instead, it's an external build system's job, like Yocto or
> +	  buildroot, to add fragments from outside the Barebox source tree into
> +	  the Barebox build.
> +
>  config FILETYPE_STRINGS
>  	bool "Print file types as strings"
>  	default y
> diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> index 3b0e5d70ba1c..0f39497f46d6 100644
> --- a/scripts/Makefile.dtbs
> +++ b/scripts/Makefile.dtbs
> @@ -120,13 +120,14 @@ $(obj)/%.dtb: $(src)/%.dts FORCE
>  $(obj)/fallback.dtb: $(obj)/%.dtb: $(srctree)/common/fallback.dts FORCE
>  	$(call if_changed_dep,dtc,$(dts-frags))
>  
> +dtso-frags = $(CONFIG_EXTERNAL_DTSO_FRAGMENTS)
>  quiet_cmd_dtco = DTCO    $@
>  cmd_dtco = $(cmd_dtc) $(if $(DTBO_BASE_$(target-stem)), ; \
>  	$(srctree)/scripts/check-dt-overlay $(FDTOVERLAY) $(FDTGET) \
>  		$(obj)/$(DTBO_BASE_$(target-stem)).dtb $@)
>  
>  $(obj)/%.dtbo: $(src)/%.dtso $(DTC) FORCE
> -	$(call if_changed_dep,dtco)
> +	$(call if_changed_dep,dtco,$(dtso-frags))
>  
>  quiet_cmd_dt_paths = DTPATH  $@
>  cmd_dt_paths = $(srctree)/scripts/gen-dt-paths $(FDTGET) $< > $@ || \

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



