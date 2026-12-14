Delivery-date: Mon, 14 Dec 2026 08:10:07 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0CF-001oSR-04
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:10:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CCD2A20179C
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:10:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=H2wJtzaK;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RfgpqNg5;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232206;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=pG7MX8T73g4ER1dOpI4FXeIHmbSmq7tHpC8cjAxgRAU=;
	b=UPvYQu0vrTVO+EptuyhQJZwchkxoS8peoIQKWs+nPmlYfw6GaCbepp20aPlDxUWl0Hlrmh
	MRADcF1XZFkyhIGVnMzHGP4VBzqz+ZyI4VNV9ZsclBqEYXq6rR9UDyMIg8P40Lm/WgLHOZ
	Ugd8yuWMRxX0p/+6tRdkplxl9ubCS4Hnt8KnW9QybEeCnH0q8az2Zo20ILPEq5DEk/qupY
	d9zL/CQcYccbDKcA4hefw08Hic/xhRVBd2yEhMlPTSsuQkszBmulQG+jna/2GSBN4JUbGA
	J77eTmmpGqJWfbXSH1Z9BHcA1CRS+V/2i5SdBVtz/797iLLbHjBEwFjDxXFjog==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=H2wJtzaK;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RfgpqNg5;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232206; a=rsa-sha256;
	cv=pass;
	b=ShG+8Qu9w7PwitoOnogVsMly9au32XI/Hp87lSuEiWNIXtRm7ckpfgwOVHzYRnZNNV96Qf
	61Qzrqk19TvJRfgNY+6ykZzl+9bYe5zhxmBC8dIoeClQywOKhVLPrQY9/Ty326PlxpTAdP
	nhY4P4UsimsT2mc+shUNKN+W6cREBFr+EkT4jQLyQI/4UKuC2hRsvTuXcyyvvHg9dHTXOL
	07ddN3P8MlsXCWcI0yTw9apykKwdn7IPcb4zkEoUbuLpcyaKO8DbEmuXagQYFYlPAUJNI4
	bFpN9Ze5Gdvm3dri+yW/Ga1k6fzm8ronmAJyHkFWO9CxHduc+qYnM1Pvfw33rA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pG7MX8T73g4ER1dOpI4FXeIHmbSmq7tHpC8cjAxgRAU=; b=H2wJtzaKhOMQPT
	/XRD1sYIHvI0EaNu/fSGbSalomqHta4WzOEceaS9waRquBMCRrUNDYPb7bgcU3VUm4ykYnxMMTuxh
	WSmj931eqqA2UnkN6Tyt1KxurTPYPINi9d9WbbDkawJAIK9C6nG/VWgM9x7D6M0cbKUtzDYuCgqiS
	G+U6f6t2nsSBwh9SWnJV1BwApdYfAMn4jknrgUoAAl0VWv/eHQtBPb1aohP6gNi7VELk+qxCUtUt7
	k8cLCPi/p/X/hqeaSOMXFq4PyM5IGuC99EL/3sUfVoBgCk1O4+c6hUKo33hinYtaF0eWcgmSigA+1
	o0S78sE4K4hfJ5MqeKog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0BE-00000006Oi0-0SjA;
	Mon, 14 Dec 2026 07:09:04 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0BB-00000006OhV-1tfB
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:09:02 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D500B2002AF;
	Mon, 14 Dec 2026 08:08:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG7MX8T73g4ER1dOpI4FXeIHmbSmq7tHpC8cjAxgRAU=;
	b=RfgpqNg5VSq2xs15EA+vYYWM3NlVY4Fs11zE7+A3iAs+QSboADxxwdRaIYjVLwXw6vzU2X
	rnDr8dKQlaCc0SFT50xkSS90WW6hbNOJzcvLLgborIPjs1q1UQa1XuVzV6WFduAoFlc56O
	rTbMGkI1Xrc9B5LsottLxTwvAvYC68Ek32tRlVTMcha+MJK88C42Z8tO4aK6eTDStPQyFj
	cS7a7nkw/OSSGpC7JX5Yu8UdgSvURtK2lnIpZ+wVcP56LZ0o2hRwpCZjhlXMmjrdi7QKuF
	kPANX4nAQSHTIpX99OQwlzOWeeHZ6TsEAI0SpMrMJk8xb3wDISwebw8bPB0RNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG7MX8T73g4ER1dOpI4FXeIHmbSmq7tHpC8cjAxgRAU=;
	b=ZEJDYOdA9BSsAfIQl24VGSR0lUfGXFrzSVmxMIlkUjCQ9Yy8G118DsorDorN+YHQYXbcQ3
	3k4ZrnzgHKEPl+Yk7ExIVXeiDki7/Z8WQcONTkGEp7VAn5AvxlSWbUtzOL/POTeB/PmsHP
	9ELuP7KdOxxHIftTQmZDzSQjabTy5IMtMliUsfOv6p0SnxAa7FL+5DfI22rtHRcWyEQOEr
	8OmdCN01xwJSEPJ9rqLjmgcEE+rcwOES2+m7E9K9iF16KvZaG5pfQkpB2gaTk3vQSvFkbJ
	f6rNyt7M7deUF6cWWQddcRDiYHmLqibB3rdtiaGJX8v22YMPR/RsGHQX2Z1b6w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232139; a=rsa-sha256;
	cv=none;
	b=dg42kvdRM4Vi9Xo/1ZXxgyo/RT9ktsOfvMRezFeCGjkfKCKXM61+h4tbHltJduWElQsh8a
	WMN7SullXvT72GsTSp94/FMyRpbigSuMcQfgZP7JxJe1HRVOOYvrCxljtt2Hz6nT/9jp54
	ZOUQfBdIwDfq4o5JmwrbnprJr6Pd1YydzhFBCut8xOfmX36pmX4bpz+m1TDo6Ass/dH4Gs
	rge1cYf9rgMGSDJjUDehBIqIjQgCg8NRW/rhec5gf4IWi6T6rCZPdzYx0cXp+kCVFp+Zwr
	2dwZwgptQNwB/+Unk5tFrsjn6r/3KHEKK9j51EhA+MokUyMsNffkn4DHKHKJwg==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id BF53BFF89B;
	Mon, 14 Dec 2026 08:08:59 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261211153705.2727506-1-a.fatoum@pengutronix.de>
References: <20261211153705.2727506-1-a.fatoum@pengutronix.de>
Subject: Re: [PATCH] scripts: Makefile.lib: define __BAREBOX__ for device
 trees
Message-Id: <179723213977.706753.3976555766258390678.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:08:59 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_230901_646705_FFF29771 
X-CRM114-Status: UNSURE (   8.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Fri, 11 Dec 2026 16:37:03 +0100, Ahmad Fatoum wrote: >
    C code sees __BAREBOX__ from KBUILD_CPPFLAGS, but device trees are > preprocessed
    with -undef and without them. Define it there too for > sym [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: CCD2A20179C
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: pgw19go3spa1ffx78k83tfjqsaqj9wr6


On Fri, 11 Dec 2026 16:37:03 +0100, Ahmad Fatoum wrote:
> C code sees __BAREBOX__ from KBUILD_CPPFLAGS, but device trees are
> preprocessed with -undef and without them. Define it there too for
> symmetry.
> 
> This can be useful if a file is passed to barebox from outside, e.g.
> device tree source or fragment, and it should be checked that it's
> indeed compiled with barebox rules by the barebox build system.
> 
> [...]

Applied, thanks!

[1/1] scripts: Makefile.lib: define __BAREBOX__ for device trees
      https://git.pengutronix.de/cgit/barebox/commit/?id=e76cc73595dc (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



