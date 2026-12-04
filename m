Delivery-date: Fri, 04 Dec 2026 07:54:01 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNBB-0068YO-04
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:54:01 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D288F201E6E
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:54:00 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wv6sGy68;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=InyQL3C5;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367240;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8+EF1qsLlU8kWGr0NeP552/CnegzTrqk7o7BZmVGk90=;
	b=K6Urt2pW1KsByt0WLPaK6ih+aG62T8z6QvBbQ2QI9kIlyvxVy2/behYG18Bz8kBjkcCK2m
	CYbs2pfir45agkWM1NpunTak0org2Pglxy0JaWYNjPRP6Jq5Z2zv5DmiZNc9Ov0AVf+1qh
	h5gD/aGhPDtaGMv9Awr4lnJ7YDeWA7+pr3W+Nr/VeViC54yUU78XAtl4tGaGlxLi7QR+Sz
	xIC3iNCRDYLYwn3JihR8YWOMsWXzr8kLFbYJdbcLtPQm540SsNDjZg17zdhBUDAXBXPYYR
	N8d4oG1BmsdVh3Cb/RCFERSoYVuSaXW5dqvO/f7JwzUcezW3NjZ48uB6rd3iww==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367240; a=rsa-sha256;
	cv=pass;
	b=S03EBlM6g7ofs0hbIFrtBzPN6BmBY94ujvP4ApLtFkG8CiiMqemb3G/hosLR/4KVh1bU0S
	1WysjvubvYlPw/U2H7bwUZgFCZokqsBHG5HePjW0Hpg0WXA8rKeGsoBk3saybSIqRWeZA/
	MqQlchyE4I/tFRxx1wNCpdr+UjISm80fh1+9QDJADNKHKl9AMMN4NYF69Pye/WSjlOxmpT
	NM4LwPBLZIgCsE8pUcV2s8NdjnO2ktuQVx1+Wysg8EMqoygUk0ay1rPZqiyhwHHs6D5uyQ
	o4s7orwPXfJdGw1yywI28O6NoaFGvxSs6o/w4ivdiQdotgIAJ3EGwRN4gSXGVQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wv6sGy68;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=InyQL3C5;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8+EF1qsLlU8kWGr0NeP552/CnegzTrqk7o7BZmVGk90=; b=wv6sGy68X3fRHH
	jWa/NkWpvUlOCjlstocXBatM/Fb70XF+OxkJUVF7dkGw0kCZnZWY5BH/pG6CHMGP+Je2RYbKWdrqS
	NoU2cejokJmoCx+JdVvWW/hHpGrhHup3IRi1p5uxtjrEBHGaG1GZF7Zev+YZisWLFk6AGZ9UTpCMa
	8qUTGwosihnMsEMJ3+YU3ZKFU7XNCmco92Px5ebIa20m/4ydNHJy/yBCVX3LtbDPD+2uNaDKI7OLK
	w1NCvJ1KsTzp1ILGdb2AV5okwpWXNSVJCRb8sPjdlz9I/NZDvx6rEp2zh71tFw+zN6fbTUKdVbBf6
	g7ySlzZiV3/FvqS4q7lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN9A-0000000GqfP-3xvc;
	Fri, 04 Dec 2026 06:52:15 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN8R-0000000GqYs-0NdV
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:51:38 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8E935201838;
	Fri, 04 Dec 2026 07:51:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367061;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8+EF1qsLlU8kWGr0NeP552/CnegzTrqk7o7BZmVGk90=;
	b=InyQL3C55J7hOTH5GRxNoWsqaDQlmJ8HPOR5SAFC5kYNQEkGJmbtw4BOO26Bi+CacEJ+Ru
	F8bLpMdzNoQDV9JNZtpdTxJMUwzau63VDrTgUjASCDLmwi7MJcn8+PAQnZUJGBFl47hAYo
	P2NNQLMU235NuRLnQbQ2/pnlFpcjcW0bWPwSrEDcCxg4WdQjmgnpMgsprPmmoCn9CP2zgM
	tHcRPFVN8XYjav1m0OcS0FUz1Rt+b44CVl5wbhLJbqmHErlyPQhBgaOIL+pGRYr94JXddt
	tPg58HX7L3tolgwdlnNABmoLrS5nRgPLkFpQV4HcD1fbhvW/3U5zU0rvgDsIkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367061;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8+EF1qsLlU8kWGr0NeP552/CnegzTrqk7o7BZmVGk90=;
	b=Qi7WrUJ0WlSy1EmmEpzz96mm5D9/yODmht6THRBQwiBUrfSOn5tXAcGdG7+Ml2zmc2NJ7W
	P0+e51BPZ3G1Q5N7ZxVF+7v9a6Nbw28Nu1+1oZwaQLUV0/KrXtwTP2Ps14VFGkbPY/Muta
	VR3sEoSnBAD3ZVZp4gkpx9N/bM6Z2GTKSPgEMKhH8bKdGq6+fkVhYWx86GgyAB4ladi3Jo
	WLGMH8KKUoEZ5ViWpDuhXQeW5yg4xEDy+FhEfQc34DSPS7cdS22BZXbXLjD1itkDVlTYVY
	vkqIShtPOt1mPBRkHgVadqHYFWnOpUMIqxh8WO2ZTOrxOjgMmnAIMpgwnEsTRg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367061; a=rsa-sha256;
	cv=none;
	b=QLw3pSOPI6YA2C91yHf4TZ3UZO6j168HsLYGyK8litcvJmm0WWnqtUZ6cJemIVWC4sDnVV
	nElFWQwf13xeXdi5KTftDI/WJsUJs1+Zd8fdoa/Wu8jcVrZ0C8u1Nek5ZMjh1v9k3N/be8
	OCk/aJnAEqducmayvvswjqTv+fmQcEqGhTEcZZcO4N8MhwfQQBnkAeBsgT9QKz1HUqeVEw
	K2a2YOKL6KdEIM4EFz9K1D114HZ7qCug8+YEg6st5J9geRyYaYXA7MOG2bdHXxBdo6oD2n
	kkO8SzUThd5bwoHsUtvhZBY3mxyyt2vW7hPn58wAK+BzZZdm/Lhm7hY8tA3m/Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 7E727FF86F;
	Fri, 04 Dec 2026 07:51:01 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201090737.124059-1-eagle.alexander923@gmail.com>
References: <20261201090737.124059-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] crypto: caam: don't build blobgen helper without the
 CAAM driver
Message-Id: <179636706151.1233258.10378285262861125602.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:51:01 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225126_517312_4537276A 
X-CRM114-Status: UNSURE (   7.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 12:07:37 +0300, Alexander Shiyan wrote:
    > caam-blobgen.o is an integral part of the CAAM driver: it calls into >
   caam_jr_enqueue() and uses the caam_little_end, caam_imx and caam_ [...] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.80)[99.15%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	MIME_TRACE(0.00)[0:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: D288F201E6E
X-Rspamd-Server: mx1
X-Stat-Signature: jxiizmc9q8rcraday9m76jtrzda7r4br


On Tue, 01 Dec 2026 12:07:37 +0300, Alexander Shiyan wrote:
> caam-blobgen.o is an integral part of the CAAM driver: it calls into
> caam_jr_enqueue() and uses the caam_little_end, caam_imx and caam_ptr_sz
> globals, all of which are provided by ctrl.o/jr.o. It was nevertheless
> built whenever the generic CONFIG_BLOBGEN core was enabled, so a
> COMPILE_TEST configuration with BLOBGEN=y and CRYPTO_DEV_FSL_CAAM=n
> failed to link:
> 
> [...]

Applied, thanks!

[1/1] crypto: caam: don't build blobgen helper without the CAAM driver
      https://git.pengutronix.de/cgit/barebox/commit/?id=bb510a267d04 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



