Delivery-date: Fri, 04 Dec 2026 07:59:56 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNGu-0068gf-1J
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:59:56 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 396582020B1
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:59:56 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qixrJJFh;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M44on5+a;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367596;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=k+np7MTVjPqmlwB6LA2SOeAE2sHdcnqZ47fc0Se26kI=;
	b=eA19HUxTjGn1+f/sBsxwJoYC5Ev07DLWK9UFGRyQkLp8Od5+H/TSBly564yotC0rDphNy1
	mVc8koZf/lawKRRLqgfZmVZWa9ZJU8nAjnFtaS17+ldJxc/DWCYH57LuSmY4LIYUUUanhJ
	LXRmuEte1bXc1kd/+P664HYIYXHT7tC05eXXBebuilAWtcmiQ9qO70GITqEavLVlANSeyb
	9nwb+9k2A3CO2hQgb6uxyZ4AKLeYhEDkgBC5/z46EMg4niHNBen5sR4CoE+Pa4fx6aD/H9
	oCk8b5hpI5VrIYmzKWmW16z7leF71nx2EQhrZvALu8luLkg3bT2+K9wMdlP7BQ==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367596; a=rsa-sha256;
	cv=pass;
	b=GPwFqZXEKDfUcpbnTB2h21ajHnWpgdh0I7IcXVnYtR4IQNdjVSwpF9KsrSis/N62eZ5A+m
	bjorIrdnVaol6rAkOnnHLacfjiY/lNuG6e+ZFTy/tbw2B6F32lOfQrYR+XSQnRG/FY2lCu
	IE9m/Z+dYAugTsTgyjKGnGojfq8iqCYWomOWIiRJlJZVv7weYodlEpBn9KsZY2d/VcHxl1
	W0UR8BKQqtiGylyf3sF6PjduLHseWSFQXlf7UhgKZkP/+GFLuj/3Ryyjk/r+AnX9T4Y7oT
	ZyIwEvqgDhahbtIhiOGwYYb9KL65PvAksy1gd672VlT45L8+DT1D5fs+RCSRfA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qixrJJFh;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M44on5+a;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k+np7MTVjPqmlwB6LA2SOeAE2sHdcnqZ47fc0Se26kI=; b=qixrJJFh15PNB8
	szAnJkBhTKfE5RYdqQBIu5UTklyIPUWtVwEVwn7poV07X6jHGVCbMiBxfw4ZOCrOPfVYhkyY5I6Wu
	z3YVuC0RrXNy2EgUTafQRcYRL1KWNgxl0rpz7a0g7Gjnqz3+21qanQSEHPZBUW4y1zd5qPn+FvdVd
	CXVE5issfp0Nt/B4f4z6YsaLpWYP3Ulpe6+kULd+D8PzcT6L5wqBCLFCnxpdLHeVS9dYUtC/MePsm
	wXRCI5/8sLsV+FXuR8ciZgR9i3WlA8K7BktxDAhoWTqb3csBogB8y1wmXHm0rI+ydrypUE3u/dH7h
	MKZnSFte1ic4nr5goI2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNFm-0000000GrcL-0DSx;
	Fri, 04 Dec 2026 06:58:46 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNFK-0000000GrZB-2dXW
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:58:45 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D8C4220128A;
	Fri, 04 Dec 2026 07:58:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k+np7MTVjPqmlwB6LA2SOeAE2sHdcnqZ47fc0Se26kI=;
	b=M44on5+a0eKq4Fsmp+jtBFHP5xkqVNL7SRxQ7BwYrxwpXoKTUpmklCzoxWuthFN28kY2q/
	joO13qjbSg5lEptXoS6QtT5CJ89g4SI8U4mMriSdEESytBBgeDvIgWI4xH16eCitZRGc67
	BXn3wcD/8+QcOK+NanzzH9HRjbQJlwLNxNWbI3C/+WQUVUDr9jhjrUvICvqjhDQSPo9U/2
	7GuOW6SHXe9Uq9fk1GhN8vJQYiO/dZKYaboU1F73Ng5hFUOS6Fmec2j3pMnpKLff4vsB+V
	u+ooW9q7ujzABLoL5IFCcjl0tiYgwK03QjTkPLi55OUh8hECOlkbsIYRoeGigw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k+np7MTVjPqmlwB6LA2SOeAE2sHdcnqZ47fc0Se26kI=;
	b=BSrUnQRO0+N4oLS8P7RkPBx81galalhZxRLj7smOPWSLa5MFH/ayNLVFWL9Ikyce4RWqNh
	F+5LhInz0JYEmHPBA3Ydb1swxBDGvhPZBNmSaxU2KDAnbBPnytEgeo2y3TESyXiZ4CKigD
	8joGFIyxzCRS78JpUrtF06SVpH02oUkv/Yrf2xAHUVPQd8RPdZ72V/tIuXhfvtEGzNgGo0
	YJYNe2wzrJ9U36TAEgTOGmcAvQ4W69jlCsZ1VfYYgJqK1/IlKfNYhCu0xhWOE2WVXod6nI
	92HqXv3zqytyXLDs1YbakYO9D89FOc/tIK/Yx1VyzPi4fA/G2Oc4acgpO6o3KA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367496; a=rsa-sha256;
	cv=none;
	b=NSrA6jmFpMNTBp4v5uyvXHnhGLAZogRk4k308HHKpAcrscudYnMx3HZWCqoc+gXd4mcdLu
	Hw70pWJrFhBxrJd0xDoosmuIPIAl07rOeI56vwxy/56ip2fnpKrFWrQnRVKyUQlW/4AOK3
	XAanikW+9Vep1nXb7Nyj1AeFj2178oHCJXEX9u4kuvZ2oHy9ctPg1cqBj8VwAskV1TszCR
	NIwW+OohrtLY9fCgumJ29dEdJTBwuGRyJ0lhaOJDwISViuEzi4gPsVrvQkotuRcvSgYs9p
	c6esHOZaa4qVmQ5k4rx/TDjJN4+PN9Pc/cKi3yKdrFq6RYuTzmaEWTrzKqNiQg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id C974CFF86F;
	Fri, 04 Dec 2026 07:58:16 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: "open list:BAREBOX" <barebox@lists.infradead.org>, 
 Andrei Lalaev via B4 Relay <devnull+andrei.lalaev.anton-paar.com@kernel.org>
Cc: Andrei Lalaev <andrei.lalaev@anton-paar.com>
In-Reply-To: <20261202-ignore-rust-analyzer-json-v1-1-cd2e574ca90c@anton-paar.com>
References: <20261202-ignore-rust-analyzer-json-v1-1-cd2e574ca90c@anton-paar.com>
Subject: Re: [PATCH] .gitignore: add generated rust-project.json
Message-Id: <179636749681.1235867.8474357260900723977.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:58:16 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225822_776948_ABF416F2 
X-CRM114-Status: UNSURE (   5.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 02 Dec 2026 10:23:09 +0100, Andrei Lalaev via B4
   Relay wrote: > The file is generated by `scripts/generate_rust_analyzer.py`
    and should > be ignored like `compile_commands.json`. > > Applied, thanks!
    
 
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
X-Spamd-Result: default: False [-64.60 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.97%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DMARC_NA(0.00)[pengutronix.de];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[andrei.lalaev.anton-paar.com];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 396582020B1
X-Rspamd-Server: mx1
X-Stat-Signature: ajgsu8qk4neqft4xwhnuneynhkay8r65


On Wed, 02 Dec 2026 10:23:09 +0100, Andrei Lalaev via B4 Relay wrote:
> The file is generated by `scripts/generate_rust_analyzer.py` and should
> be ignored like `compile_commands.json`.
> 
> 

Applied, thanks!

[1/1] .gitignore: add generated rust-project.json
      https://git.pengutronix.de/cgit/barebox/commit/?id=26ed39389b06 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



