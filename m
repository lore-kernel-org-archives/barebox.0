Delivery-date: Fri, 11 Dec 2026 17:41:01 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc3g5-000vaS-0q
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 17:41:01 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0985C20295A
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 17:40:57 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KIS+ene4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M7PEtkby;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007257;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=tE4g3OdgEXSw4UBwmU9gIGLvDV+UB9gLbeaU8ID77nA=;
	b=Y+nv9D8gfNCFIGBoqj3Z45br4T9jzZjUCXJ9NkmVTsoVAdsxDBWoDhZF/jDGvRWi1ixy18
	+EvFuj5bVdP1XmexMWHAWbS2ZGAw4WLOS+z3EgrOFojihMQKiRb43bzVSNIMnp9U7NEWSl
	Dpv8V6uLYTtOysaUa44gia/HUf/EBK5vdrlb9uN8fpyMfu/0lVnmkUp1FsxTWLa7k+PrfP
	Jp5UL9u2DoaN0cRtck1ySMrI4hCpoWvcuc5VtstdoHp4SJdCtRj3pU5ccps547QXD/bb/0
	SgWTaDWVBFfCKMd+cUHu3Wj3pZZm2BVZMybkRSDcwmB/9V7kjOUqBEAnFAc0GA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KIS+ene4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M7PEtkby;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797007257; a=rsa-sha256;
	cv=pass;
	b=GS5xqJVU1Nmc4dnaJaaj/SEnrJC1i4qw4ZoJd04uGPiIILHwscEvlVUZZ03LJnmJYAUVNR
	FppLXJ9EQd+SmmElo5FG0mU2jwAd9vDEP/GEsSAunN04FatLN7ecDb5dMs9qIBEDn7VUBd
	Ie/BkpIFnIcOQHYgMkq7OFhd7Ln58w9lunu06X3e0is0yVLYF8EEnuNjYc+8Z8e5uhL8yY
	5uBQSbDiMtwLnDeNTv5eVEBfwXV211qof6nWaH5aaAPxcIb5poL4W07lvSBbHgcSJ/F3oA
	Olsek/N5hBG6/kO/8DRSBFOVeRQY5hU00ZdlSMx0/stjHHX1fAgOkyhD+gIJBw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tE4g3OdgEXSw4UBwmU9gIGLvDV+UB9gLbeaU8ID77nA=; b=KIS+ene4eVBgz28PUDYDU5ddCP
	Ku3uj1YUFGww12ktE2VyuV8BqpQxk6dzvyfNWSzZo5lisT8JHwWY8XX/82Rpp9pJCb070t4Noc7p4
	NkQk7Ne9WXq6A5vhxs3WZNKJmAKyKsIs/i8qXtYO0Ikg4B3CXHTAiQOxrIHapfPoO8gvi6ZPJ+0bm
	sNKoE+na8D0C/Fe86NUc/Vg/VOdvnGQ1H3woo/v23HPolFTEeF2luS5hQRVEh7HWSZHv3zUR+pSIv
	duQfQYp+u8tugz7dq3uklJ6CpxVid/RhGQuH5ELVuRMawiwWk9spkr6RBMpD00fwMcUo7HRPivZEV
	oA+e/LwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3ex-00000001Mav-32d1;
	Fri, 11 Dec 2026 16:39:51 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3eu-00000001MZa-109R
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 16:39:49 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 786E82021C7;
	Fri, 11 Dec 2026 17:39:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tE4g3OdgEXSw4UBwmU9gIGLvDV+UB9gLbeaU8ID77nA=;
	b=M7PEtkbyq9ey6CUDFZp6WTZyfYLckTi4wPjETP1U2wHFP/BWcj9tcZHUUuRbE4bAkBlW3G
	+Jv/eUq4C9DIAU0iGYFmxZEJcYOJ7vRbVJRUfiHq0nyYoKbGHk+ur1/9qKYlZFy/ZnbOFm
	sUujEKihMymHOuztIE6CHh8YJK/GKkbCZvhdigi8/+B9uHwnimiNyf0BviDP79tXzBVFnf
	1hnGz17/AddV67OWCZ7KLatNidD7WyFuYxIsY/NkhSUKE19mP2faXLjfD3kGftSje19KCs
	ZezRNumv4aS7xvCv7EApMzFScuFsjed6nUCBARNNVk0HEAsLVEKPythy9eNlBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tE4g3OdgEXSw4UBwmU9gIGLvDV+UB9gLbeaU8ID77nA=;
	b=RePodhY+w96t5lFe/6Th4hjciOzX5Xl/Lno/JcZgO0lOi3bDrPgf85AMeo+j20fCtGGd4U
	eFgBTYGznPgLw3k42jB96tHk+1E1xx93KSAqap0cSfRQqjGxuy4hUnWUBIZdsSdqVWZHAc
	4kCf382KZMMy2zd4bVx40+OyU90p6u4Kh48t5cad/hP3913AfXfc6zYJrGzq54OVOXXpIp
	B0sgEzi8pBzRkVlt04j+qsQWO8lMWrlA567dcF/3HTm9IHTJt0xmYrJFHQDkORHHfGNHWh
	IkilDx5JfuKOxazgrllpbOWtFcMTQJq3PsFqPKo8/ZRw2ZHHTCg18YMORC64Zg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007182; a=rsa-sha256;
	cv=none;
	b=GXtU+SEQgZRi3PMa/8He+Ir0/7rV3+O/nnWXw4ECLZR0O7PQ1B/ln3znJef0WiyXoac5aU
	rUgw5SOefdmDmz6uKJdcXrWho+FGqYY7GcoUi7q7fQ1qoPj9dVStv2ptqX+D0y2+sR8vAV
	12HG93f3A8X7z/PekZjvg4gZmID95OpaCibB7vK3RDOo6Embw+gkQ0UgMziiiyHtvgkjmT
	MPhK6QoKtWU4KBD5H2rJ3vMXnwUwu+y9G8CIXuMJPKwJ6GFAiIMoo24RDmsfYSIVOlI8NM
	eeK5Vp8R8gMGj/L2Ffq5uHkDCPJy4Ht/Rt8T50/8a+0T4Agh9oWK2QtGgXTqog==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 599FA7402BD;
	Fri, 11 Dec 2026 17:39:42 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
Subject: [PATCH] mci: sdhci: fix wrong value for SDHCI_INT_CARD_REMOVE
Date: Fri, 11 Dec 2026 17:39:41 +0100
Message-ID: <20261211163941.2838065-1-a.fatoum@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_083948_426382_D770F6C4 
X-CRM114-Status: GOOD (  10.60  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The macro was added along with some others to provide SDHCI
    drivers ported from Linux the same constants they are already accustomed
   to. This introduced a bug: SDHCI_INT_CARD_REMOVE (Linux BIT(7)) was wrongly
    mapped to SDHCI_INT_CARD_INT (BIT(8)). 
 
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
X-Rspamd-Queue-Id: 0985C20295A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-63.11 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	MID_CONTAINS_FROM(1.00)[];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::54:received,2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_COUNT_THREE(0.00)[4];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 1mssg7of8eh5tm863kcdxhxks9mb994o

The macro was added along with some others to provide SDHCI drivers ported
from Linux the same constants they are already accustomed to.

This introduced a bug: SDHCI_INT_CARD_REMOVE (Linux BIT(7)) was wrongly
mapped to SDHCI_INT_CARD_INT (BIT(8)).

No one is using this macro yet, but avoid future issues by
fixing it to use the same value as in Linux.

Fixes: 29ac18bbced2 ("mci: sdhci: define same SDHCI_INT_* constants as Linux")
Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 drivers/mci/sdhci.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mci/sdhci.h b/drivers/mci/sdhci.h
index a3b8e65b55ee..90561c8c46c7 100644
--- a/drivers/mci/sdhci.h
+++ b/drivers/mci/sdhci.h
@@ -128,6 +128,7 @@
 #define  SDHCI_INT_FX_EVENT			BIT(13)
 #define  SDHCI_INT_RETUNE			BIT(12)
 #define  SDHCI_INT_CARD_INT			BIT(8)
+#define  SDHCI_INT_CARD_REMOVE			BIT(7)
 #define  SDHCI_INT_CARD_INSERT			BIT(6)
 #define  SDHCI_INT_DATA_AVAIL			BIT(5)
 #define  SDHCI_INT_SPACE_AVAIL			BIT(4)
@@ -140,7 +141,6 @@
 #define  SDHCI_INT_RESPONSE			SDHCI_INT_CMD_COMPLETE
 #define  SDHCI_INT_DATA_END			SDHCI_INT_XFER_COMPLETE
 #define  SDHCI_INT_DMA_END			SDHCI_INT_DMA
-#define  SDHCI_INT_CARD_REMOVE			SDHCI_INT_CARD_INT
 
 #define  SDHCI_INT_CMD_MASK	(SDHCI_INT_RESPONSE | SDHCI_INT_TIMEOUT | \
 		SDHCI_INT_CRC | SDHCI_INT_END_BIT | SDHCI_INT_INDEX | \
-- 
2.47.3



