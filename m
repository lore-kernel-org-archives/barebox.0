Delivery-date: Fri, 04 Dec 2026 07:59:08 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNG8-0068ep-18
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:59:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2E8762023F4
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:59:08 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NDdcBWHZ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=FbZ7lM2+;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367548;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=g164Vpj10aOKcBQIDAqzDHUGf8Y2WG/ApZLGTZKFBM4=;
	b=RWu7+enmJTIhB4lXGxqK4obVRxHmyYvsapVYTHRdye4e6IfhkBk1OxEBOyBmdA/jwlizsH
	2dagGaNyuHNughQSQpI3pDaTwdNGLEj3PmjepzvPG2Dv1Vt49D7PKADcsQjnAMUp9j/beE
	4Hi20Vyv5/qBPwxRnsokN1FmVSV6gQ8elK7v7JzjGvFGI201ByyD8T2rR/qeJK5ldizS97
	kYRlIkS2sZ9Ws1repy38UKpcSmCbHvNLrsw9c2F2n9Ts020IOjcy6vADbL/4+QKF6/00hv
	5e0d9gEe90Dg0dEJ6wY1e2uD3Y5B8++wcTaqeOPHum/yL5J8mBwX2pz5FlR3QA==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367548; a=rsa-sha256;
	cv=pass;
	b=ef4v1fkDGQoIHDCGvgv4IJPwqffw5LsjgigcarvsLGWRbyq+Yd5Cop4qxkHixla2fcCjLL
	VV0hYsUfMgpk2LVDNyl8TpCnHP6O01nZehK6RjcYgqktmY+6iRYunYZhW8ohsdcTkQ2Ywd
	+DmVkoKqXmHoh8YZS4WHt9rxXsionqsjWjentfZ2w1oKGos16QT7pjo6/Y/h1r3pEo54o8
	+aLcQt59xoAjAWYh4qM2xn9V4PZVCagaMODK8IiqoyKtCQFAq3XRYEOi8RX7Ds7mOvR+FM
	+f/OG8B13HSgNn2kTdo83lEqm1cS/mwnoF6/x7rY+KeysDz8hyTqoKHs4F9PmQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NDdcBWHZ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=FbZ7lM2+;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g164Vpj10aOKcBQIDAqzDHUGf8Y2WG/ApZLGTZKFBM4=; b=NDdcBWHZyvPMbD
	6dB1vU/7+hT0oUoczbszCoDOXkDetyR9rokL38HgRrXxIwNJdTJII2Wfg4kaWcA9rUgavy6pruiDQ
	IVwTtlfao8IYAv3Nbm2oMvGukNUN/hjOXSD8+yCqwUl7jFrkZ6DB9fSPMhWmEZmlp/5oN+f1YRKx9
	Ltbpr6R9Eq02swIc2cMRESDpcDi30Px8yd32oMDNN2LLr9FpSs700iEmkSrVcwZmwAYIpuVfXxxLn
	YMR9jUJ4xZ619gUqM0CkYLhD0Nsq+dGh+CUQLrd9p1k54FuX1lneluNsGhiT+ZaO4075zch4F6dbY
	VoMN+CeJja836+L97eEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNEW-0000000GrOY-0BAG;
	Fri, 04 Dec 2026 06:57:28 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNET-0000000GrLw-3zNO
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:57:27 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2C9CF20179C;
	Fri, 04 Dec 2026 07:57:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g164Vpj10aOKcBQIDAqzDHUGf8Y2WG/ApZLGTZKFBM4=;
	b=FbZ7lM2+JwmrsdnXoZA5dZhIkh9B0Qylx6qoT4GCzG/3ZCOBZpGh7hZvA2qXePR6QUOPa4
	kjYbRoob/Rrgkz/jw28C8F+HJ+wmfpn0XVqpRb2cA8xfwXp7i+9v2mA0rH6ba+a16BMrd9
	J/3TtSjdqvjoJ5CY/oMIjw4X210ZCG9A4sf/cLJQnrk+iUXmaeBWlFtazksE61Y0/lmNly
	/hY59TrL5kgn7VmWTX+GxGYokAxA2bjg2dBgqNtgmAe4yEovAqleV+MtTpG95tfMMHorZW
	w/bmO3iUQ8QIXbwk43WCuA0eTPIu2sz4mB3Q1QgxZpOeVvK9c31mvvQdXyn81w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g164Vpj10aOKcBQIDAqzDHUGf8Y2WG/ApZLGTZKFBM4=;
	b=cqiN30+nEzZwRmXS4BNNmM9BKRq+uaG+E612Xix3aG7Pb6N7gNU0aXCcaR7xHVVAREOZEt
	NCV4F88WUFCEq2cxvGVemgcFijFjyB982vM5v+3UaIDw1VaswPizQtCvD2KsKq2WsCfRyS
	0jlGq4NWWELaEKZo1yKFVyb6Fdqaiv9HXpJHcWxQ1aud6MoymmkTBfGDswP92M+Y0BJvKe
	+TvyKrpXj1yUsdn6SwC6IGr74vD6s9pWieE9NSwz7s9tGr3EN6dukn4Uqq02nbEkHYFafH
	bUI4AKv7t1S/nvMcBhqCmZsfpTIuk0FRuAffbSKOuf5KWuydaCvxcnokJWSleQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367444; a=rsa-sha256;
	cv=none;
	b=KdP7sKezj6HylE4yi6giAZzB+FWoeo0FA987fgZj/gMMnxSXqD59gyNLeUk8y+RuIXFpBY
	ox0J3BeY/uWfcrqOEBrA957ewB2nV8K4mzDn7L/GbjKn/L+IFFilUXJmrWkrzrdCrZk3Bw
	OzxtM4/tnqi6AbIZrIEMEO1BXVktz0bOPigF27t5kVW37Jyh4IoAZ70Nu9G9fSOBsksbyg
	hM6nzMqbSsubIJGtYkuPZj1AsxkakWdCkMNoEnkNf4qcjVmVFFEoumdkkSwad7BSySKpsR
	GXVngHGGBieRJNVRIdvInLAexJS87zxoK+AWbHcNIjqZ/30jq3EhMT4Q5P6iaQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 1D91AFF86F;
	Fri, 04 Dec 2026 07:57:24 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201115022.984672-1-eagle.alexander923@gmail.com>
References: <20261201115022.984672-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH v2] x86: efi: define _end in the linker scripts
Message-Id: <179636744411.1233938.699552789336631498.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:57:24 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225726_173559_07AFCF61 
X-CRM114-Status: UNSURE (   7.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 14:50:22 +0300, Alexander Shiyan wrote:
    > common/kallsyms.c falls back to _end as the upper bound when the size of
    > the last symbol is unknown: > > if (!symbol_end) > symbol_end [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 2E8762023F4
X-Rspamd-Server: mx1
X-Stat-Signature: uqef99rh65o737xn87c6jbotymphzf6k


On Tue, 01 Dec 2026 14:50:22 +0300, Alexander Shiyan wrote:
> common/kallsyms.c falls back to _end as the upper bound when the size of
> the last symbol is unknown:
> 
> 	if (!symbol_end)
> 		symbol_end = (unsigned long)_end;
> 
> Every other architecture defines _end in its linker script, but the x86
> EFI scripts don't, so any x86_64 configuration with CONFIG_KALLSYMS
> enabled fails to link:
> 
> [...]

Applied, thanks!

[1/1] x86: efi: define _end in the linker scripts
      https://git.pengutronix.de/cgit/barebox/commit/?id=c1c9515f224a (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



