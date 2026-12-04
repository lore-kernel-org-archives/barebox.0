Delivery-date: Fri, 04 Dec 2026 07:52:33 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZN9l-0068XB-0w
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:52:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BADA020128A
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:52:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1LTaXu3S;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=nEkwUxJw;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=a4ldmwb7;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367153;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Ua1yi973ZHLIxN8xJ8ifIIyEeHq2O+9+PLjtJLDWZSY=;
	b=bQUjPQ9PD9LX5E5TgbnvOfO7cf2rGPjAWCLFTcg3uEv0AUatU51hDGBjSpl3qZ0Tgjrp3C
	ztK5oMBh/OZGjj1ElGtZvWz+buCxDg3Cnj+7PrIwCG6tESJkIpIU4LkwMs/INSYttuhHYv
	OLn5DDlO8mBAQKgSYq/Ghuu/fB7Jzf/F+ZwH2djC5HDWl8LVq+u6JIFLqMDhCENzNgB/fk
	HLqGiwDtIeBQpq2NToYWy3Cu+7nWhQGaEJKrSkX2U47cdq946Ork+ablH4FvN2qQE1Nvcp
	Ta4OYSmmmxTKJZkNhK3kbSFbzbQSVzuLgADDpQmAIhfPH0ycL5pZZKtlNZM4jg==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367153; a=rsa-sha256;
	cv=pass;
	b=gGQrsrIty3yQ/4PuYLOne+M8XmgOj5oG+FZplBCfrS+ivMHP289drFZviK4vYQdSSi7SaF
	fvvlM7YImcQqF4WgU02h8zIqcN54Lph9tK6ea/0XUxlUF3eCAbGsOzdHentM90UWY2mTUM
	2sSqk2s8tYREsTF/cRyNW0cJdNji67pb/XRTNRt8wG/0piTIBWoZzVgP7EcDoN/lXJJvyV
	k+n4r+lPpPOFSWdKaG9xb3Nfa9m0xevUS/Ciwoq+AGvSmvF4YI6L0Pi84skiiG8A3AA8GN
	WrYxI6fFTZuW7lym/4zDfqS9yd5Jf1FrcMKbAeSM8OEb2JrHfz0v6g4e7g3nLg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1LTaXu3S;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=nEkwUxJw;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=a4ldmwb7;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ua1yi973ZHLIxN8xJ8ifIIyEeHq2O+9+PLjtJLDWZSY=; b=1LTaXu3Sqw2G4z
	0ub0MZU0pSi3TF5dDUQu30WXrStW9GrEq4WdbDc6iogSofcBCxJWwNIAs9c+b0qr4UcV6Y9TtVMEd
	Z0AInOdDIPhQU5/6JyykA4yZNFhYFB6mHSVru17P2iglbhrkasKNSygn669KAW+u/xkHPpv4ei6RS
	IYNGgYLJAs0IZ7lKQUMqHGEusuhQBYWoH61a4Phks29bhp03uF7X6TUui2MkjSPSRA1m6IRIgB9pY
	xOLZ8MuyQ5N9xuOivbqiU2BWtxfB4Ete7ImUD02YpUfM3+ejiK8OvEVh5rTbOmP4/Iu5lq7iGiyyX
	E4qchGemLMv+tlkCfgzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7o-0000000GqTv-1nXO;
	Fri, 04 Dec 2026 06:50:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7B-0000000GqPX-3cgw
	for barebox@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:50:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description;
	bh=Ua1yi973ZHLIxN8xJ8ifIIyEeHq2O+9+PLjtJLDWZSY=; b=nEkwUxJwt5Z/3nG6HfoTemWC16
	H1qq7xXVfn1iP5fykEAnWPizuRrWxdSzvaeeR1Td+DqnoCxvJaOP/Iw6LW/K3fbsjvF31SAdB6Ztd
	pPm4gEUFBOkveOv6OzVTGE50iHO9P0sN4009SFsDunimGleA6tPUPJtX2UL7D5G6BtfxfrmFH+pY5
	PXiVd36XHuQMCGepkUHHR6U2q7jElXZ57Xnwk/h66IMluhtMbQcQigqo1J0fzJ2BqyvDeaRpovluX
	1YBxTGxYzBHMy4WdHiY1TMlXLTjWGHnQZHCxg+SApJRMg4BpSTyW3P6/8p6CL/mRYr6odTu2OdHgx
	1ycWpoEg==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN78-0000000E4fZ-2IwI
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:49:52 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A7DEF201E6E;
	Fri, 04 Dec 2026 07:49:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796366986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ua1yi973ZHLIxN8xJ8ifIIyEeHq2O+9+PLjtJLDWZSY=;
	b=a4ldmwb7KktUKuhBahR+DWbH1ifHtJ50hkHVl1pGfUc/Be4r+UOBjXyw4SmEM2EFYwNomy
	V3CQEPwYceF5BZ+CPLfXzPLuIaDZR8c1XX5NODlSo/JTbmE9Y7phKUl2JDl+snhFt5TJGx
	sXEeFfjrU583/xG3VwbIwRtMqCaSqqsiF6jbKqErMkBww7jc8PlfhJSdZXBivf1rcISWWF
	qm5gICJReB7CjvKynQX0pOr2sA11Z3ELy/qcFYJukxYtR6BvqrRW0x3hx/m5fDkjZnciCn
	RrxyuTos4BjR9H6PgSFzkYbf5qT0KFfVSB+GRApckf7oA1aSB+lPbMxqa8nQJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796366986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ua1yi973ZHLIxN8xJ8ifIIyEeHq2O+9+PLjtJLDWZSY=;
	b=F987Y+YV/OkLXiWopYmhXc4tZ8NOtU6KQys4CQq1+METmDyFs6esiMReVmxsP4CeBCX6RO
	j6J55v1lWf5cJsBXHzzpJsf+yj+O7//Zp5gtOIgN20VdohVC3MCFOYrUijuLnRj4rW4xJ0
	5v1r0e9odJfZokYFoYiNHdr+Z8FIE73pcqvhNoQMjz8MXGhIG5/4ohk3G1pYixQk/ZmOHD
	u17vWcdv1BvH0pv326jZG5fbaCucvOBEmb6OWiYxYMFSmPEJMQGLDg11UMM9pHbCTkOHHj
	zD86eiLnAqFdSEU8WI0M718U+ZPhY9jy7YJFqi2nn4+0iBGGcvYiqv0Z1o+Uiw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796366986; a=rsa-sha256;
	cv=none;
	b=N6cz6G7P6nN+s8hajSbbMIhgaLq1zN3ITDEysHXrsCXenicWomIee5y8XBb7TFXJbr30NT
	0WFLqKGL2er0PYNP558+XJ/3b0HNI8kUsb8qE+gQY7vyKfkwmU6kWy7d1f2dOz6HuE1J+f
	++JK/cOphTrABAFKoXOmHWb3+jZm6PLm+w+ubLweYa9EeAVlrlcv74+chCa9Fml7cpA6FL
	VlIn+dSUv0jOoh7Dic4s4U3jZSa1BFzXhgzDThCtF6wTVyvp/2ybBDsai3JYJl5advZQ/X
	7f1VK8AQcoZ2Ka5qz7ZYUOB5V9xajBBkP3IPJLlfLPvKMAsLjz5GbjG2EvB2wA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 92FD4FF88C;
	Fri, 04 Dec 2026 07:49:46 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Roland Hieber <rhi@pengutronix.de>
In-Reply-To: <20261130132508.455855-1-rhi@pengutronix.de>
References: <20261130132508.455855-1-rhi@pengutronix.de>
Subject: Re: [PATCH] ARM: i.MX6: support HABv4 Fast Authentication
Message-Id: <179636698659.1232845.14473160911510283035.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:49:46 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064950_584565_91FD5E9B 
X-CRM114-Status: UNSURE (   8.43  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 30 Nov 2026 14:25:01 +0100, Roland Hieber wrote:
   > Recent i.MX6 silicon revisions contain HAB ≥ v4.1.2 and therefore > support
    Fast Authentication (refer to NXP AN4581 Appendix A for a > ma [...] 
 
 Content analysis details:   (-0.2 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-64.81 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_MED(-0.60)[2001:8b0:10b:1:d65d:64ff:fe57:4e05:received,2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCPT_COUNT_TWO(0.00)[2];
	FORGED_SENDER(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	DKIM_MIXED(0.00)[];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: BADA020128A
X-Rspamd-Server: mx1
X-Stat-Signature: 7khz5yig4e8ctpoid7budwrqkqymsfwp


On Mon, 30 Nov 2026 14:25:01 +0100, Roland Hieber wrote:
> Recent i.MX6 silicon revisions contain HAB ≥ v4.1.2 and therefore
> support Fast Authentication (refer to NXP AN4581 Appendix A for a
> mapping of ROM revisions to HAB versions), but the i.MX6 flash header
> template didn't set up Fast Auth yet. Do the same for i.MX6 as commit
> 086d01264d9a (2026-05-18, "ARM: i.MX: add support for fast
> authentication") did for i.MX8.
> 
> [...]

Applied, thanks!

[1/1] ARM: i.MX6: support HABv4 Fast Authentication
      https://git.pengutronix.de/cgit/barebox/commit/?id=22913e39cd0b (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



