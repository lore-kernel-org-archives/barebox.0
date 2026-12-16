Delivery-date: Wed, 16 Dec 2026 10:28:11 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlIx-002VsF-0B
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:28:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 85C37200F7A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:28:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="QENiiu/o";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Sfgxu/xT";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413290;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=3U1iVfaToQcP/2YSOAMnDdEZSARLBTrhbqtKlxk2fIc=;
	b=WVwj4O00YHeFXWadTdgSLFo6DtlBeV8Cp21/VVqkdHOmAW38NSOuboRRm0IdwBhe+4CRs2
	SgJfTGGuTcgRtjV47iesC4MtUNN60deTwV1HJuo1JSG055/xC9EYOaVuTC49oU2dTSRzvk
	tCT3K+HV616ehV1Pz4ETDO/w3bkvO3Cb+DnIUkIAhQPmeBHjcVacHCLUniOVfef/WZc8IR
	pKr+RLFfPthxn7YqqEU6DzbDjATpYephOy9XBBtZbvzkSUxcARavZMtg8VElu5J9hPM+51
	6J/OHn1HRWhduuVO7TQWK6QNpVsLpyw30mfji4I1wurlBO3JkUKwkmw+QjTXMw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="QENiiu/o";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Sfgxu/xT";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797413290; a=rsa-sha256;
	cv=pass;
	b=K10vQJZTReLHQHUAog18yNtwEk6VZVeqLvg0HZrK0oeBTjFoJHGkQn70bmrQ4f6E157heV
	h1K+pGpcOg0z6xTnl+nLxVa3sB4MItxvaj2OKhmWEFyStbCX6l+BdchnnQ0YxTuS6efdbu
	w1oMIWvlVEqwjdF81L/BV96Je5di58kSECu8ZNm/M2RRRO70/FSs1TJJmxIVagjOF2WV0t
	ZPe9wzizxi0M/wXL1n/jwu7ylIG60nP1rhcu5/QObF7HeYzhCXVMdLC7yGwdIODV1/t+y5
	yr37QJBAM816Ti4OhzgvsK1KCDboDgf8Y2tB4HbEgGcMnoMVaGxkAhHRpNTV0A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3U1iVfaToQcP/2YSOAMnDdEZSARLBTrhbqtKlxk2fIc=; b=QENiiu/oG7usiV+aTR/1mdCHRp
	tO3EBuZqzaY/Z1riUdJblMQgZLHRGt7FP1o8INPAVNDpc7fpXfCHt4c/JD0uVjNOWTJWiiBenv1z0
	kGeoctLs9O0Z/AUATZcJ5Bp2veZSqx5rbP2C6kLUBXENqplR5xZfKvh+a0vKA/ZcLifY0BwJbFwJk
	fE7TSrv+H/Kp0FVRCiSRCLJmLMKPMdDSYyIyK2GzbKuZjdgl+zHpKG4cxn1LY0ImczfqqNm1tH1VZ
	V0rj4UV8/+y4f7njPwrjylPFVDq3L4UbMZMkFIW59Dxk0Nal8A/5lSO8NfQD9gkGBldN5PnRP2HhW
	vEnmiLPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHu-0000000D8si-390A;
	Wed, 16 Dec 2026 09:27:06 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHs-0000000D8rn-1A7Z
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:27:05 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5d60183f9so1820422c88.1
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413223; cv=none;
        d=google.com; s=arc-20260327;
        b=d1jjqLxVlY/MwY9UyB0cDQKBKlO2tEkHGvoj9ZvXCWnudT1s1hsbB140KSXpNaxzp1
         04EZ6jcXX6TsD5294lJAXPPqiwsV1qgcMs2aJqYOY06Ax2O4dgUwIDwzMbxIDwrIaM87
         Zu7i0fUZW1Ij0TQiAJa3ZeOA3pn15jNAguCFe4m1p8nRJv9Th3kE+S2nkD9HKK65BYcU
         kAepZPHHV2VpDrQHoh4f8ie1Z78Ho91YiLKeQV4WkA4DxubRrT0Q2A7kydzf4O3zqRH9
         5JHxsrue3iNmreXGLBnZ9jJY4OTgjOIubefmbDb/EFXzZsSctw7kAYtWK+JVTJBkymH+
         yvqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3U1iVfaToQcP/2YSOAMnDdEZSARLBTrhbqtKlxk2fIc=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=c8jGi7QgCKWlVl8AZy7bl9yQMCRRrAk/W33JFtLAtD9TEXRcLgIVCswMuaICFchUVg
         3sZNfe+AWb0xdTEFD6Pm5S9kqYqjX2LYbVkYzyZ3jKyVDrKA+qc91IAh4scKB4QMwHm6
         1G1eJZu8Fn2UTQQtuuhsrITzj+7DFcUrFdBJ0iuMKlUfC6a84nojz4w7xpf96tsBkRi4
         jtUgL3P55NzLWVvUZ69j9QPQL/AACD0YHDYcxBYMIzncHmRIWrXNLcg0FQ1gRLO2xRNn
         Gmbtx5FwajCK03KQvJ6vUWAuACmVR1g7DFA+lN6PPx2AB1mFS14LrGcrDUzR0OsMw+ra
         FJrw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413223; x=1798018023; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3U1iVfaToQcP/2YSOAMnDdEZSARLBTrhbqtKlxk2fIc=;
        b=Sfgxu/xTjWPcGwvOnREAayZIRfK3WUVCyst4m7tjHePGU+W84hJBaUKBz4mdjOHdHs
         VcFqts62yHPKF54JftaxlgbTYIntZ12nsUWrhVgM9SSTvollFN03TT1UW9PUVyn8WlH5
         Sz5GSi6mvi7aBKc0NSl5xcSFMVTo4G3TbJFxLx4fRbyq9KAJILtw7fyHCT2CUuhtbCLw
         RE/9aXIIQvabQ0vRd4WXD+nbsxmu9vBAt92egM7+OypPi9IoYG+j9fgx8vBnI9UrAlob
         1wHHxLDRl1+oevWpBwRZbly7fFYxxltMnuToRPppDn9fPzMhqL27SoaKwI23b22jAyzW
         iWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413223; x=1798018023;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3U1iVfaToQcP/2YSOAMnDdEZSARLBTrhbqtKlxk2fIc=;
        b=BosbucNzAxBNskYGiRKMnrjJCvutSpZXr08MrptS0uTCIAsSvwCbsap6UU0rr6glOQ
         axIzL1J7pUYgkhGbZVH0/R+Jcx6399i0j1VmPcLtEEQoXt3bHu6cVs3C4K2+8akmqFfO
         IEcc5lpeXweVET+o0U2ATbqvC26BMF/aiVMQXUJZ2VUX7Rlp8+0rg6nUPez3QbQX4Qbh
         J/48JMAgt9H+lEeNMtxfDA8GMaNZjjVddS1IoOKnyUTASJblZ5l85z7Vf6ZAJIraij3x
         8PjI5/QM38uo6LK/6pUnor+75fiR5AA2KI3ochhz9JAHU3CbzF7kS8pPOoWDXBNY9ZBI
         DWFA==
X-Gm-Message-State: AB4q+uGfvFM6xdvUPsIf3l6rrfhdBnaGhocEmq+1cU1UzCFP8YtXrP4p
	8MiDfmYGM8kYdDeUCfhQ4S/fYm7gpCs2uum+LiXwH6Hc1HkDeI4+zgacQyScgA6/KYBYKsXZ+H1
	05gGDdtHZrxaGe2bTlbeEZuorcO2SQO0MBy7CVBg=
X-Gm-Gg: AZFdTZfCZTppaiJgwUqaQE7ZjAS4D30MSRi66VqkCLVlvTIrAnIbLNF5J6eCpVjeODV
	mFS38oIN1NjE7WCy2CMXZGpflC4aQ7cnjVgAu4JHjZGzE7Rr8kBoVxTYTtbVd9y30r0KrRo2zev
	yM1ESqdlRXykRc50LiK4mGR4cp4BQnTPoKgPyhNzUASUsRp+A297KzWIxOi92VQ64O5BqRLWU1o
	fhtTr5npVh0akmFAOQRJrSBJzJuJYCu7FvhqnxcPSkN0GNWdYq+2B7kCK1cE2A5uETLoZcYAmf2
	20yj13c5N9obehYT4RT4Si+RopYuRpYKzzkGrrpUFmuPfyPq1iWFfEpd1fBhOLyY8UPlBJNugkU
	PsDDOALSEqb+eluuo6UG5ATzj2B4Th1z9tSrX6YtK9EW7pf1kRyEopVrUH773nY0K35tL6aGOrm
	G47mN6mMRIeCcMnN3JPgA=
X-Received: by 2002:a05:7022:282:10b0:1b6:aa23:a37c with SMTP id
 a92af1059eb24-1b852b056e4mr2327361c88.3.1797413223150; Wed, 16 Dec 2026
 01:27:03 -0800 (PST)
MIME-Version: 1.0
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
 <20261216091318.3844392-3-eagle.alexander923@gmail.com> <eda501b8-83ad-4205-94d6-df5c63c9426a@pengutronix.de>
In-Reply-To: <eda501b8-83ad-4205-94d6-df5c63c9426a@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 16 Dec 2026 12:26:50 +0300
X-Gm-Features: Aa3M54pdQ9bxnsVDzBLXjvsqYFFMi7-QEyrboPsNgZXelDbwHdeWiPnCXGvUG7Q
Message-ID: <CAP1tNvS9HbeYsW9+MMbcNapeT3Aa5tH3VFLcvqeTo65gBQ-Jzw@mail.gmail.com>
Subject: Re: [PATCH 2/4] tee: optee: sort Kconfig and Makefile entries
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012704_314928_8B545E5E 
X-CRM114-Status: GOOD (  12.28  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, ... > On 12/16/26 10:13 AM, Alexander Shiyan wrote:
    > > OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the
    > > symbols are otherwise alphabetical. Move it to the right place and so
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122d listed in]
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
X-Rspamd-Queue-Id: 85C37200F7A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-12.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.98%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122d:received];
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
X-Stat-Signature: fq8eacoq8tiqxetjcfwxhos6bg7qss9w

Hi Ahmad,

...
> On 12/16/26 10:13 AM, Alexander Shiyan wrote:
> > OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the
> > symbols are otherwise alphabetical. Move it to the right place and sort
> > the Makefile entries as well.
> >
> > No functional change.
> >
> > Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
>
> Is this worth the downside of making git blame less convenient?

Fair - sorting for its own sake is not worth it. For the Makefile part it
does more than reorder: "obj-$(CONFIG_OF_FIXUP_OPTEE)" was the first line
while of_fixup.o is a helper of the OPTEE object set, so it moved next to
the other obj-$(CONFIG_OPTEE*) entries, which is where you'd look for it.
The Kconfig part is pure sorting of two symbols.

I'm fine dropping this patch entirely if you'd rather not have it. The
rest of the series does not depend on it - tell me and I'll send v2 with
three patches.

Thanks!


