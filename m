Delivery-date: Fri, 04 Dec 2026 07:59:12 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNGC-0068fC-1M
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:59:12 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3D9022027D6
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:59:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="VpK2/DhC";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=dTwipNAp;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367552;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=UEauDc0yLWReLU5GeYL+8e9AnNyFhZqdhFunlk73KUY=;
	b=Fm9m6XN7v8+VQAZ/oHQDEMqGHzdT5eMD77i9BmmnCEm4uiXq3Kig6C33Beg13Sa1o5+Da7
	eKPSbvVVVfNQ8Yzw9v48+iIBJ1o9slJiRhPFeFT4rN2ObG5tyjGF5v2UuwhW5lT7WeYRrQ
	xYNcYCQQOiFVHvlostPMI9OS4Ru8y+I9iDGEdD3uLsZ2dU7cCEDqwdTmq+3xg+9cDuxhLQ
	3YCyx5xkdM0MXkkgrXALa9gq+0KfNmV6k7dK6rvQRDXK/B1Cm0LRHJqWBO8+8cZtpi75ls
	jhrLGEQWge+E3qjskge9lAQM8+PJ6ltlCVm7c2F8+8aDCAWVxmyUGXtIWLjJMA==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367552; a=rsa-sha256;
	cv=pass;
	b=cPKyHM4oL1oI1mOkypYyVj/5uGM8Y9vMXsk51CC4tt9GZ1UHIz+JYO6RwERsq1xEs4eFIq
	sJsEdZLsfTyM/sLeLp9NG3sa0uxEiWgrbB/mr6ytB0xdpy0QNa4bIJZX6xvUP/CgneExB2
	pypslk+8s9YIPbWgBy98qTVGAKvgmxmLCFqIrbTqug/x1yZknUdYlvAeEflMr9NZ9yGFtx
	JL4MPFficI/UvGDaYji/FRDAHJIByuU5bOGdvZvaQQliG+JWOvwB8tFnauAFxXGOo4tDMt
	0kMDPlSFrMJTYv6B0an2RTh9F6bWbF3GUXv7slwUkZ5x+72Xx3t3lD1fLjyYrA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="VpK2/DhC";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=dTwipNAp;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UEauDc0yLWReLU5GeYL+8e9AnNyFhZqdhFunlk73KUY=; b=VpK2/DhCbrqUcq
	6pWouTe1NH1mBhSBZnLEASurhGH1eOUmYI+xFp7QwweWSONt/H8LdwzEtmAspZwwLIGdLqwsa5jlL
	ea22mPjLq1+JQS92Ly7Ik3+MsxRHBcD6CMH70WYcoR/HoLYV5g8YzV05E1LNfnKPWYHtNV3der5i8
	KWTgG6Du2gJ6EeM7DMlxoLjv3lHlgtHJH6VibCK2fnnwMONyKhZ1PT4Upi84D3oKlJxIiQnatBNGM
	UAdsY26QppzRpvs098JHcBTz4rWfFaisH922FuriLpOv2Q6lpumHkqeg0ATBBTQwltTIqoeN57goE
	bb1YlgUsZQJ6kO+T98Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNEl-0000000GrTK-0oMv;
	Fri, 04 Dec 2026 06:57:43 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNEg-0000000GrRe-3I9O
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:57:42 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2C0DF20179C;
	Fri, 04 Dec 2026 07:57:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UEauDc0yLWReLU5GeYL+8e9AnNyFhZqdhFunlk73KUY=;
	b=dTwipNApne0C3/aZ7yXyrl4JLgxw51bdn2buc1ki056cr0ZCedpuyX75a4Jk97uXnPXYcl
	8Ql2LMhRIa+vCodlN9kkxmpYroW/poPlabL7ZRD8DrrIQYHB2ULYBoFfdUIzTgJNx9yc49
	MNHwiJA5bcCovXBcGf739JOAknKmqFHs8ENjdHyj2IRs3qZkbB4AzsBg4CD36JHm9ozuUL
	e6nDG4g/BvVDZJlbShkhIdjlONTKIQ/gayliBpH6uB7kS60KMQe8Uv+h24jm5nJYZXUvtB
	I9A+uuJVTyKSUC75cWG/3H6Wr6oGAMltcepOMOkK1Bwc0LbUeWF+Aqy1R+boUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UEauDc0yLWReLU5GeYL+8e9AnNyFhZqdhFunlk73KUY=;
	b=Kck6Y1r5G6dkmbbeH/+sDT63L6pM6cr/s/l/PdTwx2/AJ68fxGMVVsLTw4cAqwriLFEXiu
	jTIhCGPLafZzlBonnYGOYZR3JcACvXMJZ/0a14kppx1KmkCjt7noMPL8ORafwhC1h/C9L9
	hNPO/+HG+YW0S2u8WqYPwxBDec8+Lg8y6SeluqEoj1FPd6xTwQXqSimmWZhcn1+KwyQAVE
	7Wbk5UF9hr1cgKoqqybPCuZ0qsxbg4L7zdIA/66g4azC21ra+Fgvat7jMAH5dGdVWjYRIA
	Kb355GAUQywkCDc2WBNqrBZqEertqa5qDEZl7Px3VK3r3zPS4NFZfqNra3pZ3g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367457; a=rsa-sha256;
	cv=none;
	b=J3OIVsLsKROLd/XgGhs3eWvoBrNNJTlXoobkBO1mn9HcukU5SKxBoeiPrr+ZWdL5etRaQE
	P3a8jxNXogNQIDHG662EuzN4u5M5rlU8v5/JIOkfj0CWqZRPll2Lr7jzmu3fXdg3oDS5a4
	kxq5pfTo3PVKN3uftfVobAEN6pOPrn7KsLXJawXFUjiZ2VCEHTipZOKdaRGhlmpHxWnHjn
	0xjrvumCKLUxaBP31g8aGxfOnGsiz+kw0UbSZeisVSPJGynJ+DsyNJENCGeI9TUe1EGqA4
	Sb96FI5TZ2Girm03elJ/hwjvtMjqIEez55Wz3OjsYzDtRbPdnJKFOMl3zN/nAQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 1CCDBFF86F;
	Fri, 04 Dec 2026 07:57:37 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201115402.984975-1-eagle.alexander923@gmail.com>
References: <20261201115402.984975-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] mci: Kconfig: MCI_ARASAN needs COMMON_CLK
Message-Id: <179636745711.1234027.7149394537081876080.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:57:37 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225741_139350_52F042A9 
X-CRM114-Status: UNSURE (   7.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 14:54:02 +0300, Alexander Shiyan wrote:
    > The Arasan SDHCI driver registers clocks via the common clock framework
    > and embeds struct clk_hw and struct clk_ops in its host data. B [...] 
 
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
X-Rspamd-Queue-Id: 3D9022027D6
X-Rspamd-Server: mx1
X-Stat-Signature: chnb147omb93q5mrgs41kaehiwu8p9bi


On Tue, 01 Dec 2026 14:54:02 +0300, Alexander Shiyan wrote:
> The Arasan SDHCI driver registers clocks via the common clock framework
> and embeds struct clk_hw and struct clk_ops in its host data. Both types
> are only defined with CONFIG_COMMON_CLK, so building the driver without
> it fails to compile:
> 
>   drivers/mci/arasan-sdhci.c:151:20: error: invalid use of undefined type
>   'struct clk_hw'
> 
> [...]

Applied, thanks!

[1/1] mci: Kconfig: MCI_ARASAN needs COMMON_CLK
      https://git.pengutronix.de/cgit/barebox/commit/?id=14056e1e137c (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



