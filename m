Delivery-date: Tue, 08 Dec 2026 10:23:08 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xarPg-007bnp-0R
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 10:23:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5AFFD205BE9
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 10:23:07 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=saM5hZmW;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=AP7f5Yhr;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796721787;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Y8hMVJyTbrHxRG61+MJ/9HlYUXLAvXelcazKMpEXryc=;
	b=Gax++D7IClUy1Y836VCvVJFnMfZcrUPPnnbSDfbQRNLypIpsHyi54mppWLD4zWG937PBy4
	wRRVmpqSWAIwPMETCJJH7Nem+5e28/t81CMsR8FI5jOOw0MdQ7HPoYBOy4MfWo6HQPihYZ
	n7fGBS58SJo2Cq1lc+buAFdCMwjgOmzS75TTiGygi0dWrZB4dX2l68iBe/JHsDbc7sn717
	u7LjGloSY6qpskPRuMnoQJgC+y8Zf4IULu1dNVQ1d2IfYHg2CZfMOh5iTT7ArsiN9WFenW
	9LaQQabOGzgxUUp1PVm+rh+dpqArkdE1+k/T1H9I1/cUacMUz9NyEAqj1DhSdA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=saM5hZmW;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=AP7f5Yhr;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796721787; a=rsa-sha256;
	cv=pass;
	b=fNTTd0cXg1IzhW+LvifjTJLBNylk7YVjmsnvVtuB+GYdKl5HsPdrQ+w3FpILbxrO8/rTKw
	Shn35/pjjMu7KM9wqDr9C4geweDku2wMvaRLdbT8DRXoJzcDssKMEtqG2Repo0YxfT/ldc
	XyWsqupL+uOdFyteYTtCRxliixVBWwPgD4An6dQ4NpzzEEKa+2f3tH3wV8Eg+0+M7b5y9S
	GmdsnJh5u62EaSayOIMAR/UXmG78cmwUwtAszV71IGxFSTnpECKwjQXN4b2fETTOxK6Yd9
	IVeRb55N421KCCc+aRJDSrf78JE8J4MuT9DusL7nSiClfbhh/Wh2Goq5Q18jNw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y8hMVJyTbrHxRG61+MJ/9HlYUXLAvXelcazKMpEXryc=; b=saM5hZmWIvNnoY
	DQyDDQjXYJE3oL1z8CdiClfQ4rH8WTMH/xZOuo6pzTvBWdzGIYGPkYi5dn74FDVeaj07mfOJ0iZ0f
	EYgSoqPHFw2o1g0JDjMlcazVYX3pYgQGrLsWHsvHRMV7fNfDJHZV4OGLOrF4aKpBleWRsPSAAKybr
	8XRnuaAfehJqlLMuIn3foBBOSpRJvTIPj3g/8nO0jc16tCUgw4OcndKJRs0DZD7SOAfAEb1M3CXRB
	9rqbP8aMLvYTMbzgxIU9MnCOmRRgPYtC14s/H549+2U2Ztng/vPsmzRmD9DJ1QMROpxs3sMIFNjtZ
	HA88Xgrn4GO3AbJo1ENg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqjD-00000008X7d-1ri8;
	Tue, 08 Dec 2026 08:39:15 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqj9-00000008X6T-2KgI
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 08:39:13 +0000
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4F098205C53;
	Tue, 08 Dec 2026 09:39:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796719148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y8hMVJyTbrHxRG61+MJ/9HlYUXLAvXelcazKMpEXryc=;
	b=AP7f5YhrfWPN/wgHUkJQkyJjtgjmzOK7f/UhbdQ64TDCEIc1dJK05WE7ubXrlvDtitlSSB
	w3UTuwVrjOKk6BW7RonGMrO3VBjAW9xzKH/F7lo2xsdoJkFafkjFl0+3HKpywiZu3V7iRv
	KlSq7dotcOCh6W32Tk4UyYs0WjpTia3e+7krHQJShtttpbEoFXII6HxVVPMLj4e7nuQTUp
	qHH+Y5uPxca07Zz/Bele65OLaQlDMoaqLWyesZS8fG65PzZlnnS1SKYmYABTeAsB8+xme2
	P1lsirzuMK/Wr2Ui5LAQkeHQXh/brRqoGOMb6v5kk9s2ZKL9hhIYAgYy2yuUIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796719148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y8hMVJyTbrHxRG61+MJ/9HlYUXLAvXelcazKMpEXryc=;
	b=d5LRbM6a8UDPQ0YenSX/LWWTt96S6i1xzvhvqBpsnLkLZoFsN57VmuCjzk0jfkf0fhTgqH
	m8A5w3g3ApoKp88sX+ASUIvDl3KeFjYqPQxWoEHg7Bnp/RfCV6v4A6vIUZ6s/LnB9Ctds2
	kVJg6aqSQFVGGTSnVb8TMaNpTGLv85RxeOE+82X+XgwSc6TO0/a1GrqBTgNr9Ur14j6A4A
	UBOEq8wpFTDA9q/OvsN1+etQS9E5+cFIba/a8npIYOYBrbk66mspQ+Xc4QlSCc0CFVE/2X
	6MioQoAw+BrZhANppckKxvtecP7J0+JINXzoQ3gqfS8JOYEM09tOty7QKqbV8w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=u.oelmann@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796719148; a=rsa-sha256;
	cv=none;
	b=c2/6g1Acip5v5Bdc3qmuFwMZHmQpHEPFvZxOdhgVUMwJt0UrxS9peGAVBR8YpavpkfD9Ak
	HKI+n6TpT4d5cF1YNvBhn8UqDW1riYHpgA6jcwVDDjRsEM+ZqdbwCGsoM2FvAtyHN816eK
	lAekFmApKaD1lKLMIPRvjbX1cfykoeCODVxv4U4eA9Djw7pZjd7rLARLSR1hUGWoAIGU6J
	7XlxELUJ+ier8syItfHRTgrRw3QFLazRog6CzeOa5fRTTMTii0fcyWgEBBDcC9hcBxEQdD
	XBCnbkmKIGCQU05t7bgyDROfLcm6O9HPL3mkrDlmo3zoH1gd1UN5sKxKIUHb0w==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1052)
	id 31DB11BFA7C; Tue, 08 Dec 2026 09:39:08 +0100 (CET)
From: =?utf-8?Q?Ulrich_=C3=96lmann?= <u.oelmann@pengutronix.de>
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: barebox@lists.infradead.org
Subject: Re: [PATCH 1/2] kbuild: dtc: allow adding device tree overlay
 fragments via config
In-Reply-To: <20261208081444.2240770-1-m.felsch@pengutronix.de>
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
User-Agent: mu4e 1.14.4-pre6; emacs 31.1
Date: Tue, 08 Dec 2026 09:39:08 +0100
Message-ID: <6rse08cgk3.fsf@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_003911_747986_C0E3C640 
X-CRM114-Status: GOOD (  28.23  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, Dec 08 2026 at 09:04 +0100, Marco Felsch <m.felsch@pengutronix.de>
    wrote: > CONFIG_EXTERNAL_DTS_FRAGMENTS allows an external build system to
    append > dts fragments to the device trees compiled [...] 
 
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
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Stat-Signature: gi6j6c41hah1yneamx3617w3i7zrka8w
X-Rspamd-Queue-Id: 5AFFD205BE9
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	FORGED_SENDER(0.00)[u.oelmann@pengutronix.de,barebox-bounces@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[u.oelmann@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]

On Tue, Dec 08 2026 at 09:04 +0100, Marco Felsch <m.felsch@pengutronix.de> =
wrote:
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

s/Barebox'/barebox's/

> +	  Instead, it's an external build system's job, like Yocto or
> +	  buildroot, to add fragments from outside the Barebox source tree into

s/Barebox/barebox/

> +	  the Barebox build.

s/Barebox/barebox/

Best regards,
Ulrich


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
> +dtso-frags =3D $(CONFIG_EXTERNAL_DTSO_FRAGMENTS)
>  quiet_cmd_dtco =3D DTCO    $@
>  cmd_dtco =3D $(cmd_dtc) $(if $(DTBO_BASE_$(target-stem)), ; \
>  	$(srctree)/scripts/check-dt-overlay $(FDTOVERLAY) $(FDTGET) \
>  		$(obj)/$(DTBO_BASE_$(target-stem)).dtb $@)
>
>  $(obj)/%.dtbo: $(src)/%.dtso $(DTC) FORCE
> -	$(call if_changed_dep,dtco)
> +	$(call if_changed_dep,dtco,$(dtso-frags))
>
>  quiet_cmd_dt_paths =3D DTPATH  $@
>  cmd_dt_paths =3D $(srctree)/scripts/gen-dt-paths $(FDTGET) $< > $@ || \
--=20
Pengutronix e.K.                           | Ulrich =C3=96lmann            =
   |
Industrial Linux Solutions                 | http://www.pengutronix.de/  |
Peiner Str. 6-8, 31137 Hildesheim, Germany | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |


