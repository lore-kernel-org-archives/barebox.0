Delivery-date: Fri, 04 Dec 2026 07:58:30 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNFW-0068dY-2x
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:58:30 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 979102027D6
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:58:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=DOaajNtO;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=TmtV9V3S;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367510;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=NmlFJ72NCeD3Ll+Amej0qGIXOULwO9i0zHIzxU/JVlI=;
	b=Z8OdVMqRqZ2hVD0Q94iScJ5jy9l0PwvArsytzeADigxIUTmXFhXH2eoIGh+5BcW2Ylx9Iv
	tJcHI9hUPwjfpOvi3LwQBWNxiNomOLcIZ1PekCyT3fwHz90shIJ4x4jHmkKnG7RFgS6Pwq
	831K9lCvRgDykUGbXlB2z6JfVtBIRTBmDx3BKJOrxcztSWotkEc4oNqZuIIuxyB71/fda9
	y/l5u1SYIQbyN+dK3M1RB9+A8/SI2BY/b5dVoD/u9ST68w4bTufk2TQGKH9abvKn/gjcBm
	bNnLWFc/QS8uLZ//cQhExk3nvTksFGfPSuIDCWAKEPjRoNRzVZ9DSOsBiW44LQ==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367510; a=rsa-sha256;
	cv=pass;
	b=JQ0RbGQFFRYRuBxyPRaP/H9aLuGvWMfLEbask2/rpbTDs+1u/uh/sh8XpQ2KP1EqKSKhS4
	d22mMks9fVqepR3E7l2zqCHYhLN2w3/2k0XvNgoHPkgmbN0QuHYi+ZCfWRZkZ8KYQHJad/
	zmYYkUc41u5zGirF4+efNwQWCJUDhWT7aIfS143PJIxx4Dqm9bTn2F0+LW2yfDyGLEuTGR
	eQR10ITQCVxpfqFCWFPdB0qgPKyjTY72/P5abav9+wUcq7KLuGm77p0bRl/vgMI5VvXboP
	DEsfsrT4MpgqQlpsKfSYrqsWF0SMlneZu3UZB3pST4N7PJ3oV+g0Qjtcy92hyQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=DOaajNtO;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=TmtV9V3S;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NmlFJ72NCeD3Ll+Amej0qGIXOULwO9i0zHIzxU/JVlI=; b=DOaajNtO1YWprD
	yDMNHh7NpRuCmPjki4hmKICvtXuobYPZUcs/blyzmgFOEmvOtDmIqpr6f22AXkogJxZKbpAS8B9lW
	2eWQs3YKGk+lJ3YQlN49PC+OdecWv1IEmTMi3VDTub+OZbzC7Wa168iZYrXUpIiG4urO95zsMtWhl
	S/OE6UuHcVcNNcWpXiNr+PWYrPIi/WsiHKeTLNubfI055PE5z5Y+ipJsLCqVQC29hsDfROaKz3hqT
	C3UaR/wpF9he7ZbXKc5usrRz4z1nDwcp72UWfNhgcBEei8jzNYpkqAgMXyuxA8KCykm+3o6NNuh9E
	wkS3yr7bXaCIsPji/mEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNET-0000000GrLo-42R4;
	Fri, 04 Dec 2026 06:57:25 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNDo-0000000GrIa-2Vtz
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:57:16 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 00942202853;
	Fri, 04 Dec 2026 07:56:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NmlFJ72NCeD3Ll+Amej0qGIXOULwO9i0zHIzxU/JVlI=;
	b=TmtV9V3SsCcvTmSXOceqHfWFdwOKzk4p+t7Ewo3QzOp4Pr2Cwy04VrAw7hM+QEcdMxPd8v
	EJKJRaME2fMFxtTh2C9DT3tupHbqVNr6yzYR8YD1872DABb2X82AfzR9eaIw/CEbdOgY5Q
	4eKHBorIU7XDLJYk2Po0WNxHKbDbVSCloK8McWOuegnLrL/UsGmQGo2RrCgWKIaBk/JvAG
	JUW4sA/QIKQYxmesqXgdEYUE9uKd6G88De05wHKsca7HH6OmIXUb6Yj4dmkXd9yp+26MV5
	z93taQ6bhJwrQHsEP8s23xSMht9eRv97ZHbbz4AXZ97SRFHZmc3k+MG/ywy2JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NmlFJ72NCeD3Ll+Amej0qGIXOULwO9i0zHIzxU/JVlI=;
	b=X7VjR2XQ5j0GkpJbAOOH1iecqlRUm295J3j6xLEmrDvnKT1rA3+4ugSIa05zlaaskhM82j
	h7YwsLCM6p7wMJnEQbIaPEfAq+POo7EbHiZMCwd+nS1VTXbzKDTat9emcrGz17vsL5UM1d
	F2+znjLsGfbXmbohzBJuiHRZju6ByevK+vIxeznRBc9S7+Jy9nw+HjmgiX3uVf8GGT8nWD
	4lvc2cySfGNmfy4YWJymeM4Pe30Ncer2kFNlvBCztXkJi/vTJGUWVjxKLo2R+bGGkxy5ir
	oWsUL4BphaXcrZ0gJOPbpeKTTh0k/uGqm463qJCBXBeVnjT19kEtJto+p24XrQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367403; a=rsa-sha256;
	cv=none;
	b=CtX5SCnrfckDQ87/v4j7LwI4QW8CA0y8ydAkxTuDIbBwttiDUUEA6xxkhvD7nc5p/F9E+8
	XPj4+k+ZccyOqVOB2HNOhYb9J3jbdgwJiBj3yryNifiEeGoUQu2r8OUZRhJdiRJTauPTuA
	Au+p9xFDWhz5gzzPXFlhe3qaXTg5luI3zaOHk2kvAWc+5NTW/h7FLjLnggBRI+8N9NmkC8
	KfVcTta6gXT0HfvLCNZA7DOCEHr57aGapsOoLsIqM78IMsFZa1a2lpKIA6GEgal+0yV4JK
	09JKhSRPl7D6qLBRCp5Ae4GRQSUiJUefs1G/XQHXiMJbasojas1QlzVctXvAoQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id E4DA4FF86F;
	Fri, 04 Dec 2026 07:56:42 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201114154.983992-1-eagle.alexander923@gmail.com>
References: <20261201114154.983992-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] usb: host: ohci: restrict the driver to 32-bit builds
Message-Id: <179636740293.1233847.13636792348272973462.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:56:42 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225705_723937_3770CA5F 
X-CRM114-Status: UNSURE (   6.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 14:41:54 +0300, Alexander Shiyan wrote:
    > The OHCI driver stores physical addresses in the host controller's 32-bit
    > ED/TD link fields and converts them back with casts like > > [...] 
 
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
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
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
X-Rspamd-Queue-Id: 979102027D6
X-Rspamd-Server: mx1
X-Stat-Signature: x3mq6o5u51sjyj5jtmjcbny18i8dymdc


On Tue, 01 Dec 2026 14:41:54 +0300, Alexander Shiyan wrote:
> The OHCI driver stores physical addresses in the host controller's 32-bit
> ED/TD link fields and converts them back with casts like
> 
> 	((struct ed *)m32_swap((unsigned long)ed_p))->hwNextED
> 
> Adding a 64BIT (i.e. x86_64) randconfig makes USB_OHCI selectable and the
> build then fails with 18 int-to-pointer-cast / pointer-to-int-cast errors:
> 
> [...]

Applied, thanks!

[1/1] usb: host: ohci: restrict the driver to 32-bit builds
      https://git.pengutronix.de/cgit/barebox/commit/?id=d9e1c375b124 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



