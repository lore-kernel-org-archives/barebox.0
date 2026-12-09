Delivery-date: Wed, 09 Dec 2026 17:07:27 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbKCV-000DQa-2x
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 17:07:27 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 42CCE2004F6
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 17:07:23 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QNXcSTZI;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=JJvocoIF;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796832443;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=nSA/q1guR4H2nvoNu4lTFYOHKk0iwJHpxKRhH/vc+Jw=;
	b=OiADwyWfFD3tCJYK4uNNAVjL6W2BMuIvPya/bGdtdJuEB1H27XhutlyB/86Pv3eV1E+Xek
	jqb3xXQuovcolA3SC/V0+U/pd0BY1tiZ+AqphNQWruCmvXZc3Exxi2jsPRa4z/SDRxHeQR
	AwLFD79m4VnITW0UUtYpfQ+vLr5cVs2RjReqaKvukL74tVLY5LyU5PzrVRUhds5JsZ/+4l
	vYSEdrssznbxO46HAmjqOoErYCBsO4X7ktL9jAcBhbk5vuTA+8IRIs+pbUylF3QiCNX4bk
	5bP4DbYdX375Dois5mxCAPLF+SkSvIbL1tycImnTxRH+6eRVcD1fOXY/f2Zofg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QNXcSTZI;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=JJvocoIF;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796832443; a=rsa-sha256;
	cv=pass;
	b=MMkf1LXZrAfmiiD9KvafLJ9FFUFWpxUjxqRlmNqw2v9/QZ6iIAVRj71y8Azqa+8uMfIi51
	dXwma204qftIgmqDpLKDzvYPvuN3BFmyKhqGYUrB07ATqWQtYEb/sfgvBbf97r0reOFhuw
	fxA1b0DMGiYdGWbdFzpKQ26YripQVaKq/pdfihQlxUNVeIw7RKnRK8AjMhJCG3qqI9sVb5
	FL2ULEQmLqldqLiXfsn1fLnXrOjKYJ2GfTJ3GEDGd4RSQV8ubFpBVHaMRFSlMewGM+vHDd
	xl5v3TIBGCgc/tjKHIvKL//Mo6It8OtJtoKn0BRgfUaEn7a8f35ZOvFHepGgIQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nSA/q1guR4H2nvoNu4lTFYOHKk0iwJHpxKRhH/vc+Jw=; b=QNXcSTZIwL3S9pfFmDFyQmJDC0
	JciW1yYmNce7JHgKzhTnw9DjZhPI8QkPunkgXu8zAhMDyo+hwThYb7ofykWw06O+90iiFX4BBc++k
	Awbqn5oF6wKhN/d/YQ7xt1FuKfU3pdUv/rlbc9ZryXN9Iwmer93IBhzXL2mD0tum3ec9sXQRA1Cg8
	nc+tVCoC7h0PmvbdCDsSq5TUxq7dL6rmdBLfLD7yZyjSR0Z1Ni3P0Hv0Ub4hB4YlYN57Q+BRqoVhG
	f+jFV7U1+CPhswws/Ola2OPTyw48zL++A4Xh/afshg8VYdmxoLI/x/npoDRaYA5FrC0oke7/+uwNk
	4tOMIAUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJM4-0000000CPMn-1oKb;
	Wed, 09 Dec 2026 15:13:16 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJM0-0000000CPMT-2KgU
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 15:13:14 +0000
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 35F8F200060;
	Wed, 09 Dec 2026 16:13:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796829189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nSA/q1guR4H2nvoNu4lTFYOHKk0iwJHpxKRhH/vc+Jw=;
	b=JJvocoIFmlgycOSEI7gljo4ufb6QWQwlaW7EQbJ4EQvW+kqFr1ymM8H+zBTWUIbA8RuxYi
	B9wpRY0qEyqkyc1Ji9tOaKPFF4AAlI1cu8CZX48hmREuZbF1K1N+FMEqAmYJygVhpn7os4
	YnsncN76mq7yDjA8ngH5ODn3tAdIGP7NWd2mxCD+Pb3wOoLQPBf7HEKvK6EWOS71cmZsXY
	Cm04QcCrjbqgHCdl93E5NZWeoo2QBGMxaOMnhFbx13MulwwMYKQiF91ermh7MtnyD3TEvy
	+kLmXe94gk+XrUPh+YIzLBPNVAVmfu6XXyntLflVXmUCUwxaSvwd58mh4VvflA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796829189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nSA/q1guR4H2nvoNu4lTFYOHKk0iwJHpxKRhH/vc+Jw=;
	b=DCi3no1KdBlI8Mm/47Ky3l4VrhA/tcicTF1OM0hdqIo7Hu006ZnnssCPhf6gyczczao65h
	NfUJB3t44zWjLswAhp/Ih6zHplmbZnt2RMjz28AS2pzv0O8FW1ova22q1Jarg1fSf5BqB3
	T0F1M3ewfEf+/iBIPdWRJyswPs5ClYiZqqb+qKt9xPhgC7BsSjHrp5zayUw2k/GYWKIFuO
	E3cp4tSQ6n5zZQobRMZ1dVw+csO4zeV97ZXlc79IWfwxuGM98J4xK9PL5bHYAJuYI6H2X/
	CF3kPCHQXcKgRGlCQ2MU/aC/61OsfHKQAeC6BzgzvDWz0wUZGXXo2iirDUXpBw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796829189; a=rsa-sha256;
	cv=none;
	b=KdZIhhSQRhYcI7y8YG4gvv8fk3govFixa3FE0kByBAuP1TYhdpjLMPAmjAvDxzmG8FuPrn
	SkspjUq8XFEG/zTiJHaFhxXwsHfRKHn63wusF+suPlia+d8SYlQ67CnzElCPcbzxkasmLv
	mKhUWmT1njigNr3Tia+dy0DVADb25SbRvyhJ+4t9h7PORJQxaM5u3wIB4/ZMNDPqFpYLKE
	dHT019cykyN3uVhzZGL76jDqJP1Ce+mDLCO5y0QP2YwCI5vhNQZNa7Z7VDn7BLN8/jjbGh
	7R/lFqO8h7b4POwRJuH9hvBZE/ZW2snugyGw2LfAmcRK/vIM7/Ynimo44TYKHg==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 1AABF1BF3F0; Wed, 09 Dec 2026 16:13:09 +0100 (CET)
Date: Wed, 9 Dec 2026 16:13:08 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Subject: Re: [PATCH 1/2] kbuild: dtc: allow adding device tree overlay
 fragments via config
Message-ID: <yyh4lgf6qeoxf2ropok6wvd66dvkvflgs74w3dvh3as7gx7m2u@vr5bkunq3jfr>
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
 <1451731d-6798-4506-af97-a937c9d3605c@pengutronix.de>
 <hrwl64pxdo2q53ilqi5swccoe3l4lekn5pi6qgmwgqa633rlbx@vgal5x3crq3z>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <hrwl64pxdo2q53ilqi5swccoe3l4lekn5pi6qgmwgqa633rlbx@vgal5x3crq3z>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_071312_751682_448F0FA1 
X-CRM114-Status: GOOD (  36.54  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 26-12-08 13:00, Marco Felsch wrote: > Hi Ahmad, > > On
   26-12-08 11:07, Ahmad Fatoum wrote: > > Hi, > > > > On 12/8/26 9:04 AM, Marco
    Felsch wrote: > > > CONFIG_EXTERNAL_DTS_FRAGMENTS allows an exte [...] 
 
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
X-Rspamd-Queue-Id: 42CCE2004F6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.01 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	MID_RHS_NOT_FQDN(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	FORGED_SENDER(0.00)[m.felsch@pengutronix.de,barebox-bounces@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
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
X-Rspamd-Action: no action
X-Stat-Signature: jbqy6ngmwcazj9qud7p8y58xz75dxb47

On 26-12-08 13:00, Marco Felsch wrote:
> Hi Ahmad,
> 
> On 26-12-08 11:07, Ahmad Fatoum wrote:
> > Hi,
> > 
> > On 12/8/26 9:04 AM, Marco Felsch wrote:
> > > CONFIG_EXTERNAL_DTS_FRAGMENTS allows an external build system to append
> > > dts fragments to the device trees compiled into barebox. Device tree
> > > overlays (.dtso) built into barebox, like the QEMU virt flash/env/state
> > > overlay, don't get these fragments, so there is no way to adapt them
> > > from outside the barebox source tree.
> > > 
> > > Add CONFIG_EXTERNAL_DTSO_FRAGMENTS, which does the same for overlays.
> > > 
> > > This allows buildsystems to adapt the barebox internal overlays for
> > > their needs, e.g. to put the state and env on a GPT disk. This is useful
> > > to align a virt platform with the real hw platform.
> > 
> > Applying fragments onto overlays that are applied onto device trees
> > passed by firmware is a very round-about way IMO.
> > 
> > What does your fragment contain? Is it not an option to have barebox fix
> > it up directly when it enumerates a SDHCI controller?
> 
> No unfortunately not. My fragemnt adds a SDCI controller on a
> dedicated QEMU virt PCI bus. The fragement depends on the QEMU virt
> settings e.g. PCI addresses.
> 
> Furhermore the fragement adapts the QEMU virt overlay in such way, to
> point the barebox-env and barebox-state to a GPT partition since I use
> the QEMU virt eMMC emulation.

FYI: I had a quick chat with Ahmad in person, and he laid out his ideas
for built-in device-tree overlays. He would like to make more use of
them, similar to what was already done for the MC1 in commit:

  - beaee320277e ("ARM: lxa-mc1: describe the barebox additions as a built-in overlay")

Because of this, adding fragment support would open a huge door that we
may not want to open.

Since my goal was related to the QEMU virt machine - and the barebox
overlay didn't match my QEMU virt setup - Ahmad suggested replacing the
entire overlay via the build system, which I have now done.

Regards,
Marco

> 
> Regards,
>   Marco
> 
> > 
> > Thanks,
> > Ahmad
> > 
> > > 
> > > Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> > > ---
> > >  common/Kconfig        | 18 ++++++++++++++++++
> > >  scripts/Makefile.dtbs |  3 ++-
> > >  2 files changed, 20 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/common/Kconfig b/common/Kconfig
> > > index 9adecfd2e465..e2e7ff27d8b7 100644
> > > --- a/common/Kconfig
> > > +++ b/common/Kconfig
> > > @@ -1473,6 +1473,24 @@ config EXTERNAL_DTS_FRAGMENTS
> > >  	  to add dts fragments from outside the Barebox source tree into the
> > >  	  Barebox build.
> > >  
> > > +config EXTERNAL_DTSO_FRAGMENTS
> > > +	string "external dtso file fragments"
> > > +	depends on OFTREE
> > > +	help
> > > +	  List of dts fragment files that will be appended to barebox's device
> > > +	  tree overlay (.dtso) sources when building the dtbo file(s). If
> > > +	  multiple files are listed, they will be appended in order. Relative
> > > +	  filenames will use the dtc include search path.
> > > +
> > > +	  Like EXTERNAL_DTS_FRAGMENTS, a preprocessor macro based on the name
> > > +	  of the overlay is defined (e.g. qemu_virt_flash_nonsecure_dts), so a
> > > +	  fragment can be limited to specific overlays.
> > > +
> > > +	  It is not intended that this is put into Barebox' defconfig files.
> > > +	  Instead, it's an external build system's job, like Yocto or
> > > +	  buildroot, to add fragments from outside the Barebox source tree into
> > > +	  the Barebox build.
> > > +
> > >  config FILETYPE_STRINGS
> > >  	bool "Print file types as strings"
> > >  	default y
> > > diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> > > index 3b0e5d70ba1c..0f39497f46d6 100644
> > > --- a/scripts/Makefile.dtbs
> > > +++ b/scripts/Makefile.dtbs
> > > @@ -120,13 +120,14 @@ $(obj)/%.dtb: $(src)/%.dts FORCE
> > >  $(obj)/fallback.dtb: $(obj)/%.dtb: $(srctree)/common/fallback.dts FORCE
> > >  	$(call if_changed_dep,dtc,$(dts-frags))
> > >  
> > > +dtso-frags = $(CONFIG_EXTERNAL_DTSO_FRAGMENTS)
> > >  quiet_cmd_dtco = DTCO    $@
> > >  cmd_dtco = $(cmd_dtc) $(if $(DTBO_BASE_$(target-stem)), ; \
> > >  	$(srctree)/scripts/check-dt-overlay $(FDTOVERLAY) $(FDTGET) \
> > >  		$(obj)/$(DTBO_BASE_$(target-stem)).dtb $@)
> > >  
> > >  $(obj)/%.dtbo: $(src)/%.dtso $(DTC) FORCE
> > > -	$(call if_changed_dep,dtco)
> > > +	$(call if_changed_dep,dtco,$(dtso-frags))
> > >  
> > >  quiet_cmd_dt_paths = DTPATH  $@
> > >  cmd_dt_paths = $(srctree)/scripts/gen-dt-paths $(FDTGET) $< > $@ || \
> > 
> > -- 
> > Pengutronix e.K.                  |                             |
> > Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> > 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> > Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
> > 
> 


