Delivery-date: Fri, 18 Dec 2026 15:49:00 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZGW-003GqJ-11
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:49:00 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B84B2201F1A
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:48:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=f3PwZ8Br;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fAnM3NsZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797605336; a=rsa-sha256;
	cv=pass;
	b=ZFlo9PDjVkaFjIppyMLnrLswCNze81s19xYD/ozTz54jFp4IVk70CN0RF2y5/BE8mxaKw9
	INUP7cTL1w3XoOqJkh3gmzctU210BEt+8ROkCbZvU7cKZXgOsgllTZosEaRbo5VRMEoYUS
	wazIcKDBdivDo2rSeWDIVXtG0qx/2E/CQYTyq/xcTGI26MeBu98KdX961E3j8HEEmZSXCS
	32XCAUoiEF80NuSugO/Tv9pVEHDlNiG9ARDSm/4TJPz7Vqp9N5tCnqgIlU5LWMxx9/ft0C
	s3CXjVW8bo6lSzqDAFwrQhWIAk8iG82Gm+iSnO/A2ACkCMPb7hpwoIWyoMPaRw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=f3PwZ8Br;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fAnM3NsZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605336;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ZrHCJPLCpy1r2wsPmxJeshub54glPwOgGDlVFEPGHdo=;
	b=eCdkqFFRTQX8Zy4LBgF81UafovCgyHE3Yp4y2O7jf3RDdjktu0o09CZpUUoZeSRM9htTeV
	CBjJjVa+sd08CWXlMj/cfk0JanfLDTW8bu6IBrgqHWdh9CvpQMiGF+B6Qg1vxfU7Amn82m
	7lFAdsArd/WrxOernsEfNMrJq0lvIdYT0cVObDh3g9x5c+GSHyWdmTNUTkPVtISol/bCEZ
	dzQGNnFPz4giodsGJR1XFFvinfX6CvjbJRiuzjcV/9Jocqx2oMhhshmj3NZ+aOv3Xo8lKl
	wKdXDT+2546F3ysfw7EKeu4KZNqytHhymjG8n8AmNOJ72/RRysu1pwV5H4dqpA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZrHCJPLCpy1r2wsPmxJeshub54glPwOgGDlVFEPGHdo=; b=f3PwZ8Brnk68uO
	MMbnnGsqma6KjqSeC+FUtFpT0vY3+vpKNZQoPysmaB4oNT+PKWLbduK9RdgUufm1SZJnSaApZc4WV
	+8jRDLqyTk7XBy/8xP9g4idGUpBtr9tkskXB/SfUCP00srrODuBdfj2jc2dgpaTHWeTDW0hMMerVB
	4SMWjrxwgYrvwZFLfJlu29CHLu3gNui78NeFNdIpghBXCJZ1g5ykqu7Qlf7bI2i+VqOl1GponfeoL
	ok53MHpHZxRoQmgI10fj6FSS/GA2dqB0q7C4HeunaQ6jmWX0tfm5xdWK7TqdoNv7GOfh9hCb9w6aI
	DkFv6H12VsCi6MnBrF2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZFp-00000002ok2-0nqM;
	Fri, 18 Dec 2026 14:48:17 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZFm-00000002ojP-2zir
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:48:16 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2684028c88.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:48:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797605293; cv=none;
        d=google.com; s=arc-20260327;
        b=rp8yFuuU7FHILocEQWiVUuKbKLQhFAGnKC2iF9RwMh3maWZj4TM/w4TMTLoZmByqLv
         rSzGMVVvHQ3cb78L2EnViK7lAMde8bV/kkuGaUv8BX6qHb4lXUe4EavAMFZRW8DV1juh
         X53RAQAr5W9jBZqUDmWzrGMeWAkWAgLIRPObNtulKVrbnjSuTCnylo25lE5ZzrYoeNX6
         eG9j6X0pWPIoXuBSe80tQfRfd3LiMaPiaX6McfeBM6KCCTCdUg81WngshGKwL/ln25aZ
         ag2LqGrlj30jlH+svBkrJCC6ItCjzbmTT49tacAMlO3kzJYo4Z4CfB60CnUBHFykgIQJ
         TPwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZrHCJPLCpy1r2wsPmxJeshub54glPwOgGDlVFEPGHdo=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=ScDt3YPMLrgWvaUaq8HDQbdl6uDZ7Kr3ZBaOoLvFKquhcjyD0Pl+RIohhN/eHZ8qa0
         Oj0jhJWBW6mmqzhJsGfu4loltjBIG8w1gRD69xrHpTKAtfDIm5SJjzEmNICY++HMvg4R
         0dXZj5DOzd7lZOGtMhW3+oXZpFoH1bEtVGK47Oe6FOdXZpf3NnUquD95fnk0B2n0dZRU
         NbK5N5YllHaQ7gjTdCXTsfDYx7RuNX3O/iwBSX+7ifD8mQ42lmb/p4ayfMcJFJTfzoLK
         B7sJX2p8CHfAg4DvVFiMzQlIfgA1SALjqlIAzER1DMto0Ncyg1L9t1OC9RwYwKdYmphx
         f8xA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605293; x=1798210093; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZrHCJPLCpy1r2wsPmxJeshub54glPwOgGDlVFEPGHdo=;
        b=fAnM3NsZnxECpDoEyVW3G6Iwpr8juK+6jyfcAQsLfjc7qpN+Ie0Ga2OjKavd6Pi13W
         DRWtrGnYdtqDHJkIll6ehlrudiBNfoxRTtt6ZNIlYvOWTx3RsBj+Oh1XVz/d+osmpI1d
         FYvtiwINlsHLDfdChF7dsxGTBEodUNU4bhCHXBdYo9DHd4hoUvwVFMcUpKtv9Hcni1tr
         ew4SCT7laqGAUpqJjUmIfOZ/5vRoZ0znjeZE2zCkQX2xIHBS6wRV2viqkddybhOpHdU6
         dSNPaZUDy1geE8XzEQoFKnCQU5sQG2EbdOTTckaumoKeJQay+9N1btYtDkW/ZheoQ31j
         duDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605293; x=1798210093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrHCJPLCpy1r2wsPmxJeshub54glPwOgGDlVFEPGHdo=;
        b=COa5jA6JFSGsew5G/i9Zv4q7FNlCzfeLSUyUa7HyVwh68Bu0IFgt+3SO8oJz7hD75z
         g1OPADdx0Jvx6MwmT5hka0cHmiz1RMOVjrY6wtkvOONVmslDaoDeigWP0l+DIObVh4DD
         fmCxrtQTFzWJbTkw+mVRbzPUF23HScH0ZzzisuAx/Tl66cUOKvWfCfpL8Wx+wGw/ovdJ
         4n7SU+a7RDxsneJyTOZDBkKDDc8OGcD2mw8FQZTnXXv+0Bw2GNsaMPsT5eLJYLPfo6mz
         g7DqJmAHyQVnEWvGX53pA1sw5Tni7FisCN+6J/hMEP6P71R8Sfg0XSn+wEuT57WXVGpN
         Jzcg==
X-Gm-Message-State: AB4q+uGfUJuwQbxs4VVL2QG+39xovywmpu3IqXQvpsrYnNNRyZB0auVm
	hj5rQEjvLgj21fdx0wFIVfiRG2N6KohmdFagggzgt5okJctzxvZbMFn91eIBhvp3d0CZSmbJwr5
	wvCz2+DO1U+1aZ0dd5Q/ZQdkaRY3PDkt0ApuDrVM=
X-Gm-Gg: AZFdTZc7cCRkWyrNWhmg9IBdxaVWd2Ij6A20OQ6x5veDsctJRtAAhWCeo6ssaWX7V77
	VwpQp3gdnpsB+Uaar6vWFiDNGa65KRAuqXA0ZW0c0DyVo2R29to+yWTQ1c4rvsNQc6QGo/Zx3Pn
	I/3hCY9f55wKl6HY5k57qz71BH1R8av6cKmbT3oL6H+7oj9AdPo+T5eeXkrl7UB3Y7TPk4G7h3x
	kYh5C1oD2I5HLsK0xslil61mZEm49g/AIYjCJcRnFs3nBTekRWxPOd2TmCH4l/p5rNgLfgqtiwd
	VjudKCYsueaPfzICnGJvoY1mjxfzXdZRQN506VBxZEEFeE4mOwmywuxAGplQkpYDqDFgElpX34j
	SUt8HJ4riixXFlq7rNpA11G5ZYurAOUIA19DgI8QRz7CdVSIQyPFSlgp8OkkrXu+OodpdG+gJKM
	9Euzv7LqUlqiVvi2yAsA==
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id
 a92af1059eb24-1be979380e0mr2157600c88.11.1797605293277; Fri, 18 Dec 2026
 06:48:13 -0800 (PST)
MIME-Version: 1.0
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
 <20261218143820.2840195-14-eagle.alexander923@gmail.com> <bc565ff7-40e8-417c-9e1a-6073e6287b1a@pengutronix.de>
In-Reply-To: <bc565ff7-40e8-417c-9e1a-6073e6287b1a@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Fri, 18 Dec 2026 17:48:00 +0300
X-Gm-Features: Aa3M54rNDPI6ZXZGvCe8bmGH5dNS0h--9bCbSo0VaTLlPkjKfi81N6OAI6OX2FE
Message-ID: <CAP1tNvR+omsRQXqgizA-=bhSeJP+pEKmdc4QJV-U4v5618B99g@mail.gmail.com>
Subject: Re: [PATCH 13/13] MIPS: stop suppressing format warnings
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_064814_774700_90284892 
X-CRM114-Status: GOOD (  22.48  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Ahmad. Yep, https://github.com/shcgit/barebox/actions
    Thanks! 
 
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
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122e listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: B84B2201F1A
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
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122e:received]
X-Rspamd-Action: no action
X-Stat-Signature: 6nb8w65ss3fnwgs4d3piy3bpaih1icza

Hello Ahmad.

Yep, https://github.com/shcgit/barebox/actions

Thanks!

=D0=BF=D1=82, 18 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 17:45, Ahm=
ad Fatoum <a.fatoum@pengutronix.de>:
>
> Hello Alexander,
>
> On 12/18/26 3:38 PM, Alexander Shiyan wrote:
> > arch/mips/Makefile disables -Wformat together with -Wuninitialized and
> > -Wmain. The suppression does not work with clang: -Wall is given before
> > -Wno-format and GCC honours that order, but clang re-enables -Wformat
> > whenever -Wall appears anywhere on the command line, so LLVM=3D1 builds
> > still report the warnings while CROSS_COMPILE builds stay silent.
> >
> > There is no reason to hide them in the first place. Drop -Wno-format an=
d
> > fix the only mismatch it was covering: do_bootm_elf() printed a u64 ent=
ry
> > point with a 32-bit format.
>
> Where is this do_bootm_elf() fix it speaks of?
>
> > The whole defconfig matrix builds without format warnings for both GCC
> > and clang after this change.
>
> defconfig matrix meaning that the CI defconfig workflow succeeded?
>
> Cheers,
> Ahmad
>
> >
> > Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> > ---
> >  arch/mips/Makefile | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/mips/Makefile b/arch/mips/Makefile
> > index 8569bcbabe..869e000d3a 100644
> > --- a/arch/mips/Makefile
> > +++ b/arch/mips/Makefile
> > @@ -25,7 +25,7 @@ KBUILD_CPPFLAGS +=3D -D__MIPS__ -fno-strict-aliasing =
$(call cc-option,-fno-merge-c
> >
> >  cflags-y +=3D -G 0 -mno-abicalls -fno-pic -pipe
> >  cflags-y +=3D -Wall -Wstrict-prototypes \
> > -     -Wno-uninitialized -Wno-format -Wno-main
> > +     -Wno-uninitialized -Wno-main
> >
> >  ifdef CONFIG_32BIT
> >  ld-emul              =3D $(32bit-emul)
>
> --
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>


