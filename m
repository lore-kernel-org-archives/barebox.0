Delivery-date: Wed, 16 Dec 2026 12:24:51 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdn7r-002XjK-2C
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 12:24:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 27356205CB6
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 12:24:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gKkxvt32;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="0u10/nz+";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797420291;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=gLG+eudhN1qWY/NbtXTd8oN9SmCx9cvx6qEta8BTiTg=;
	b=cv6HuJOrxRGR/yBWUSLdEfpC6toLJbr/s9roZnIwBX5LNSEbn4QoVrIOH/Wud5dv0y7QXo
	ltNceaflL6ccoePlODOB3yqASROuxdYNGojAtDwiWDySpdKx/vpssAVh+MVkqMi7ug7zFO
	TYd5pdReN/RQ+V8leFRpW2RZ3PykzBZ4b2lH5anDYE/a62iqPDRyhCel4OGpp00uwElxuF
	bpy18lNoqIa2mAma/2BOn+PZn/0UAUIJIlK7BjQRH9DdAK5bpA/NVMsY7FYC2igmkoik1B
	h4SJ3BIRQAI9x7xpUeJz3O2/wxInV7RCHY/sap0KCuiLrdlaKCvgFlwvdwQXMw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gKkxvt32;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="0u10/nz+";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797420291; a=rsa-sha256;
	cv=pass;
	b=Z+G3GvcLUAcRTqSIG4GDWiXL6b5Diwp/rtd8UM/y7VSoP49X941HKvi1OMnHzBvTNq+Po7
	8zm8+DBCa239nUEGXHRowz7YlSy3DfhAGLHAU+pTLGY3tmMWKH7j/ehQUFVtgHWbOHbSaG
	2uNLt+Xf3Mm7giWnFFePkX1N2whmWsVXMVjlIg2i0CsHdsrnC7ik28hV7O+3tJCpyNswMZ
	CM2T712f1lQQlhVW1EW41BvSxMnS+Dz3+QzZKbe82nhPhV7R5oEApLotS0U9CXBVh7KBAM
	PHqD5GiAP9IshD4u0pDFO6+AEUxybT+XxKMNwyeRI9FPU6gVITxDTYNw138iAA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gLG+eudhN1qWY/NbtXTd8oN9SmCx9cvx6qEta8BTiTg=; b=gKkxvt32KNAOJLS1J43ySEb7V0
	kIKGJekmrY07knvqw4IT9WLT6kGPzcHt8wONy8iZ8zRkV5uSGjssLq2wAF04mekQH5C4gt3gX6LeF
	FdJhzxAwq1eyOo1e5QTWmUMV+FoPjVdokFd4IQUYTqMfUOwuA/0Lpueb+zzVISKS70qKbIf8ySg3R
	DtLUr4JmrZWbxrm6Nq/ENTc9gluAAu/C83spGWyFSzgUhZsBCdwS0U72B845UK09MlaipuWDcvPcA
	UOsn8LVRLQKGmXueM7Db5d5dvnB7pVQ4lELmxEpPDKUqdRpssPg6y0pC5LMU8XwfD174y2jlj3w+m
	aTgqnSiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgT-0000000DTkl-2nrA;
	Wed, 16 Dec 2026 10:56:33 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgQ-0000000DTkK-1knR
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:56:31 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2364612c88.1
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 02:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418589; cv=none;
        d=google.com; s=arc-20260327;
        b=RxymNYu7JtrhAgXQCK0ZKZ8EsLKsM58kuB3Szf0hM3PfSqvI58KnvRjRmDrYos6B99
         2xcA8IXE6DFBVjwlpgyS72jJHnYnQVHmBa36EdyEcb6Uirva/odq9M1FW61rtpCGDUPk
         X2SwqJWcZqw1ku98Y3HgDZ1dyPqKtiLXqAf5lLb6G4PjDj/WRL0wZHy570n8I8mAJgLA
         nyTPJ1FM99PNZEF/knfqRV5L7cgXgibL+GGaXPXztQpZSS6lVK5dzOsRRLmxORgy7bPy
         AIL+1d0ULicEhWmnc2PLJi/wchKXciDM93BBs1NQZ5rIcOL+gjm8k0BFvEPR91PtlOah
         J1rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gLG+eudhN1qWY/NbtXTd8oN9SmCx9cvx6qEta8BTiTg=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=kztwAOl4tuCZZ1kx1jw6y4FlST8ObOMIPkZ2R8gFAeHUSl1bQTWtwX3yKmrs1SCp+W
         Rl1rFUOB27INibJeqQNVoZ6uV2SnD2RsFzyHH1BOFYJJaBUjODuUzV+tsVuWz3rswJGv
         mLlSB8k4HXELTaDdhX7D4nM/OxPCWlADlm9iU6h/raoanrhrpHAiZOW2bE9ffG3VBt9N
         o3az+N5Kg9Cqx2lION7wEgvrdweUHkMv1lgoP6UbcuJjcLr+dXOU8+PhcI+He3SWkNpF
         IU8levQnVf3ADgcxn7+lLnWulNE5CKVYW8PJvL4fAVWpRBiOmf+r3nBzSKKXDIaXaE1P
         tbMw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418589; x=1798023389; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLG+eudhN1qWY/NbtXTd8oN9SmCx9cvx6qEta8BTiTg=;
        b=0u10/nz+MrRt/21MhCjTgNuBq+GNAvNpTVnOdFeFKvfnV0ucN+VFv9xLaPuyuh0X/f
         TnBCioApgKA7R4C12o1gryIVdXkgLCErTNGDfr5iujHRXSoHJoW/b0mVXWNBsx4esk9t
         lODhWXp9onONBbNH0HS18jL5HepvQPbtWk1e/KFSPkNWijgeytzm+b4opwkGqe05P0Fb
         y8D9D9xJg2R9wheX6Xy1l+xxf5Kw/QrE2pLjBqvpmKhBfeAV/EjCWx+ulKiKLFtEKjf2
         +Nx6Hjdg9IO8CUUxgnbcoArK90JcM6j1wDecxfE7ECmuaZnlICejNt6yfWSL+HqLDILh
         CRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418589; x=1798023389;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLG+eudhN1qWY/NbtXTd8oN9SmCx9cvx6qEta8BTiTg=;
        b=w2IJj91awNWJltakfRmGIRfCDBO+RWgrwV5kDJN3qo6QkMtTmX1ag7H6yo1WplbW5Q
         fRbzfDjvqAZEL888z2+rcntpNB2tF5S6J8E6f4cZ0R6iJJ9xN8YUZz9POYcoOw1mMXw0
         9oqFj2HF+OTjyWGiEfQDaUpz8rNR+rHPomtGzsUOMo3InJpynRe82h0Jo6nM4d6WT8G8
         phB5HVUiGAqHPLMZWCiX5lPAsaRWrqZ3+p14cZYC9HCmvxT1RGFcWA+k0jgdYQ/Tu4+M
         K1DnfbV4QTsqS/to+u7Lo43XZeBfJG7MuTHtL0cqaZge9XIwm6mkkmSbY0FZmnQDA4Xn
         fhwA==
X-Gm-Message-State: AB4q+uEIwhMkk1cwht6qMfEBJQfZU18k57SMpDuG9tKbJ0wDXco+mZLc
	kN/dlEx5i3uCjeohfW0XPORqS75+R7diijFy3czOTujzBBivb0VuOtR8mAAeNCIrTgW/pgNNdcl
	6+KExedVmhX+YkZCBOsjV5yFKTnC0DhZjkq+zEIU=
X-Gm-Gg: AZFdTZeOvmOggaL7etoWNj86Tv2s98UfHlKwNpbXWARNM+ECalDGMTZL13LhZdJw9CP
	PmJVPD2alxWFnWFOB9zPts+2yH0lD+8+9KvWxSo5oEWSMkblpmkbp+iHXkuQgKYpdp1DadUYNGC
	rG5sUxPtyu2tqZn2B9eiH44dHdC3BfZr9IVgPd8fpToIGQdEJVBn9UZ1h/fCZFk/F3QdnfqFGhl
	6CABl0x3jdPZbrxlmYdVeUi/RKLJYkH18rmxotm/FiZBmmzmP65BZ6qdxY6iQZSkzGN92jo97Qn
	xfMh+ajuVNdQ/VcDB5+Nx4SLmkjnqnIIUL68Fb3pD/epsdhXHgc17vfeahA/8zi6EpSw1ytnYHC
	ej0Ual7dC8HNzEuZbC82VKu/q0vcLm+5zJfg4RLh8ctWxAwiX/1iabhOf+QYyHGsLxBMIxUUzfg
	A23W5zZD2o3jYzda4phYo=
X-Received: by 2002:a05:701a:ccd4:10b0:1b5:1c22:6fea with SMTP id
 a92af1059eb24-1b84c6512a7mr2486090c88.0.1797418589144; Wed, 16 Dec 2026
 02:56:29 -0800 (PST)
MIME-Version: 1.0
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
 <20261216084301.3677911-2-eagle.alexander923@gmail.com> <2b151e17-b546-41a7-940a-6acae0045843@pengutronix.de>
 <CAP1tNvTmpyGCAZ+ABm4iqYsSP9cUrnrrHNmLeL2pD3PeRbhx_Q@mail.gmail.com> <138610a7-4811-46a7-91cc-8b4d3759a25f@pengutronix.de>
In-Reply-To: <138610a7-4811-46a7-91cc-8b4d3759a25f@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 16 Dec 2026 13:56:15 +0300
X-Gm-Features: Aa3M54osEl2eQhCnWVj5lRAKYVGLdbFuCu49pd7aT8BxlkiwjPiBxxH9Rj50vSU
Message-ID: <CAP1tNvSZfDjU-_AurzgkV8KXhsqusUbp3qrCEFDMxvZ0ZumYBQ@mail.gmail.com>
Subject: Re: [PATCH 1/4] of: move BUILTIN_DTB and BUILTIN_DTB_NAME to the
 common Kconfig
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025630_460349_D69C169E 
X-CRM114-Status: GOOD (  26.18  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, ... > >> On 12/16/26 9:42 AM, Alexander Shiyan wrote:
    > >>> Both symbols are duplicated verbatim in arch/mips/Kconfig and > >>>
    arch/openrisc/Kconfig, and nothing in either one is architecture > >>> s
   [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:1232 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 27356205CB6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-12.90 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.96%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::1232:received]
X-Rspamd-Action: no action
X-Stat-Signature: ns433h6osxed6z5x91rt4g96jd3wke8r

Hi Ahmad,

...
> >> On 12/16/26 9:42 AM, Alexander Shiyan wrote:
> >>> Both symbols are duplicated verbatim in arch/mips/Kconfig and
> >>> arch/openrisc/Kconfig, and nothing in either one is architecture
> >>> specific: the blob is embedded through the generic __dtb_start/__dtb_end
> >>> section and the build rule lives in scripts/Makefile.dtbs.
> >>>
> >>> Move them next to OFDEVICE in drivers/of/Kconfig, so a new architecture
> >>> does not have to copy them again. No functional change.
> >>>
> >>> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> >>
> >> I would rather see us remove this special case instead of pushing it
> >> into common code. Can you not replace it with normal
> >> lwl-$(CONFIG_something) += something.dtb?
> >
> > Removing it is a behaviour change, this series is only a move. barebox
> > consumes the blob itself (arch/mips/boot/dtb.c and arch/openrisc/lib/dtb.c
> > call barebox_register_fdt(__dtb_start)), and BUILTIN_DTB_NAME is the
> > free-form name that selects it, so switching to per-board dtb-y entries
> > also changes what barebox hands to the oftree core. Not something to fold
> > into a code move.
>
> Sure, but I am objecting to the code move.
>
> >
> >>> +config BUILTIN_DTB
> >>> +     bool "link a DTB into the barebox image"
> >>> +     depends on OFTREE
> >>
> >> Seems like this can now be selected on ARM and have no effect there?
> >
> > Yes, and it was inert there before as well - the symbol moved verbatim,
> > only its location changed.
>
> I don't understand what you are telling me. There was no BUILTIN_DTB
> option on ARM beforehand. Now there is one and it doesn't work.
>
> This is confusing.
>
> So my suggestion is either leave it as it is or if you want to clean
> this up: Remove it.

You are right on both counts, and my previous answer about ARM was wrong:
before the move the symbol was declared in arch/mips/Kconfig and
arch/openrisc/Kconfig only, so ARM never saw it. v2 removes it instead of
moving it.

The blob is still needed by barebox itself, so the name is replaced by the
board that needs it: qemu-malta.dtb.o and loongson-ls1b.dtb.o for mips,
or1ksim.dtb.o for the openrisc generic board. __dtb_start/__dtb_end come
from the linker script either way, so arch/mips/boot/dtb.c and
arch/openrisc/lib/dtb.c stay untouched.

The full series is v2 now: 1/3 and 2/3 are the fallback device tree and
the dts directory clean-ups, 3/3 is the removal.

Thanks!


