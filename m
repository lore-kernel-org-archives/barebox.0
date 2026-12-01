Delivery-date: Tue, 01 Dec 2026 11:14:34 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYKsc-005BJz-2y
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:14:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 51FF7201BD1
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:14:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="HZH/NJGx";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Wgbdsh9N;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120074;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=zv0JkxcUuF4Y98FbQweV1woudv9M7hUUipb/ykNWaa4=;
	b=WIZ6LDoIcgFVm7YZyIS+5Cu/bBTe7b73Y7el/MUwFflaX3y+dnpNB4fyNFE9amNWwwH+z0
	k42ZiSrTvpeRCLaBv4s0hWfr/FM8/QevJLLgfuPYXvmVg2DYML3q4aOayeuttF11KrU07J
	I7TzvTvvOvkYe+JCuUuU4OxmGjnKTdX1MBQuKRe9D5az/nJy+XsDYPX4hHJ6SPVNA1NWHX
	IlWzaHCRvTimk06BIh7DqrMP/Fz4zsSSfGyl0YyndaJ4+LF8y+7TinWGtkyss0uTbx/1s+
	f5tRbViy8I3RxCnclsTCSoMK1Xh9/+l9utA0SzTrnBV86QVxlKQJ9TjxEq8ijg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="HZH/NJGx";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Wgbdsh9N;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796120074; a=rsa-sha256;
	cv=pass;
	b=VAVHYcoTn5TlNDU7V0RQJV2+9+OkjK5E3nKxvjV6B5lpiwDRzGgX3sjs5q1G20igJvg2wm
	KR6kf0vq3rnoPYoV/JIuIy3n+gN0pufs6vjrSR8w5TG39WlHB/B3ftFCyDMb0X1QJalXw1
	ljmt3SgcDUx+CAEGpY34rFipwOtiD7Vul7iTi23VC1NhEZfvsZ8xjzWbFmzEDqlNNPyHi0
	HwvEz7kFRZgMxxhkf8zYnlTzCDQfVN79KY21iICuFO7LTiB9joBUsBlbyy/nFBN/NqOYi1
	BwbiOlgtJSq70iib+0mtQphZlwPVFqDM0KNxWEVVEU8cwgzJ6FvYjdlISQwdaQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zv0JkxcUuF4Y98FbQweV1woudv9M7hUUipb/ykNWaa4=; b=HZH/NJGxTAdeXq
	Cf1aivIA7LufmVXCsbdqPjkQhGwjzsBVoGJwHej4sz3P3N6IBL3Lzq7M4AlMsK0gxxMHpBy2hSEhE
	0TPppPx+j+VUmZGfqH9KgvXPGTiju5jd7XtWHMFDN3KYXBNzyvQm7B0yaf5CDWF/Qlrfp4Omw9HeX
	t8tgnyjnWuRtu1x8qkWXd4cjinollwccoKyh07W2U+JlurRyiKKWOi62m19Guy0S2jU+upyXpiD6r
	vzlqX/GWmJe+Sdw5QTabb6iguoguWDyAQekpytP8Mmw1qYhoXJtbluTLbgXB32JMLuLHRYnc5yTc+
	SAuOkCKOMLz2KBuKeqwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKSn-00000007Fjb-19Cr;
	Tue, 01 Dec 2026 09:47:53 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKSi-00000007FjH-16mO
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:47:52 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 46566201010;
	Tue, 01 Dec 2026 10:47:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796118466;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zv0JkxcUuF4Y98FbQweV1woudv9M7hUUipb/ykNWaa4=;
	b=Wgbdsh9Na2Cko+D0SHUlxg00ASny2ylL+tr+4duzwnnIVcSleKtHMu3NUstS6enLi/6rw2
	RSeMIpJdFFKf3AkNuUqfUANQOtMM8PaTOXdHB9gO9oV0fuuqAXNd4U8PIMR09AzQFS104E
	1GCl8DKWCqJFT7gjo9tX3HAGHxdEb3rsJsOvF6E4hMGZsBxm+WnfaxOyqqh8NW8l45VLoY
	vLjRuZcAIADzSd5rG4SLN6dPMqK71R7dT3NRL9rk2/kHchsFJagOjHoi7TFkCJlJHOniPJ
	41T8YzO+Z16Z8iY4duU2OO9VPkQbpBnNIV14WUIUpTPJAolT2pPpTA7SfJY7Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796118466;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zv0JkxcUuF4Y98FbQweV1woudv9M7hUUipb/ykNWaa4=;
	b=GwzKGwC4tKlmv1i+kEV1V9n75O9lqXhIcn9KgwejuAk6NnmEbfi7MJmilf2ekM2RzKb0iO
	ywiqkOLNqpwTO/yxcLoZCj0gmtYwVw78z5qpPc1dzmuMK+rbHWwGQ+CFM085WpbUYY05rm
	7Krwl3sR5gva2Lww3dPz7AwPK2xa71OALFG85P7ZB4WVJBLASsBTvRvxhhe2jTEyyha75O
	fKMbDU13cxy9yE7ygcmX6KvekaVzPCp5ZnGnCc2T+EYigOZkI3yXE3GQYIgC5SYHInNYgl
	8MFwrnnveZgnOSc7UDOLxk+HY5hlY/prLeBs5XEwztbJyXrFFojPZII+/YhoHg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796118466; a=rsa-sha256;
	cv=none;
	b=KpyMX6mL8vy66JKZmVnx85r9LaLYMzg10t0z5+yzm4ANIDjLiKWw0YpFQWhtO0u7MXLLkx
	Egz9SgazotlEzYWiY6H/ds3S3VhIqgE2jSCJ8JNlUoakDDqRbM9Q9JJNtlvzL2iGd3j6o6
	yfFFNoydZLbdFZ4hVzMuIl+98hi0xpry5bSiBMLV9fxNvGucfunFvjvSAd8J0J5O9WENaV
	/s8a7/g2mxcNlDERWirCUYLCJuG2W+mRna1Z9dsvpVRX1McMi/c9aTTT8lxuXxZc0OB9ED
	tBwUdwfD4oBytnfdvyGEVz241FUXSr0C6xH2J6jEj+pRpN/m7fvw+zmK6mZ7KA==
Message-ID: <d2f5d91c-41e5-4713-8c48-7abba9655f4a@pengutronix.de>
Date: Tue, 1 Dec 2026 10:47:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] ARM: nxp-imx93-frdm: select DDR timings at boot
To: Freimut Diener <f.diener@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 "open list:BAREBOX" <barebox@lists.infradead.org>
References: <20261127-imx93-frdm-2cs-ddr-v1-0-64f5a99b3e4b@pengutronix.de>
 <20261127-imx93-frdm-2cs-ddr-v1-5-64f5a99b3e4b@pengutronix.de>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261127-imx93-frdm-2cs-ddr-v1-5-64f5a99b3e4b@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014750_487136_9CCD999E 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 11/27/26 10:42 AM, Freimut Diener wrote: > Build both
   timing tables into the same image so it can boot i.MX93 > FRDM boards with
    either single-rank or dual-rank 2 GiB LPDDR4. > > Try the 2CS table [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Stat-Signature: 3e4hxwrkmtujawjc7kkgruotwf87g45s
X-Spamd-Result: default: False [-60.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 51FF7201BD1



On 11/27/26 10:42 AM, Freimut Diener wrote:
> Build both timing tables into the same image so it can boot i.MX93
> FRDM boards with either single-rank or dual-rank 2 GiB LPDDR4.
> 
> Try the 2CS table first using imx93_ddr_init_try(). A PHY training
> failure returns to the probe loop so it can try the 1CS table. After
> successful training, the helper checks the rank density in MR8 and
> power-cycles DDRMIX only if that density does not match the table.
> 
> Stop before handing off to TF-A if neither timing table matches.
> 
> Signed-off-by: Freimut Diener <f.diener@pengutronix.de>

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

> +static const struct {
> +	u8 density;
> +	struct dram_timing_info *timing;
> +} frdm_drams[] = {
> +	{ 0x4, &frdm_imx93_dram_timing_2cs }, /* 8 Gbit per rank */
> +	{ 0x6, &frdm_imx93_dram_timing_1cs }, /* 16 Gbit per rank */

U-Boot also has a 1GB DRAM configuration.
Any reason you skipped that one?

Cheers,
Ahmad

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



