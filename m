Delivery-date: Mon, 14 Dec 2026 11:01:41 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd2sH-001qoH-0s
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:01:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id F1D62200B4A
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:01:38 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=I57s8Llf;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZinpgNWq;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797242499;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=njcCjK1H3sqeFPb9/BKNcRPAVTcIaB7JNOmLW0kZuLQ=;
	b=bCjlT2BA4DncMIOz9XJjE6CM0y97I1zr1dWfWBEmuvSoXtkm2ofeM4qkH85SyP3cC2YAhw
	cyuOQIiazFU1TsJnAY3+uv8SfMiQwMdUSNMT/xnob7FM112+yOjDIGFeTBi0w0Q/cizH7u
	g9RjFRHabES/rrygZqEFXBYa0Kc6q8C7jEO4u8oODT6KhSJavAGc3sqHOX9Y42O+nydKYR
	CNxAXwBlRvXWNXCdur0NjziF2FehT2IFmLC3vcg1PiNZ+I/5hLNNoK9Mg9/dWhs3JC6TIy
	nh/xY0pU3gyEviEi/tHqp2U0IcHKFUxY4Wlu/MfozgsqkqiOO5J/RudAtYy3bQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=I57s8Llf;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZinpgNWq;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797242499; a=rsa-sha256;
	cv=pass;
	b=AifLonMxz6CtLC1/Rovi4tTkxRhewUqVkSjMNBZFK0HFzAiLlywReipRF83kFn1juJkseU
	gE1ArBvdGGEe/DsLGusvAqdV8n9pctQGKQswrXe9HgwBtOMV/E5vhF7qN56XQj1OSkyN3G
	7D3PgtaYehyV4UVhhpuzPlCgnR632voxXadV68KN2CyBop1rK4ZYFmPvieOuCBuR2iryBE
	eJT4l+K9izhwZGoWRvlISJhwtT8/KGS0DabeMduJrQtRb+0EJxpPhc9Pvubv6FnMPaXXu1
	ovGI2ecNkjnZQ0OAhXo8VXEiSuFF5Eunr4rUvYv2O8BvykxuBNwJYKlk9zU5EA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=njcCjK1H3sqeFPb9/BKNcRPAVTcIaB7JNOmLW0kZuLQ=; b=I57s8Llfzuf/CW
	eCUl7Prpr8ff2hCFynOChFI8fWCTAjpym0h/UJ4uieDCqWAw0OeDcZeF/HxuTIKgs/qD/9a7MtuP1
	f/eOZ/IEkog2ONxKv69Vve5AYr3epQtQyfdkyoDAdna/0PUXfdKLBmE6MaFMjFReWJmJOXel9DqPH
	k/oHs78e09jH4FLn105j3eWQnoTtAJEkAGPtkMV9mdY2bbozszcMtYuo6O5PbgOqE0y3ZvzpdlTQy
	l9QAHe3H90HdZp/73b4gaAPF1hppe5RFwg0oiw51HjsyVxPa6MMDvB0mtpEaLVvF0QIiAUoYtJQuT
	73yh1UUTLtY9FomWAIWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Ye-00000006zn4-2TmU;
	Mon, 14 Dec 2026 09:41:24 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2YS-00000006zdH-42Ai
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 09:41:22 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0C8DD200B8F;
	Mon, 14 Dec 2026 10:41:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797241271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njcCjK1H3sqeFPb9/BKNcRPAVTcIaB7JNOmLW0kZuLQ=;
	b=ZinpgNWqwLkFLTi4O0qx9M4rPN5wyhCF2an5dPZxdEcizBP7dhXZuhGcsVT4lmWf/rbrLL
	IdSOs96rx/crjAv3il400LDPHn7Aotv+JhsoO9Emt0/h1RSy80ESByVuhT9uYYASnUT6dA
	rBiCMo+6PE9XBoZagZfB2UWQRtDmadkM0M2Hd1vs2sHgS66d/L6aM9EVlBc/gtJ+cz9H0t
	2bLnXIVp9wA2rOk6pgjGmAPgnvhs3y5rgtb4BoZ8N0up9NEGg3F3hw5vLMa7Nvos4HifG8
	aobDJZ8F5L8/zJh61456k+qGmEzbGJeIi+J+t8GLlruSfymNmZRgbA/JdffThQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797241271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njcCjK1H3sqeFPb9/BKNcRPAVTcIaB7JNOmLW0kZuLQ=;
	b=Ac+dDg16Tgw8Xpbns7BkMjHU7qnK5bklSWPfrx9s+AmuvuehF1mJsqpe9mAjFBGXhI8n+r
	PNugtXxzJ+9U6fX9qoGPd62C4u7ca+TknnePbsd10iw6VdayvKnZW+uj0PoBKH3WeAtG3O
	7wB0ovLhqCkGJTVNBLBbBdkt/ThC5+1T9Z7Tkl3LpJxu+G8pS26qAagDM9akUMHieTJxF/
	WvzLpjWaVV9kZcPchOsxb08ku/5L+/kwC4ESI82yAm0QEYhka9RF/4vSMOEznp/qK7zX0Q
	pXI1Ou3FZANgPyxMEkHoSc9KDVnJk4hX9sDDp/pk8jShal6olUMa4ox8wFFqEA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797241271; a=rsa-sha256;
	cv=none;
	b=CLE4vlK8Q2buHoZH/z3W8jsosG5m7e2xXS1KxCvO2xNK7rSv/hz+btLrJIIlZEIYt9DxlF
	Oe8+Kk7iWEGjRA0lFB4mClrG5XTsk/idZzedF5rTYx7TQlXx2lIHpFR6xcQcWubq7REynG
	0gtiPKxF0hKbsbHhwRFSJHZsNCR4vemfn9lajzWF9U5mgxn6wxe5tXLoTTuhpKle4DhTXw
	RpQ43UYebn0B69tNDfsDaP3OxTzxh9v4pJRa8IBFqVU7eHJCLiIM+qBlc2FPbjfppVWTpw
	pgxAB/iwhYm+p70XlXpL/9v9S0YwXh3ORNJ2Lg0m9AkYHusqMX/fuK2yV/sUhQ==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id E4CDBFF87C;
	Mon, 14 Dec 2026 10:41:10 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: Andrei Lalaev <andrey.lalaev@gmail.com>
In-Reply-To: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
References: <20261208081403.1693916-1-a.fatoum@pengutronix.de>
Subject: Re: [PATCH] ARM: dts: rpi5: make power domain optional
Message-Id: <179724127091.733508.9336263506505503432.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 10:41:10 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014113_215716_AD9B5CD7 
X-CRM114-Status: UNSURE (   6.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 08 Dec 2026 09:13:59 +0100, Ahmad Fatoum wrote: >
    Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG >
   port"), imported with the v7.4-rc1 dts sync, enables the RPi5 DWC2 > [...]
    
 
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
X-Rspamd-Queue-Id: F1D62200B4A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.60 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.96%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::28:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: sk6ao7xgxueq96h3o6ifsx8gne1bmh16


On Tue, 08 Dec 2026 09:13:59 +0100, Ahmad Fatoum wrote:
> Linux commit f1f7eb59c418 ("arm64: dts: broadcom: bcm2712: Add USB OTG
> port"), imported with the v7.4-rc1 dts sync, enables the RPi5 DWC2
> controller. It is the first node in the RPi5 DT that references the
> firmware power domain controller.
> 
> barebox has no driver for it, so with deep probe enabled, dwc2 would
> now probe with a "power domain not found (ignoring)" warning on every boot.
> 
> [...]

Applied, thanks!

[1/1] ARM: dts: rpi5: make power domain optional
      https://git.pengutronix.de/cgit/barebox/commit/?id=83bc5a243749 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



