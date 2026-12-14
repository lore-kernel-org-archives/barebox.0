Delivery-date: Mon, 14 Dec 2026 08:11:09 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0DF-001oTs-20
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:11:09 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 71669200B8F
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:11:09 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Y6pP6o6T;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=BY0OLHhB;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232269;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=A+LvbXh7yBwa2FHMbTWnNyiDGo68jdEftqMqJ05DHyg=;
	b=etTl3f69RAYauQh1zoNRvnyW6mASw4VqwGZHxRL2TP2L1IT3LnvtbfT+5BDOAVqjCQ2odr
	pNCqgcA7EXyPXhAqOqJImSf7zKLSLI8w+0VA3QaL8LhWvAK0+GjqIWbcUKeCIMzFQh2ZiL
	Tf6nToJWqULyJfjwcSPVLP8x4BzKxE5vD759PsewHoiP4/liQLeW+mHfgXPqkgJBEPMGqO
	qazPciitHoAdFFLWKVr+buZASm+ShV/jTTVBfWjUfCS+i3v75DH1+PCEthHrfBxj2AnpPL
	m1xZS9szpA/rUfFCjWIEfuZ3mZQ6ErSM6tJfi6L/96fmzlM8YK2Lyjnrz+OFaQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Y6pP6o6T;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=BY0OLHhB;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232269; a=rsa-sha256;
	cv=pass;
	b=FmITMDi+2utVqiDHkvFnSlcTNvOWCyvsKmttnI1np0Y9w0hauEqsYJf3e/r6N84E2I8YnA
	3d2qoJuGfjzXxvmYpmsWJAsHlFAGGXDmA4CZ3fbYjpsSLVJreQ6DjVr0beJYv0BjCNhjQU
	ML3eEuS9qTn56pTNmQwF/+lwWe3ZxrmUEFFioc+HUOqQLZZ7ngAPmukN+8kqhVJf/NcGut
	Urgw7poHXI5ZRdQkVf3xa1ARWJEHjPA7JB5O/NXcgvo7Fxx0DK//rArt7ORyKXo1MoX3V6
	cp/Yz0EaHdXwf68sKAlfJ4eVEY7yFIM8hRt2NHMZ5n2O/vThs98XRScd+vFyWQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A+LvbXh7yBwa2FHMbTWnNyiDGo68jdEftqMqJ05DHyg=; b=Y6pP6o6TwwnAa3
	4md2Ev4u5BCifsyFPtWYOl4nseFnPGY5eAgIiM+p9RjyEwWGkVDucD4XwsBWGH/d79i8ZOBEh5hpm
	DHSBlMooAKRNSPowaF38eYUr73OdTIlJkk52uW2hItr90FmFwrJmv7RUTVxRi5RgJRPT3zKGfRjCF
	7W+7J3ZL7fL8aW1rkAjyfO1F1EvM2fPxW194TlxcZy2AXfJ6FdOOG5C+eD0rc9mAmUiS8CMifzdjR
	yk4G09cxFFPp/1EvjC6cE4emjlJZneSG5kvcbvx8RtAmmhNWUB/a1mE9jf+Myjk6Ty913KSKpehVV
	1kvsXr36rovKFzPzta+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0CK-00000006Ory-1ra7;
	Mon, 14 Dec 2026 07:10:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0CG-00000006OqH-42Vm
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:10:10 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F1676201923;
	Mon, 14 Dec 2026 08:10:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A+LvbXh7yBwa2FHMbTWnNyiDGo68jdEftqMqJ05DHyg=;
	b=BY0OLHhBOwo8oWAKdL9eeIVy3IYKte91Uyy0XlqJK79fqdWez1Fi/uftQ1JSksDFQZ/ty1
	48Sok6e5rEpD0kHzoN7ouOCuV3V2lJ3AV0E+73k1qR48ECmPFe54V9nZHwiyrV6cGgDPW5
	XIupu0Z7+Tk0hdfksL/BoZm+otL73KpWwztB32VbGQvhWi3/+/7/bLCHFra/+Fb5/COWIt
	8SMLDMCCeXdFEYRvyCjqD01r7xtZhp7jZiHLOQWiHypiLh9h7VFZizHG0VfrCAQ1B81Lub
	9am2KhCPNomKPC4mhBfjf9j1s8agx8C3Bd4S5gjbpLQiQkWH7UTtHjsKGgMsig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A+LvbXh7yBwa2FHMbTWnNyiDGo68jdEftqMqJ05DHyg=;
	b=XpFP9dMXNAdlcekdL9Ij4VnrhUQ/96INa6jSGdxeeqe4jl8cHB3it5sbPTkmMfA+SQdGxf
	unhkjetzv42rYScVP3c1a2EE+WgF3ttPVgaW2aDLjNAPBtMP9Bdy+O081nxejz1PljoCBp
	7a2YoeDqti9E0qqO9I3typTUynmDwlcanNghg3x8nEa/vUJzWuocy4GG8TsKQqCwZYAdpB
	NYAAP0gvLx37M3DpnPDVyDXCUtDg5oZNXDtZ3PPLrRajdlrSfVxvuJ4zngJzEIlYD603W9
	9+K6wgj4R/MjuehIGe0Q5Y3LughTo0suVA/rfnO6pvXqSRR/wmD6+Pj0Jb7EoQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232206; a=rsa-sha256;
	cv=none;
	b=UpYEzd4yh27O62s2qpU3gyO8XCuCtxVapaDYhxuH2lOQ9yUS68P8QYr7RZA6LDk+zQ+Nc1
	6H52YjnIMdtN8n2U7SJV/wOJrS3zv5x2VyOcVouzt/1adu+oQF5hAogne7n0C6P6c7XUK/
	NiHsIsD0yT32xOLoO19SMqBtVkRN1iuqTMYTP9qMQ80Oz5dpgfezr2Vr/RlzmAZWeyJF5D
	FvsybH7nJD4xTXEPMmAzMpMAv+9dJcZlQAHUDE7WmlloEcdKQ1mWHGK295PrJwkONxFbKJ
	BhPP3MLtCPocpYxxN4BQNm4Hrheb8WZt9AwkBGYMY7Mu1vGt7q0yxbR8msPFzg==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id DBA34FF946;
	Mon, 14 Dec 2026 08:10:06 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20261209224135.3100008-1-m.felsch@pengutronix.de>
References: <20261209224135.3100008-1-m.felsch@pengutronix.de>
Subject: Re: [PATCH v2] eeprom: at24: verify that chip is accessible during
 probe
Message-Id: <179723220689.706847.9066641142450520564.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:10:06 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231009_172426_BE12707C 
X-CRM114-Status: UNSURE (   6.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 09 Dec 2026 23:39:50 +0100, Marco Felsch wrote: >
    Perform a basic sanity check to verify that the EEPROM is actually > accessible
    by reading 1-byte. Linux does the same sanity check for all > [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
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
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 71669200B8F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: n1wmwmeqmgf34n1n5agbr9okeq93cem9


On Wed, 09 Dec 2026 23:39:50 +0100, Marco Felsch wrote:
> Perform a basic sanity check to verify that the EEPROM is actually
> accessible by reading 1-byte. Linux does the same sanity check for all
> non-ACPI platforms.
> 
> 

Applied, thanks!

[1/1] eeprom: at24: verify that chip is accessible during probe
      https://git.pengutronix.de/cgit/barebox/commit/?id=98b3e32c4304 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



