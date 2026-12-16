Delivery-date: Wed, 16 Dec 2026 10:14:45 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl5x-002ViR-1G
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:14:45 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D844A201A7F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:14:44 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nYaR8u2J;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=UbzIiY3i;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412485;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=+U/h+d7NxDEBrvF34RoDkgIGkm5EdiJBd7POG7ZDCyw=;
	b=UY/+nabikiLKm9e7InjjnnXHkFbLd/0AN5mLBfA7frqzhtDgmq/S9RlCuzGrQ+3l75/XXR
	+mV6j2IWzAnGRFSNwKVUIOsbMbyCHCXTq/PQsQb+3hXiAsHU/97unSr+o2dvQX7wKpbutb
	ZxX9tM9is3dbirSS3TMvtcP6AYZaCJFKOCZGeNv8kLaENb7RtMGCMEiP6pbgsId/KAz4zP
	Evn7vgAfKzVkCGjGVj3NQmmv6H/XOTeZ+VoHuavRZdAJYei+8EVXQsu7HlQtRqEB7DOw2I
	Fev6McNu4N/SFEODd9LFCzl6v2Xt5jWqe60PzBr8qrEYr/VT0821gmIgspfT8g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nYaR8u2J;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=UbzIiY3i;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797412485; a=rsa-sha256;
	cv=pass;
	b=dxSIFiSr9Laj9/s6Waj5lOSe591lZf2aLxsi6pF8V5Mv1F9kgEGJcuh32Qwn4NJBTpBFnp
	3LTU2rnCLW+gtdCzMmuzJqCVrWukSxI14l9KEWro3eTs0M8aE+RaEJhsCh3pjajSslqAoJ
	XJSBrcuSH714HI6h64hXClHve7XujWDJFjNaHKc5uIffjL9Mq2g03oq/eT3JmWvcpQrE46
	bYDGobfRvTHBDjM/eyQOLfowc96bs5+ZFZEUQdkHm+26LLQKogApW+IFnZSKvPVcPH4ZCS
	YcOVRMfO35NPV8kBK/i4gU8w/mulCr1K3iTVN1Abwxym/yHZMEi59duT1ynI9g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+U/h+d7NxDEBrvF34RoDkgIGkm5EdiJBd7POG7ZDCyw=; b=nYaR8u2Jg35J7H
	yoQTL9qJU+LcALFf/WqDaCp1dNKA9dFrcyJa4tiVCbQ0Fzb4NnSKwP5PhM8RIqIU87F0Bktgr7tlt
	Rn5CsX2rUhsaoOSpf9lIMzeqgkpPca4IDGs6ndFohWM+mQDYjfuB5dHtIZzloZZeMAq0V4KMHSi2x
	f3xE6BBFLZs/RSlB/eZrxfZ6dFUPTjvqfkFlrYJ49GF7KFEYVxVOzJDijb8xxKC4rLYBUJ35F5b+x
	bN35laggvSsrfrTpI2/1ogQ6a/ueMiCMsimqFO9ds+ls3CmJ8pS6FrhVNq0OdW/FjLVCog5/nOtE0
	jlhOdDU9Q/zioC4Q/lWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl51-0000000D5uy-1yaq;
	Wed, 16 Dec 2026 09:13:47 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4x-0000000D5th-48Qc
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:13:45 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1A5C020128A;
	Wed, 16 Dec 2026 10:13:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+U/h+d7NxDEBrvF34RoDkgIGkm5EdiJBd7POG7ZDCyw=;
	b=UbzIiY3ifGO6y006wS3qkz370G08stZnZcEMTtz8SduNEEkxbQf2BzgR5v5tqGzrp+KHoE
	9liIJaOWr75Nm6wKSK2CENBVG8DF+/Apv9p9bG0EGiw+r2vokh3m0ovtBTbMyZK8HYi79E
	ps2dy9fDFnwntnBLw7tvN2dGBJh3H//03pCTi0L4iDPQV9Gau/o27Lk+OwUlxPgnSJ6OEy
	sf1OviIYdJDxGmNtCJYnANsIl3W2keeuUb41FycIcH0PDpaI9lzRQJi3tYKQHU4ygarEup
	1J2MDLVhXQM0tCfs2Op5BjIcOM8oYCTftRRzeK3I2zhavnVmPonJ+7aC4GMJ6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+U/h+d7NxDEBrvF34RoDkgIGkm5EdiJBd7POG7ZDCyw=;
	b=WKCoCtpfXUlYStc+pCDQJ3vPSPFS2/TKqKTBGzR3hMMplqtRuxkajWl6hjfs6YqjdbM7lA
	N5sCcrfdBP8EcNKQpsC8ejF9duSKcDmSIgI3O5b2rmmIpNBRBCFBk6K41Xj/Ld9cOFHlgu
	VrKb9LcBfsnBpSFQmrjh0TGyfK3+MSG5jMyxuvRssS4F8Dg4LDzg1+9DCDOSMiIHgABhks
	AA2nn54F5aR1m2tPZjCSkzplbnGoAV+5CLqKc2TtZAQA/TinRfOHZ+HpuHvLoX6U41NA4u
	y0yMXhSySglNnNogmN/vd+nEp3RbOJCSoN+bxTNgRGovkbVUWcThQoeY9bkC0g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412422; a=rsa-sha256;
	cv=none;
	b=MJ1eRBlZ86QtW9NIVUtu2AtYQ/1P7RiJQWyCkKcZwSTXJUx4UCa+2fM/EuaF1ltEU9crkx
	snKCzZ1Yz/g28agJ/AwIoYP5CPLTVzs7+gyzddaFpefqbIas9tAOYAoweT4X31dWB7D8DN
	kB1pZ2XalhrSk+wF10MMXjnMIDThBZUWZYnjnVNMoj+22E0f3BkTjs/QJ/+r8cmPc9aQmx
	mk446RC6yu8z5BXfnxp2ElGVtRgETqkkixBX9Al+opkah6qXS6qxDVvB7+aC6MdomNfJWD
	R6J/oEHnEBC3QJgWXvjmNYvyLeRFuqPKMXMfvZ5ipuaok48C9C1Or9l+X8dQMA==
Message-ID: <2b151e17-b546-41a7-940a-6acae0045843@pengutronix.de>
Date: Wed, 16 Dec 2026 10:13:41 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] of: move BUILTIN_DTB and BUILTIN_DTB_NAME to the
 common Kconfig
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
 <20261216084301.3677911-2-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261216084301.3677911-2-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011344_187057_774697EB 
X-CRM114-Status: GOOD (  22.76  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/16/26 9:42 AM, Alexander Shiyan wrote:
    > Both symbols are duplicated verbatim in arch/mips/Kconfig and > arch/openrisc/Kconfig,
    and nothing in either one is architecture > specific: the blob is [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: D844A201A7F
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
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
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
X-Rspamd-Action: no action
X-Stat-Signature: rox7p75cfmyo8y5p4431jro73etz3ab3

Hello Alexander,

On 12/16/26 9:42 AM, Alexander Shiyan wrote:
> Both symbols are duplicated verbatim in arch/mips/Kconfig and
> arch/openrisc/Kconfig, and nothing in either one is architecture
> specific: the blob is embedded through the generic __dtb_start/__dtb_end
> section and the build rule lives in scripts/Makefile.dtbs.
> 
> Move them next to OFDEVICE in drivers/of/Kconfig, so a new architecture
> does not have to copy them again. No functional change.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

I would rather see us remove this special case instead of pushing it
into common code. Can you not replace it with normal
lwl-$(CONFIG_something) += something.dtb?

> +config BUILTIN_DTB
> +	bool "link a DTB into the barebox image"
> +	depends on OFTREE

Seems like this can now be selected on ARM and have no effect there?

> +	help
> +	  Build a device tree blob into the barebox image and hand it to the
> +	  kernel on boot. The blob is looked up by name at build time, see
> +	  BUILTIN_DTB_NAME. This is useful on boards whose device tree is not
> +	  passed in by the preceding boot stage, so that barebox and Linux can
> +	  boot from the same image without an external DTB file.

That's only correct when BOOTM_OFTREE_FALLBACK is enabled. I rather want
this option removed, but if we were to add a help text it should start
by saying that the DT is used for barebox in the first place.

Thanks,
Ahmad

> +
> +config BUILTIN_DTB_NAME
> +	string "DTB to build into the barebox image"
> +	depends on BUILTIN_DTB
> +	help
> +	  Name of the device tree to build into the image, without the .dtb
> +	  suffix. The blob is taken from the architecture's dts directory.
> +
>  config FEATURE_CONTROLLER_FIXUP
>  	bool "Fix up DT nodes gated by feature controller"
>  	depends on FEATURE_CONTROLLER

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



