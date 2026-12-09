Delivery-date: Wed, 09 Dec 2026 18:52:02 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbLpi-000Ero-2A
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 18:52:02 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1781920284F
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 18:51:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Ots7NQ3l;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L+CMdstU;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796838718;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=zDY5OBC5hG7nmRIMD0/vKnA6D6vmTZe+FSzavVNRuL0=;
	b=HBalYpzQf9esIgEeaxM1t7kgGuFzIrFMBFaytsu/gLuJRiaCsycajv7OWazmOd9uEK3brS
	C5DUIeY6IGCfGuOBEUki3dHLJ1gvUYWa3zgvbrohZ+INBxyp40G9FinSv1OD/AjZN9EdTt
	0PjBupGqkwvGAALPdWktUrBZ6czWcn4BYkAjUVruyb7b4pAktDXBP9T4ap2wg63ZEEnbO3
	aMmsM4bNclGYDQD0pMNQXqntohaXhK/o0YiEnkK62lV5oNBHJwYlWD1UgkA8LSmeAYX6t7
	bGnLbGuq+NQOc9nrjrmNbaJB/uuOSvvQnjMI8l+PfKlNrPbOmXVUvGF3g7Zm7w==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Ots7NQ3l;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L+CMdstU;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796838718; a=rsa-sha256;
	cv=pass;
	b=BVZrbXSb/YGvZpCHCmF916EJ36kfUmavZih2IzRcdLm6f5H6JtuJCbl9tPzkBxWLIwvRrz
	EX8oZVKG08/QiMKlW56MM+zmJNP0li9T+39j97CzqyRkvLFrtdg1S29K43XiwYG8I58B6l
	SZ9qEadfga9UPfaLUcx5AxmhD5H/XRWxqLirCglp8C7hCUOP6G94w8i7zwfok3IedBx+YQ
	kjI4bPkZwp+06QVdcFa0eqesc1GJNqXPQqXELQoaYsAKXi4erRvLxTLcSRk24PFQk1nwcO
	PPm36W09QAyhTHwVauWF9+Xl5T5PM2IMFXTm953EfPnM2rcpHE94cqZOKCCMjQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zDY5OBC5hG7nmRIMD0/vKnA6D6vmTZe+FSzavVNRuL0=; b=Ots7NQ3lPg+13l
	asOWoe5Wimwo69rMsXUw7Yu0syW20qaNQlCa1qQ6bDwtuBVZLd1P0ZlYhePvq+3paqC5p5FoRHgST
	nkNK2oexPUB/Pj0pC1997hqYOpNLSYhQXPE4CswjnmGTp6QM0rSYOdqlPwHc9rgcQL8zb+0Cajz/1
	K6A9w0vwEtoJXaocEVVoJbX0VtnFT+J/7y0k4/2oFaUGgKopIU1/7Z1N1mpIqE/BCuiadnxeQVODk
	p1O3AqiWNzSDHIRCORT89HGyKajoKtLdn8nWfWYeRUhG2x52tKdIUDa4LUtBc8v0XcMXT4Ob80DeI
	a+2Oe2R9iLwcDY2DYzhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLoO-0000000CuMv-2U2P;
	Wed, 09 Dec 2026 17:50:40 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLoL-0000000CuMP-15Hk
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 17:50:39 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1a2761c69fbso2518143c88.0
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 09:50:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838636; cv=none;
        d=google.com; s=arc-20260327;
        b=G1uWzZOeUybd6iGeXJw3tkoN8BNw4VOe05jAYYYUyOp4gSIswxJpaX6sBrHPOGRKT9
         exyWTOtjzMGUd3weza8Kr/6spF1KdsKpAUjuqK/vvur3HeviIN6LdKJPlY2iDsKCcmc8
         yZisRMBjotpRMSSkTeUNzLyBB8rDkiHG/c8rssQaXc7ExQi6qKmE6ZsqG9Oxn9PZcDCm
         fevIuwukIFmAu5gq4WZJ37nU1/wxpyW3l2Oac5MSXViw/OMuQ564fZNcGoC98QGD/ib6
         6xT85kjZuETVlRyQbkx1W/7xBNKOrhiOX8/ulkEe6L9MPRmkJN7+ta4k7/wviyL5eRMQ
         1yMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDY5OBC5hG7nmRIMD0/vKnA6D6vmTZe+FSzavVNRuL0=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=W8iMkUJ9zLjGdA+Xph1BDhsFOFUlkRXkI5vx5+OPxX+zraT270hhVWpP8MeKfRNRAX
         5ikt6pcfQJK7GhxrsalDrPLtnRRr66VuBJC2mZbuWpaXQy6Uv81F4xoBBDCgyJEDc3xL
         smVxWYnIkd9N+9ofpcJF0myI1jJ+mDyfCTwG3LLvBMcarN6WGWmhCRn+t5s+ATo7heDB
         KKhvUKq+HzJLOJzpjyAZi4Rudoc3NU6ujVjnosBvNFgt9ORfHqzpTbt2nkCeeKS5L0yW
         9+rv+etgy2TsGduq8z50lbsUZ55OGkK4vnbKoNkzx4EjCzwdUYMc3pBOm1SMegHLj2LX
         uWHg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838636; x=1797443436; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDY5OBC5hG7nmRIMD0/vKnA6D6vmTZe+FSzavVNRuL0=;
        b=L+CMdstUBYRXAOQR7IwGVrBGeWR75sN0KOQMZMFQgYhdbIeH///cQOFdO2GmbV3gIc
         Tq/Ow4hV5mC7+M52+wjNtVICEalHsHSo6XohOGLKSEfNWxTVCN525UVhVaftkNxZfWrz
         urLKX1fHtDXVv+J76k6lCN1d0Pyc3TrQi3KKJvJWIpAqkgvCIh3fjOR4KMxjebx1ubnE
         vdAeWOJR4qpEa6cm/A3fM9Rs393A3MHAeB084sfhix11se92dtPDG96KvoNrs3Bm+ZVA
         HQ8ZesFCbHXagkxE4rOKprd3L7d0l82tcyem8Wn2Wm4KyBlsqVD2ftded7qT9ACpc6bl
         Q54A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838636; x=1797443436;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDY5OBC5hG7nmRIMD0/vKnA6D6vmTZe+FSzavVNRuL0=;
        b=jQ9I3YleVXkfU6YUlJ+AFoJQQxQRdnwvEuRyi7jLrbJPUW9JmZxTv2/MQCroBMQWu9
         Ns7A6Tjudza2FymrgZXsipiDd1j1iSRnNEoF5/1qnYh7+z8YbX+xRBTVGdJLmQNoGWRG
         AMGki6h8XQD4hb29KLd5TRkeWY6K1BhKiAaA+Nz1xTN0SBOhg5VZyEK4lho4olYgeXu8
         eQ645tej6zCP0ayy6FZi7cO+rAxQ+R8V4JGE8gZ7BMl9J7JLQFVzi+cIu1iGMxGF9JbN
         dAQRGeMsDWwQ4BCOzHCqga9IDJ8Zj+9iZeVrGSeo9mIVoWVYyENGR1SfIzgerhv7XdWh
         ssLQ==
X-Gm-Message-State: APuU4Z9MQwim29mKZLqOpT9wtqsQsx8GCjMIYWCt89oC70X/SyG5LqZw
	6GM3QED3RYy1A5QJxO2l0YUd0j2hHBNJpXP5Ab+ukEMM3YmzIW3+wJsw5IRq1vHxYF829Idh5hk
	9ozwCDkG4bDfeJ97/gv7vKkW224iVsPamnTg8sYUqNQ==
X-Gm-Gg: AZFdTZcnjMwT9ZjbP3CTInkhWuBhmkWMB4qgrLKiiYmlAjP4bRIgA6zbg6ziOy1RbM7
	LVOFb23Wgor5Akf7FxinSM0r88xrK+Tb9nZAbdSEp/VtWBs2yYiine6WfAC66jXCGfUKFpBsGO+
	iM405okvRmW6PVIdL7bcPPYgzOSX9KbFDip8KBp2M0tOrLsau0KvYM5QYU/+B44Rnq2kcq5EUWa
	UiS6KCHXHe8RQVXwC0rApOBdGQja3MvlF0B9rQqbjn88ZNT2QP+1Il6b66Qh0fGgh1GPepgIqlV
	qCTVlIwO1CT8eDOFO/Z4o9ONJbi6vsSLpZRzzT9a+6NHrNDcoT65VBRugFSE4CXPJsQLvoC6Fus
	p8QClkD8kI8Pgy77tRhFTylem0e0BeiIRiWPRJg==
X-Received: by 2002:a05:7022:b1cb:20b0:1b2:48db:23dd with SMTP id
 a92af1059eb24-1b5fe889f57mr3008557c88.16.1796838636038; Wed, 09 Dec 2026
 09:50:36 -0800 (PST)
MIME-Version: 1.0
References: <20261209161034.3266392-1-eagle.alexander923@gmail.com> <b555054e-9d15-4ab1-865e-2e7b463cbb4a@pengutronix.de>
In-Reply-To: <b555054e-9d15-4ab1-865e-2e7b463cbb4a@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 9 Dec 2026 20:50:24 +0300
X-Gm-Features: Aa3M54r3kzEhRQC8dScSIKRaB1HTeQKZnFJagp0ZUIurfs3LvhpVB8oxcZHECbo
Message-ID: <CAP1tNvQjHSWGE0qjuzOM6JbgErv+xm9ZBwLEYh7fCQNc8X_qqQ@mail.gmail.com>
Subject: Re: [PATCH v2] env: emit the default environment into .rodata
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_095037_301071_9941446A 
X-CRM114-Status: GOOD (  25.09  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Ahmad. That probably belongs in a separate series, as
    it touches the linker scripts across all architectures and needs wider testing.
    I haven't run into any issues with the public key sections so far, so I'd
    [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122c listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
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
X-Rspamd-Queue-Id: 1781920284F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-12.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MISSING_XM_UA(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122c:received]
X-Rspamd-Action: no action
X-Stat-Signature: f9ucw78tpntzfgabsezspmshn5ins7y8

Hello Ahmad.

That probably belongs in a separate series, as it touches the linker
scripts across all architectures and needs wider testing. I haven't
run into any issues with the public key sections so far, so I'd
prefer to keep this patch focused on the environment fix.

Thanks!

=D1=81=D1=80, 9 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 20:00, Ahma=
d Fatoum <a.fatoum@pengutronix.de>:
>
> Hello Alexander,
>
> On 12/9/26 5:10 PM, Alexander Shiyan wrote:
> > The default environment blobs are emitted by scripts/Makefile.env into
> > sections named .bbenv.rodata.<name>.  Only arch/openrisc lists that
> > pattern explicitly in its linker script, every other architecture relie=
s
> > on the bare .rodata* wildcard, which does not match it, so the blobs ar=
e
> > placed as orphan sections and their position is up to the linker.
> >
> > On x86 EFI this is fatal: the orphan sections end up after _end, so the
> > default environment sits in memory the allocator hands out, and on a
> > 64-bit EFI build it was placed at 0xc2540 while __bss_stop was at 0x9e7=
00.
> >
> > Name the sections .rodata.bbenv.<name> instead, so the common parent
> > comes first and the regular .rodata wildcard picks them up on every
> > architecture.  The openrisc linker script no longer needs its special
> > case.
> >
> > Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> > ---
> > v2: Rename the sections to .rodata.bbenv.<name> and drop the openrisc
> >     special case, as suggested by Ahmad Fatoum, instead of listing the
> >     pattern in the x86 linker scripts as v1 did.
>
> Thanks!
>
> >
> >     The public key sections keep their .public_keys.rodata.* name: the
> >     wildcard *(.rodata*) in front of BAREBOX_PUBLIC_KEYS would match a
> >     renamed .rodata.public_keys.* first, leaving __public_keys_start eq=
ual
> >     to __public_keys_end and no compiled-in key registered at all.
>
> So let's move *(.rodata*) after RO_DATA_SECTION and reap the benefit?
>
> Cheers,
> Ahmad
>
> > ---
> >  arch/openrisc/cpu/barebox.lds.S | 1 -
> >  scripts/Makefile.env            | 2 +-
> >  2 files changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/arch/openrisc/cpu/barebox.lds.S b/arch/openrisc/cpu/barebo=
x.lds.S
> > index 3473181b02..726a9ca080 100644
> > --- a/arch/openrisc/cpu/barebox.lds.S
> > +++ b/arch/openrisc/cpu/barebox.lds.S
> > @@ -50,7 +50,6 @@ SECTIONS
> >       .rodata : {
> >               *(.rodata);
> >               *(.rodata.*)
> > -             *(.bbenv.rodata.*)
> >               RO_DATA_SECTION
> >       } > ram
> >
> > diff --git a/scripts/Makefile.env b/scripts/Makefile.env
> > index eb17900e44..e615b67a73 100644
> > --- a/scripts/Makefile.env
> > +++ b/scripts/Makefile.env
> > @@ -16,7 +16,7 @@ cmd_env_S =3D                                        =
         \
> >  (                                                            \
> >       echo '\#include <asm/barebox.lds.h>';                   \
> >       echo '.section .note.GNU-stack,"",%progbits';           \
> > -     echo '.section .bbenv.rodata.$(subst -,_,$(*F)),"a"';   \
> > +     echo '.section .rodata.bbenv.$(subst -,_,$(*F)),"a"';   \
> >       echo '.balign STRUCT_ALIGNMENT';                        \
> >       echo '.global __bbenv_$(subst -,_,$(*F))_start';        \
> >       echo '__bbenv_$(subst -,_,$(*F))_start:';               \
>
> --
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>


