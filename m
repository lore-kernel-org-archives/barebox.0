Delivery-date: Tue, 15 Dec 2026 06:40:59 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdLHX-0027ir-1W
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 06:40:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E3D3E200927
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 06:40:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qZtZ811g;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=DOyHTagJ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313259;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=+WhUdNcFxixvQGet1vz76Wu5ZOq3nqdLDcJ5qG2k9ww=;
	b=BUDZdr+6thXAFqyZudv2aJ/7pojxnULhBAqv9YB+VbzKAuw2LC5/fWSqt5uKxxUQb4vGJ/
	l6Jgk/1K3uvL0pIvNhpscR+nezriWU5VRUPYbBLVSgn3Ksqr08piBf8UTMm36CdA0tgCVv
	73S4NXlCPg2m1tJRSeYvFkORrQfqw/9/Mr60HUdoHEwNBKP+c3yXZKExTM+c4sQzY8yJvB
	uw6HrM6oHJ+ooztEmFYKlbNqMzL2zW7P9fWoM9g2QJfPq+ci7KFGWbhti1sBx5QlVS9KER
	M4pt4W9en67Nwvd+fquXM0vVmwuBhA1sqFB1iYqm0J9rLOaVG4A7vXaR7pILAg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qZtZ811g;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=DOyHTagJ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797313259; a=rsa-sha256;
	cv=pass;
	b=gxa9JTM2OiLqWHKGCbxVS/YuuVGJBaftL/4HA554x3L87P0iWrRDWExUQUOPI1eMfSzXG4
	yP3ydrHzPm0j2GKEWJCIhnuRDvn/NruqxJuUkIH9tzvULZid4V65BTx9hDPbE46o/iRZAf
	kEvwzFoWOB9emaMI5elg0wzIplzr0RFQryV/J2+fqEIYyjKDmy57dHnTYL3m7d+Dr6o7FB
	AVT2k+8Q7nEG5ifFMsmP+kzxFFNLsXgz2a8gw+xIvFhKBkAu3kaSL7GB9Jd9JPPwI9YVEz
	v4s38m61fZargDQWYQ2nf35Stu5l1QN1WRFBWfHItbNXEhEL0T0jR5QtBEatHw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+WhUdNcFxixvQGet1vz76Wu5ZOq3nqdLDcJ5qG2k9ww=; b=qZtZ811gLEi7DZ9I5gwEF0QJju
	+XP8d03az4iCWPSAf5cT3reSQAiPA1wvReT0voukbtQFEwW0Ql9tAbp6iJb0i9kPhM2lLl3IJmoaZ
	eCLuINQnlZVD8e2B54lx7ngcHkUaU3t7INXDPBr3qd4eoYUY4JwGKYL4/R6x2OVDgJYCVefolqn9+
	eOq5iBDf89jFF4T4Ktmfo+vdfj1S/QQmC7IUzEged4bP7Op1obXW/80hTHpGJLJjFVyk5ueGyl3v/
	cbQYpcWl2NZ9ujOv/ztGqvxwur1yN3bRlnzK7yr8JjIVvp7LOA5IgwkMjIdU/fOdO4+TeQW/AhL2P
	8fOzpVGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLGR-00000009gZX-1fr1;
	Tue, 15 Dec 2026 05:39:51 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLGO-00000009gZC-04GN
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 05:39:50 +0000
Received: from ratatoskr.pengutronix.de (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8518F201F44;
	Tue, 15 Dec 2026 06:39:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313184;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+WhUdNcFxixvQGet1vz76Wu5ZOq3nqdLDcJ5qG2k9ww=;
	b=DOyHTagJjFAQBUlCHBcob8KxlDVp5R0Tf1ReeGSx4nxNJqwWz0UABk9UtCsQdVmBEcOEiV
	QFNZAFsrx80Bssx+Ck9pgqCBycpx1oVINkp12CfFkw8GheGMEFKrQP4zKPetCDwwodKvoP
	a0e89e+Zqx0GQzNBFahsFIOK/+D6w6K6OVuM+S7NHpTM+pGWaBTn7vBVLC5vr0DNHedJCx
	39LW81sF95VebnKGCfu7tcTYZwU+VaG8EzmP6k138mxVLLFCUuPgm70ctGrrlmsAXt0mWx
	VRUkD27Jji2wqC5mSdmD/Nnh2dDR7XJBHAVyeZEV+PYjhfk2MVf3XCtxJubOvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313184;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+WhUdNcFxixvQGet1vz76Wu5ZOq3nqdLDcJ5qG2k9ww=;
	b=In2alrVALAVGbirD7+6WLs8XBbZ+vITUkxkyS8CbWb709a1wwAEiyOPo18rOkFQFKf8tgY
	3CDy/qZRUHN6pb6i5IxVLMj/1jnek04ag738KTIkZA3lT4vmJjUrCEb2qONT4f+4sv2muB
	FM40qq37qAJZiGyNzgjszB2XguS/m7jfVntt0bH6FCLcnOFqbBH8BwF3rNRm69JV0uY+zk
	RdmSZUDFKqkdXVuDFKudbQs4051yNtjoLt68IFz5lO+OohIatYVI4tAyTRNyUgSgPPfehN
	JLQtgXe0WcY92OnU+Fhm/LCgiHGH4Y9WZGOXpqJOJ/kzmw+MA8qL6qJJB3fa+g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797313184; a=rsa-sha256;
	cv=none;
	b=A08tJEUUWvl1qn1oGjkzJL7EPuRoah9Z3+RWVV1fXY3QAHs37/FkN0JUdT7iBkoCKS0Ng7
	s4gIWoQjlwFd5QUMM/pTI0OzQdtJGbb1X8XDQFupdDtlVx489yOCrdKbbTzaoNpffu1db2
	dP9zBiD3v2MDaNspPCzw2iKipHyl5uAnKlmfe0nZSjbNregvAUQQQYP5Qk/1yxc+vf7OCH
	rzuDQnu9h9FZzk62KyoYm0usLTN61uLZQfEUH0L3NeYOtQiF5ok+7X8zgmu3fMsleUmTbh
	qf94vnZ9JieI/j41EviPoDX2XVOSCvTU0qX8uZd0l91HSmygCGqyO5RIo8CycQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Subject: Re: [PATCH] x86: efi: define _end for kallsyms
In-Reply-To: <fbd52984-7b07-403c-a20d-2684458ce0d2@pengutronix.de>
References: <20261214-v2026-11-0-topic-x86-kallsyms-v1-1-bafd1c4cd27a@pengutronix.de>
	<fbd52984-7b07-403c-a20d-2684458ce0d2@pengutronix.de>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Tue, 15 Dec 2026 06:39:43 +0100
Message-ID: <87cxr3f6g0.fsf@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_213948_209984_968F03D0 
X-CRM114-Status: GOOD (  21.86  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 2026-12-14 at 17:25 +01, Ahmad Fatoum <a.fatoum@pengutronix.de>
    wrote: > Hello Steffen, > > On 12/14/26 2:15 PM, Steffen Trumtrar wrote:
   > > With CONFIG_KALLSYMS, the x86 EFI build fails to link: > > > > kallsyms.c:(.text+0xf8):
    undefined reference to `_end' > > > > is_k [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: E3D3E200927
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_HAS_DN(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER_FORWARDING(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_TLS_LAST(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: c8rfwjp5cnhuh3pit1haomjcrwuujerm

On 2026-12-14 at 17:25 +01, Ahmad Fatoum <a.fatoum@pengutronix.de> wrote:

> Hello Steffen,
> 
> On 12/14/26 2:15 PM, Steffen Trumtrar wrote:
> > With CONFIG_KALLSYMS, the x86 EFI build fails to link:
> > 
> >   kallsyms.c:(.text+0xf8): undefined reference to `_end'
> > 
> > is_kernel_text() in common/kallsyms.c checks addresses against _stext
> > and _end, but only _stext is defined by the linker scripts of the x86
> > EFI payload; the ARM and RISC-V ones define _end at the end of the
> > image.
> > 
> > Define _end behind the last section of the image, .dynstr, in both
> > the x86_64 and the ia32 linker script.
> 
> There's already this patch for it that Sascha had picked to next:
> https://lore.kernel.org/all/179636744411.1233938.699552789336631498.b4-ty@pengutronix.de/

ah, awesome. Just stumbled over the problem and didn't check next.

Case closed.


Steffen

> 
> I think we need this on master as well?
> 
> Cheers,
> Ahmad
> 
> 
> > 
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
> > ---
> >  arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
> >  arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
> >  2 files changed, 2 insertions(+)
> > 
> > diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> > index 0a3b6ef947..5d34957b36 100644
> > --- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
> > +++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> > @@ -79,6 +79,7 @@ SECTIONS
> >  	.dynsym : { *(.dynsym) }
> >  	. = ALIGN(4096);
> >  	.dynstr : { *(.dynstr) }
> > +	_end = .;
> >  	. = ALIGN(4096);
> >  	/DISCARD/ :
> >  	{
> > diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> > index ed2ddd5248..b7252cd297 100644
> > --- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> > +++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> > @@ -74,6 +74,7 @@ SECTIONS
> >  	.dynsym : { *(.dynsym) }
> >  	. = ALIGN(4096);
> >  	.dynstr : { *(.dynstr) }
> > +	_end = .;
> >  	. = ALIGN(4096);
> >  	.ignored.reloc : {
> >  		*(.rela.reloc)
> > 
> > ---
> > base-commit: fada7766edf96c47eabf554373b055d77b2188ed
> > change-id: 20261214-v2026-11-0-topic-x86-kallsyms-86d11cdce2c7
> > 
> > Best regards,
> > --  
> > Steffen Trumtrar <s.trumtrar@pengutronix.de>
> > 
> > 

-- 
Pengutronix e.K.                | Dipl.-Inform. Steffen Trumtrar |
Steuerwalder Str. 21            | https://www.pengutronix.de/    |
31137 Hildesheim, Germany       | Phone: +49-5121-206917-0       |
Amtsgericht Hildesheim, HRA 2686| Fax:   +49-5121-206917-5555    |


