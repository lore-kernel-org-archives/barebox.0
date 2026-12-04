Delivery-date: Fri, 04 Dec 2026 07:57:08 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNEC-0068bi-0z
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:57:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C4030201E6E
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:57:07 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ZNzif94u;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=eku4RhKy;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Z9OTVdqh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367428;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=D0rsC8bht+xE3vLrN9AfkeuxVVoSzk7YIX3ZIIO/sso=;
	b=S/uQVcS1LP6QdTjpge9tZXcxbjTKaNkkQ/c0b6GMfppH+vzJQzQKBxFutEFNbCNTaBRH45
	4xnPFFnUaUdRg2faLd0Uph0heH0cqzm3ZAE3As2Rf4/XWEkBaB0K8Gc+ZTXUP9ScPn23vI
	q8SUQubo1WZ0VFmjcPr0vg526bA92imOuR7UGVvIw9DnCmYLxHRCUYK1JnqjuqW2uXNCOc
	e2bFze6LtGV3qCOnl2qYu+IRTcX2F6XyLZvcIx83NXB1vHHNvCHOe1M4BwfDUXTB5aazzP
	GNZ+hhspfWgFIlsPrWuSr4SwUc4Z/xRZzS7k3qXzlcl2rnzeIPZaEwzqeghD0A==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367428; a=rsa-sha256;
	cv=pass;
	b=QHihIT6T9V5R5SAUgFKZJOiUrt2Nfx6UFc7x6CFNIviQ6hremrxffkXau19m5LmPfIShaL
	hoO1QuPStBVLMhLLj5tbHvsSTjd45M7gPqYeTGN6QlbjdSrIdm+G0l+HBDYSDxEmlr3R3g
	QQA+LppFhchMwIEY5+ZIh21bSvGohR/np/h9OFPceLdX2Lj9p8ao3Ayh4BCrgP0MgA+oOZ
	QeOsEcq6Rw6l04+rerugVkvRjBeqoNUtgaPNBoECNs61+7QYmxrNLHs2GUVGWdTFin6HB9
	VdbEUn/KAr2NKZpxHpmXbJgVxrV8zwhl6awJv8wA0JZSR1q37MKkDkE77A0WnA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ZNzif94u;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=eku4RhKy;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Z9OTVdqh;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D0rsC8bht+xE3vLrN9AfkeuxVVoSzk7YIX3ZIIO/sso=; b=ZNzif94ud3K5Ok
	abYXibxGpktL2usW8JXmjZ1d/C/uPBKqZ7h1qbETn0pLGDhhya3dCLriZFFEtwWmUS565fzIT0L7K
	jBzJhFF0KxzxsPkPmME9TGbXsbwfNnBQiohL/Ai/e9yDoJcIGQ0aFNV5JH4vfzyiwG/JuHxWqJe0w
	0kJnrd2JKEBI0TYEoBzM+wE9i4rFJ7xBQQuTNMO+lNlXNuNPqzguHk7pA99JnX08WT/9/A9FhoLQe
	U5teZpWJAenhD2+/LYzRKE/weq751ZdUMIMmiu19PlKLc4l22pObhdFM1HGdzHvk5OfCaZ2LZR2pg
	Y3lIsDmCcL5sS0B0Bpmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7o-0000000GqU2-2PGo;
	Fri, 04 Dec 2026 06:50:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7U-0000000GqQP-3UAz
	for barebox@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:50:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description;
	bh=D0rsC8bht+xE3vLrN9AfkeuxVVoSzk7YIX3ZIIO/sso=; b=eku4RhKyLCzFz+QtD3MKHwDDqe
	oZWnyP8feGpAnlm2GAmOJGdY51sWttxaOMi1rNs4cdTSUaNs1a8/dY8QzcpYgQ8iogtey5q1wgIjy
	dGhIbHdlO83K4lTgVzKbC0ZUHP2C9DEdHsOi9NPNXHhVsMHYFsZxfz3h9F4b+PySfkSVSBtDGdp0h
	4Q/nIKGOponkRUk7x6VCuw8gYiXBhtc3yfAdilYcrtv5mRuNEgPefcJFc9p4TrbBE5QlKAGTy0Jx1
	ouFFl0u9cGLkTgPYglS6M/sM140Do9aVyKXaarFP61U1rPYPsTlEp0yT1WwVz3tifjmA6OXNgRZ6P
	QzJ3msdA==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7R-0000000E4hO-30KD
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:50:11 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7EDB7201838;
	Fri, 04 Dec 2026 07:50:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D0rsC8bht+xE3vLrN9AfkeuxVVoSzk7YIX3ZIIO/sso=;
	b=Z9OTVdqhS0p1wN/nhXTvcZmfjY22a24yONsTkbQPUO082F7NX2p8ia0OEzxYB7W0zsBrqC
	+PJ1ZzMY+vPN8cQeBT2/eLuc68vbmRkWJ0MEHX2ebbJp6PU3iDTiXhGQkbYDrgHO7SA/T9
	sL3A4uOFbc5u/4hK8eANFRY1Iu4nzlz/waN+0GWVoIUdZb565aE4dl9dbw72IYHLiRIqnp
	kwp8Ya3DAXgl3PBXewmlkoIARtPJiynZ390szv05QV1I/BGS3zkdXrKE+ucOuA+QAclxIz
	8hr7rB3JsS7IC1Cu69eJ3wN8Y5ZUxsAJElO+tU8HMUcxi2ak2e+jIsbTvezgkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D0rsC8bht+xE3vLrN9AfkeuxVVoSzk7YIX3ZIIO/sso=;
	b=Lo7BnKitEYLP8NuxPw8dXN8vdBzHp6bGnpqmnhERHtSggWFUBQ4EDAQkFH8DlNagBNnH0S
	llBq/YHlcqJcAJIj4F9BMh3TOuewx0WR9imUkHh3lCZcxPfElLDpIWslbyMKKaE3vvYWE3
	NsTpTJjItNyRckW/qIM5msLWe9VLWSgB3+0LbeLXeVXISjWHoS5jteeSuAdTttGJvYbAUb
	Tyja4xj/0mMm6LApEOg442Aqlyu0RQObGhHyURlgBovbONvmJYo9RrdaBSM+NQQExusba8
	QcaeadR+nuMhFAEp/YQeikPEe1Q3zkJDtXqvOLBOqTAwfxAQhXFANyGUvJ+EfQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367008; a=rsa-sha256;
	cv=none;
	b=S1xzF9ecdt4HKB/KI0A4IKDMDELlWA5Dsr4wXRCsna6sJI0UUMfY1TyHK19mQbzO1yr6a7
	3F/zCNs/bomfL9iP66XZEXEN8z9+eUoI/PnxIxr+GE/kQEXU2AhncgGPQsd7B8P6PZQ8Jw
	iwpjdmAlV2eyX4akPzmPeJEokubg7wvDOLd9ExcZuiy4o2H9tGvCupXpTO690X69wEgs0V
	ViLcTwg0HDtbagT0NzKv+HidJEXFn9t5Z99NvKHaeM52+zWcWZ1WZy2gx3dIKkOxy/hHeV
	mFBR4JEfixdLIeHigvKmK3VnEsFgRydmrSbVCex/osF9JLnH3ny7a9Yo6ncB/w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 6EA9EFF86F;
	Fri, 04 Dec 2026 07:50:08 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261130134447.892879-1-eagle.alexander923@gmail.com>
References: <20261130134447.892879-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] mtd: mtdraw: fix return type of erase stub
Message-Id: <179636700844.1233003.15269474313499981338.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:50:08 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_065009_851027_5E8A6D3E 
X-CRM114-Status: UNSURE (   9.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 30 Nov 2026 16:44:47 +0300, Alexander Shiyan wrote:
    > When CONFIG_MTD_WRITE is disabled, mtdraw_erase() is provided as a stub
    > that is assigned to struct cdev_operations::erase, which expect [...] 
 
 Content analysis details:   (-0.2 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-64.75 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.94)[99.74%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_MED(-0.60)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received,2001:8b0:10b:1:d65d:64ff:fe57:4e05:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:barebox@lists.infradead.org,m:eagle.alexander923@gmail.com,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FORGED_SENDER(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	DKIM_MIXED(0.00)[];
	RCVD_COUNT_FIVE(0.00)[5];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	TAGGED_RCPT(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: C4030201E6E
X-Rspamd-Server: mx1
X-Stat-Signature: rqqnwd8nmxhekaxikuz4tok6zbk8xc9m


On Mon, 30 Nov 2026 16:44:47 +0300, Alexander Shiyan wrote:
> When CONFIG_MTD_WRITE is disabled, mtdraw_erase() is provided as a stub
> that is assigned to struct cdev_operations::erase, which expects an int
> return value. The stub was declared as returning ssize_t, which makes the
> assignment of the function pointer incompatible:
> 
>   drivers/mtd/mtdraw.c:274:26: error: initialization of
>   'int (*)(struct cdev *, loff_t,  loff_t)' from incompatible pointer
>   type 'ssize_t (*)(struct cdev *, loff_t,  loff_t)' [-Werror=
>   incompatible-pointer-types]
> 
> [...]

Applied, thanks!

[1/1] mtd: mtdraw: fix return type of erase stub
      https://git.pengutronix.de/cgit/barebox/commit/?id=0e88e7dc22e2 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



