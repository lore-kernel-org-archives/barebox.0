Delivery-date: Mon, 14 Dec 2026 12:17:05 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd43F-001s7h-2r
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 12:17:05 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B62FE200591
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 12:17:05 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=glrK2VyY;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=O8cTV445;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797247025;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=GK3wu9GrGgVVRZgEc08QhzpEqEWNKYANXBqzfRO3EDw=;
	b=GFUSxcC6q6BzMenEkdjIpdL0apSlp8syG/ZyUq+U4yL7216YJ5nCSRdH/v60VS82vOdTCm
	APkTTdXljoEgjCizltis2mw8mLf1rIN04a01VZJ/d1f68bC8V0ugbdPdoKXyZRK2iB09m7
	9igfWW29vKHHrXhWg2fthhp0jihCJeF+TahnXrIBetoKp9NtlmPqZUYYok70AtL4tKeNMF
	m4XbJPAF9uQBJe5wKkftl98wAeF5vKSHvDbcatI7syWZAgjVMisxv5VxDLL/uCazMPpMpO
	DsDN93jLIYUTGCywCH0zc4fjB7xYX2Cv21OAy/XlcXzeK6HYNd9lzifJa4WRyQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=glrK2VyY;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=O8cTV445;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797247025; a=rsa-sha256;
	cv=pass;
	b=NDO/gY04ydCVwZQH3D45/OOCvK3S6Uh0WkF0wWaGX/W/3MJ3LM5vwTVqYbHx67ih2khCZN
	KMitVX3qrFRvuN+ku4qeLP/OnwFWW2HyWYLUFiQKEb+SqcMTMuosqqA9OYFF9yQ7WfuMY7
	yFDTQfUTpoBUUhDDkSqOYzM6WLtdOSVoMvyNC6f0Q62pKH5Rz+tNh2Ogx3ZX51FYdCD7cL
	da67MgNR0cSFFdaQc2jpaCzuym16/b5Pbn7LFKVHXw7l7QbV+qyZUSqZgDxWiELnWu+iUe
	XUc4OenFk2Uh97tmwksnMaVbuoytY85ojSbPi0G99iC2XcrPiyYMy9sxKf3dAg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GK3wu9GrGgVVRZgEc08QhzpEqEWNKYANXBqzfRO3EDw=; b=glrK2VyY6UUqPa
	NVDab6WLKOlrlhwZ8YP79IBA68Kc5o8PdtopOsr+U6McBnDBgESHkptHDj5A2CuX3Xld6iZECLZMz
	7IJR5MHa4BNYwmX4fibDVzqr8RuPLHJNTRIh1KbIfOKpEKrKB+Ypv/zhKTWBkwfJAl+zF3Acu6YAP
	ggTnnxfl0iNeCzKWeVJC9AeKJODPQRAC0vDGV/gp6fnPr0absTEUrSNykuwLIk6hesbchnV0D9NZN
	/PfyIf8OBvrqlw4IcfefLGkpEuzyy7qB2C8eHRWX9Vnt2aSfgOpH2p8O6PzBQjwl/hshIG5mB30tX
	vYaLP9ocjqwgWfFkx8kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd42J-00000007JA4-1MFU;
	Mon, 14 Dec 2026 11:16:07 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd42F-00000007J94-2uPO
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 11:16:05 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E16B6201ACE;
	Mon, 14 Dec 2026 12:16:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797246961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GK3wu9GrGgVVRZgEc08QhzpEqEWNKYANXBqzfRO3EDw=;
	b=O8cTV445JaX6qzDLOo/0jR0aab5sjkYv6xXW8CMH18l86CKF/+rdv+So9RAJrUL8S/YKQC
	T5H2WJxKwu6jOpVCCq7/PBM9xAcHFV864qRmwsGHH4YhiAreWir/rlbiAVL1znvsL3vtPv
	U6o5IF89wsfe4y56sfGB1Dv8NTkafcET3Ao0npcn5yx9crHYqyV7dg4ENgVfxGBLPQJdXd
	YIHcCt3t8Fe+vke4Ouq8QCFCon4CweUUT8DmIjcQDnqi24f6KUE12Q1LN7Q7gYhvLA8kov
	mJ8Zhw+2vc1Pizl2NMHyyTn+Dsf9Q7hptv6ZP2rmiAvVFYLpGME9eg+5tSzCjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797246961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GK3wu9GrGgVVRZgEc08QhzpEqEWNKYANXBqzfRO3EDw=;
	b=BSapf1nfWqyzFstoYrGicCQ3nB+5Y6hGpGLKBw/COWzQK078QOGsI8+1lPWbpCWkHQ+jZY
	/TfezWMfv+5wSU7I/+YJrcVXW0rZnYcK7E/LLtLdYgpCswoh0nKbwVecIUgpIn1cvmMl59
	yQ4hnRohSauwU75VnOUBIsWjPazEOso3SsRRGhfCTnfiPqfIDABmSjhW2ttjodYmBWe4+d
	Ms7lYHi/xYgYX2TLIzfc6KFIC0xZw5DOm0iyuS9zdzxelWGMfV79CN8u3LPRpDEgrhUemB
	N/0TEHbW5c2ct7caq4wPHjL0mDLLjj5qqN+3ZKEc7AUjuRyQqIiDLiyO01KafA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797246961; a=rsa-sha256;
	cv=none;
	b=Y3rBB4oFcRpTrsKtWY/ewiCzHfKbAyHoLa6d28dplc8NxMGYle5Qt63imDXi7BMddXzGOn
	/mvtzOfe7APz8weJYBqPBI98ABWuh1DuctLueeTUp/GnB9ijY6OMv6Ew7GNQs6/EeT7EnL
	AzQqqJ7H1JXnsY52PaSw01vWUNDuSzVT4jbdijvlX2tsDHLfzKPvJbx7vdFR4Bm1L71mwL
	Ti3Ai8KS3SmXElhmp5Km8M39mgQ63eLKu87sBUJdDGG+Z3x+9jG6T2ZNFtI176bF8YEfFu
	Ggstpl0m990e6MsMlNu9brPVxMuoR09+CGcKJrUfoPW1lZsNdMy7cIKJ91u6Jw==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id CCA34FF8A1;
	Mon, 14 Dec 2026 12:16:01 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: Barebox List <barebox@lists.infradead.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>
In-Reply-To: <20261209134433.2755073-1-s.hauer@pengutronix.de>
References: <20261209134433.2755073-1-s.hauer@pengutronix.de>
Subject: Re: [PATCH] ARM: rockchip_v8_defconfig: enable Rockchip SPI
 controller
Message-Id: <179724696181.754153.4137767619494108004.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 12:16:01 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031603_884904_C242B5AE 
X-CRM114-Status: UNSURE (   4.25  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 09 Dec 2026 14:44:33 +0100, Sascha Hauer wrote: >
    The Radxa ROCK 5B/5T needs it to talk to its RK806 PMIC. > > Applied, thanks!
    [1/1] ARM: rockchip_v8_defconfig: enable Rockchip SPI controller https://git.pengutronix.de/cgit/barebox/commit/?id=03ec7649c72f
    (link may not be stable) 
 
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
X-Rspamd-Queue-Id: B62FE200591
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: rj3ir13pgckssissnodszqxr75zd7nmr


On Wed, 09 Dec 2026 14:44:33 +0100, Sascha Hauer wrote:
> The Radxa ROCK 5B/5T needs it to talk to its RK806 PMIC.
> 
> 

Applied, thanks!

[1/1] ARM: rockchip_v8_defconfig: enable Rockchip SPI controller
      https://git.pengutronix.de/cgit/barebox/commit/?id=03ec7649c72f (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



