Delivery-date: Mon, 14 Dec 2026 08:17:44 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0Jc-001ocK-2n
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:17:44 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 55A0E200A6A
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:17:44 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yODR90bU;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Dr430uuP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232664;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=/Igilf/i0XU+GKqUHWWvsyJ70x5sE3p2nE9S1qTnX44=;
	b=NQMGrD7EUAhJ8nyjcIbXTAhFtn7vEg5z4/yq6GPO6RpXD78g469fgt1HNFHA8Ml34pOdS5
	r/RpQvxZA+DJEjLOEeqvT/94SMwxG1XPIO9IXet/rU0Dw8Rkv5MmZWxtib39w9S7hSMWLf
	Sk059tvfZFKiux3WahXFCMZ9uLxhcD8eVOZBISoQynzvqJboYWp1AZ3lE8PrlMC0fAgvBC
	voTWRg/5lkjoGsviqWIVEHEL1IrLALxahSYTQ+wCnXouhfFULwCMRwSBRuhWC+sBLxubxn
	TjG1FV/FnFopoes+t7ogv51iy4ZstgnbcwizArGLTa5jKOcbOUl9dccIDD13Zw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yODR90bU;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Dr430uuP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232664; a=rsa-sha256;
	cv=pass;
	b=OSnvk8e6ltmV8h9Yv+j6WnlsSQQyqfki5dL3gM/slTkjxr3ENA1kw29EM6OcXk+6BDHE5V
	H+/+5SovyvV9bVXUuIDPgS1uZX6VlDSZqefJRRLw3oLuG6P2u1s1FDtfUPzZ5hlK4gi3lJ
	Ka8O1c+xR1E62ndEoxIQ4DB5QXIgraQKFhJn2dq4dRgx4seRdaWKeGE0BkorJ735PiLokG
	DWUiwv4WWiKfAcPj+0+WBl30NJIKhAWY4xRunTLMztxMyFLyQzqt2Eg8RmWUu2wGxv38p/
	ODwwoDi4TnNPDtKgQK9K4b2PPVwp96ARwQBaMnL52ia1V8KAO2Q3M27quAqRBw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Igilf/i0XU+GKqUHWWvsyJ70x5sE3p2nE9S1qTnX44=; b=yODR90bUcXbbgs
	5Om7bVBpl44ptcUDeW/pAJQp9b0ghmVpgmgaPMnMfHnywqS1Yj8cN/ao5TKd1xsLGDpdpfakqXR8i
	A2BSuDH9p/bot4EOg6QfSxJP0bzMY7mRaxfWDMoe1D1p1FDXDiUYL+V/eYQL8M9ZNcHMsIsOy4k2Z
	UtA8Md9egplNqcBZMoPbdzZMmpO3XvpCIQrOwZnSL0qYnj9GWYpiSF0IvxCCVNL2gCgKhzlh6ycj+
	do06qE4WQ3gCfDh8SGUqDQNaFtV3Ir/iiXumSd/g6HZvtI9sPCfHYd9HUf4gYJQEZsRZFaReVNzFF
	v4SRaB1Y5IOD+rpPyW5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Ie-00000006PO3-3Wj8;
	Mon, 14 Dec 2026 07:16:44 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Ib-00000006PNf-2TcA
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:16:43 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 990C020013F;
	Mon, 14 Dec 2026 08:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Igilf/i0XU+GKqUHWWvsyJ70x5sE3p2nE9S1qTnX44=;
	b=Dr430uuPZk0yR6JsgTBHHbtAlojj0GUXqo+x0Vt7N04Z8XbaXkvOlzz+7haTbHw+hu6+gF
	tY++Wck9mzr3e6coulTR37jgCSYmahsty8rR/8EhFeouhZ8zbUPlUOwYbb+d8V6SQWBl+s
	Cy9MOYyu+01ddMnTvlL4Ca3E+2IKXhTp7ZeVWnz18MJbERFtKgnedAqELPyXKZx0Ho3NKs
	hyQCFlPdZwRVx+2V/iSdReMYNylDBklh+uk5N5P2kYoDjhE05Jo5HCqiUFw/G9fa2n+7YN
	J211k0e/gqljbgr41/qHRli2kyBEErV7VpNAQbc/wa3kgfCogjba7NT8a9otzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Igilf/i0XU+GKqUHWWvsyJ70x5sE3p2nE9S1qTnX44=;
	b=gMo9KWjs7wh7Jze0eWv/XpNYcusbSMN3fyDKsyAZvwDKnutdlOzwRH0qSHKTKggoaSuuDO
	vbSIMvO2blrBaUFrIXyUFDfrOVsITGRceBoAwb1yVo7fLwTMcWxywWwdRZlTs5mvAMIacI
	nanxdFeQqhgexjbiRe4+iTrS/ZiVZ9fYzSP1lKLfrFR9GQAWLvcEpajJFZNiTaZGdT/tjB
	NN6alk+1S+AfcvveQUInD+DYo2cbJv5B+p8E1aBZe+v40s2cmsjOtr4j7YQluMYxXA+voe
	kkioG+IhHb2ktgBLv++Bzg8Ej3jOLtlchtL92CwqlK8kh1GfQgvaE/NTvNtReA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232599; a=rsa-sha256;
	cv=none;
	b=ZVAgdfUTmq6yuBBamrxceOkU3oeGor2zLizAnSDNTNfGWSsV2oq0wKjdbwrgxAxjJhDOX+
	l52tIL0tQJn/MUCWU1HM+yzajkkezqcb5bFHZJ5tZ0uT57KPAEFHn1OSKe5CHwP7MNVWn+
	pkfykKPOlgFTElC4zUQvweXqlOM7couhV7tPWooBU0nChSWxoMrZW1Hx/BETC4vGaGGQDC
	QeU3Hd+SP7cJ5kxyP9W2W9Ise4SaguZpVWKCtXl/rG3JB6SEfIwIMMgnlZ9fC0eN+tEhpj
	AE3k83n1cCUuxv+Z2+3ieXOWC5NEYmSq0mnEONCiBP99YtOyf8UddPpGV+ejsw==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 8739EFF89B;
	Mon, 14 Dec 2026 08:16:39 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 00/10] ARM: fold CLPS711X into a multi-arch build
Message-Id: <179723259953.707319.14107882993701796340.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:16:39 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231641_786609_9F40EEC1 
X-CRM114-Status: UNSURE (   8.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Thu, 10 Dec 2026 20:11:47 +0300, Alexander Shiyan wrote:
    > CLPS711X is currently confined to its own defconfig and its own choice
   > entry in arch/arm/Kconfig, so the Cirrus Logic boards cannot be [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 55A0E200A6A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[4];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: jusdqasr3eebymyamckgmrf7sxxyd6ey


On Thu, 10 Dec 2026 20:11:47 +0300, Alexander Shiyan wrote:
> CLPS711X is currently confined to its own defconfig and its own choice
> entry in arch/arm/Kconfig, so the Cirrus Logic boards cannot be part of a
> multi-arch build even though they only need CPU_32v4T. The Synertronixx
> scb9328 board sits in the opposite corner: it is an ARMv4T board, but it
> is built by multi_v5_v6_defconfig, which is where it ended up when
> imx_defconfig was folded into that config.
> 
> [...]

Applied, thanks!

[01/10] ARM: clps711x: register the bus driver with core_platform_driver()
        https://git.pengutronix.de/cgit/barebox/commit/?id=c334c7b02def (link may not be stable)
[02/10] ARM: clps711x: map the CLEP7212 NOR flash with virtual-reg
        https://git.pengutronix.de/cgit/barebox/commit/?id=8745c7d3a91b (link may not be stable)
[03/10] ARM: Kconfig: allow CLPS711X together with ARCH_MULTIARCH
        https://git.pengutronix.de/cgit/barebox/commit/?id=848ec63bbb93 (link may not be stable)
[04/10] ARM: configs: turn clps711x_defconfig into multi_v4_defconfig
        https://git.pengutronix.de/cgit/barebox/commit/?id=5719f3fcf15a (link may not be stable)
[05/10] ARM: configs: drop the scb9328 board from multi_v5_v6_defconfig
        https://git.pengutronix.de/cgit/barebox/commit/?id=0ebd7bbd9a4b (link may not be stable)
[06/10] Documentation: remove the edb9xxx board pages
        https://git.pengutronix.de/cgit/barebox/commit/?id=cd38bb252428 (link may not be stable)
[07/10] ARM: clep7212: drop the mtdparts-nor init script
        https://git.pengutronix.de/cgit/barebox/commit/?id=2dc1047b8833 (link may not be stable)
[08/10] ARM: clep7212: drop the board specific timeout and debug bootarg
        https://git.pengutronix.de/cgit/barebox/commit/?id=3cb8dceff28d (link may not be stable)
[09/10] Documentation: add board page for the Cirrus Logic CLEP7212
        https://git.pengutronix.de/cgit/barebox/commit/?id=67c2f916b157 (link may not be stable)
[10/10] ARM: clps711x: fix the SDRAM size in the lowlevel comment
        https://git.pengutronix.de/cgit/barebox/commit/?id=e3cc2d3162a3 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



