Delivery-date: Wed, 16 Dec 2026 10:35:56 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlQS-002Vy2-0s
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:35:56 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AC3F520128A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:35:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="IMBZCw/B";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AcegEVLG;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413756;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=7IXjX7FgNAc7TnknlIRXOvjD1zAczpWCiWI0O8Pz+iY=;
	b=eWnUAgtoNKbVE64kOd7n3GPLHZPyriheozleaTYre3qSJcWDwGfgCrARzp3cWrB4a8S7c/
	3M2E86T1iYcxKfLHHL9jhibpWxcNy9y6Y6WLXJ4CAsZ9na34kVHmgzY3dhfz8CIsfcqQjh
	QQaa0R5amq4Xb2MnX9u+ja2Ux9SZ2BYaS/KOBv8l75K9QhywRaDtSmLCg1uAicsSXK7eaK
	tw1dTwQHgZ0x3pjybt8UBVrLaXcQ9L8+aWVlmAqg1Qhti1s6bf9MHoiu3jUXY3emXhKnOx
	PZv4ZRLiwF4O9oOiGgyP6yO1dXzYDZlcTBQ6DlybGZncR5AMV/YKJJygUyx53A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="IMBZCw/B";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AcegEVLG;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797413756; a=rsa-sha256;
	cv=pass;
	b=K8rOxxExyzHQJZILK89U7ejmejOjOm5eJurHPB/FWxD4zDzVWd4WPnz0fI0TzL5UEW0A5j
	QREb2lPTiRmGwOD9MR8SUlC/izWQHPLq+IVLm2HhkHHT4Sw+TtnpiTpM2siuE83+RDgzib
	dmRrfJUqk0AbpFP8xWwELALEsbkgNsB12hYDBYJ9qzsho8rsaVaBSW3oY8eImvojrD6wDk
	CMXl0UL1jDfDDjfpoSQsejklUcHM3vkQUNDrpUwXO8tyzRMaibUhyyZ+YTRQf19ZruEi1W
	1KtaDQFmiS+yjdAwMFbWGA6wlbbM7bh+F9kHFrzTUVpJDjVudFSTgXDNabXwpA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7IXjX7FgNAc7TnknlIRXOvjD1zAczpWCiWI0O8Pz+iY=; b=IMBZCw/BV5ToJtQtP7lKpnjqUe
	9DHekxfNpRTup4Qcd4rGrW+AbDak2E+twrJfVmNw7LsJr00COpSi4pIoa7fbU+QchLlZNFD7JC82q
	agPf+wtz/keNNRjHTwwpp2Kk+S7/vE9g9wN984IfHA/dE5Mu9aS1jmD4xkOgcmzZzf1xWpWmEMHeu
	9VX4Luxrxsi6pJIn84a1WOaXILAkuzLRWOj7qFVA5WxTFYFrzHA32tqiaMnoZy95rDt8avM/ZAFzc
	SbNPafpfK47tbfNgSZCBydItenuddpa48z9z1/Tked+34AtfwvZY3NLGEO/OWDHaUqrNvLvPjaDxy
	Y/Y40J7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlPY-0000000DAIn-3FGV;
	Wed, 16 Dec 2026 09:35:00 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlPV-0000000DAHy-3ufW
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:34:59 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3213425eec.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:34:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413697; cv=none;
        d=google.com; s=arc-20260327;
        b=BuaoFsQDsTK7O0Tvihx5eymXG/ap4zQaxhUAYUBi88SBqsqDY2yKxqMx2hxVKISGGd
         GnIIcsgYy626j7ouz1E7Mx9VRWQ2HDXi/S1jujxVfreBCR3vUHy/E8v0Whelh0/GPpUH
         dfgq5DfAeIu3Qefx4PXM5lbE7UqIlsGkF2ARjwXmzZ2EMnkqHV+Miime+8RRrjjWNrCy
         Mb6P2bRQGZ60AJpTkw7b3PXAmrabd0CJNnCBLiSjzsTRV9AypRVW6gOuzmM10gcMNxe7
         kQBVAcVsiJjkZqU8uJ771H5P6VNOjqcATcrYy9Fp2AteA+cl1IgTs+Sooq8B3XFzVzWe
         4xYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7IXjX7FgNAc7TnknlIRXOvjD1zAczpWCiWI0O8Pz+iY=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=YaulAGKq556fVeajOsUeBmiTfCQp/hwninVuAASLFnpoV7SsyA7WI8aXsFYjQu2XUY
         JRqqjLcziQILj6QKR/GG5hMNlF+U8mARApD5uCOjYnXA8R+Ha2q952KohXYdRhLdZfZ0
         acBs69vSQKteG0jiuQQLs/8cEfdLPrVaz0rA2+vWzVae28zQSRhGQvgdT2ti1LJ/V0vq
         z5cJxgt2JMl6OkKi0vvIyOu6eymXU3zaAVWN+WnbCX4JO3nts0TTS6SriLq2uP5oYPv8
         WfbPYwks9RdagJJreQIp4gUenvrqBtZ796BaMzGhOayp6c7xRlM6ehdNoj0lwTuE4wa+
         NLUw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413697; x=1798018497; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IXjX7FgNAc7TnknlIRXOvjD1zAczpWCiWI0O8Pz+iY=;
        b=AcegEVLGaKSIIRtSTX3d5NQUCKqurtGW1tjNZSDq/77K92HDNU8JDhDOQQPD5JxLeC
         TFstkASfA2SvRTfdU9MUIztl7PpDTSEz9hO6URqpCNgIL55370Jenj+i0W/ibGBvUZRf
         iQfaxlE8IdlKob1TNxuc+rP2V+v6IUh+jSQJ7KEWy/JHf9BJ/iT8j6arP2Rff9jt3KwZ
         5P6dJ6N/a2Gnwmb0Skn5S6o27eofTw6SgNEEtBJGQmt9HvpHj9tWobazqKDquSFh9hhy
         z99gC4ouD82eiutSnStpG1YgPjgucEwYDDaApZZ1WOZ1Bq7YKeFTOtBUQzY2Sgcf+KOg
         I7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413697; x=1798018497;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7IXjX7FgNAc7TnknlIRXOvjD1zAczpWCiWI0O8Pz+iY=;
        b=YAmRtgzIXAqjRg16TVY6MgaVtgqvRd9oMD1mKY+051OQ030h3dTrEZe3c0yvFCNWAw
         E50NUl9ssSP7wdpE4lpE62jMNnwjerNXzeKza00/fkx4tG/SsNYYfadOPrAQ857NJX6r
         6n89eo1B+G1wDXRz5VJabVmR+lbnIgnq6VtfBxGwO7E6qSTlb2eEFZXealuCdJ+8vl2G
         RJcz+xFYEJS+yiy/BhMvd2m3PZ7mAPu0VRP1XLhYUI+uI86O956kTPPRDXXIw5w03Tf5
         mc6RU4JTIen+sCyRNTLZh70+RK5LwLm2MMn9/n5Yxglb6CycZtclgHy79KQk+i7Mo4XP
         AWXQ==
X-Gm-Message-State: AB4q+uHEbcjimC1uFZsLQ/MVDm9wQ9SPjEX9iOHD8ZInu5RG+Gz7ZTIv
	uQFXr4kwYGZK5NLSpOG/J1OGAs9GTID847/aYZGXwWFg6YMV0W3R7SaAi8DimGg90XGO29cgm9d
	LncPEcjR2wOdulcGgxjxd0mtyS1KuIuyJfCKqkao=
X-Gm-Gg: AZFdTZe1/5/UTsjEo2EtTK3LehRZuIdakQXnolZ3/toYKMCAe2gdYw+7jgA4l66xSfb
	7B2jG0cjCtbsNpFKBCVaCD17z5SQ17XQRC2qCtl9Fce5wGsqS2eUtXH+lmWqjJAhmxjfAuOwyY8
	ZmElTe4BE7J188oyM4ajKFXeQFQGBxgKkTJeIhgFTs+VfJWRIMkv13miPe7qx0zi5DzIy6eFmX/
	LBTD0aLT1F9dnGWfSH3yr7QO8iBhEqW5KQKsIGLY2U6giS6SkSzSgr9uJ2G449U4JRyNwGtmKNW
	gZq2OfEVJ3dW/gu6cc8M8nXWa9Htnv9dVWlDHWACKMvtmzE1CMj2T8FMPZ3LGstDsPbZN+HYNGn
	yB8vZoGS94T5PVps866U8UEct7KRJPETDN+U11H4EasHj4pibf1Oj5wf3M3vjTwC8PKM7gQEIpG
	pbEUGSU3u8+927aZ0GzOM=
X-Received: by 2002:a05:7300:730c:b0:386:c666:ec45 with SMTP id
 5a478bee46e88-38a5439a104mr3349855eec.12.1797413697023; Wed, 16 Dec 2026
 01:34:57 -0800 (PST)
MIME-Version: 1.0
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
 <20261216084301.3677911-2-eagle.alexander923@gmail.com> <2b151e17-b546-41a7-940a-6acae0045843@pengutronix.de>
In-Reply-To: <2b151e17-b546-41a7-940a-6acae0045843@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 16 Dec 2026 12:34:43 +0300
X-Gm-Features: Aa3M54oRMOwrlnuz_hAiTocFDq5GYupJXTY-RIY5_JQCwwpnaATeSQcRR6wzqNo
Message-ID: <CAP1tNvTmpyGCAZ+ABm4iqYsSP9cUrnrrHNmLeL2pD3PeRbhx_Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] of: move BUILTIN_DTB and BUILTIN_DTB_NAME to the
 common Kconfig
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013457_978142_9120A497 
X-CRM114-Status: GOOD (  26.70  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, ... > On 12/16/26 9:42 AM, Alexander Shiyan wrote:
    > > Both symbols are duplicated verbatim in arch/mips/Kconfig and > > arch/openrisc/Kconfig,
    and nothing in either one is architecture > > specific: [...] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:1333 listed in]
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
X-Rspamd-Queue-Id: AC3F520128A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-12.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::1333:received];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MISSING_XM_UA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim]
X-Rspamd-Action: no action
X-Stat-Signature: sjfacmw5yx9yap6t7agkiysrswd8r53q

Hi Ahmad,

...
> On 12/16/26 9:42 AM, Alexander Shiyan wrote:
> > Both symbols are duplicated verbatim in arch/mips/Kconfig and
> > arch/openrisc/Kconfig, and nothing in either one is architecture
> > specific: the blob is embedded through the generic __dtb_start/__dtb_end
> > section and the build rule lives in scripts/Makefile.dtbs.
> >
> > Move them next to OFDEVICE in drivers/of/Kconfig, so a new architecture
> > does not have to copy them again. No functional change.
> >
> > Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
>
> I would rather see us remove this special case instead of pushing it
> into common code. Can you not replace it with normal
> lwl-$(CONFIG_something) += something.dtb?

Removing it is a behaviour change, this series is only a move. barebox
consumes the blob itself (arch/mips/boot/dtb.c and arch/openrisc/lib/dtb.c
call barebox_register_fdt(__dtb_start)), and BUILTIN_DTB_NAME is the
free-form name that selects it, so switching to per-board dtb-y entries
also changes what barebox hands to the oftree core. Not something to fold
into a code move.

> > +config BUILTIN_DTB
> > +     bool "link a DTB into the barebox image"
> > +     depends on OFTREE
>
> Seems like this can now be selected on ARM and have no effect there?

Yes, and it was inert there before as well - the symbol moved verbatim,
only its location changed.

> > +     help
> > +       Build a device tree blob into the barebox image and hand it to the
> > +       kernel on boot. The blob is looked up by name at build time, see
> > +       BUILTIN_DTB_NAME. This is useful on boards whose device tree is not
> > +       passed in by the preceding boot stage, so that barebox and Linux can
> > +       boot from the same image without an external DTB file.
>
> That's only correct when BOOTM_OFTREE_FALLBACK is enabled. I rather want
> this option removed, but if we were to add a help text it should start
> by saying that the DT is used for barebox in the first place.

Agreed, the text describes the secondary use and not what the option
primarily does. I'll rework it.

Thanks!


