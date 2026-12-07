Delivery-date: Mon, 07 Dec 2026 09:30:53 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaU7Y-007Edr-3D
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:30:53 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7B57C201EB5
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:30:52 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=k2JQThCy;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nXgE268C;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796632252;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=s5CKPkDzNi+qm3IBM/3NV7E/noI05na1r4oEwvDmdC8=;
	b=GIbRUwXXXR2GoR8a5jx6bPtw6KhJfvpIpcR8XOYzzgFSYYGY+C6/GGz0MsBd81hNo8m5PX
	juSw5FSMx30MYvVmfrUJhDWV6GzMFOEbU20UpJ2YNQ9xiKSP3B5Pj8/0JFcro+jwJJHqfu
	hjHE3tmhiEwp0JfQFmRp7fu5UaLkRRJFmzwH4FTnJs2GtR01+S5S5OtkBC5H/IAMXDbm6t
	lGpFD2sdwzxczlwfiskhR8m8d++reK/XxZw3nNnxBYDjrCdPm4CJD5hif+sj2IgMwPtRoY
	i3HTN1pd5T7xccK88N6BiCQJQhpWIOauCg7lrnteAxenm8DOM0e6ugiyZukt8Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796632252; a=rsa-sha256;
	cv=none;
	b=GazrjRY3u6MOUawzIy+PjZFjXkqMn+qYyQbcEFijEyEhajjLPqRCcN3GzTclT4GSPfKOiT
	PQNZIPuwHnvw0Jqcp0BmO/JTCOhRQLqgYqra8uh+7gbCy4GirPgC/GS5bEuIO0hcRpZY8g
	T2CR35PXqXhCNxPNBi/0aN+1Kr+2Y849H7QesGW8JZkYxFqo5Ib7HvoSAg/v4CbJIjVy42
	OxnZz1fMIqPTVN8RjRkMhmpu3hLMjsWPBoK7YfvQyWml0CW/8AiPTeBdQlvEiJ8UXVv/xl
	3vu2oI0Wk+UC++tmMecKSSyjnqi6gVrPTFUAmTRcCDCl5npH485xC4IfMgU5pg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=k2JQThCy;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nXgE268C;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s5CKPkDzNi+qm3IBM/3NV7E/noI05na1r4oEwvDmdC8=; b=k2JQThCyue1mun
	1NVstrLxAahT158sLwz/X2zQf8kGhbcsivpLVqMdIZCAh72BlddAi0OecpWiBZ70HmntIspa5tM/c
	1etELcg+Tg3LdQ/QpOtOKw3aPSEwGnVEiMSKpSoRoVtnLPpQiurwy0ZZhLWM5xKDqBiOYmwIZVgcI
	l4ZMDGh/dck2bWJ8Vw2lQkjEqZc1gBBNTtub8QLkGqHvv0jdvTy/yPcrONBtfoyIS1gOSb8ZMS8r9
	/eaKSx21/NDdQFCQIAAsVsgw2ZyoTlhW0XdS6lscNoi0JpX+qvtYreKr1CJfw6i5R49svBdluLjpN
	x1cmJjJDi7fINBo1R3IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6a-00000004vQl-0Fq0;
	Mon, 07 Dec 2026 08:29:52 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6X-00000004vOL-0Diz
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:29:50 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so20229755e9.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632187; x=1797236987; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5CKPkDzNi+qm3IBM/3NV7E/noI05na1r4oEwvDmdC8=;
        b=nXgE268C2Dx5e7pwnsFx4wAOL9jXGIk5SyeKyG9L8UyEOWFof4oHOoZppchT0XBi7W
         NBSlo2JlGPwiHTXlQOhT9qVsTaJXmkHm6aT9n1Mp0z4aJKjtLqxNMLGST+EIwZO0ERsZ
         Ada5X+KPRv2/hDcJHwYdis5818b8gYfdj7FotxeuaH5P4jcPQOr43xCpFBLebhFhQJgp
         CHl9qgvCbke5QnHL+XrNOOZ6d95eAex2TmgBsgfNPm0DxxAwBdsjgVkcKYHpap84l3UG
         fOGbOdVvEpBAi38XHcbKKesaBAP8jM05eZk7FkiNML9e/tF2IHURTBTGkQfENcaRKJDg
         VLrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632187; x=1797236987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5CKPkDzNi+qm3IBM/3NV7E/noI05na1r4oEwvDmdC8=;
        b=oRNUbjTqryEeHSFW/sCvAIHzYLiukJaqiBrEONZI7eGhu82Y/wIWuOuWDgPc279UAw
         it3Qr/jiMGhqzKhSp91Nf68zI8Y23hT1dUw9ga0B97JJSD8y2Y9PY/ayqFMpiSsS6yzu
         rnupEBU3WwstBNgXg1mxIJp6YHGgKO0kNv6bfE/4QvimCFIRNhJ7RO3CXt+7hTzBYAlb
         yubshxASFyrf67nGNXbhkqmHUI3+fnQE1MROirroJJEhKX8YpEV6kXUgnw8BhlRo+64R
         w0T3/JU5dW62yTStyjAj12ivkpqrQURUUT/BEfnfh6bJ7pr91Ez1X8Sbf2Y0WDWAi75H
         uaCA==
X-Gm-Message-State: APuU4Z/eeevQyvpHgEh/AqKpd6VkJA+B20eTwny/4AteLt5qkSgEpW2B
	+68HumGQSntrBnCB0ZXAuro9s1jn1qo4NqKnrzvBSOLY9oHoddbk+yOARrtp0ijK9ms=
X-Gm-Gg: AZFdTZdvBtByKuUaUmlxHT992mxU79zOhu7aZ3pxbLWeTRgQ6qds2j1bAl2CNp5UNgA
	EOWmzUEdDsDHvWk9GLgWCFrNQnAPSRvw2sezPHfk0erzajwWUKsFBEx4/A6BPqmVy/wuxwoYjqk
	AnKISyYBDQgLEjdPZTX3YdLxy9p+RqsT923WxRVggRt3cwS770xBoYkN/EA6wCm7Um/mycab8W6
	BGBx8LAYnNuKvMffE4sFQO7+Bxc8PTo8QBwwptRhxTR4HQhFdClLKGQzeq+BiGOt2GqJxnXY6p2
	6ZcBn+s/FhZOi7It/YZWfCypA4XjxxTGVTZQ0rETtpnU5TqTnqeEJacdzXKc7py6ThV5QACofrE
	wnPmVfUt4wu2d/46Y48QOD3J1OkRJ4ZnrpDwxUd75+tCtl6ob0AUanoeC10g4v6FaYDW/Fdq9uI
	zkPLYDZCxmxWzslTl2qyDx/7twOXUOM1gJ8PcGGkYRb2ZnlWoGdp2bb97AxWcZqfNeUJlDT1m2l
	4jyRdv6uIYKxNt8+a8noIRpRwSzuvaq6s2nPPtQUPzRMzYIdOycRXSky0FkO/ddjs16HLS/klOX
	kbxluD3YQVhxXw1Qya6lyD2Y2ku5524iLM0NZcqmSbAVZApr9k2+b3u05HFN
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr203222335e9.7.1796632187008;
        Mon, 07 Dec 2026 00:29:47 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22180760f8f.15.2026.12.07.00.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:29:46 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/3] kbuild: fix CONFIG_DEFAULT_COMPRESSION_BZIP2 typo in Makefile.env
Date: Mon,  7 Dec 2026 11:29:38 +0300
Message-ID: <20261207082939.451885-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207082939.451885-1-eagle.alexander923@gmail.com>
References: <20261207082939.451885-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_002949_116552_C764BFBD 
X-CRM114-Status: GOOD (  11.24  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The bzip2 suffix rule tests CONFIG_DEFAULT_COMPRESSED_BZIP2,
    but the symbol has been called CONFIG_DEFAULT_COMPRESSION_BZIP2 ever since
    the option was renamed in commit e9241844a810 ("Kconfig: Select [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32f listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32f:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 7B57C201EB5
X-Rspamd-Server: mx1
X-Stat-Signature: bs1t1zj75amtr7qg7qhy6xtto1n4sxk3

The bzip2 suffix rule tests CONFIG_DEFAULT_COMPRESSED_BZIP2, but the
symbol has been called CONFIG_DEFAULT_COMPRESSION_BZIP2 ever since the
option was renamed in commit e9241844a810 ("Kconfig: Select default
compression type"). The test therefore always fails, bbenv-suffix-y stays
empty when bzip2 is selected, and the default environment is generated
uncompressed while CONFIG_DEFAULT_COMPRESSION_NONE is off. Nothing warns
about it, so the build looks fine and the setting is silently ignored.

Fixes: e9241844a810 ("Kconfig: Select default compression type")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/Makefile.env | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Makefile.env b/scripts/Makefile.env
index eb17900e44..dbddba9add 100644
--- a/scripts/Makefile.env
+++ b/scripts/Makefile.env
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_GZIP)	:= .gz
-bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSED_BZIP2)	:= .bz2
+bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_BZIP2)	:= .bz2
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_LZO)	:= .lzo
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_LZ4)	:= .lz4
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_NONE)	:=
-- 
2.56.1



