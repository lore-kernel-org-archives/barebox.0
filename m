Delivery-date: Fri, 04 Dec 2026 08:20:50 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNb8-00698y-0W
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 08:20:50 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id F1C31201838
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 08:20:49 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wUwagHzN;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=bIkeKa49;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796368849;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=mYgDPhTaSgE43ouz5Sxkf3g5fhKjPbbGkTnJ76tJ1YM=;
	b=Rg3uiyQbORtLKwnRo95ottxPDxD4ZSZ++TSJMASSYltn745/eQY6UQbwONGK1xod4PwKt5
	s503PFI/9K1nLIaTmir8YK1KgyA7JHVso2YK7N83aLYEhvS9e5QNHgVF9elJSE4SIbAglm
	vQRo52UMSMU6dKeS/FVWH+YqgrKg95lmAgC7m19flQUAPmUUEVQb4s6B00DC4YZco/gnjk
	l/sQnZAW4K0iRk7NGaj/a24uUvgHqQTDZ4v04Bp5F+jk6xGY3G6IZXFij8Ng+Fv8lCF2mD
	eVQ7I5bR24dszndZBGaYVE8PlkDVQ9Om5/Un5lFog0C1cBR8U7y14zpBQrEWKA==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796368849; a=rsa-sha256;
	cv=pass;
	b=SPlGlas0XjUhvjCLm+kMqLvUoN6RXq6DQfRRcHj2LQjfQRE2DpyNqJnJX1JqDhjrVjDW/l
	w+eO+uNjEMPYRPA4Cz0vEY4R6X4C/xBRvuQD7uNTEcWtKUD2vgipZkKD25ej9+MNcKKADB
	YQxXSUqry+ZVDj2+AjtsDlyt3k/+VDpNQeQBlEsk2+uZfKwQpxtF7FRr/ZlDJLa+iKPBfn
	wIhTBtMSv5LO9dETD0ag8+cLsdDlKQRLe3bBT5k670qPE5RWquQYXsgYfWvqd3r6v7cv0h
	QyhsIXRimzPPsj0PwRx3ETbsNR1keRCfi9ALpgTdWigDNroldCw6QC8eUrWq8g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wUwagHzN;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=bIkeKa49;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mYgDPhTaSgE43ouz5Sxkf3g5fhKjPbbGkTnJ76tJ1YM=; b=wUwagHzNcu7eo1
	tACUBtzPvtjLRaFYV+HA6d5/2lKW+KAMl9fJtxmYsS/S5C1JaHEEDQh6l2JdSAjZlNE7Qb2MWEIBm
	/vh1l4CBFJ2dGi/8d6vS7Lti+dhuAp0ln1p1kZeyH94pGFDoiAxDfeJywWesFy3m+ONiSac5bw6VC
	c3Xe3BMiAeSQQtroUl0yjDbtqRVIj4lp/doq3qgBUXmosdZXjD0PjVoyMs4dfdrxXQw1V1lvC7bex
	ZAktXA0qf96bok3k6RhijpBSBkp/PCsQ+3sYFgxu9AUHMYsW0/iExXDoBSKq8zCqJbSvnAjj1jysf
	rpjONc6VIxBar6ducFcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNZn-0000000GuUO-0TfN;
	Fri, 04 Dec 2026 07:19:27 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNZk-0000000GuSQ-06Zu
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 07:19:25 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 578B4201838;
	Fri, 04 Dec 2026 08:19:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796368762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mYgDPhTaSgE43ouz5Sxkf3g5fhKjPbbGkTnJ76tJ1YM=;
	b=bIkeKa49dYqk8YTk+HQXGi4xEaUo+fJlzwpR0pZ72uemNd542wlucYtUdGisocJbDHQFLz
	JBIpcR09BShwIsT6lBiXxIOzWqCOB/UqF0W5c2nEnyzwBjlo+IL3PF5ssZhJOuY7shu1ZQ
	SjdisGTu+AxSsWj69G8+KpGob3uC1dUWiSyNZ1229HHKRPCHppsSkn40eMEsAF0s8ergzM
	2w9o7MbIavU5WU9XNJSaI5fgr1jJqjEYvxmb9ht3di0v4n4k2vyHRz/RWXvkL/n4xblb0p
	sEbxfty/+olOiYYCOOqhCAwSYt51FW1RybIdsxmv+F+QHC9yjih2tYvv1KaJ2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796368762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mYgDPhTaSgE43ouz5Sxkf3g5fhKjPbbGkTnJ76tJ1YM=;
	b=BNKp3B777OTdW5Mm3eK5R6BBnZRKkgTq4XbntRejPW7Plgl1bZ6Vjsef/96CJGXc3CEaJQ
	xk5hKUXGeAG/eeRxwgel1wvmNye37zZcqvltqjyZCJvPn7Nxkzafg92LVNreWxicomjCAK
	G3Axap6LygB5A2lFNOWISYL7HryEkfyPJL0jmxUnOYN+fwTjnSri5Vv3XMRIZaTUhD81HI
	jFJ4dkWpcPj4ErlrYfxBxO5TTNretW3Lpb3C0zGfzJNNbNFT5qLx5ZTUdTZUOk2Ze1B/z1
	SiMct/xApmD0j4TFBOxf0gGMUGD5tnfYnqYTU5ioOo7BsmwdgptlujPi4OvcLg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796368762; a=rsa-sha256;
	cv=none;
	b=b221cAod+cqlntFD4fCAjPyYZyGMWoSC5GENJRwQeLpfuOAhfREpVTe7SBNxkSKhWnPP9m
	0Cq1JLrR6hFP+7orkrkNOfbXQ0JjK8privEcCnHBf2US7UG6olFuYCvP/Zf3e3XHbJby4a
	jxxKqLB45sEF1dV7N4XgbUh37j1szM/9/QLzPogWMfWg07uM480DoPaoSsgymkpcwLyLAi
	achoNa0h8ms6PJfu/nwz0pebWo/GTZGh+rNiItkjIGeUyU++DD/peK/Cdyxm1t9TotCYiv
	bqwMyVNAMgofD0OBHqHXdhjm7VwjjiSlWC0h9swHxRbc1fr62VlCmiOhstArCg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 485A2FF92C;
	Fri, 04 Dec 2026 08:19:22 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Ahmad Fatoum <a.fatoum@barebox.org>
In-Reply-To: <20261125172813.1511714-1-a.fatoum@barebox.org>
References: <20261125172813.1511714-1-a.fatoum@barebox.org>
Subject: Re: [PATCH] ARM: bootm-fip: don't dereference a missing HW_CONFIG
Message-Id: <179636876229.1238717.15882868100654875012.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 08:19:22 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_231924_302717_844369D1 
X-CRM114-Status: UNSURE (   6.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 25 Nov 2026 18:28:11 +0100, Ahmad Fatoum wrote: >
    A FIP without a HW_CONFIG entry has no loadable for it, but the jump to >
    BL33 dereferences its start address unconditionally. The STM32MP FI [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: F1C31201838
X-Rspamd-Server: mx1
X-Stat-Signature: woqxdzaxhyqp5w5ssjkoofyfuqmsq4ec


On Wed, 25 Nov 2026 18:28:11 +0100, Ahmad Fatoum wrote:
> A FIP without a HW_CONFIG entry has no loadable for it, but the jump to
> BL33 dereferences its start address unconditionally. The STM32MP FIPs
> always have one.
> 
> Let's pass 0 when there's none, as the verbose print above already
> allows for.
> 
> [...]

Applied, thanks!

[1/1] ARM: bootm-fip: don't dereference a missing HW_CONFIG
      https://git.pengutronix.de/cgit/barebox/commit/?id=6658c9568c8d (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



