Delivery-date: Wed, 02 Dec 2026 10:41:35 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYgqF-005VQr-2k
	for lore@lore.pengutronix.de;
	Wed, 02 Dec 2026 10:41:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 531DE202228
	for <lore@pengutronix.de>; Wed, 02 Dec 2026 10:41:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=lohrN3pa;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ILlwbcvq;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796204494;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yq8hxccMLJwHPWVI2EK6SFAHh4kNQnZJdTAH/Lc+VD4=;
	b=TsN4pNKuZRCNHueOYLjkflBt6LbS/6RLMoBEr1Wp/R/N8jbHlwx6PVuAWo9UsUBWB4Vo5s
	B0Brw27rgsxM0DJ+lN7zmOJmbmwXTW4wo+kCVxkX9E1XhgsFIb809UsxDp04FZ9caNZlmE
	38IhltAMEzGJMFULjDW04g+vMBiwQ4gye33vEJCLaljSDBD6C1jMtxW1hfP9a5ctqEf3fz
	W1djpQ+PqWxPAUcmN8EO/XGQw8fOJtlVCCQ5sGSHWNdQIuI0iHU6w+Szdt/dhU5PfqSD+l
	aB0z3iuRP0knXmiluNR5xfvmgDn41zE9iwngJkt/D42cEML0RzsMf3RB3sOvPQ==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796204494; a=rsa-sha256;
	cv=pass;
	b=ASOBNUmIpQ7WNaTOBbSxxbmuBt2QTgJBw8pa9I0yfz8VVcrSFJAmmvywBCWnCDgZpF4YR5
	KxIzfvZpUZLLxCoj9k2XrV0C0edMm9Ff8bVgTTo3iZto6bMeZq9yWS5TN+0KCheBy3Agsp
	UkBUQSyXa7frIEoxEVFTItyT88yhF0LZn/ArOjCZO54flhJC/7PLytJCaI1b8S4/1g7VZA
	Ca6m/lB5qEsvw0rrdnBOm11rK/zYBgJTNJvCQ1n9o2k9bq8nmzlpNPjHUtNVXme9Nn6ZYK
	eb/GKAjeWCJpUedQw/2YvoMZxeYNsmODGFewCBkzdkueqGXP82CUAcuMKDKgQQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=lohrN3pa;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ILlwbcvq;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yq8hxccMLJwHPWVI2EK6SFAHh4kNQnZJdTAH/Lc+VD4=; b=lohrN3pat3pqsA
	dGQJImKohaokSnsuEzUjuR1ppeXNvICk54Fwt4S/JL+BeuQteElG0Q/Rj2JoFlOK0+lSYaukHzmOY
	KBeXDrzd/ZlH5bSrptRbpVQf2/CD8aaFI9dVN60OFl00f5f8zmmjEZSDna0kIvG+Wh/g+yrj0LJam
	ksXzZGAxo0n4Xcn2ikEl0f73swoPlhr3FhmJ45fkZa0JCKWHDSK6cswGTYny9bV4hRpm+WKIN6QIK
	PmgrIMLanERK7I5zYLQJgxr1SvsBAK3wDQIKGSGsxoozGaILLtT5YAcG6kn8+WrVK3jDu4nq7kxWS
	+inpdRe2FOO1+Pcl0Hhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgp0-0000000AtId-1LmS;
	Wed, 02 Dec 2026 09:40:18 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgov-0000000AtGC-1i3J
	for barebox@lists.infradead.org;
	Wed, 02 Dec 2026 09:40:16 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 54121201941;
	Wed, 02 Dec 2026 10:40:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796204408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yq8hxccMLJwHPWVI2EK6SFAHh4kNQnZJdTAH/Lc+VD4=;
	b=ILlwbcvqflTC20aFO1gGmq9/0ACz4u5nr4OEXgKvfEMLNfVqfZhlwAHtHMOPsIclm24q1x
	etRoUjFrUvxljnPCNojOLAy//hZoq7LxNm5rlPk4mcyGWdHwRx+DvR7zq0k643S19vci7C
	NyjhyHkbyRgOINqpwi9tI9XUQE3OUaKnVGW7kFGdXgpW6qudUaUpF0U0osf1jkmESpqfNT
	IEdGh+PiNuigdYkGareaJWkB9X5dkqNATq41kvy+4idOlaIk//xd1LHaYOMNLKJhYq6QLr
	WFTYXEObM15ayEfRfiVIwuWjvlazy4e6/am+AhA+9vTNMRzZVUUkkBKJ5ObIHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796204408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yq8hxccMLJwHPWVI2EK6SFAHh4kNQnZJdTAH/Lc+VD4=;
	b=URwEaHt5mspGlzSbylRBIRlk7fAXN59aLJTTrshtiNLftdH9fYMpnTI8JZahOytbMaGJw3
	A4GT5pWUtODlxV6WPMJKQRp/H+yw6+h/su3uduXDZkc7MioIcUzTgq3GfecYcSNKLpcvBw
	nN8o3buDZSr63KF7xVJyPhqzJkVBk7b9sY1FmdArCiXmFnZMtHQvfmI0PIrLGvsMHvcTl+
	X/8D0n3oXfNRXjRV5OQ8FmEAU95qAfkKebzu1oyp48MeoFUaXstEdKggjRqO7OVmqnMZ98
	4lguWr0m7byCKzreIRr43y9Hz8jNBNbbt9aTXedekBZOO/5XISqWVuJE9PmX1w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796204408; a=rsa-sha256;
	cv=none;
	b=ZweepU0gebyeasPVCvyOuffyIaV9pz+ZVfMHSrSUtZDpK2HVXHyJLHUFReX8L9lPzreQ7h
	LJQr39UcgHA8ZtBPxl1mI2k/ZHPmBKW0waSCZZZhA66skNpuVzm0UXM1KMZLYNZBH4SjPj
	JAjneF/zlAomuTKojobijamr3MH5sdUp/BQiu41egNdEgfpIbDOULMeorTv1WtWkw/SblV
	Q5Y7zU03Uo4WaJL9fzKMJjlfDicPRskuvRTGCCYTOZXCb6bDGyT1DRG3dHSi0ssgqanqxH
	/5dvGHybr9cCVMPEVyzbbV7N909d3czrfz3lpzTmSSJsrFQieCwhMsnhlHQscA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
Message-ID: <7defa69e-199a-4df7-abb0-fefb44e3e8ae@pengutronix.de>
Date: Wed, 2 Dec 2026 10:40:07 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] .gitignore: add generated rust-project.json
To: andrei.lalaev@anton-paar.com, Sascha Hauer <s.hauer@pengutronix.de>,
 "open list:BAREBOX" <barebox@lists.infradead.org>
References: <20261202-ignore-rust-analyzer-json-v1-1-cd2e574ca90c@anton-paar.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261202-ignore-rust-analyzer-json-v1-1-cd2e574ca90c@anton-paar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_014013_982993_A3521EBB 
X-CRM114-Status: GOOD (  15.68  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 12/2/26 10:23 AM, Andrei Lalaev via B4 Relay wrote: >
   From: Andrei Lalaev <andrei.lalaev@anton-paar.com> > > The file is generated
    by `scripts/generate_rust_analyzer.py` and should > be ignored lik [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 531DE202228
X-Rspamd-Server: mx1
X-Stat-Signature: 55e71yaqt9qonfd9pu31tzote13mfk8r



On 12/2/26 10:23 AM, Andrei Lalaev via B4 Relay wrote:
> From: Andrei Lalaev <andrei.lalaev@anton-paar.com>
> 
> The file is generated by `scripts/generate_rust_analyzer.py` and should
> be ignored like `compile_commands.json`.
> 
> Signed-off-by: Andrei Lalaev <andrei.lalaev@anton-paar.com>

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

> ---
>  .gitignore | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/.gitignore b/.gitignore
> index 0ea132826b..14a1176542 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -113,6 +113,7 @@ GTAGS
>  /allrandom.config
>  /allyes.config
>  /compile_commands.json
> +/rust-project.json
>  
>  # coverage data
>  default.profdata
> 
> ---
> base-commit: f271286c98c20dd25504f9c3cdf85b56399fddb0
> change-id: 20261202-ignore-rust-analyzer-json-9d9e00c12098
> 
> Best regards,
> --  
> Andrei Lalaev
> 
> 
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



