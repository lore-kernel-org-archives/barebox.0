Delivery-date: Fri, 11 Dec 2026 16:38:22 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc2hS-000uSu-0P
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 16:38:22 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E0B05205ABD
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 16:38:17 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=F0HpLxUt;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=cJXuXJ+1;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797003497;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=EMS03RLlKjqGb8YneFGEshnGCwtzu3GBB3vEmAcv5e0=;
	b=YS9cItbKyfOqJ9b+78qG0yYIgFfeZ62M7qy5bCz2meabgXnDIJJAWbooFh7zHjuH9Y0Frv
	6Vs+9/N6hyQfw1UbqZ1pMVWJs4eEbWDxiKZ/k+oF81Rdfw2jzBgC48tfAY6Y2bpgNhaJ0f
	PLE/LVf//RhsEu8Ty4jm/eSoj8+U9B2Bl23vF96EtvYwrLVN3oce6MlrC9Up5fU0YVLuP0
	WDC0zoeu571gtWIMvUyMEz1edFGXeEsjpdB9Eed4QOMn8YXUOeUwojEinrBUuNhQ5z2C61
	D7aDjos6NNupiw9X8SH4ujxKlPrwH5UeorObpAj2V849F1sHLfc1ylZHSKtsKA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=F0HpLxUt;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=cJXuXJ+1;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797003497; a=rsa-sha256;
	cv=pass;
	b=ECH29hFUy7QA3dreeWoGseTLNgoOy2QePgy7xEa04ni7N0nbdeYhrZuJFk5v718ihyn9EP
	Gw7FmX8ypqJMCW6pjeaonwBOl9yKEJfJrSrIvK0RPJMgurAFgUYMTqVnhMfthj3OEMdNd9
	j/pmvjkdK0ZfnFSZzl32pMtex8cIOTPCXDWJiK9WxYg1XPRvLFEBaBWyGzpzmzOe/YNP9d
	R21xaERIoAifZEdnZoip0lrMnrq1hXTo/Ub/bcRONvGYTpqOY6rcFnY5eS5LWJlmfkqV7E
	gBK0X7lcxfOj0ek9Bc5wm7WiFosb+qx0XQf+M7AZVNV9BBNUpCPBif84jiGq5A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EMS03RLlKjqGb8YneFGEshnGCwtzu3GBB3vEmAcv5e0=; b=F0HpLxUtqos1FqfBsg4wMAnk8g
	Pmc+QQb33rmQ2XRuzcKW9p7c4+e+8f9esiQUilqDENQBQ78fTTT07wdGRzrIJretu6zaw7COWF7Vj
	8JaTSYgC/2A2uYpHNtBLJVKWhxkAeCiGlwHLSvUeI7is+g6zGbuwERwEuUGe1VR4G3ozkGViiSOQV
	1gTAxwN/Rstj28ckPNTdVUZnspXcBnA/XU62lgrXflGf3Br8ACPKWbN/WM2eASZIe0BkoQf7pa/CT
	aKzY2JTAMxXtcXKGMUdhhI0n9Firb72eVRENUuGa3PzbLIdYZTCwvQ0VmLyjUW4JuVMtfc1/74ThA
	BxUYhw5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2gP-00000001BRb-1M1x;
	Fri, 11 Dec 2026 15:37:17 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2gL-00000001BPu-3ivb
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 15:37:15 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6D24A205A9C;
	Fri, 11 Dec 2026 16:37:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797003426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=EMS03RLlKjqGb8YneFGEshnGCwtzu3GBB3vEmAcv5e0=;
	b=cJXuXJ+1PAgu6xGtD3dTdL6d+L+2ld4sQvYRqBzN37+tqxSSDT1+f5E8spB9WZJz6SkDxw
	8+OJfyx1gBQnAieMMqXZa/xK4R5SpcagIrhJnFF+dy3c2MYP/6zO4w4iaXRl4T+2oV52Dg
	7LEP03eN5nsMgvCBUnys0LpkraxbRf+icLMHv6XNwNX09lYfx6R43wWDVxtdCRX3xaY841
	EAAtoEELEQKLav0Gpoc5T5S+T69tdWoQZaFBTnU0OCPw/mgJ8uJ13/p7GlHjrR4bOQKSg2
	G8cezOeHOr4cspBikKejDgRHXlNRlcSSR+ipgyZybkLBln4NrOwK9n8k391YPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797003426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=EMS03RLlKjqGb8YneFGEshnGCwtzu3GBB3vEmAcv5e0=;
	b=G43GHPdESJYn+i6sq3ZPi0+/xczRtu8Ve49IdGx9Wr4h58bvVwnZ7nJ7RwQYYf1n22mIEP
	rWEqvVjBiqvndjOZaH89obAyPQag4rcD0lVsJHjLZ2EjPLsUWF1CMadOTibBvCh3IHkiCD
	EsswMOOHT/iSnCf+OdiQ8AwWocN/BFK9Dq4N5ZjRo/bqDMs75tKKLcJpoqlU8nxeMeafQu
	22CpecqrKPgfQ6fq/pKAtNK39nFbmZOi4MIQOpW5gU7a2OVeLVFFBIAIDrMU3YNN5nXq0W
	Rg7mcR06Gfvb4vpoG43vntHRcCdFyE8qHtjSikRD6+SJIY6Ng3y8D9gEJzX7BQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797003426; a=rsa-sha256;
	cv=none;
	b=LqQno8VNpZlBXC6dzZbXGho5V7TuX699dAPyMel7PZvl/hrAW0+P2tZfGoZR94neo7HWUx
	9YTX1YEjPRcysttuQxMswKXW1XLBGPEo84/PxOyQNj8csGCtA6K7Rgw6j8BN0/Sqk7MCOV
	jcowHMGnuLWedjg7EmZM6lWGqsdHwxmvAbyhqg+ZhUOKZ4T+tcMjhxpP7PkoxTxMt5iJrt
	8mSAkYUg3smtwfpDVdK3AQI/z/R9V8AZPPgn1H/1QGVYg+Sl+hJ06dpbQekJ5mBM2GZGlA
	W5pqZJJDd7RUAlLP/CbdVhei76uxZHVii6kKUehVvfhN0Ggg2FeCUTv3b8YbYw==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 4CE827402BD;
	Fri, 11 Dec 2026 16:37:06 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
Subject: [PATCH] scripts: Makefile.lib: define __BAREBOX__ for device trees
Date: Fri, 11 Dec 2026 16:37:03 +0100
Message-ID: <20261211153705.2727506-1-a.fatoum@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073714_086616_038EE3FA 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  C code sees __BAREBOX__ from KBUILD_CPPFLAGS, but device trees
    are preprocessed with -undef and without them. Define it there too for symmetry.
    This can be useful if a file is passed to barebox from outside, e.g. device
    tree source or fragment, and it should be checked that it's indeed compiled
    with barebox rules by the barebox build system. 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: E0B05205ABD
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-62.91 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	MID_CONTAINS_FROM(1.00)[];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: hup84t64d35qiw1d6oe63yutt14fymfk

C code sees __BAREBOX__ from KBUILD_CPPFLAGS, but device trees are
preprocessed with -undef and without them. Define it there too for
symmetry.

This can be useful if a file is passed to barebox from outside, e.g.
device tree source or fragment, and it should be checked that it's
indeed compiled with barebox rules by the barebox build system.

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 scripts/Makefile.lib | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Makefile.lib b/scripts/Makefile.lib
index 384de3862903..4c7dc8478721 100644
--- a/scripts/Makefile.lib
+++ b/scripts/Makefile.lib
@@ -133,7 +133,7 @@ dtc_cpp_flags  = -Wp,-MD,$(depfile).pre -nostdinc                        \
 		 -I$(srctree)/dts/src/                                   \
 		 -I$(obj)                                                \
 		 $(DTC_CPP_FLAGS_$(basetarget)$(suffix $@))              \
-		 -undef -D__DTS__
+		 -undef -D__DTS__ -D__BAREBOX__
 
 cpp_flags      = -Wp,-MMD,$(depfile) $(NOSTDINC_FLAGS) $(LINUXINCLUDE)     \
 		 $(_cpp_flags)
-- 
2.47.3



