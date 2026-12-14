Delivery-date: Mon, 14 Dec 2026 11:37:16 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3Qh-001rOx-38
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:37:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C5DC2201ACE
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:37:15 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=PQ6ZCXzH;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="RR+YO/tr";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244635;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Zso7bbP6reTyH8q8vwTFDIkL8vmnQyNEFKCkU2fSFNI=;
	b=CwwRMkUP8R6gE8OwwCkxGd828j1z0NUBbbDsaowikAWinTpBk2faDiIedsYUVX+0arXRR9
	PJhar4sMktq3QwIAdSmCNSQjnpzc2jPYVCu3uMVaybB1Of+HcWIVfWEwNWm+FvFrY9E4By
	aPXrJF0id3fthwsMlX73uyyy2A8JLVOUpfqaqGLBVvpq1ZVycwPLNpuFmnBicLFMpnuB5o
	oC6+nm9EENrPHcP6t4LGc5waR2XRrb/STEUhDWJCBty4v4FCdT/3oiiHp7pbe/aB0d8X3W
	l2MHHAaJ/27YQFhi5z2aRlQ0wfQeHzfdvpgt1pF440+1HtJy9SgHYEmRM1ehVw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=PQ6ZCXzH;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="RR+YO/tr";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797244635; a=rsa-sha256;
	cv=pass;
	b=OV/srk6ZSNi1E07R1FF4P4ZZdcagPDJjkS4GbcfNBznekS6bi7u6J7jwPa1l8Gn998patU
	dVPeSwC80Gbxeguj6dP5obLmSO7Db7Fl5pGX5qPj7nw5n5+EASTF7tdVJui1p2YBLf+pYD
	g23sXRG8NrVyvhpQ1b9yfvYJwqd7bMed2JmKgPze9KGWKN7wDS9j4q2HzSf5wYUdqhr2W3
	1Z4FRPQ1nX/OK3ieb7Es30xwXBzHkCS92LNYUxg78PddcMlr5wph+LaPtPsVIpucmVg1C/
	4XXGeZvqdH41+O2FbHYcgRdKYSV1A9YY/AslUna0tz7XB7eSxEEhR+Ca8HP2pg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zso7bbP6reTyH8q8vwTFDIkL8vmnQyNEFKCkU2fSFNI=; b=PQ6ZCXzHypn9N+
	rv1XIVTVqr/AFCtREbJdUtHVbDV5mjhD1Qi7nEWjcD8xhkM3VHsXVBgv1P6EmElz905ReP4KqPmtP
	ABzsoAo0Tw3s576+zQugfyUH2buv+q+ai1gfuizdMKo5Q+TV4GAP8xuqGXsYhy0k7bhy6NpYhNYhX
	K84rsRsWpYezwxogGd2tvMEG46yjxnRPb+wBLjF86ZfJKg3AOUIKpEWtxdiFwNLMcWAcVUe+Xb/PP
	UN8E0+yoI/bjExJ9uBaEAn61K+Yr0WHHcuw34Hh36c7qGED2byh/Bp0NkKRs5Ah/m5FylC9hIJirT
	1oKhBHUegR1fnri4tJUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Pn-000000077Xb-0khF;
	Mon, 14 Dec 2026 10:36:19 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Pj-000000077XF-2Atw
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:36:17 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9007A2004C1;
	Mon, 14 Dec 2026 11:36:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244573;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zso7bbP6reTyH8q8vwTFDIkL8vmnQyNEFKCkU2fSFNI=;
	b=RR+YO/trMG119D7zDR6R3u/Iv1QaTZFJ9IATG0XAivp7HDnbdKsUH2RouKXZ6wnfgk+9v/
	ipeSJAGaH9ogQEh0pOyPpeb5+yxajSCSohnDDy6x9lCAKnjyoo24MnHudY01CM0Vd/cTDn
	eH9HOyeBNP8wdWTyIc3Wl1UHGMa/6zozOzGECaf2S5K3a+ft1W8E0xtM9hK4wO4si5tBjF
	9F8orvrDuYog628oMWonB8VA0zXA+A6sYODIUDYFhjavkZsw1Jum/LH2V824wClsQfyZL7
	1fdCDTN9HHAWzJOYQ64IeBboyvR5pT2kbMpZMm6r6NOFq0Q/YglRgpd90Xpwrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244573;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zso7bbP6reTyH8q8vwTFDIkL8vmnQyNEFKCkU2fSFNI=;
	b=HSQSTlx5ZQ2Dvtp/q2tXfjzwqNVnmzAIVKcREjXKR2EvAj0Xol2ve/9A4MXVC5kh0s+6DT
	cbqCt9M4VJahrGV1aedt8OQZHGjS+TFrsx4uEqko6RZ7im8tr8fEmJlX5canaaDxGbbFGe
	71tr0e+Ato7lgSqqQafhpTHdy0nHqYqgx/lIcqre0D4d9SkGZjRDPX1UaY1wcyguvLAokn
	bdLAbSgB8qkFAbA2Gy2KeWqddwRB2RrxKuUjTPfP9QiUjggpjtTgSsE1yRrgoc0xd5xj6Z
	jFBsqqqcb4LftvElMan7cYyIoRUOWAAiNcWrmVy/nvDhT8iIGkcdoqYyFxd72w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797244573; a=rsa-sha256;
	cv=none;
	b=MSCOzAkfw1CspjB5nG0bjr0WbHcB0Ho/CLSzOzVPovPVK90rwS98VMIy625TaLbMW62Uqv
	Kp/oHzko7F7TZI8R/pK1o3MAOP7F9a1rF+y2ZanIii3ICWpE0Gk78ACXAxE93DDu+YZhOj
	JnryhTOgCOeTK1lN1FdjzjULZGTmapaWBTtCIUAg7HmgWFCakCKoYlyFrw2nmOwTOJY+XV
	jzgkFRrSg62j3LSowGAxmCAKJOi104DtLu93FNP8fCGPn7E8mbw8tWQFISTgWw3PzjNjbm
	q7vT3aKn8vgZuKVWVovhtTHxqNxrl4dj70omqkNztY0nAkZswTj5fzMVtQJR2w==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 74769FF873;
	Mon, 14 Dec 2026 11:36:13 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207094640.1467760-1-eagle.alexander923@gmail.com>
References: <20261207094640.1467760-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 1/2] lib: arith: return -1 for a failed evaluation
Message-Id: <179724457345.745830.17082550577664695003.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:36:13 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_023615_744378_509E70AB 
X-CRM114-Status: UNSURE (   5.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 12:46:39 +0300, Alexander Shiyan wrote:
    > evaluate_string() keeps its result in a local variable that is assigned
    at > the common ret label: > > err: > errmsg = "arithmetic syntax [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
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
X-Rspamd-Queue-Id: C5DC2201ACE
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[4];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: g8jkdesp4z4z9wp9joedw4c9qc66oqy5


On Mon, 07 Dec 2026 12:46:39 +0300, Alexander Shiyan wrote:
> evaluate_string() keeps its result in a local variable that is assigned at
> the common ret label:
> 
> err:
>     errmsg = "arithmetic syntax error";
> err_with_custom_msg:
>     result = -1;
> ret:
>     result = numstack->val;
> 
> [...]

Applied, thanks!

[1/2] lib: arith: return -1 for a failed evaluation
      https://git.pengutronix.de/cgit/barebox/commit/?id=c51940c87501 (link may not be stable)
[2/2] lib: arith: free variable names left on the value stack
      https://git.pengutronix.de/cgit/barebox/commit/?id=7af6cb5dab4e (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



