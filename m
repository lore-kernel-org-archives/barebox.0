Delivery-date: Fri, 18 Dec 2026 13:10:02 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeWmg-003EHs-0g
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 13:10:02 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6AACF2017B1
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 13:10:01 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HtZ4bCB8;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BJa6TMIS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797595801; a=rsa-sha256;
	cv=pass;
	b=LgvxP8aW1teZi6elkFyfs+ttHHm4LqlBQRT7uKNNC878tV45AdJG9ONezuKrFscuLEwa7g
	Zjudrb2wGe4ekqLUowJgddNdXlpw2pfwR79FaARFtHwmEYkD/2iSnMsiMfBm+cJx0zPhMF
	8brCdywTS2EkOjoGj/R4IBQ0lyX+QaDXPTpEcRYRtLmCHg1fneVvJYMtqWXRgmNF4puWQI
	OiBs9egoB3I0RMSmvoIX3cWAPGpzOtk1QqjaiYPJvTgN1plv2YOH4Vlc/alI7OQEkYM+HR
	eTE4spAjfNdWFXnXfRN2DXyIhIwrPJYbIUDPZrwrZ6pqJtOdev7eiwZW5yvolw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HtZ4bCB8;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BJa6TMIS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797595801;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=m3qFs6Q/7s8KnxWxoDGKWrbLswPef2ImdYkMyXVMn34=;
	b=HUxBgAlJnt69hPHUl/VR/0uLgQtA5YVDAyQPZEYEcVSKiKO4bxk3cYr10gYggH788UB0Jx
	qjuvHA63YLgsKuX9UyX+Nzp9tuRo2b/9b7FicPJOYpRo+I4ufXd0vo1BPYWiNZkRSZt1Ko
	SmPiHZYIv/z+Qdfmp6sOVwkZd2ga7K4Frl8TOO571AfpvSt8PQERuFZp9rLKewLCev89kQ
	HjySC3nnnLnpFsxKdQq2Nb6+B5cmV8cRXxMVEOeJCznk8NJ+ng/1Jh+bn5lbXtgp89poqI
	wvyToIWwTFD5Mijs17WTNsxcVgt6u9NrIP08Rgq5yEiDuM27Mql/TksyrPTq1g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m3qFs6Q/7s8KnxWxoDGKWrbLswPef2ImdYkMyXVMn34=; b=HtZ4bCB8B4y+JGDSFazemzHgZ9
	sAZb9HJkMrBYmMPYX7HFz/Zh7Zs4IC2lhH9ayLSEJ5kJha42hlqlmbPBPbEVM1P3yrZfgtDkLqYTD
	nm4SBOgU6HuUIBefLjS0u5UbKcU0M8JROKSPrQFIe2a1KiRomWRMGv8zDxJyMU9Wo4L9XV5zEP56I
	LBF6P+HMw3v9NXcUNUsibg//2nZJzeIiVc/45xQmy+oeH1lppyCrn6//jCT32S4OdtnCzNCT/4job
	zQEfRYdeaTpNCMteA7+gCh16lj4HL9Y2LIAQ11zL570DeNPQPGBQMLpstJ52xuVpa+nGGdfqGc0/r
	nkecDXPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWlQ-00000002Lkn-0xUT;
	Fri, 18 Dec 2026 12:08:44 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWlL-00000002LkB-2GqU
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 12:08:42 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1625866c88.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 04:08:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797595718; cv=none;
        d=google.com; s=arc-20260327;
        b=E97gDhS/WFMGvjN5TCF2Y45zvjcT3CGcThHlqnT9IReBzSDdI63c/vDNSTBuUcSoTc
         wWzsFjxSGClzdC2aqZzGJsx8ByLtLEzQw/kSKx/n+RRoLivDHwJdzm8j8FWdJ8Z7Cmvn
         6R6Hk5yJlJgGWNzEcl3AkmKm4rtyj1hNvubPqIx8Q9x44Qav3eNoOg1HTfp3AZRyGQbW
         C0LkbF9JMYoOUysRWQlDXf/eXfZ0tIF5YqAd2/5gbdZPTgKslaEV9dM6y6qZAti6eC1E
         ucdd6bJfOxLMStC4r0JOaX0qACKXo10saj99JMYO/kr53AfqxRh9qSnTQtF4FfObo6+O
         lKBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m3qFs6Q/7s8KnxWxoDGKWrbLswPef2ImdYkMyXVMn34=;
        fh=VPA67by2PzCStSjJZ4qipiywkvFSSPaFMdLQgUNzQBQ=;
        b=GEvlQsUdVCcTxzRGd/1NSiUs38GWNuSYf2Lg8WDeEAsRtOhuV3vtu7g+pxm3YqNOkx
         JT5shRIqzV8vIeQMr0CLa6f5Ib47CC3qj9KLvzDXnNxAjOHRDQ/dnAUQ5g+8in2e+9su
         efRNdpOTKWmBt8IgKoDw4vVAo52KYUir82JdtpaX2suZmA/lUQ02lqm6RQoL2R6UGc41
         Qd9B8OMqQrHcZYKxaRc4vNDsSrE4lzVjIm6o0zKcTrH75SkaP2hQ6Inu0jlmAjShu6L4
         OwpnBw7Kj9I/IlUcTR8abbI/HNxHE4hf72uv/euDHYP1ccr1EBivZM17wKMnVuHWYSsH
         +q3A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595718; x=1798200518; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3qFs6Q/7s8KnxWxoDGKWrbLswPef2ImdYkMyXVMn34=;
        b=BJa6TMISpeLg0/Cu7/uPCYSUX+XuqFUsM1tfef/LnlYiJpLxMqy8eflQRmRm3BD5QX
         mNmzkNECcyRBGJMFIsPSPILFnC+aNg5MjQ69CBQ6wMmZ2eAluMTTt6TVKKlAB7/T69fJ
         VD7btHxFW6OvDIl9udVRE9QFsIK1DTiWa5mQpAfW61o8I39DTldkx3OF0VP9Fa6+jBji
         Td1qmNFwapEAC3ktdfk+Tm346hOIcND5j++cwISUBn7kSc0Vju120IZijdk1A/Eq+dfZ
         xbeCUnlf1srvTJCNkLT//iG6x5BICeYcH78BWV8QdZqvGiP42lz2tPVyyxarMwjvhlPs
         P3EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595718; x=1798200518;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3qFs6Q/7s8KnxWxoDGKWrbLswPef2ImdYkMyXVMn34=;
        b=U1O5h29l9b3z1HCFyo7njX4SGmGsBLB0NtaJk3yT1ZyjixCQdMq/f1fg+6O5LVWO7x
         AUtyZ+VqIwcZ1/dXs5dAS5U4zHaVxQBH9+/eKv+/ZB+jjHxvG21O8axFUjQjfLTsKFj1
         1Oh33rD4looecwrSOR5/NmBiC7LxryDsGA1hKGQDaA51hFImXN4jjOYMQ2rYuehDlZ0I
         /CiuqvXYKcQDaEvukwlO8GCWUhDv1/CxQM1+2H+HdYs/0zIPQljCkdIyzyG5ObLBybKU
         FgbVUtK3uobQcXJ++jDaSFFqwGHOABwhnbes4kk26sVUCfwP4X6dWGjHAK8gfO1ydaKc
         1dyg==
X-Gm-Message-State: AB4q+uGW8CFojBGkdEHDszw7FC3wC2dKYQq5jbfl1fIokLE/ocDhlE44
	9hWZY+130HV0Y1xsI32uO2vjRITDU4SmnEy3tQ3ZNvQvgqaqC0juzaNk9ytfsjFjv2Wym5y5asH
	ZDoIisDqsPLGXHbqNkTdacBw+royd917k4sioO7E=
X-Gm-Gg: AZFdTZeR3z2Th+9GOlI4dNkpGR88KBmrlGj67Y1pCT72HElF1DN6VkX67kyuGWq2t/G
	jkFBx6NVmG56ULJAa8BkFGLxmQnfIFl97p1G9zZMQb8LB0FKGsBUM6DgJNLYnTRzeWl6feIUT05
	nzyyAXWJd3JJlfnkHTpzzXa3i3gqwRu/UHLMGEnxCeZ9DhiUdUjNa4fbE9VGsxozsebEdgddg/C
	bwEqO5OlVmMRuCMZ96I4HBCG0RfK6IVqapIWM94ENHEPU7I62IxhOjv1sFOHkKzw+h1XnCpGlGa
	0m6wXtw66dfBnceWu8DjoHcTBDVAgdv7/WN8Bj/Jx2cAYnfS6aH5uze2eOXdTpIXsKC6BWs2iH1
	2ItFGvCYp2dS68tQ3v8H0AWTXFlA663Jof9vtLKEhtd7EsZceIt/ovVb16uQyKDnv7hXpCij/ft
	vZJnFX8PgN0QtxLkMBT0t0uFqKZ4tEiu5dVMTolcg=
X-Received: by 2002:a05:7023:d21a:10b0:1bb:4ee3:95c4 with SMTP id
 a92af1059eb24-1bc0a9db530mr4536287c88.18.1797595718430; Fri, 18 Dec 2026
 04:08:38 -0800 (PST)
MIME-Version: 1.0
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Fri, 18 Dec 2026 15:08:27 +0300
X-Gm-Features: Aa3M54oLrQwPTAoJ5Nn2zw84hbDjoBlhmvbQvdMZWAQq5ROnI9PR1d4IzweSicE
Message-ID: <CAP1tNvTqipjrVg-Z+SumE4_Sq9pTBY5RKHZ5XOJELKvbbGGRMA@mail.gmail.com>
Subject: Re: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc defconfigs
To: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_040839_630598_49CC570E 
X-CRM114-Status: GOOD (  20.90  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello All. Please hold off on applying this series for now.
    I found a few more problems with it and will send a v2 that fixes them. Sorry
    for the noise. 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122c listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 6AACF2017B1
X-Spamd-Result: default: False [-12.64 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.73)[98.80%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FREEMAIL_FROM(0.00)[gmail.com];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_COUNT_THREE(0.00)[3];
	MISSING_XM_UA(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122c:received]
X-Rspamd-Action: no action
X-Stat-Signature: gt7o6xrcpjbdz1a8my46q599imqxfies

Hello All.

Please hold off on applying this series for now. I found a few more
problems with it and will send a v2 that fixes them.

Sorry for the noise.

Thanks!

=D1=87=D1=82, 17 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 18:41, Ale=
xander Shiyan <eagle.alexander923@gmail.com>:
>
> A series of fixes found while building the powerpc defconfigs with LLVM=
=3D1
> next to GCC.
>
> Three commits are about the compiler: two hand written builtins that clas=
h
> with the compiler headers, a flag that clang rejects, and a set of macros
> that need cc-option and as-option probes.
>
> The rest is about the linker scripts. The QEMU ppce500 entry code was
> placed by a wildcard that also matched the init section, and the output
> format has to be selected explicitly now that the mpc85xx boards share a
> script.
>
> Two differences of ld.lld are handled once for the architecture in
> arch/powerpc/include/asm/barebox.lds.h. An object that only GNU ld loads =
by
> itself has to be named with INPUT(); this covers the entry object of
> pcm030 and the entry and reset vector objects of mpc85xx. And an
> unmentioned exception frame section is placed wherever ld.lld likes, whic=
h
> moves the entry code away from TEXT_BASE on pcm030 and eats address space
> the DA923RC image does not have, so the section is discarded. The mpc85xx
> script also masks the address after the reset vector, because ld.lld does
> not wrap it back to zero at the 4 GiB boundary.
>
> All six powerpc defconfigs build with GCC and with ld.lld, and both
> linkers place the entry code at the same address in every image. The rest
> of .text is not byte identical, because the two linkers order the input
> sections of the read-only data differently, and the image does not care.
>
> checkpatch reports errors for the two new macros. They are false
> positives - the tool parses the linker script syntax as C;
> `--ignore COMPLEX_MACRO,SPACING` brings both patches to 0 errors.
>
>
> Alexander Shiyan (9):
>   powerpc: remove the __arch_swab* and ld_le*/st_le* builtins
>   powerpc: probe the compiler flags with cc-option and as-option
>   powerpc: make the hand written assembly build with clang
>   powerpc: fix the place of the QEMU ppce500 entry code
>   powerpc: select the 32 bit output format in the linker scripts
>   powerpc: drop the sectoff relocation from the got2 fixup loops
>   powerpc: name the entry objects for ld.lld
>   powerpc: mpc85xx: wrap the address after the reset vector explicitly
>   powerpc: discard .eh_frame from every linker script
>
>  arch/powerpc/Makefile                    | 11 ++--
>  arch/powerpc/boards/pcm030/barebox.lds.S |  5 ++
>  arch/powerpc/cpu-85xx/Makefile           |  2 +-
>  arch/powerpc/cpu-85xx/start.S            |  4 +-
>  arch/powerpc/include/asm/barebox.lds.h   | 30 ++++++++++-
>  arch/powerpc/include/asm/swab.h          | 68 ------------------------
>  arch/powerpc/lib/crtsavres.S             |  5 +-
>  arch/powerpc/lib/setjmp.S                |  3 +-
>  arch/powerpc/lib/ticks.S                 |  2 +-
>  arch/powerpc/mach-mpc5xxx/start.S        |  4 +-
>  arch/powerpc/mach-mpc85xx/barebox.lds.S  | 18 ++++---
>  11 files changed, 62 insertions(+), 90 deletions(-)
>
> --
> 2.56.1
>


