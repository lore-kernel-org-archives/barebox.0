Delivery-date: Mon, 14 Dec 2026 11:49:39 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3ch-001rbb-1m
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:49:39 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5503D201A17
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:49:39 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="vSk/bQK5";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QcTwSjsF;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245379;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=IN6d0T6NiDycfc/yckWj82+Ws2hwbCBvIpnPMDsXYtM=;
	b=SlyuDyLGjuQx8yvD4dGMaECw+wip9NDf8oJFT3KGQWWgqPwwJVq/arSA6QD3dK/5zT1HpN
	5S7IMWu53Jl7mqbOXncz7sAAMrXJz1NSZ6CQr2fZWYWFrCWSV6dsAx4t8Cx/l0kFx+Aoqb
	1+QEqD0nd7R/q89r45EGsHCyMCGieoV+J/bdlsMoaFmCYCZGdRWohuDSbZmmScCIfAOSsh
	wszo3ZmVqwqoi9g78XfXS2beY6OXCeLUinWGHY5E7PWgDvKQT0uGZFpjw237mkR8chbA5a
	fj9Es81WG62mg+mP7WPtmgFdbtVV5NUpA6OOhuzg17SQkrw810g6VaIVHKR/9g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="vSk/bQK5";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QcTwSjsF;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797245379; a=rsa-sha256;
	cv=pass;
	b=W8IBrFX2iyPSSoxFwmfn/Foq7k3oQtjL9amd20WZIViHyaKITXFBaJt7p+yU4RVadcQZcx
	KbMwq6W/6RHB/8j9IoceumSd0OjreBM3wdv1S8kutWzPazya1KZvdjkif6HFN2Pb6tMSZq
	a7C6iC2FW83fdBVqZeAM6TbcloNKfbRBLcOdPSTZlWX6KCA4qVkwbhBJMC/QHBcSj0y5xA
	rLXjusA67yyenjqdcS2x4ou5MgsLD+V0LnvxMFZT2WwDQumYYdVQnCj9OxTv6QmRkIEnRQ
	6stZf9pLRsaPHnAcT+seOAloTXrEvD/ttv92n+y5FH1oWcoRr6yiNDVK4CCCxA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IN6d0T6NiDycfc/yckWj82+Ws2hwbCBvIpnPMDsXYtM=; b=vSk/bQK51OSbUU
	DzTOftpTXN0cjtdXNmPKES/7rNw/5deJ0MhM7mRG9n3xcptjvoMF1ciigc5rDF+CSSZDfv38IOLOc
	Ok+iLQz0Z2Sl+OsATE5+85f0lSPE47/S9JJWiCCT6Xv1GRAdjSJn+BarKDqmAEsAd8+cMFENTte9c
	QFqLN7tHdpK7pj4EJM9Co9FZGCaftW2RFpgMCptuWEWEW7+jw+0Tmav5ZipvZtiXGhygJ6hJk2n+B
	1vtaw9mNNNCpbYWqNbSNYxbnIq0srYgxW39+zSdjvCpotQVlx333bA0QzSzwW7NtZFWLu6WeU48QU
	nhAvYi9JmiMpP37W8UWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3bo-00000007AtA-2LSc;
	Mon, 14 Dec 2026 10:48:44 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3bk-00000007AqD-1xew
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:48:43 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A8BA02006B6;
	Mon, 14 Dec 2026 11:48:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IN6d0T6NiDycfc/yckWj82+Ws2hwbCBvIpnPMDsXYtM=;
	b=QcTwSjsFarrBYkiPCoLcBU5qqAKjaqu8VlIkfya7od7gboJb97I4Dsp8LEw93+k74ANfmW
	7AXF60NIgRfiggiumGL24aAfD9uWqBWdDm8CHp+SQ8LzrD6/UurC5Qo5uYiY1S3B2Kcg9x
	PHPyAn9bJ6JHSZfYKV0R5QNX1P9zGVIR8lA41VaMeF0AD+vliTmPUhnm3d8EqsV8RcV1Nc
	4oOQCR8V/cc4lcS8W3SktuxJ/zgXe2LrvJ/QIC+42FjbsRRqXm6ZzMIlolCRVOAeW9nqg5
	2fLKZ+EjNKBtEqBFKMU+ynY3NkGxDC5IHIVIfdC1Nxp9meKE6VvGjiLBvcx1Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IN6d0T6NiDycfc/yckWj82+Ws2hwbCBvIpnPMDsXYtM=;
	b=ShQIyxt35k20jJJuzHX/+1HHwKa+pLD1z0luphdpaSf71uFfql8BYs92o0e2eX+rv6zApM
	Hc3/QNRbW3K3fkhu4AFTV70Xk1INGMK+Jqg5vZM9PSyyHfe+3MxjItQkWmH0gtPXIQX+du
	ZtgKvF/VHSZOMwFNABCUrvsj7yNBY7oXy/EloJmGWhjNSeeqEa7Cs0zs+u2usfaOQuctCy
	T1Vlt+q050Umziyr/Wz+5/2Rqpn0ZA5wb7C7N/eTS994SRTwipH3aVyssZCaiH4tDjVXZ5
	IJwArVyBMisM/aTAtjItJAIvJYxrBUw7YJOvw0Byw2+JyD/g3s3/UYnljVRDOA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797245318; a=rsa-sha256;
	cv=none;
	b=WUvb6l0dhA6Lkmx4OBgwS3Eq2COfg8gzDSI4JSB4EWYim8jH9UEWLuVbSj3CYgl8vVnZtD
	+7zafzVhH9LN+tomlXReQhGU+87qm8gvGHdayxS0h9rIdsic5lGftpgMTuzXZxbiTu1xW5
	6QpFHkpfPwGChMr5HS38P2WKCyLXrgLlMHBDsyIoTF8Qoc8qlfcVHHPGw65q8uaE9TXyOd
	YD94MOqh8nqvJM4hVdHLWnPTOuPnBjjA7M/ECxNEwLd/t1Qlem9smPPYtu0TD/VVuFXuJ7
	DjMVbQ04ow+dFWs9Ihp2KXNAmuMXvKtjpw6VWIyd91X+M/i4aHynZi9wYxgJXQ==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 93C70FF873;
	Mon, 14 Dec 2026 11:48:38 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207073228.262515-1-eagle.alexander923@gmail.com>
References: <20261207073228.262515-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 0/3] commands: don't print NULL globalvars
Message-Id: <179724531858.748202.13395424844669580235.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:48:38 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024840_668955_11D8374B 
X-CRM114-Status: UNSURE (   6.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 10:32:25 +0300, Alexander Shiyan wrote:
    > print_header() formats the login line from the global user and hostname
    > variables, and barebox-update passes the same two to xasprintf( [...] 
 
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
X-Rspamd-Queue-Id: 5503D201A17
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.57 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.96)[99.84%];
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
X-Stat-Signature: b5ss1ropnn167sw56g4xuyxdo9y8ow64


On Mon, 07 Dec 2026 10:32:25 +0300, Alexander Shiyan wrote:
> print_header() formats the login line from the global user and hostname
> variables, and barebox-update passes the same two to xasprintf(). Both
> may be NULL, which gcc 16 rejects under CONFIG_WERROR. Fall back to an
> empty string, the same way common/devboot.c already does.
> 
> 
> Alexander Shiyan (3):
>   commands: bfetch: don't print a NULL model
>   commands: bfetch: don't print a NULL user or hostname
>   commands: barebox-update: don't pass NULL to xasprintf()
> 
> [...]

Applied, thanks!

[1/3] commands: bfetch: don't print a NULL model
      https://git.pengutronix.de/cgit/barebox/commit/?id=c453ff50265d (link may not be stable)
[2/3] commands: bfetch: don't print a NULL user or hostname
      https://git.pengutronix.de/cgit/barebox/commit/?id=786af4aabdf4 (link may not be stable)
[3/3] commands: barebox-update: don't pass NULL to xasprintf()
      https://git.pengutronix.de/cgit/barebox/commit/?id=2f75c8151f2d (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



