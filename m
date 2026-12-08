Delivery-date: Tue, 08 Dec 2026 12:58:16 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xatpo-007eAB-1y
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 12:58:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 17795205BED
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 12:58:16 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="T/NW4wCq";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=KwCZn3rx;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731096;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=SiT1ASBiwWE+CokPyK6TtuXx8rKflaEbH0BH4i0iilk=;
	b=ZdDZMC/axuXmFgF2qNRUIThYBGqfe9eoc9mFx0ZP+WZNPcnCLi9nV/AgEK0gLzeYetDFK+
	RY20tEFt6ImwQ0YCL7mr24RqGQ5N5vX7Nw6yNbqo0MEj+6MVIvuD6vtF7wAjUS4Q1dr/J3
	3TK+By2I66Pvd3jMR7SL/mltROEduRsFE/wyKzXJZE+KpuPoTF8R8+a2w8OzXXZ5F7QS0E
	h0v5Y7PBonOKTmI4Uvr3oTm2tUYfricC+pzek4LlEsnhmCV2hiievtgsBTmina19Q6YNyj
	VOl+RCc2VVWGoJL4UYgpWVF1B+IB1mO10/YTfVg4UERSQa8eoQdZKYkPwIvicA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="T/NW4wCq";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=KwCZn3rx;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796731096; a=rsa-sha256;
	cv=pass;
	b=bHgZzU8650jdlpUnkUJdj39uZ6hOsLpWRBqnNW0Y/eSwyIJU2TkoGnIinbIoe2FA5KngJL
	4sTu82p/NPUFlQl2mS7km8HErvZzrSC6JrFIkUAkrZXGTVVHximjuxJZnVB8k4V9FqvSJn
	plSbOqTZGZpjTeKaSHyRh16nbnfncIuN+wJ6eKY8SCp95nxXhb9Pd/I6dkouNkqhx6hRcT
	dmRqnzO6tambGE4FJ3ISp4GQTXnKXofbQ7hoVBwH/Kk1hUUyovZNuiIf1VUcIQRuDXijqt
	wWz5p78esluDfdO1HGHrQcE2va8Isz9oED26JwXNyEWmD418Mo+P/rrlFPzs0Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SiT1ASBiwWE+CokPyK6TtuXx8rKflaEbH0BH4i0iilk=; b=T/NW4wCqeVf/mMBleyRBlwb2rn
	EHla+6bLpuIxDDi5GnNvxYw4XEtaMv7yCt86PmWaAni1vsnNkYa6qfIr+OqIZrr2f5fcAVH1OJd8r
	VWFZN3uptQykqvaCe+N/8LNq+tDyy082EyywbUadDsRHDRHwuDE7zdnveYPhUUz6mS/XUP7xzexT+
	Hq4hivm60eA3HmMFJuXlj3zExs64LJnWXjyEFyJV1dvZA8VH/1e148oFwGmiYKlRhJGt+s7V8Qeij
	xBJ7wIG18T9+jzbjbAmFQm3gguZGMsrDfgqEjI5uXH1QrQ/EB3sAj+sQtilMGqo4n376AEHEn3e99
	M50XsKWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatoY-00000008tvn-3crm;
	Tue, 08 Dec 2026 11:56:58 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatoW-00000008tsd-0LIB
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 11:56:58 +0000
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5677A205C6B;
	Tue, 08 Dec 2026 12:56:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SiT1ASBiwWE+CokPyK6TtuXx8rKflaEbH0BH4i0iilk=;
	b=KwCZn3rx0FdNIEguK9UBMjqUxRoioJOVV/KA9D/B9Yd5CidGZe/q1ymn+50F7f/g9u4AVm
	gX8I40K0eo/fWoa4L/TzbCWH/sk5OW8RIOWFVZgOexNSjVqiUDPqI1yfpS95lPVLTrGhVt
	zqoP6mCdKpTtivSA9fPpPNsbxPQZKoJfAAkIE1QlX6B7T+80Phtm/1dqNIc0OXBFcr+Drf
	0kjvEVhlwnNlrmSUQyR5+dv4DaIuvtfPHG2mPItdd8kpWYqiLXqX9iKdLEH/3DTEFwL1rZ
	jweSTDtsi4bXjyBTydwc5CuPZ8yzrt41q9WN5M3XUQGv7XHHZhc1d186DY78MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796731012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SiT1ASBiwWE+CokPyK6TtuXx8rKflaEbH0BH4i0iilk=;
	b=cvfWfVVrrcvf5/o87/94Om1SULah0rSqjMcV/Bd3/HUc4SKTD5BSsIzuZCV6SP22FZeK2s
	N3DaT/nSUUdtDxQMirTBnwFZJ4Bc/gdbmhLUTjiCioxdj5awvAmbw3mhqKmCiVFRIyZlIP
	/fNE3Ykv6yQvlqPt2hJ/9cO4JA7tfVpJF7vV6yuuqX/bozXfTQVg2KqpiJ1tVgZCV006f4
	7n5bir99ZiVLQgil5UAsMmIOC23GgUgcQ4dycQ1Fa6W4ES1mTLDXst2gx102mPfycwA2SX
	Hmx/T9GRrFRBB+Q9u39DQRboS4cG16Q3ZkA4MhMWv7M/3wE3IOHuZCX3EilH8g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796731012; a=rsa-sha256;
	cv=none;
	b=U0l8hdeS5KN8TLUpcVuzJAxX7hhVPwVZgpD/tJrSrgmiqfjuobcfwn/3Zo0sGhtumbPC6d
	7QYejXhoGJkLSyo59iKJi8dua+AuDOBp1Xe+apLQfOOqPNm5ARVtkGYtu3jiFg3Ze6GmPz
	12lEM1InYXVw9HUFgLlK3nyc0Baw0yYOVXVhKT1Q0mSKt4Y4vLz7Z18lRCfuTYV2DoRBy9
	b4b1croLE8r4k+zVxv+cRHZkj+JwqIrnimBPTZjEUDQgTF1b5MDQLz7fszMmA5tLVGRnap
	XOSjkZmrk4J4OCqUcGPVkaCfRPFz+73YdUhsGcoQkBy73r489aRN9xAG0U4u3Q==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 39A891BF554; Tue, 08 Dec 2026 12:56:52 +0100 (CET)
Date: Tue, 8 Dec 2026 12:56:52 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Subject: Re: [PATCH 2/2] mci: set the default cdev name to mmcX
Message-ID: <wdsvn33tkcgzdpawb4ew7s4ws6vzfwblp6y5o73zx6a6wvojgg@hw7iqqqqpecr>
References: <20261208081444.2240770-1-m.felsch@pengutronix.de>
 <20261208081444.2240770-2-m.felsch@pengutronix.de>
 <35cb4f55-2a2c-4092-bead-7eed7c7a60b3@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <35cb4f55-2a2c-4092-bead-7eed7c7a60b3@pengutronix.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_035656_278821_276A1F5D 
X-CRM114-Status: GOOD (  27.97  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, On 26-12-08 11:03, Ahmad Fatoum wrote: > Hello Marco.
    > > On 12/8/26 9:04 AM, Marco Felsch wrote: > > All current MCI drivers are
    OF based except for the new sdhci-pci > > driver. Most OF-based system [...]
    
 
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
X-Stat-Signature: cft568pdp1tzr34k3phug11q8rifgnff
X-Rspamd-Queue-Id: 17795205BED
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
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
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

On 26-12-08 11:03, Ahmad Fatoum wrote:
> Hello Marco.
> 
> On 12/8/26 9:04 AM, Marco Felsch wrote:
> > All current MCI drivers are OF based except for the new sdhci-pci
> > driver. Most OF-based systems have aliases for their mmc controllers, so
> > mci_of_parse_node() sets the name to mmcX.
> > 
> > Because the PCI driver has neither an OF alias nor an OF node, the
> > default cdev name falls back to diskX. This naming scheme dates back to
> > the early barebox codebase and is far from optimal.
> > 
> > Rename it to mmcX instead, as the hardware is known to be an MMC
> > controller. This aligns with Linux, which registers PCI-based MMC
> > host controllers as mmcblkX.
> > 
> > Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> 
> Sorry, I think changing the name is way too much breakage, even with a
> migration node.
> 
> I don't mind some new global numbering scheme that's more Linux-like,
> e.g. starts partitions at 1, uses mmcblk instead of mmc and you can opt
> into or out of it, but changing all disk (e.g. on Raspberry Pi) to mmc
> is too much regressions for my taste.

We're talking about MCI disk naming :) USB and S/HDD should still be
disk. However, I don't mind keeping the name albeit I still find it
confusing not using 'mmc' as default name for the MMC subsystem.

Regards,
  Marco

> 
> Cheers,
> Ahmad
> 
> > ---
> >  drivers/mci/mci-core.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/mci/mci-core.c b/drivers/mci/mci-core.c
> > index 2aebc4ff1e5a..c2789daf141e 100644
> > --- a/drivers/mci/mci-core.c
> > +++ b/drivers/mci/mci-core.c
> > @@ -3148,8 +3148,8 @@ static int mci_card_probe(struct mci *mci)
> >  	if (host->devname) {
> >  		mci->cdevname = strdup(host->devname);
> >  	} else {
> > -		disknum = cdev_find_free_index("disk");
> > -		mci->cdevname = basprintf("disk%d", disknum);
> > +		disknum = cdev_find_free_index("mmc");
> > +		mci->cdevname = basprintf("mmc%d", disknum);
> >  	}
> >  
> >  	if (!sector_buf)
> 
> -- 
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
> 


