Delivery-date: Mon, 14 Dec 2026 13:50:16 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd5VP-001tLO-2y
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 13:50:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 625BF2007E0
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 13:50:15 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hRUXA2kG;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="WGW/Cva6";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797252615;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=V/SPepklhsTbvHpBV3Z42pEQ5WjZYuLLXiqas5wdD44=;
	b=J2Y+S9TYXFbBnqTsQs7R2mL3KKTp/3uNBWnkksTPY6KsLqH/a/UHXdxpoGfpSYgEysWv2O
	Dv8lgHJs+rH6K+8EbUbqowr2WPY5UJUrJjB1771n7jDCahPe2A8pnlj9Cj/FHXOXUXhINP
	z3MiRTZmsS2zQDSP6ESAOqb4gZp4w9rUqrZfDrrnxEyAKI5IcmZHS5t8u0Dpl8LirZez5K
	fvi7uSL3tYwbCWGT9Wy+cp555Ach0KUg72VawByZqvPIgiRQzr9GIhKx/C4ecmOyCFIzaJ
	QPaqI9qA0EJSyHcGuGXiTKHWjUKmMGB5Il7x4KiHnLZZCF2STpx738V1jDQrLw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hRUXA2kG;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="WGW/Cva6";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797252615; a=rsa-sha256;
	cv=pass;
	b=RMgoc97Ur64eP0TueWrGREZN9ZpkSnwAXzrEWZ6Z+SfIWs7YSHlCsZlSbGySn6hBeHXE8H
	7Zw6r6q2380oYS84Qxz1OVPm4CzY1zMhttUOboxz6BoXjJb9zgdonMKc6kb4bW+YImPbIM
	WlZzOKw3aEZQB2UvMpJdi8vllOMDwZmSp6bqAJkPTKqnyagV9lMSRF9CI0kSysWiRT1F5a
	HwNSRKzfxOBQmzH50f+FB0VMA4U8RPJVe9Oj3zEV+rn8Y7ubh4wdXh6wi/9X57Q5RovGaS
	P6SFTfyE9pHwXcWkX6ZlqVGuK20gGX3GZgLGuhcOfCIepGmQrU2YEUO/xsZD1w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V/SPepklhsTbvHpBV3Z42pEQ5WjZYuLLXiqas5wdD44=; b=hRUXA2kGiTMq9I
	CJm55mhG+5Dlz8fRsiAqHC+DAakk5I2QOdNFfxChsK0YAd7obUcEMq/zBr67wP1YLrUxpYWYWJZU9
	fN0d2JmZk/HpiLA2DVQUmqD2R+tPPEfAbErjaKe0ibVDauhO30MZ5yE/u8Fz/BA5tuxKE0+eUZK2J
	mgoGA2zK2CNvxFtyrITw7rdpkzNfflj1rMEvZTrgqwupqbC+DpyaM6j01HR0fNRuIfjVOnD/7BY97
	jyHd5LHLs/wa9CPc8aqibe8S89/M9ZaqhSdatPzhiHbHjmwqN4vZHxGDUyA0Saeqstry0kTM/Ijri
	cFEEy1S3OSe35EPzWxLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5UE-00000007WlX-0dNd;
	Mon, 14 Dec 2026 12:49:02 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5UB-00000007Wkh-0Ro7
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 12:49:00 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b62e916f9dso451697c88.1
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 04:48:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252538; cv=none;
        d=google.com; s=arc-20260327;
        b=HTYBZ3gx9noiZypv66c76j9nalgKV4KPrjCGoUgkWF0dpEBrgIhn84FBaxiYh12syq
         cQCWuX+aqiMc4OxqymJkYEZNxkTZvT3qsDEBEaHhzxszmzMmTJavqRLXXiHHkSK0Amyb
         3o9uLvEL/v9jUzIm8qZW0hK2NTFoJ4kQMvYLG/KsIUJZWq2eZvWT0TDy/rZWwKf7KKfG
         HEuEjlyT1pMkq6AZ2uoEPvso1G78wl6+0KPTOUjgSQ6M5sCP6ZKHiIB0QVeQlKrxdGh0
         F3rsqD+31gA6ejopiExlVXx35KIoRvPXZ4ogXcx007h1vDuguV91QOI8DVSr9LAPMBWZ
         1CyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V/SPepklhsTbvHpBV3Z42pEQ5WjZYuLLXiqas5wdD44=;
        fh=QTl4aF0/iXkDY6Uf61Tk/V/7sh5GF70RwK/YHfa2l1k=;
        b=GODA/ZWrIGgftHMfzb5j3fOIw2Hi38qdQAvC7TZctARoXa9X+PpZI5xC3JRArIPOgg
         JToNff51afQ4+X1jvM5FJXBQRtQSeEsA9qGnnv0u1sOqac07syXVs5oWWYaurUG1erRi
         ueAQvB39KxCEUuD3KdtaG5JhRxy2jC8NBFOHjZkbQQsraLlBSCcwP873+gRfT8XW1U82
         gYCLesNBNjouvwf5KLRGsz5o24Vr9lgxNJ+OfyRWNJp61FABMwmDM3EP+zimMM8dLHtG
         cWI+lY8DV81eGQiK6tO9m0XdSIecBPfhWaq1sDPUX0u4PkOYpHLSN0DNRk7BT+egTktZ
         xzEA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252538; x=1797857338; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/SPepklhsTbvHpBV3Z42pEQ5WjZYuLLXiqas5wdD44=;
        b=WGW/Cva6nnI4twa2qLEtDdGXyPnL73PzTrRluZjUia6qnOBUR41A1YwWwKbyWsgVP0
         OFBeAkL6zRx2Y/K/zX9/uNfdkOQPoWxt6ajezkkaFvp0uLFTcwRKxiPvA0W14Ue03kcT
         pmnt0DVZ0DQ7p22l4D3OE8LLgTnB3OU5XYycZJBn1Rl3pow9Ld8QtRMPfT1OCWu8spd7
         7+sB04LnP7W7caVj3dUEPUS24YXCxA7aNuOeF97b9tL/PKPEgppIw8aTWuHAH8OA2vjV
         uXdk1DlLdfsf7HmgrOVe62wLVTcFL5+LJSPVOAx6A9u0pPgi7/vS2S2vJZTOZfkcUu0P
         NKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252538; x=1797857338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/SPepklhsTbvHpBV3Z42pEQ5WjZYuLLXiqas5wdD44=;
        b=dlwod+GW1e6VzJmB/4Bd9DcWTKC72NVxcHXiFKBCBE53OIHHld+A3d9L1VxbPZLtSl
         aAIcerLiyquJwsRxP83m++aHkcMJWQ0Muaap9QGX2+p3SgtZ8LkFnuioHDSDswA8hJH2
         hbMVgvPRnp/v5bWcYLXrHVapm4xLMp3seR358EsCHvm1H0ZHXa6ciVigop9MShEDhGQt
         oJ8lbKCLM84GfD3NVWhrV3Xc5TwzZrYgtEV8B8QTWN8zZUw85vY4Ypq5Nh8Ij3xKDAsE
         +2Wjz5/8Ina/RKWbbJSFU/2DUTdVAWTdDV0N2qicOhB4yQLZE207v7Z8iQju3KF8jIgc
         8hIA==
X-Gm-Message-State: APuU4Z9Sd0xl1AX/CFxTlOUMjiqJyznJsW54zsPODqVntovqd41yrhgD
	75PMwOxRDmCltD9G3RzrkvKuJpidparKRwnTmgPf447lIemzMaqzYBhMUXGZi1RqCBqUDvnKN4I
	4jlvgziRqACxfeKZxynkuxNZznJAWRpnNclHA4riqCQ==
X-Gm-Gg: AZFdTZc3MogciU5b7mL6Dx7U3rVikOMAZzLKizdrPacyCT6LvcbPDydjcATgQa8TzPx
	5qlb0Om1+dVWGLQ/hofA0W1SXvT8YXeBNV27M/KoPAvBLvpvMbey2EEUqCIS5hQP3XikSeIkvxZ
	BBrW3pUPpuAhGn6/o+NpH2AvQemUnasqmMPMprhMzlwgiaFhtEhn8fwyF9KtljRru2pwItGkbmH
	pMlRW9mFzuSlv5Q2ug4pfQcDTvcdYBR15mpMIhk7QfySyoJexGYulqRfvcV4GaXI0muNSkMy+1o
	CiYl0HTevpkJIEYTMJH22wjH/S4DTRLwuhP40SpIZ1u+2Uyaa1flErsl1C/S6ZUxYP6Ec91Oav4
	QGDwouVZu9DanlaUopvFCN6emiH/BMHs1pyXpDtBtNvqkd0alInp8LDhtiyfnhAs088NPB0mYfj
	7qdI742Az46nqNgZ8NyWY=
X-Received: by 2002:a05:701b:4284:20b0:1b6:1867:858f with SMTP id
 a92af1059eb24-1b625360b81mr4778014c88.40.1797252537800; Mon, 14 Dec 2026
 04:48:57 -0800 (PST)
MIME-Version: 1.0
References: <20261207082939.451885-1-eagle.alexander923@gmail.com> <36ff0e24-b5b6-4b81-9cde-1c377098eb2a@pengutronix.de>
In-Reply-To: <36ff0e24-b5b6-4b81-9cde-1c377098eb2a@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Mon, 14 Dec 2026 15:48:46 +0300
X-Gm-Features: Aa3M54riMNmb_Lm9WWUaX3UhYHJBw7PD2jbiDmEOy0ZBdmmntvOVXrkrFsAqTCQ
Message-ID: <CAP1tNvT5rvniqFXPknhNN6WwaGnGUbJr6bhDGFf-pWLHALq2bA@mail.gmail.com>
Subject: Re: [PATCH 0/3] kbuild: fix compression of the default environment
To: Sascha Hauer <s.hauer@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_044859_150984_C390E852 
X-CRM114-Status: GOOD (  24.56  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Sascha, Yes, let's remove it. My three patches only make
    the thing do what it says; they don't make it worth keeping. It's dead already
    anyway. In common/Kconfig the prompt says "if PBL_IMAGE", but every symbol
    under it depends on "!PBL_IMAGE", so the menu appears exactly where NONE
   is the only option. sandbox_defcon [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:1231 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 625BF2007E0
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-12.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
X-Stat-Signature: 1bqao3tfaqm8xeuu4wkoyrqtd9imi51a

Hi Sascha,

Yes, let's remove it. My three patches only make the thing do what it
says; they don't make it worth keeping.

It's dead already anyway. In common/Kconfig the prompt says
"if PBL_IMAGE", but every symbol under it depends on "!PBL_IMAGE", so the
menu appears exactly where NONE is the only option. sandbox_defconfig
still sets GZIP=3Dy and the result is NONE; efi_defconfig plus
XZ_DECOMPRESS=3Dy is NONE too.

And the only thing that really gets compressed is barebox_default_env.
The bbenv overlays take the suffix in their name, but scripts/Makefile.env
has its own rule for them which wins over %.xz, so they stay plain envfs
images.

The numbers from efi_defconfig: 805280 bytes with no compression, 817887
with xz. The decompressor costs 12K and compressing an empty 28 byte
environment saves nothing, so it just makes the binary bigger.

If you want, I can send the removal as a series:

- drop the DEFAULT_COMPRESSION choice and the five symbols;
- drop bbenv-suffix-y, it only renames files now;
- drop the uncompress branch in defaultenv/defaultenv.c;
- drop the dead GZIP line from sandbox_defconfig.

Thanks!

=D0=BF=D0=BD, 14 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 13:47, Sas=
cha Hauer <s.hauer@pengutronix.de>:
>
> On 2026-12-07 11:29, Alexander Shiyan wrote:
> > Testing the fixes for the x86_64 randconfig breaks exposed that the
> > default environment compression is broken in three independent ways on
> > top of next 2cdf953929. All three predate the current cycle and none of
> > them produces a warning, so the build looks fine while the selected
> > compression is silently not applied.
> >
> > 1/3 restores the pattern rules for compressed files that the v6.17 sync
> >     dropped. Every configuration with a default environment and a
> >     compression type currently fails with "No rule to make target
> >     defaultenv/barebox_default_env.gz".
> > 2/3 fixes a typo in the bzip2 suffix test. The symbol has been
> >     CONFIG_DEFAULT_COMPRESSION_BZIP2 since 2014, so the .bz2 suffix was
> >     unreachable and a bzip2 environment was generated uncompressed.
> > 3/3 adds the missing .xz suffix and rule, so selecting xz compresses th=
e
> >     default environment instead of ignoring the option.
>
> Applied because the patches seem to be correct. I wonder though if we
> should just remove the support for compressing in-barebox binaries this
> way. It was useful when the barebox binary itself was not compressed,
> but nowadays with PBL the barebox binary itself is compressed rendering
> this just dead code.
>
> Sascha
>
> --
> Pengutronix e.K.                           |                             =
|
> Steuerwalder Str. 21                       | http://www.pengutronix.de/  =
|
> 31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    =
|
> Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 =
|
>


