Delivery-date: Wed, 09 Dec 2026 16:59:20 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbK4e-000DAk-1Q
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 16:59:20 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CCBD2201ACE
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 16:59:15 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Ij6x/jXe";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TzC+LwwC;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796831956;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ZuLoUUb5yg4I39KE1frbkwR6fBjEMvt8y1gFyVj1bYc=;
	b=HbkUIoIAE3577qvlouaYstJX0d2SlIcKWW663skAxyGK1vzUh01PLlindqb3ZtJPyNGYoC
	8+TyT8uJdj+DuZgy8bF7KPHrtMlxZ62/Tb+VFHeGaouDF9x3sJscCBMe7kh2VGdZt0MYis
	53P2ujfOWEvJlTYurgse/B/rlveL/9Y9Bu6KAmaaIxKZO8A4v4+TMm9G5hprOC26DQRQm9
	QTHwhRmzl5mgoxn9jg32r1KTE2k6UxET5DGtrbYUDanmMk1wMCkIryFQYsikHQcrkt0jCf
	xT9tJUBor0vOqyDequBMCiiqxRYB0Lfh8JFVmw6mTR5bbQTKoBoAYbFbxw+KOA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Ij6x/jXe";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TzC+LwwC;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796831956; a=rsa-sha256;
	cv=pass;
	b=Wpn5X4ozeLELTyCdiE+9CcQfiiN7z86EKncvEJmJ5s+Gv4hSF6vL/yJ9JBI+qkmp360WA0
	wtPh0YCU0YXwjLVUCeNEgb3si9kDfHWWD9gECz+5CVmuUnYmoeRPT5GCdDvpO5e/t8umhW
	3zt8kHG3vNMZjvVAmO5rPCqikq4pkwgzJ7JvToK4mCLUE1z+5eTU6X5sdYoldVyrzl4PB0
	YSBWNrNZxiMUDt4RmDbHpl2M1zw2/7colg4cTZdCHVpvspvvV1lcwZSlRBT4L5hnIGV6T7
	2sr1Qsn4COM3sGVcGG+2/OYHimcTZrW/mz4QTrGrs8BM2hVevg30eld88TSl4g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZuLoUUb5yg4I39KE1frbkwR6fBjEMvt8y1gFyVj1bYc=; b=Ij6x/jXekDowNl
	VmgCWu07+xLGkVQAkiTtgfarw4QjZFst2GEnL1/UQQRjES/nFxFLpbOT00xo1lKGpmgREyQNpNj0t
	ffc7Gb3I2tzVbO2OWXEGpGwDsReFZpEgWjA9fLJua9ZQ9QHJ7sMRrAt3qDb/y2arwPyMv8SnxXKi+
	Vzdfygq9n1uiQQN8mGY92OBlCRUeQy0BmW0BIiET4judIGRRrEwiY90GVQ1ODzLgC6VIW5nqKSHSD
	i+KQLneHy2nEFgFnFwoRPJStnBD21Tkji44mGVDmUHhxTj+vsJcNS/sZq3jNbNDQXT4RtNsrFA+wA
	UJNoSqNM9eO919bFub5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK3O-0000000CY7c-1nEb;
	Wed, 09 Dec 2026 15:58:02 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK3K-0000000CY6y-26dR
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 15:58:00 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2018244c88.0
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 07:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796831878; cv=none;
        d=google.com; s=arc-20260327;
        b=CWk08O0HdlY1eAfAC7+1p3Ox9DvqxPtGx96b1KvSZu+kvW5gO3phrCpDB6Vr2XxoZY
         ZycPHuirpvkfAgXHM9jDT6fQq+g7FaWQSmvFJJj62495sBNSqaC6PzBbJ/WDEreBmqvi
         jLOVfO20muodebvkRoU2uGPAhViNiRszj4DvTeUNQL+kMkBna21GEwgkqv9ZCOL++Qj+
         K3Jmwism6vyw5EwGIhv0mAVwWUHVfHVAVFDtq/Fh2itvAPXHbgXLbngTVVS3MEuYdhcp
         BlMwYFSpXZgTCqkagGclowAyxSJrBfNfYVuQ9dfasfUVdQX7iRjYwij089eoYYY28pht
         vogg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZuLoUUb5yg4I39KE1frbkwR6fBjEMvt8y1gFyVj1bYc=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=sA+6DJz94L5pyRoJ1KZJocYJK0fHqjZGdiDd8LozJlRj8ZTIpiDyaujfPhjXP1afO1
         sJgNtffUk/IwJctY/SZDTuPiWeABFrABxh1fuZ9yyiihGfhZyoGNuWcoRYY9HKExf5AI
         1M8gJx8vy6xcH+2MO9idLyZ8n2S6LUg4cEiBlv9dAwJHFeGeHcfiwsQEQiDvlH0MENI+
         ZObKSsB7GfEUi8cerVmkvno/70LR6pNMIR1RDMpBREjLse8F2a3wvHZxJgY9RjMiofIe
         7UZOAhuITZdhR/p4Bj0YgE6+BCAIUE534ADQgEdel3k49+jmxy9Fqw4sFhuR0uVhhk0n
         3kAg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831878; x=1797436678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuLoUUb5yg4I39KE1frbkwR6fBjEMvt8y1gFyVj1bYc=;
        b=TzC+LwwCZhpwaKfNEetbWu/8myo6Vi0CbCS8+fDs1ccwuRZEviisrII7Y+9opSyfW3
         pZg8OIn6Ya3ZODiPAUljyV8gv2zBvni2YltGQN1sVD1sO/QIIXPzuTk+gXGFlg+7W6Wt
         Sf88sFW3ukRO+N/N0CntA/AuExldILZUZ+tpeJsG9zw7+gILtfeGkQ0xAzQnzSkU7X59
         wGKiQgzOr3C3rxYVE/7qzbr+sbe0cvRQWcRDfQRr7Z+jD9pGZHNU3E0VYMvXvlD+nblS
         hNbKsXAFNUPODe6xo34OGUOzpaoqO3VwHZnQc8n7/cF1+r5VSTxC3t3r+aJGwb7rCter
         En/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831878; x=1797436678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuLoUUb5yg4I39KE1frbkwR6fBjEMvt8y1gFyVj1bYc=;
        b=sgj2eSeH3O8kphq5LfubcYQclC3Zxya8kDfYCe7MicYg64Ia/THr/+mtJiI1n4APhM
         Rshlbplw/WatyDySAXAXP1ZYMTYEdN78C4fSPh94Z6/oQuux4hKD1EADNfbv1qQHk2Sv
         FqMX2FMppgVzRwg/gJQAx86qZg63EpxB+xE60eBjB2dhCgfNgHQC4ZAeGmm7jcUWfj9D
         hC9xGpYDZhGABl+ML0AyQy7kUXZRzWIgifhX2d2OFC5qrFuTPFGyhXnX1p+3uxmjDeEl
         fBSaBgBcgzAFjrdOoS9f+NkEDbBzGPBq0FDHGTBdSYgqeUVWtoR3LFWxb2kIPt+5HsyF
         WXRg==
X-Gm-Message-State: APuU4Z8K4xuCnZyw6xSVp0zvjGZ3EFnstIodADKS5dvreH/GD2hTGPLg
	TZKOU5IkaZPqixbXrcjcEma8UypLSiRfZITcRjfmgV6CjivrLiVzmr1LrTCb2JSqVlFSXA0iEs+
	4x7mm28cS2+rDrHb4OsxyYV8VHHDgYbeJKnHMDnDCXw==
X-Gm-Gg: AZFdTZckhyNqzXFo6MgWqZqbQjIqkfdpzu5t/ON/No+bLZnxZTqBqrmGaF6aufJvHXx
	MzthHhVQ5E0ytyOico/plwv5aQsaQAwZPBcuW3YYzjKAyYea3syuQRNVDbSsVFgIn1LXk5/aw1F
	uKFm91B9Ls15kETXtG1ka6Irwp7trmf8WIG29pAWXeBD0zOz9Z8lRVPyv03uY8iHoCS8ajv2knQ
	ayE0m8hpPd9UIkgwpzPgsrMyfyxVx6gaqXWeGH4UshN9YwYzLT/2Nl1y6FJ6uRF7K42IvvwHiNV
	4MMKkwv1oilSR2qCcPv2f2eXqQaspX25hfgS/lqdVeQTMm51VoovxaVoAo9zAWkDOgMDSG6E34W
	ywY8whpkKjGmiwo2ta7wEijhmbrsEKXGjDSg1HwXEgSgKM2FD/NPvSfPLJck=
X-Received: by 2002:a05:701b:240e:b0:1af:d88f:fc51 with SMTP id
 a92af1059eb24-1b5fe862bdcmr2556102c88.30.1796831877586; Wed, 09 Dec 2026
 07:57:57 -0800 (PST)
MIME-Version: 1.0
References: <20261209151414.2888359-1-eagle.alexander923@gmail.com> <6dda96e7-f645-446c-9c80-0bd19891ddde@pengutronix.de>
In-Reply-To: <6dda96e7-f645-446c-9c80-0bd19891ddde@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 9 Dec 2026 18:57:46 +0300
X-Gm-Features: Aa3M54qNXw7JLmr4LtH43FmRJCAZAdEztxXhcvZ84GdiHNofWIlwr0YVmN3kUrE
Message-ID: <CAP1tNvTzPt4MfPnaVeVaA3XK4sPBcnhEdOsLOQ2RsoQ52i6WxA@mail.gmail.com>
Subject: Re: [PATCH] x86: efi: place the default environment into .data
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075758_542534_2AADF793 
X-CRM114-Status: GOOD (  25.87  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Ahmad. This is probably the best solution; I will create
    a v2. Thanks! 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
                             [2607:f8b0:4864:20:0:0:0:1231 listed in]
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
X-Rspamd-Queue-Id: CCBD2201ACE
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
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::1231:received]
X-Rspamd-Action: no action
X-Stat-Signature: ue8mzipxpykqzkdqgjbd4xxmyyq63sjt

Hello Ahmad.

This is probably the best solution; I will create a v2.

Thanks!

=D1=81=D1=80, 9 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 18:23, Ahma=
d Fatoum <a.fatoum@pengutronix.de>:
>
> Hello Alexander,
>
> On 12/9/26 4:14 PM, Alexander Shiyan wrote:
> > The default environment is emitted into sections named .bbenv.rodata.*
> > by scripts/Makefile.env.  The x86 EFI linker scripts do not mention tha=
t
> > pattern, so the sections are not attached to any output section and the
> > linker places them as orphans after the end of .data, i.e. after
> > __bss_stop and the _end symbol.
>
> Could I nerd-snipe you to rename these sections, so the parent section
> comes first? eg.
>
> .bbenv.rodata           -> .rodata.bbenv.
> .public_keys.rodata.    -> .rodata.public_keys.
>
> and so on. That would be the cleaner way to address this.
>
> A goal of mine was also to make orphan placement an error and place
> everything explicitly. That would be grand. Especially for LLVM support,
> where we will want to have the section placement tied down, so it
> doesn't differ between ld and lld.
>
> Thanks,
> Ahmad
>
> >
> > That makes the default environment invisible to the image bounds known =
to
> > barebox: everything after _end is considered free memory and is handed
> > out by the memory allocator, while the environment content still sits
> > there.  On a 64-bit EFI build the sections were placed at 0xc2540 while
> > __bss_stop was at 0x9e700.
> >
> > All other architectures that build these sections list the pattern in
> > their .rodata output section, e.g. arch/openrisc/cpu/barebox.lds.S.  Do
> > the same for x86 and put the pattern next to *(.rodata*) so that the
> > environment ends up inside __start_rodata..__end_rodata as intended.
> >
> > 32-bit support does not compile in this tree, as noted in arch/x86/Kcon=
fig,
> > but the ia32 linker script has the very same problem, so fix both.
> >
> > Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> > ---
> >  arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
> >  arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
> >  2 files changed, 2 insertions(+)
> >
> > diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/e=
lf_ia32_efi.lds.S
> > index e9b820de00..a5765ee776 100644
> > --- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
> > +++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> > @@ -38,6 +38,7 @@ SECTIONS
> >       .data : {
> >               __start_rodata =3D .;
> >               *(.rodata*)
> > +             *(.bbenv.rodata.*)
> >               RO_DATA_SECTION
> >               __end_rodata =3D .;
> >               *(.data)
> > diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi=
/elf_x86_64_efi.lds.S
> > index 3b50715c85..3357ac3283 100644
> > --- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> > +++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> > @@ -41,6 +41,7 @@ SECTIONS
> >       .data : {
> >               __start_rodata =3D .;
> >               *(.rodata*)
> > +             *(.bbenv.rodata.*)
> >               RO_DATA_SECTION
> >               __end_rodata =3D .;
> >               *(.got.plt)
> >
>
> --
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>


