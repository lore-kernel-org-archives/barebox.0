Delivery-date: Tue, 08 Dec 2026 13:01:30 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xatsw-007eCk-26
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 13:01:30 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 21C47205BE9
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 13:01:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HwTDcTKn;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=IPDfEddG;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731290;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=6vWTdZ6EN65JfH8RJJq9LblO7aY2X1BiWBsiV6Ok21Y=;
	b=APhqXcCmMvUymLMjblEV40fC3yQ5CvMhhKYRrkxil+nlfyH2qcibRoYYe1cWBMEvIXWAoT
	HAyDOvYTEXZR+AS4G6dNeOLRfPJdRJ78XGhcPLsxHktYlzP6BrJaksBnpo1PYPeAbtSvr0
	ymkXZbCof5mYtifatcANzR2NUQT6anJWmYZIV1gWFEl5aT8zU7KH37UAu+QaIl4Vkm0ife
	XqhGwFzwzBFAgbCpqboykfe2lNJ5R09UZMbV6Yh58GyJGxOBCM2UJKC7FXXmuCN9zrojHL
	OMFGjhZtEAZgTb8bM7IuTjTgaKmT8a3I+CX6cH/FztEVa4qmOpswjFuy58T0OA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HwTDcTKn;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=IPDfEddG;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796731290; a=rsa-sha256;
	cv=pass;
	b=Wd2VDB58t00Atyi+YbqOzouURL1uEFegpnKorkV1Ba0O2NBfzBBRqYO8WQaZUtkfgoarei
	KQhoTBpKRjezy+mP2QkNTRqAGHWS5khuy/8Sk2758m/9QYwtyfLJwCXCwIo3F7jyzxrZxc
	QPR/CWn0xPlCKB2YBHYiZXbNPJsbmCcgCtd/pbLnkHL9h2sUs5RYC2RkVG4HqVqpvP5hwQ
	UM5we5WmpMaVHh8cAp9OqzZaetr0p+c2OgikWzJ33KmKRmOeLcWThBvP/ziBKAxkEeZXh5
	/WviZwAYmkKph5EqKIVw7qBarod1GEEj0brkAsdhd+9nIk9AxVdL1eXlO24Bcw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6vWTdZ6EN65JfH8RJJq9LblO7aY2X1BiWBsiV6Ok21Y=; b=HwTDcTKne9Rb4LijA4HeAXm8Fv
	9OEIh79sC3nHQ+RG44z0VH06+MfL5EI/1uBuaP3O6PwJfOL7fTB5ixrnxvf+2teHMnBDeeRgpgvra
	ek8JfEXuk8lQF5eXDm4eELB1D8IFb6v9Z/2shuIXwOyP26XnfwnbTuTwp0XXvpfn34t96d3gMFLdu
	P7ljwR0j0Q/WxYOYLehT75cNFZLGxKLehcBWaebfpHzQnoOCmfSCI0FtKebAx6rtOyseTCUpPKzru
	F5KB3c5g67NVLbIlP4ew5ydO9othz5v8MJPsEl4cPwVhcw275S0s21d6JQqv1kvJpsXJkY5W36iAv
	jEoOjmsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatrx-00000008uON-3EB9;
	Tue, 08 Dec 2026 12:00:29 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatru-00000008uNy-0oPN
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 12:00:28 +0000
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A181201774;
	Tue, 08 Dec 2026 13:00:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6vWTdZ6EN65JfH8RJJq9LblO7aY2X1BiWBsiV6Ok21Y=;
	b=IPDfEddGLhgJLaZukXjjksSGI3pHgcjQJVoCcNZMmPE489d569A3ImlILiOBWbQtFtusqN
	vQMtSOckEeFlHehx5PiO5WRNmcAb3XC10Itz8yrymomIrShfy8QwoV2jQW1RZo06gT7Y9s
	cqiDDJ4vuffhSCaWBob/7IMTD/rsiK5PS4Cvl6RUqXfmDHVMhCA+3DVY9WikVOEZYeaHPL
	FOIEjUEzZg2a4rDn3SQhWBih2mG6niSxzphPoJfzRjvqpR54WbccpiNpNxLBJBpFX+SloR
	e7nNJeG5gHrBDpSEXM17h+gXvFLdUuE8je1r+PsbR3YaNc6s+CN2eG4NMc2qxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6vWTdZ6EN65JfH8RJJq9LblO7aY2X1BiWBsiV6Ok21Y=;
	b=LuBP1dAjcgvyL6EIxWBCfy7gcFicxsbLZmIwGOi94MHppclqhRKDoXBHay0zmZFqssRBKb
	ZvyhsijgAKhY5dInl4uppJigii4yTqnQgJPiulR3RQUQloVM65+Osy11PcSZmnSXylbJc3
	qNfI17cTL3eO1qAVYTAqnik5Q8WW75l+mWIRPH5OoCAAKZ+YiidcWV4c+a+r76yYG+mbre
	CxI+6UUiAEnV5Zyyp05dDmbZfaa1Un0Gcin/PW0bC7mwG69uHYLvBTcr3ezrwka2zR1ZDt
	kUe9Zt40cWuO9vvpSyGBT08x6IuS6by+1AOOZU1ptzBEjWTehLVZ6XMYJeywcQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796731224; a=rsa-sha256;
	cv=none;
	b=dAD1lXUjLYgDLQhsf34/4Pb0Xn3ie+mbBgwWHe5QuOpX1gzWrkS2iMkq1HspKQ2HLbheAq
	DQF5FqnTRRpWzWQoF6d8SokR/wJqeOG9ihu9BV5Gw2ju2Ij+DRX+YG7VNxZ5xXaBt2lA4D
	dlUE8vy/0jhn6XGNkoR0uq6e3LRwBcmUXagAQrp4Xwvrxx6gBYgU/hMVSRvOGvDQe4vEjH
	Uiddn2fd6D3IplivmxA9KJWvtd8+kTPyb4jUfzx9CX8JF00yYYxdorV8b2fg2ommMwRNBw
	svB2iNthg+yvf2r64jthc/N9PL6ap97WQb/+p4MyL0TDZz+2xiUx8a1vkx9DqQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 2387F1BF980; Tue, 08 Dec 2026 13:00:24 +0100 (CET)
Date: Tue, 8 Dec 2026 13:00:24 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Subject: Re: [PATCH 1/2] kbuild: dtc: allow adding device tree overlay
 fragments via config
Message-ID: <hrwl64pxdo2q53ilqi5swccoe3l4lekn5pi6qgmwgqa633rlbx@vgal5x3crq3z>
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
 <1451731d-6798-4506-af97-a937c9d3605c@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1451731d-6798-4506-af97-a937c9d3605c@pengutronix.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_040026_608432_E277D9CF 
X-CRM114-Status: GOOD (  32.05  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, On 26-12-08 11:07, Ahmad Fatoum wrote: > Hi, > >
    On 12/8/26 9:04 AM, Marco Felsch wrote: > > CONFIG_EXTERNAL_DTS_FRAGMENTS
    allows an external build system to append > > dts fragments to the device
    tre [...] 
 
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: 61euuepssx8m3oxccf556a15f88oyyo4
X-Rspamd-Queue-Id: 21C47205BE9
X-Spamd-Result: default: False [-63.91 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	MID_RHS_NOT_FQDN(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER(0.00)[m.felsch@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[m.felsch@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MISSING_XM_UA(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]

Hi Ahmad,

On 26-12-08 11:07, Ahmad Fatoum wrote:
> Hi,
> 
> On 12/8/26 9:04 AM, Marco Felsch wrote:
> > CONFIG_EXTERNAL_DTS_FRAGMENTS allows an external build system to append
> > dts fragments to the device trees compiled into barebox. Device tree
> > overlays (.dtso) built into barebox, like the QEMU virt flash/env/state
> > overlay, don't get these fragments, so there is no way to adapt them
> > from outside the barebox source tree.
> > 
> > Add CONFIG_EXTERNAL_DTSO_FRAGMENTS, which does the same for overlays.
> > 
> > This allows buildsystems to adapt the barebox internal overlays for
> > their needs, e.g. to put the state and env on a GPT disk. This is useful
> > to align a virt platform with the real hw platform.
> 
> Applying fragments onto overlays that are applied onto device trees
> passed by firmware is a very round-about way IMO.
> 
> What does your fragment contain? Is it not an option to have barebox fix
> it up directly when it enumerates a SDHCI controller?

No unfortunately not. My fragemnt adds a SDCI controller on a
dedicated QEMU virt PCI bus. The fragement depends on the QEMU virt
settings e.g. PCI addresses.

Furhermore the fragement adapts the QEMU virt overlay in such way, to
point the barebox-env and barebox-state to a GPT partition since I use
the QEMU virt eMMC emulation.

Regards,
  Marco

> 
> Thanks,
> Ahmad
> 
> > 
> > Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> > ---
> >  common/Kconfig        | 18 ++++++++++++++++++
> >  scripts/Makefile.dtbs |  3 ++-
> >  2 files changed, 20 insertions(+), 1 deletion(-)
> > 
> > diff --git a/common/Kconfig b/common/Kconfig
> > index 9adecfd2e465..e2e7ff27d8b7 100644
> > --- a/common/Kconfig
> > +++ b/common/Kconfig
> > @@ -1473,6 +1473,24 @@ config EXTERNAL_DTS_FRAGMENTS
> >  	  to add dts fragments from outside the Barebox source tree into the
> >  	  Barebox build.
> >  
> > +config EXTERNAL_DTSO_FRAGMENTS
> > +	string "external dtso file fragments"
> > +	depends on OFTREE
> > +	help
> > +	  List of dts fragment files that will be appended to barebox's device
> > +	  tree overlay (.dtso) sources when building the dtbo file(s). If
> > +	  multiple files are listed, they will be appended in order. Relative
> > +	  filenames will use the dtc include search path.
> > +
> > +	  Like EXTERNAL_DTS_FRAGMENTS, a preprocessor macro based on the name
> > +	  of the overlay is defined (e.g. qemu_virt_flash_nonsecure_dts), so a
> > +	  fragment can be limited to specific overlays.
> > +
> > +	  It is not intended that this is put into Barebox' defconfig files.
> > +	  Instead, it's an external build system's job, like Yocto or
> > +	  buildroot, to add fragments from outside the Barebox source tree into
> > +	  the Barebox build.
> > +
> >  config FILETYPE_STRINGS
> >  	bool "Print file types as strings"
> >  	default y
> > diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> > index 3b0e5d70ba1c..0f39497f46d6 100644
> > --- a/scripts/Makefile.dtbs
> > +++ b/scripts/Makefile.dtbs
> > @@ -120,13 +120,14 @@ $(obj)/%.dtb: $(src)/%.dts FORCE
> >  $(obj)/fallback.dtb: $(obj)/%.dtb: $(srctree)/common/fallback.dts FORCE
> >  	$(call if_changed_dep,dtc,$(dts-frags))
> >  
> > +dtso-frags = $(CONFIG_EXTERNAL_DTSO_FRAGMENTS)
> >  quiet_cmd_dtco = DTCO    $@
> >  cmd_dtco = $(cmd_dtc) $(if $(DTBO_BASE_$(target-stem)), ; \
> >  	$(srctree)/scripts/check-dt-overlay $(FDTOVERLAY) $(FDTGET) \
> >  		$(obj)/$(DTBO_BASE_$(target-stem)).dtb $@)
> >  
> >  $(obj)/%.dtbo: $(src)/%.dtso $(DTC) FORCE
> > -	$(call if_changed_dep,dtco)
> > +	$(call if_changed_dep,dtco,$(dtso-frags))
> >  
> >  quiet_cmd_dt_paths = DTPATH  $@
> >  cmd_dt_paths = $(srctree)/scripts/gen-dt-paths $(FDTGET) $< > $@ || \
> 
> -- 
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
> 


