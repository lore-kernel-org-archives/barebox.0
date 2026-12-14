Delivery-date: Mon, 14 Dec 2026 11:52:47 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3fj-001rde-2d
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:52:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 69EB42006B6
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:52:47 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X97ryOmL;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=dmpsa7be;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245567;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=HJx0wzKrSkG3oHkUwfz3L6NO2QuW5alW2ielRjEe+DY=;
	b=ImeFN4oo5NtM/Xkwa+h8kQYjeSbK6swVqOxW7mSUi+x016BkBrHK5LXE/m7fwKkCLyCPFC
	ac3es3xpzC7teVbF1OCugWwtqC02P6iQwA5Gjk7EmrpYCUr2s1KOauYcA6tWDw3mZ4Z80Z
	IFGN10XgbgICdUPIxgwRTPk4PIDbTgZmaw9cOjk86qPnBqom1uvSDEY27Tu/vrbLJ9ta7/
	fm2qE1O5QWYVPm/TBOSNGC7Yxve1ke1neliYj59zz4SIVcJYOJqxpt8lWnd/WCTxQVRuc2
	Vq9cRv184Qo+0vyjUG2jSScKR80fBfsWOCRAUCesHfGhsXjB5Z4id3LZU/BHcQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X97ryOmL;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=dmpsa7be;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797245567; a=rsa-sha256;
	cv=pass;
	b=E/CqShgOVmDkmRY7rtjC1sGeUNJAd1JjRMwTD+Q5KLoJNjMmNgYMsO/VmPkGoApSmNVv7j
	ozu99sYWvCnSC7EFYGUd2rnvUOX+2nbaOw2oNqxNLVhrjhuANj9GP4+fNRF1n55aW5/X1a
	zyrk5QaqjMz0G6UddwcVjgvuQymOFzadXFSeF6zRSDHSsr6BYaR6yef80ff4Ny6wT8YZvJ
	k9vXUzDa+QSnvea/GyBZQfYKY2JyEoTjlrR/Hf7zLBIFM8gpu1oP5z5BnWjAz7WU+08I4x
	2kMdJyFsMHfbPnn7wznYhWIVzqNZ5qmOpMYlHesyZQhQMVEvo7UqNYL9zdZ4lQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HJx0wzKrSkG3oHkUwfz3L6NO2QuW5alW2ielRjEe+DY=; b=X97ryOmLv+fzwU
	7AdJ1aUaxGEQKucbCN0AJ7H7c29klFgH7+lA8qWLViUsAIzHM/5CSNaEndCblU9zxp9gAtJNnZZgl
	aUtJ7DxfTzm+Xh3JpIlvicgI7oGmbVULgqz/ZP8ukU80cvOJTlN+o+8exPkCI0+G52f49K041QDsk
	9tIt9b+z5snb8GPfbgAd6o9sepxZCK77D2nRxSmVQevfv4PyljwJE0OStm5iNo4yjfqyG6Ft6qY8+
	preOV0Us6vFCT6QGOiIUV9k4idrfwGtES/S+EnHLln4M8XM3GPtSCbUsaMUakVqz/ZjU4ekoWFZFC
	1HjVeZMxFHVD0ivwdQ4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3eV-00000007BTR-3Tfy;
	Mon, 14 Dec 2026 10:51:31 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3eS-00000007BSI-0gKK
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:51:30 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4763E201A17;
	Mon, 14 Dec 2026 11:51:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245486;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HJx0wzKrSkG3oHkUwfz3L6NO2QuW5alW2ielRjEe+DY=;
	b=dmpsa7beaElNmmzINGR0/su4VSqwisvMt6PG7QmN3PPdEbUMCmMzvxNE//0JMmkWpPQBln
	cuRgjjQMYMQY+MKABdLMWQlowwdQJLt18+axlKggu/0+Hamn9Lenl20rrslJpioJeMq9co
	cLqmJGnInhVOM3sQZ2ZP7eqy1tVKX6/N2+bob9i9/ftIXu/7NDPoOEx/+RjSzjb7S6it5O
	6WCmg7YC0ZvWigyPio4jJ0YVbVNC5LaF91OOaUdC9Rrar7DOPuZSxo+iZ0kjQE/I0KLXpA
	geJthr5QbD3La9R/Fl7H0TIJ4oPfR/q3huglKtmKbwrQrdBZLirJSbyh3ekbUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245486;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HJx0wzKrSkG3oHkUwfz3L6NO2QuW5alW2ielRjEe+DY=;
	b=QEIq08PeYAJhE+iMukDtaBa4B8dF5TwoywoXhafgLleENZpM2dpeVIgH89oAohYRZttT+7
	aPKsxP2WdphZCBxJtpyG14Fo4bgFvHNygx/Uoi2L6WdtEj4CVarjKr1KAun0rzgb/SvZEx
	rRKQey9zQJMKRi8EhVQCDfBNu+MPPjtehAGvP/bPlWmv1saTWos61xVFh9v5eq6YhlhSFg
	gmtAQ47iAJj2QT+6tdJOt/VNdySRYTxOkdHE8xRURw2xfDr+0abcQksY4h/eFpeVYhZz0T
	uCzmXwP9Hxuta58uThowweMN/WIL4/FyyeIlrr8ub6PXSmScgt2nnZ3vHOkndw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797245486; a=rsa-sha256;
	cv=none;
	b=CoXcutfbR5Xs01D0jJRWi2If/WsHz0EuOimAUbEjFP5fW28z0AMSR+MxH80SvO7doUJBJ1
	tGGJ0YHeJvf3Xay2nMa0JYEYP/K/aACgiEa/ygc+6qBGDEg6OTu57M/VwfppQTHCDPmuod
	YyKJbtqCNpLm/Z8PoJkTs8faqOEaAO6/kX7VMGooNy7fcrR4WtTSv3k7smvvae6RZStv2L
	1zqu9i3D0szb4cwPixBxMBd64nxS50qpX2YtceBP7fuyWK4mI5VhwC0cOr1W93I0z2cDZ3
	DHgmyVegVLjpIjGJYm8/9NwvCjhjOmx4igGDvYHgQZ9X+wWzftafooUIMM6NWA==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 3BAFCFF873;
	Mon, 14 Dec 2026 11:51:26 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
References: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 0/4] clk: rockchip: Fix RK3588/RK3576 fractional PLL
 handling
Message-Id: <179724548622.748469.1621470069585812392.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:51:26 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025128_360335_A89D96D1 
X-CRM114-Status: UNSURE (   7.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Fri, 04 Dec 2026 15:34:54 +0300, Alexander Shiyan wrote:
    > The fractional PLL support for the RK3588 and RK3576 PLLs was ported from
    > Linux but three defects were carried over with it, and a four [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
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
X-Rspamd-Queue-Id: 69EB42006B6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 6sgq9e7m1rdahot1347i1jospxq8ue5d


On Fri, 04 Dec 2026 15:34:54 +0300, Alexander Shiyan wrote:
> The fractional PLL support for the RK3588 and RK3576 PLLs was ported from
> Linux but three defects were carried over with it, and a fourth PLL type
> was half-wired.
> 
> First, the fractional denominator was off by one. The PLL register field
> holds values in the range 1..65535 while the reference implementation
> divides by 65536, so every fractional rate was computed with a slightly
> too small denominator.
> 
> [...]

Applied, thanks!

[1/4] clk: rockchip: Fix the fractional part denominator on RK3588/RK3576 PLLs
      https://git.pengutronix.de/cgit/barebox/commit/?id=3123846f2681 (link may not be stable)
[2/4] clk: rockchip: Treat fractional PLL coefficient as two's complement
      https://git.pengutronix.de/cgit/barebox/commit/?id=e7f3bc18283c (link may not be stable)
[3/4] clk: rockchip: Use two's complement coefficients in RK3588/RK3576 PLL tables
      https://git.pengutronix.de/cgit/barebox/commit/?id=aab9d09e95e8 (link may not be stable)
[4/4] clk: rockchip: Return twice the configured rate for pll_rk3588_ddr
      https://git.pengutronix.de/cgit/barebox/commit/?id=5caa52e34843 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



