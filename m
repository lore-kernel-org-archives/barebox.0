Delivery-date: Thu, 10 Dec 2026 11:54:13 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbbmv-000U8q-1T
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 11:54:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CAE4E205B8A
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 11:54:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jRx21VBO;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ak6X8+03;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796900053;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=KhQDpwN+SrSOytYTju7AX5Ms3b8bjLXrk9NDYuLlSYw=;
	b=HjrLBOfjtJqZNwIN6B65mNvSikKHh+GJDGGC9fiFzFS+anGY3i0VvO8f4WDvI2Xzt92uNr
	65gR9gMzwVPL7osC7kULZV3Bq9X3bANpE2SUqlI7FA/iuIqaBHdnVkQr3t+gscAXEgPptk
	4IeNUTYHC+opww9SA+N8E8S6YZizc5uqQLDhKWlwoEpCCz2WGSnNko8sh0t8cY/kdH3plu
	L6PoyUglL6vokOLPIZwle07FTpRCkwB8Uh5nnSi18wZkPJRvcONYTCfehQ3vO5pZUcE7Y+
	GYYnS8u7GNk25G3ANolHys142rSZYk8Qd2KQIsuzZP8Fhsx2qXzjqIS57EGhMw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jRx21VBO;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ak6X8+03;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796900053; a=rsa-sha256;
	cv=pass;
	b=WuNmICQx+bVjQrlvPJBT9WbnnafXJjRbEVBkJU9ouHmaiP/Z7w575YVq6cIN+fEleQSdEv
	BDFLETF/MK3aCcBM+YwfSY/g1DLxWP7GQr2Bp01Zj6TMzDUqVOafHUJVBeItJ9MQacZ/jf
	tiWh4EkcSwqcFIc3z6SS30UgtMnOopTiFa38ic8XR+piuK5ZAxnG1yNMUfZsuTOkLlPmmP
	O6tF/YF+GpzTmXO8GECEsqhBbsEc0MOk6o4K9hpCxQYAQXkvBCXnty3qMvoj8pUzzutDhi
	Ti2RtpN50w1jNfm+eFHj68Ew8rupUivBQtImnvB9pHnxIYvQgtXgfKmydUP05Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KhQDpwN+SrSOytYTju7AX5Ms3b8bjLXrk9NDYuLlSYw=; b=jRx21VBOzhVYpXj4dCcKusGDFp
	L8IKtA4pAkbqyTi1wNrKVofv4VMfjDKvxO0PNZ64BFbVsxK1hx98wcvRssfnj1WNhOHQ6gvQVMEnh
	102rCK0rkR427ZX4xS6DK+UwOUIM0wwHdYe+4xuzvgfFnHTpNFX4LQMDgZQyYPF18lbGZsa88cnH6
	YtIzPaspt/+3gov3Tyodulr3GkfWlg8O2kpBEmnlvBhV9J2xBlp3EeNZQHWY+IGu/TX1eWzXfYOBI
	f+tJHhtX7gJNUlfo2vKoGqFNPiNCGG5bo9464HywRXq18X27J1U4rRAz0/uRg9m1Pv/YJBielW+xn
	t/9OdYVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbblq-0000000Ed66-1nXS;
	Thu, 10 Dec 2026 10:53:06 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbln-0000000Ed5Z-3pCO
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 10:53:05 +0000
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1FD4B200F45;
	Thu, 10 Dec 2026 11:53:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796899982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KhQDpwN+SrSOytYTju7AX5Ms3b8bjLXrk9NDYuLlSYw=;
	b=ak6X8+03uTVYQx7IVLWb3AeW9IyD1u0xskzvNBrRPT9/7NiX/n0b96TF78C0EOfYCXbc3Y
	PsfN4Z6dhq7SyYiRyhBP/Nk1u6JUkp/1lN4xRkNOiqoEf1s10KV265U6Ak/5jFDiJi9quD
	qjKipGGA5qhm3lnCqVWyEXRuDphghenPKJlaU82MzHSLNGRaG7n9OPUcfb6NRLosHDPycR
	pvDIOluAd16yzgOHcCJPg59KN8QbkSzwBtqKMxS2dVRJfClewtpmT5yIUbZGZGVN2xcmKo
	Hp6OiDQ/83Rjb5VuBzjH6m7O4F7O5ph/gI20dghMV21LVzL0ayDdi7q70lRgrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796899982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KhQDpwN+SrSOytYTju7AX5Ms3b8bjLXrk9NDYuLlSYw=;
	b=X+7rjI22QfHpYDN+sYqVeDlDO8aaUpaoKQiYzgoxjzIXlGLmjvU1JueJ6tH9xGe28Y3qGv
	VVv5hfOj/sh/irrye9zu2H6Z7hWlnsYw+CpD8EGOzl3ALHM+XSB0BZjpom6Zw6SXSlF03e
	Z/YTR28QJRacOAw14Ej0TWZBpeo7XCcoP8uicyppbjz6fBXv2sHJqD853dmiuICYj7MxVu
	iJc2J4hY3xKh5VjbOe5Hoz3FOVu7Lz72mAFY+oVrsVfha2P6RmZgB/XwQubgdbIdGDF7tc
	cvgQocrklDvXPd0i/P/kRHviL2inrzCKfk0aX7n2MO634A06DhMx3MG8PBpuiA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796899982; a=rsa-sha256;
	cv=none;
	b=Vk8ShjPZPwTLW0XNSerDIlAbwuhICMCAu+noneAa6Rl/YW8Iv6eMldFb4tluKjPsCvZnKn
	U3xeu+W4vMPJDF/PU+1t1aHJrNklimyCAFOJefnIrJHV5kvY98WFBxxkL1Pwca3nr1JTxs
	p4fC1fs32BHQZqC2noml+j+vmaGOfcBdqUcJIfVeXda32WMpd3kWgoK6tp1JpbNvtpOTej
	1+eiUSKNUUUrsLv9JRbnwUh7yLbSYmCefw3lGoG4qhDvH8/WUfxh8Nr4rfxGmx0VdTpeI1
	9/Ns2EKL0flAqT6HX5sT04vqTr9nqjpebf6bn8iPWGp9k5RkLV28MT+lMIVEHA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id F2A161BF554; Thu, 10 Dec 2026 11:53:01 +0100 (CET)
Date: Thu, 10 Dec 2026 11:53:01 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Subject: Re: [PATCH v2] eeprom: at24: verify that chip is accessible during
 probe
Message-ID: <axlprtqs4hybdap26mtpsbpnfqsskisceyc4ebhr4oak4jhtvr@qqrgs73qrnfr>
References: <20261209224135.3100008-1-m.felsch@pengutronix.de>
 <a68a34b0-aa81-4b15-900c-daaf2e35821f@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a68a34b0-aa81-4b15-900c-daaf2e35821f@pengutronix.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_025304_104045_6E653720 
X-CRM114-Status: GOOD (  23.47  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 26-12-10 11:20, Ahmad Fatoum wrote: > Hi, > > On 12/9/26
    11:39 PM, Marco Felsch wrote: > > Perform a basic sanity check to verify
   that the EEPROM is actually > > accessible by reading 1-byte. Linux [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: CAE4E205B8A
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
X-Stat-Signature: pcdmesbxfbwdf939tgn9zjkgjpintcfg

On 26-12-10 11:20, Ahmad Fatoum wrote:
> Hi,
> 
> On 12/9/26 11:39 PM, Marco Felsch wrote:
> > Perform a basic sanity check to verify that the EEPROM is actually
> > accessible by reading 1-byte. Linux does the same sanity check for all
> > non-ACPI platforms.
> > 
> > Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> > ---
> > v2:
> > - Link to v1: https://lore.barebox.org/barebox/20260218124307.2358552-1-m.felsch@pengutronix.de/
> > - Don't cast at24_read() errors into ENODEV
> > 
> >  drivers/eeprom/at24.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/drivers/eeprom/at24.c b/drivers/eeprom/at24.c
> > index 06a2a4b22697..acd7aac6e4ae 100644
> > --- a/drivers/eeprom/at24.c
> > +++ b/drivers/eeprom/at24.c
> > @@ -373,6 +373,7 @@ static int at24_probe(struct device *dev)
> >  	unsigned i, num_addresses;
> >  	const char *devname;
> >  	const char *alias;
> > +	u8 test_byte;
> >  
> >  	if (dev->platform_data) {
> >  		chip = *(struct at24_platform_data *)dev->platform_data;
> > @@ -487,6 +488,11 @@ static int at24_probe(struct device *dev)
> >  	at24->nvmem_config.size = chip.byte_len;
> >  	at24->nvmem_config.id = devid;
> >  
> > +	/* Perform a one-byte test read to verify that the chip is functional */
> > +	err = at24_read(at24, &test_byte, 0, 1);
> > +	if (err != 1)
> > +		goto err_devfs_create;
> 
> What error code does this return now?

The one from at24_read() as asked by Sascha on my v1.

Regards,
  Marco

> 
> Thanks,
> Ahmad
> 
> > +
> >  	at24->nvmem = nvmem_register(&at24->nvmem_config);
> >  	err = PTR_ERR_OR_ZERO(at24->nvmem);
> >  	if (err)
> 
> -- 
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
> 


