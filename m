Delivery-date: Fri, 04 Dec 2026 07:59:22 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNGM-0068fr-24
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:59:22 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7307E2021CB
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:59:22 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ZLGcOkgm;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=FnDkYIm6;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367562;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=hveJmMgetxh3N7v6gIo3jP3Ajsxr8rGuTYtNnPE4zd8=;
	b=ahfDweLxPzuufLYjmwInBKaqj095isFEbflWB+zaZ3QsakzT5+Z27ga7Qipyg+ODhqoTFe
	obW+BVxKEYmzZcoM6E4aM1iQYeyYElxQIVvBAp/FUE1GrYoi1fc8HOIrRJDOJJvLlhg6Lf
	C+56DcUQ75uk2SNrky+80ynD+0TbJ/p+mowASLWj4VArgJW9lBwDpC07YZ5SEaCr9+v/3u
	rScNE5UGl2nSL6K0HFAKEcffsCBncq1vSv4duBse9tsAELjfGG/7FRGtusWdt0DUBmIi50
	cw7S73DKa7fF3f51vs4v+VDTmtgRK1in0aVsAMg29sMkm6+cJXkIM5sR3wkjqA==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367562; a=rsa-sha256;
	cv=pass;
	b=dNmfH0ZJjfov/J4fPoGHMdki56CHByWOVAA2HjAdUum1jfL9/jbLFYNCt3yMupSFM+nW8O
	KmhCvT7dJaX5Ld/CwsuH1YHvcI0aXU7BLDgqP1SqA8ujORPYof1bfAFm+0eu/K1clvQE5n
	LVQu5ou5N8V79Rs3QJl/qNgjgsESK81KrzpkDDU2wyGr8ASHAypfTqkBKS4efELwijign0
	1Iaf+qJ8Kp1IN85/9oFUHwYba8L5z11pU7Mr4vzX9oVlqNOV3zomgq8sZhlim7p2sEIVyz
	xgDqVshssLAhaC2mOaqPqPeoRwfojjNrySsF7niU75RK7B8I/G1nM1fzvaATSA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ZLGcOkgm;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=FnDkYIm6;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hveJmMgetxh3N7v6gIo3jP3Ajsxr8rGuTYtNnPE4zd8=; b=ZLGcOkgm8UM/2g
	Pwo3E1LZIElq+ZJ/PZ3RHlthRkWXCkQ6Jji5ApvG2+AtukhUdfB6ZUB+jZsOmuV9rrG9JEhw1xTHn
	MczgVjHuDKtpwOUk1ztcGsG0icnSo/gTkWCx0YJ5zHMbdSzUNbdvKtL4o1o9xq5smw5tpu9g9QqW9
	5zm2GB4cUupQTs92VmLFAVj3MaIZX3/IT3RurD108hckkxiBFQ+O76DVEFAkUMLlmduXNM8FEucgi
	4F7IpJa699rwnS2pItr2pk/rpGKj861qvsJCMPXuzhuC39bR7ZOA5R/dzl7YRwx66nP+Yo0rkIf/R
	z7LNCO4vr3DWGna5/MIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNFE-0000000GrXK-3jeP;
	Fri, 04 Dec 2026 06:58:12 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNEz-0000000GrVW-30yi
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:58:11 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1A50E20128A;
	Fri, 04 Dec 2026 07:57:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hveJmMgetxh3N7v6gIo3jP3Ajsxr8rGuTYtNnPE4zd8=;
	b=FnDkYIm6j1N3xUPP60sX0u/zRpV4+g4Jf6MaaKi34/Q99L0j01+VC/I4CXQhI1H6mum6L9
	EXuw/kJ2oE0vs0sFRIeIo9E+EKm+jLyHrudwd+wpnuoaautI9I/2DXO8Jt8FR7bH9KkfpP
	nnvukdoQCSBKAGTuo56sK79xHvcT/pgxGyH65QgzluN03cKNlewo/Cy9inIgvGZyHmZ3SF
	5Av8Kr5FHSgncNSiOY/t7FP5mFnYJ3qb/B51N5033aYr/uvPfb1lUtfV8esua/vlDgOFIR
	yPfXOMyiAf4r6ylDwG6W5iGwD0pY54jPwQ15iqwPiFE5KFxNuaaML64LXA6ZDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hveJmMgetxh3N7v6gIo3jP3Ajsxr8rGuTYtNnPE4zd8=;
	b=Zt0MMQuYjGNngajsBfhMsmJ+73f0YWgNh2aHkcp0Hb46D4hbzlKZd4UUuHaBkSKT92OMYF
	WYjQfg4RBRxb6zhFK08kBorblSqOLngoK5yC7M3wUN6LlMwvkQhJ4uLpoV3ICK8Xm6kRwn
	49uUOD8NLnPhobktK8N53dJIEeZk1XIFAvaX72s7bwvCMRFafPoNE8jFMIIWuuzu9TV0r1
	bFD2iAJZTYJ7fxt7KAkErRvwGCtoQmXAHg0k7Z5z0hNSl0j0tH3OrKo2S205Vte9MY3fR7
	Fk++WR86Om5YvQA1cAy5ftDgdSr3zHBeHrfV3PNuAUhg+ALYgoS8UMMcD5btrg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367476; a=rsa-sha256;
	cv=none;
	b=eFlyuLxRWD6RERfnla8IngdGvDbF+CZTyFenavh0eS2Sl3JRPCCuhZs7pwlnjXZ55/HcZQ
	jFjks45v5elaUaFx6Kek4baHztjbnhnrftBcDe5S7ctJXJxri/PO+gPCK8usgYv4azsJKj
	2mdzIaNaIcQi87fILT33kg7ygI7JuJGXbbJNEwYXJGby/QnzphNC6zf4vbOigjyawErHb6
	cqbqGdNXzsMHzUeQ+a9nXg9zGcatdLI1H6xxmwKIflFdJwYlYGDKlzJ09t5OwRHGc7ZRcT
	q5kL3d1aP3M0ujUFYIVHmCy+ZtqXPEBY3u3Ws2qlJrgvfNU8zvdDzz2VOquY4g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 0AC39FF86F;
	Fri, 04 Dec 2026 07:57:56 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201115619.985150-1-eagle.alexander923@gmail.com>
References: <20261201115619.985150-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] boards: Kconfig: BOARD_LXA needs OFDEVICE
Message-Id: <179636747603.1235754.15824660092545854944.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:57:56 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225802_147265_AC0DDBC6 
X-CRM114-Status: UNSURE (   7.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 14:56:19 +0300, Alexander Shiyan wrote:
    > The LXA board support creates its devices from the device tree and its
   > code is only built with CONFIG_OFDEVICE. Selecting it with COMPI [...] 
 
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
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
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
X-Rspamd-Queue-Id: 7307E2021CB
X-Rspamd-Server: mx1
X-Stat-Signature: dfrsatfh484s3wbsgd1hua1m6ygmcmok


On Tue, 01 Dec 2026 14:56:19 +0300, Alexander Shiyan wrote:
> The LXA board support creates its devices from the device tree and its
> code is only built with CONFIG_OFDEVICE. Selecting it with COMPILE_TEST
> without OFDEVICE results in unmet dependencies for TLV, which itself
> requires the device tree support:
> 
>   warning: unmet direct dependencies detected for TLV
>     Depends on: OFDEVICE
> 
> [...]

Applied, thanks!

[1/1] boards: Kconfig: BOARD_LXA needs OFDEVICE
      https://git.pengutronix.de/cgit/barebox/commit/?id=3694508f2170 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



