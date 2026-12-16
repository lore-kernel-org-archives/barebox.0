Delivery-date: Wed, 16 Dec 2026 09:02:25 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdjxx-002UTy-0a
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 09:02:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9635C205A38
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 09:02:24 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=cCUrq+nb;
	dkim=fail ("headers rsa verify failed") header.d=gmail.com header.s=20260707 header.b=gyC9U4l7;
	dmarc=fail reason="SPF not aligned (relaxed), DKIM not aligned (relaxed)" header.from=gmail.com (policy=none);
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797408144;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=t1UoxH/NG0dln7elI3huxPXq9VTwdlpGjJLHSIQ71OU=;
	b=XViOAZD4IWFat5zorYvw2FCHxpDcN0Faq7KadFzBuqp7AX+hg7ezm6/XOQDp7NHJv3tELB
	Bb8OD1O2ORSNZlwlrX/GBh3yOfxXIe5xq0gXYTVPWHtN1Ltf8u+UMps0av7KFgsuuyg8iX
	JkJws+HxeTKGZbB7pAcJDowQTav4I8PdVdPbzKtYmTRrJO/qcUz5VkSB8Zl7FHVmlFlKbU
	FelhECefnoQzGwcuMoGyMv4A46G/KiB8wfbD5+SYmNdiEh0Q5mFi90gfZxZRQ57qE6Bb+z
	6aYJAH3wWHlsGbqqZYOGS4LJ2RC/JsjahkW1YLwpz/UJS0t4lw6rhRYfUaVkBg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=cCUrq+nb;
	dkim=fail ("headers rsa verify failed") header.d=gmail.com header.s=20260707 header.b=gyC9U4l7;
	dmarc=fail reason="SPF not aligned (relaxed), DKIM not aligned (relaxed)" header.from=gmail.com (policy=none);
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797408144; a=rsa-sha256;
	cv=fail;
	b=B7Wv3MAvqc1LtLI5S27CKIzbKoJQ1jGK0f+q3A08RessK4HYMGDWFiyOTzDLAI9amvc9Vk
	NHzr/HGOm6Yg4JBgEmREm8qavZntOmDJyh3nrScFUY4NAv/bxcooMqgy26XObeIGm9DGMt
	UkZq/WPSgCvJazcUi8dMN3bvNwPjcCRXv2SsQcMEUHSaWMIdAR/pOkM46JQa9StTAtCHXz
	gBci6ypPDxWZzgAp907ItTWZscssvjYJ1wcMDDakmn8LpaeJGfhxicQvyPAUtI3NyZPg3N
	8/NioHKfpgfxukwqOWjEMUkubk3a1l0sNOAI/hJyi2ghUXuamNHw7U9HD04N2Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:
	Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t1UoxH/NG0dln7elI3huxPXq9VTwdlpGjJLHSIQ71OU=; b=cCUrq+nbBvpV3mBvjlsdEDP/1k
	L3kiIV4FgvdV/BFghq6t80oj/D3mR2XUuwB8btTqHpTtK7qkmu5PCgLC+Ylnk9+/WPvjCMELz3gNb
	JBqStXvZZkssNHlbtXpTy7Lq/3NBOjObpSr9zcBT4GqGEI9XfSiVJuTkEVCxjHWaSk3BNbaBoHVFq
	y3zki3z+9Iwk5VnsTRJMmPvSELwOJ6V4k/iGSzK63fIF4HIAr7xdhvPwMIDMiN0CmvfA5tzVvdZfq
	OhI8nKY60nyZ0gOT4mSp2/cbQIvdMnU2IocUgwB4aIIBA/qiSmojhXGj/JfxIrO2co2Mkg9FYc3X6
	k9PvwDyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjwY-0000000CshF-1nrJ;
	Wed, 16 Dec 2026 08:00:58 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjwV-0000000Csgo-1Yt4
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:00:57 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1a3c08d6928so2565628c88.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797408054; cv=none;
        d=google.com; s=arc-20260327;
        b=f6stxlUOKxozaAW45Yo4C6moIZMyQqf+v+MGuZQuFVyc4qEgb88+jjjmTxAMZ6OLGF
         W0MVEKzVl6b/uhR9LKWUJexEmZzBiKB1DuOhnpRePSyNxSG0czMkB4RiIS89c10MZlbr
         0E17QJjdzPfaSvpzcGrQbp/Eyua+uTZs7Stk7UKVp5wtL3fG0UzA5cjzfrk1ePJeurc1
         W8Lv4KxKi1g+/uspHrQ4aEduCoGeswg94OXRbOPxxMRyfNMSwaKefetLrXUtuVEnmBaf
         Ad20Ouuvqe2CL1tWQIcl3DXoAXvCMhVfgqBdrxuyHgLeCHlS1UabIAOmijJqSC3t4z9b
         Vhkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=t1UoxH/NG0dln7elI3huxPXq9VTwdlpGjJLHSIQ71OU=;
        fh=ELIbCgKbsnQc1CsaOIHTACFh7xYl5CrG9N5iI/rTEDw=;
        b=XyVTGFzofUnGnmROavPzZYPn8z56ZQzJbBkXoxlyndU0MnOwRkCzoCyx9eR/oBPu7i
         QkSE5uD8eMJdjWjOWPJ7bnj0YfI7I69FdY1Tw5cnj+uVNllTvTIcE5AEH1zXrUn3Cyn3
         aAEEnxlDIrCGNeyEfCy7KpWXWBNnsWsEp/yMddCCKaE9Yo7K8kwISBqw2YlBZoZ047wX
         pwBSOfZOj1mLeth5qmQPC3owfIIYDDbQcZxi0zYtxuz6DrOFicmdhRGNt/r3XfADA6Fr
         r2ZAyQJj+AuSCEGrJA2hLjSty6hl8wHBrjcVXX536rTEEJlmRAlJ+D7YodhZPFAgxCVo
         3lkQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408054; x=1798012854; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t1UoxH/NG0dln7elI3huxPXq9VTwdlpGjJLHSIQ71OU=;
        b=gyC9U4l78T1hrf3WHLFhFi2AIhrC+kFE2qUzAx4HmDgSsykLLD5lcZxG9AY0V6WEet
         yiwoet1Zp06m6r2YnzEZzStKxdjaIo0nVE4GHqDTo41EpFoW/UoDKxUNJl7AVQ+AzvyY
         o0+K/Xn+Aq5HLoBmaHr9XZUAvV3d5d9D6MfbeRihFuedyoBjEWf/ON97HOmLpAp/eYgK
         LffR/LnSxDA4eosT+lXFjoGI7Li2wreKSC1apWbx0o4TOAG6v1mQiWrg3vIhh5aLKuio
         13Kkk8zTxGzRr6Ha3k1PsL6Ssq411+jE1I4q2FjsAJOgw8FmyXVDGAcYhwrMhcPA73sw
         hbFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408054; x=1798012854;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t1UoxH/NG0dln7elI3huxPXq9VTwdlpGjJLHSIQ71OU=;
        b=X6rXbnPUQkJndy4h/uo309bSNjOtYiQWF5zA7Vft/WvJhRKU0Ku94HAcNZ7nvmSUNI
         4wJ59HUpcExJPP1KhG4IutJaT1Qf+xuLieuaefscxC3uwnrI8lGddnqXYOb0BQgTJ3+Q
         RYeSVOkFo7lx9J8N5lcurO1yifDm27ehg3WrtuyjD2IGih9+w1FJwpjG/B2WRGuyRS9r
         7rD1stCuPq3yL0d7T/BEJ4BjMaA0wHl8QduRmRgzmZxqywE7lvkg10u5TWmw/stl73SA
         4joL+qsH0MprO2dMHYizQakDb0iTHm48HEfNcgzlzTt1penJ89gGWtkRhchFmCP9dzox
         kMoQ==
X-Gm-Message-State: AB4q+uFDkkYK5KJC7Ax7H3oI+pRcy9IBBMzeZgSOZOR3V5MTh/DfrpEz
	yBxD2RaLlwkERWcMUCeQpYy8mHTRTWMgH/Cs7g6+7zX+DtmKgt4vqHQPJ7hk3cqIeETiL4vgnt9
	owmqZj364ZKQqJslg1KfaPZb2FW+/6M4=
X-Gm-Gg: AZFdTZd+ZbfXsXJZjDerv4f8DONsWGFjQU7XO/in84EiLdD4csJ+f+JP8AExlJpSA7p
	saFF2npGubORxyc0aVF8oYWWZPJJK+n0DVIoJurICHMQWfisD16JCgW1ASpC616TBdpkAUuUKT7
	qqB/q+9JznjUbE7ktrqc2ddp/LSRcEz7KgUeQB5FgfT3U3wFOu49ew4o57xv2vZigv2ULzNX8Z7
	NnxCiZEVSENd5VndU40InbPEp8B5XwcgOofvxfcUB8v2FtVdhJQfSH2Jm+NRG8Fr+rATKpwrqf7
	D/ByH5NQHYk+XjOqd65Ai7EaX05JPqu48/HRj1vxOFlxgsZdaCj/MRWTzN03rZO4dnER63mheLx
	YK4/Jfmrq5A89CFj4yInJLHGQ6NsbajWnQcT4BecYC5VoCdUIBJbNmm/aisKAMnnRDjMU55GbMX
	XXYnj/IqCqdVb1vw1/J8c=
X-Received: by 2002:a05:701a:ccc4:20b0:1b7:7a81:7a22 with SMTP id
 a92af1059eb24-1b852b0c871mr1907140c88.2.1797408054219; Wed, 16 Dec 2026
 00:00:54 -0800 (PST)
MIME-Version: 1.0
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
 <20261215141036.2225194-3-eagle.alexander923@gmail.com> <d0b171e2-9170-4b33-aee5-3a8c4e8d7460@pengutronix.de>
In-Reply-To: <d0b171e2-9170-4b33-aee5-3a8c4e8d7460@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 16 Dec 2026 11:00:41 +0300
X-Gm-Features: Aa3M54qYTFvIpG3Zo_aMJGyL7ESfZzgZcT_w_H6YIf2182DHYZXH7U33bT3pkRI
Message-ID: <CAP1tNvSqA=LXDTMv9vMhRO0BhM7xfjqt44PqqbGz3B9L94nKoA@mail.gmail.com>
Subject: Re: [PATCH 02/17] ARM: digic: remove the remaining DIGIC support
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_000055_811513_EB213055 
X-CRM114-Status: GOOD (  21.97  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, > On 12/15/26 3:10 PM, Alexander Shiyan wrote: >
    > The Canon DIGIC architecture is gone since 95484f3b88 ("ARM: remove > >
    canon-a1100 support"), but the GPIO, serial and clocksource drivers are >
    > s [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122f listed in]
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
Cc: barebox@lists.infradead.org
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: 9635C205A38
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-10.30 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.96%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_REJECT(1.00)[signature check failed: fail, {[1] = sig:google.com:reject}];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	DMARC_POLICY_SOFTFAIL(0.10)[gmail.com : SPF not aligned (relaxed), DKIM not aligned (relaxed),none];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	FROM_HAS_DN(0.00)[];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER_FORWARDING(0.00)[];
	MISSING_XM_UA(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:-];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DKIM_MIXED(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122f:received];
	R_DKIM_REJECT(0.00)[gmail.com:s=20260707];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: bo1tod4eybc147yop8fzji9bufxy8jjb

Hi Ahmad,

> On 12/15/26 3:10 PM, Alexander Shiyan wrote:
> > The Canon DIGIC architecture is gone since 95484f3b88 ("ARM: remove
> > canon-a1100 support"), but the GPIO, serial and clocksource drivers are
> > still in the tree. None of them can be built anymore: serial_digic.c
> > includes mach/digic/uart.h, which was removed together with the
> > architecture, and the remaining Kconfig entries depend on the no longer
> > existing ARCH_DIGIC symbol, so they are not even selectable.
> >
> > The device tree source digic4.dtsi is orphaned as well, no board
> > includes it and it is not part of any build.
> >
> > Remove the drivers together with their Kconfig and Makefile entries and
> > drop the unused device tree include.
> >
> > Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
>
> FWIW, QEMU has basic support for the DIGIC, so if $someone is
> interested, we could resurrect this.

Right, but nothing in the tree has been able to build it since
95484f3b88 ("ARM: remove canon-a1100 support"): serial_digic.c includes
mach/digic/uart.h, which went away with the architecture, and the Kconfig
entries depend on the no longer existing ARCH_DIGIC, so the drivers are
not even selectable. Anyone bringing the SoC back would have to write the
mach glue from scratch anyway, so the drivers are not saving that work.

> If no one is, I agree with removal and perhpas we should mention to the
> QEMU developers that it can be dropped there as well if it has no users.

I'll keep the removal in the series, but the final call is Sascha's: if he
would rather keep the DIGIC drivers around in case someone picks the QEMU
support up again, I'm fine with dropping 02/17 from the series and sending
the remaining 16. The code is one revert away either way.

Thanks!


