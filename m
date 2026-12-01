Delivery-date: Tue, 01 Dec 2026 10:35:37 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYKGv-005Abu-2O
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 10:35:37 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 43A0120200B
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 10:35:37 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3QmpCLZd;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ckfe1LvY;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117737;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yoxt95cmk2G12C07k/TTZLSHiYzOTBYcQF3lI3QhKhg=;
	b=SIerSF58Eo4ySORIBAGOsYVL3oPZVFdHZrOdtaO1HHb0ydufrwnpxr+mrGTZYSjmjKnrvj
	nimYBU948P5ZnTmgq1VB+Ww1IsL6Z1S8URV5o2WOLW7sMsvC6ZkJ62RU2IaMlLf6cqV817
	cLed+wcwrxqEhiztTQmXphsLrox1lODCzXT3NvvhuU/dX29VbdEYMa0ELPwari0xpXi7Kp
	gRj5NH2AAmkrz2OdxWdGaKz8K3UdX0vbTkZuJ5Lp3cgxMC1kY7JIcUfHhATn+Bs1XNfdO8
	ZExtptYWKJ3kWgFwDVEgthZ5J6pTjLWrat2x5WP347QdgKfpbjyvyKmmJlVYQw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3QmpCLZd;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ckfe1LvY;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796117737; a=rsa-sha256;
	cv=none;
	b=ehPJ1t1cic7Awj/Ix/A2tzdKNZKYG8vdQZJK17K4C9ybOKL6bhgwSsaff9bzQTuJxC/Kzg
	ToTDjUyhihH+dH5rSrotqUn5N089Vhso23i3Aahk2WyAUD8MnzGIyo7CgMVDQyR0CsHM9H
	FEV6xxkIvI0mQJpXMkk7c1boW2HJNeKPqC+5hS8Dtp5qkCOFOa9ymfB1Un9/OLdjkU+l7e
	f4uvqIjY800eHwOrJMyZgI4Ao4cH53Ak9xQ1JpMTYqHRejaHLajrC27XhuEBf0q+s9pRnV
	++mCrks5iawm2CYAnQmrvp1kyekveNaQQTLEFMrkLusqSgMi2ePOeZyDy8ql3A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yoxt95cmk2G12C07k/TTZLSHiYzOTBYcQF3lI3QhKhg=; b=3QmpCLZdBVmjNVwjTAz3aDddxD
	EQrNtPCx5OwXZItMA2cCduwUZ3SybolF607HXr1Xv5hOPU7LxVnD5EyVNiMOHy05CFZrNydqalp9S
	qqpiKBLVcMjlI5fDmYlgxhWMIIZFvF+sjP+fqkNj2FuWnmfrNm/XJTp4Ug4aU+rIq1bVBi+AKnsTf
	uB0hPmWxk7P1rolmFJ2TlzyXX940JPgSrTD7Uw0Mp6vOKxYJAvk1ao5yu4j9OR3N4O7LEC6/x/DkY
	wi7gMbyWtlHNEBaEexD7+EnZuFVYjcbReOXLL8vdIWghdZEofutYtQ39bgh2C8wIJ4hZj3x2K2P9v
	wiP3YDTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK20-00000007B0H-1Ujp;
	Tue, 01 Dec 2026 09:20:12 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK1x-00000007Azt-1tUh
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:20:11 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94958650b09so1096356785a.1
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 01:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116808; x=1796721608; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yoxt95cmk2G12C07k/TTZLSHiYzOTBYcQF3lI3QhKhg=;
        b=ckfe1LvYsWUQ6YiLYNprSoJcZ/UPFU87jmNqzQloiFx1xndyfGEj9HlxLBQgsCxnro
         GCQQCPir2A5dcjTx1cZo1z3dqDWTgvD7CpUX7g92nIOpqraPD8AqEpO/c0hvJYwOXe5X
         XEdQPNjbX9uDyLAETkeMQqAEkjmFKlBaDb0Z/76fD/a5/4DB/UFtZQICfsrIwXBdxoYv
         gdujf43uOxpyu4dl8HB4f1nRWxaC8MmVXc3n0wLKzxVf2AarjbUiZ2gqkWeUqSMLs/ax
         zxMwynTfqIjXPKd8421IJdTYbe6HPl5t6pjyvV+Ld3U3SkIH44ZQ9DgbiJbCWsdDiSPH
         1DlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116808; x=1796721608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoxt95cmk2G12C07k/TTZLSHiYzOTBYcQF3lI3QhKhg=;
        b=cPHt8396gkRm851b3k9oVxJcva3NSYMvzwbazfolj0kFkvUeFoliRZsf1PH4nrqTuL
         mh3BbbtzTL/K44IK1Q8eC+zYPCXo9ugSbSN79hPxqzuYdOSYlR/HGvH6E3FFxS3bDdW2
         WcPjhsxgIpTE9PhpK8br9Umyt4hWDwtjNaqjrhkhoQ2E/ZBxVXKjoBxur40MLtW5nZ6w
         GDJn5yCjU3YWjgI+1eOg9wPcTOGd/QYy3xipGXDoIhD9W/mEph8dFlsDzZnC9lqxYqb2
         ifpehk/tPNRosye2QeiUitwcWmhih1aSKIGpJWiAwk3NVr2cPw5+VHH3VkN3rS8Z8RZe
         TjYA==
X-Gm-Message-State: APuU4Z8WuJRLfN/UdP8OWx3vldnyXY9kOyMycMCN0ifKkgzF9GuPAeCi
	2u1lGH6TnnPHaLD/kJcU5XFS/96dbzJrEiFTdJAKIR/WftJmIWg6BITSQEWst5UmB64=
X-Gm-Gg: AZFdTZfNSG8ED/O5GJiqnx67dEsMJEs+nfZ9k95mjMhhvQteKjSDLr2m1NnxQMuwy+R
	0GjGfi9ZnmyyAleV871tXsUG8XoZ7pUBDZ1b5ytj61vKaqNjNiSxknTmJa+FWbKY+eXYu+ask/l
	QmCISTR51Kp1xs4oAnheQYcjolc5FF7QLkGDLsoyEseOfn70fL/S9h9uSSmXwab12V/HqSOKgXS
	Ac5wLc0U+Ydb4F/TObm0HX0yyRE2R88s0lLZxY5NZzD7I7kEa7lDSaJ+XfaiCRXzfd/1kX4l4He
	WXzctOu6WW+I3Wi3W1S8Srz8PloffTY09OdeHCJ/mJlvNrsSEeyNqEnSNrUMS4yTAgF9SN/J3fU
	VEd1UFFZbIMqfgNUUQiZsedzMoYLvM/wck3yjYnLNs7PPRLDJs5rea/lICNRWtI6vRw7sOqNtYZ
	3zmP8Fm3Bvx4Q5AY7vVGHU5jt/Sma8E4W5SAO/u4QOnRu6cSQ0kYGybSeRa50A1W8QLsxxNY7D0
	vlTBRHrq6Q/Sb6GPnpRreDVm+L+Yq8ijSNMu+fbzaIp2ldUBMd1K5cbMF9ZXM3W4LCZPfZszm1/
	o79gznRd2TJMH+aUX82BpFKuxRRfCli24cNa6Sgr
X-Received: by 2002:a05:620a:2988:b0:93e:c12c:f11f with SMTP id af79cd13be357-949bab3a1edmr6667975385a.75.1796116808104;
        Tue, 01 Dec 2026 01:20:08 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2790636485a.10.2026.12.01.01.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:20:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] nvmem: fix Kconfig dependency of the Atmel I2C helper
Date: Tue,  1 Dec 2026 12:20:00 +0300
Message-ID: <20261201092000.162265-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_012009_495422_19AAD499 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  commit 0837819622a2 ("nvmem: add support for Atmel sha204(a)")
    adds NVMEM_ATMEL_I2C for atmel-i2c.o, which uses both crc16() and bitrev16(),
    but selects them in the wrong symbol: NVMEM_ATMEL_SHA204A s [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:72a listed in]
                             [list.dnswl.org]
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
X-Stat-Signature: gqjmrknyy6kiuihfryqyp3zqhwhm7t3x
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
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
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::72a:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 43A0120200B

commit 0837819622a2 ("nvmem: add support for Atmel sha204(a)") adds
NVMEM_ATMEL_I2C for atmel-i2c.o, which uses both crc16() and bitrev16(),
but selects them in the wrong symbol: NVMEM_ATMEL_SHA204A selects CRC16
and BITREV while NVMEM_ATMEL_I2C selects BITREVERSE, a symbol that does
not exist in barebox.

Kconfig silently treats an unknown symbol as n, so the dead select is a
no-op. The dependencies only work today because the sole user,
NVMEM_ATMEL_SHA204A, selects CRC16 and BITREV itself; any other user of
NVMEM_ATMEL_I2C would fail to link.

Move CRC16 and BITREV to NVMEM_ATMEL_I2C, which is the symbol that
builds atmel-i2c.o, and drop the non-existent BITREVERSE.

Fixes: 0837819622a2 ("nvmem: add support for Atmel sha204(a)")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/nvmem/Kconfig | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
index b7501798cb..f251e22a5d 100644
--- a/drivers/nvmem/Kconfig
+++ b/drivers/nvmem/Kconfig
@@ -117,8 +117,6 @@ config STARFIVE_OTP
 config NVMEM_ATMEL_SHA204A
 	bool "Support for Microchip / Atmel SHA accelerator OTP support"
 	depends on I2C
-	select CRC16
-	select BITREV
 	select NVMEM_ATMEL_I2C
 	help
 	  Microchip / Atmel SHA accelerator and RNG.
@@ -127,7 +125,8 @@ config NVMEM_ATMEL_SHA204A
 
 config NVMEM_ATMEL_I2C
 	bool
-	select BITREVERSE
+	select CRC16
+	select BITREV
 
 config TI_K3_OTP
 	bool "TI K3 OTP"
-- 
2.54.0



